require 'spec_helper'

describe 'logrotate application directives' do
  platform 'ubuntu', '24.04'
  step_into :logrotate_app
  recipe do
    logrotate_app 'worker' do
      path ['/srv/jobs log', '/srv/jobs log']
      minage 2
      addextension '.log'
      minutes 30
      options %w(dateext datehourago)
    end
  end

  it 'uses a single interval and one copy of each quoted path' do
    target = '/etc/logrotate.d/worker'
    is_expected.to render_file(target).with_content(%r{^"/srv/jobs log" \{$})
    ['minage 2', 'addextension .log', 'minutes 30', 'datehourago'].each do |directive|
      is_expected.to render_file(target).with_content(/^  #{Regexp.escape(directive)}$/)
    end
    is_expected.not_to render_file(target).with_content(/weekly/)
    resource = chef_run.find_resource(:logrotate_app, 'worker')
    expect { resource.path([]) }.to raise_error(ArgumentError)
    expect { resource.minutes(0) }.to raise_error(Chef::Exceptions::ValidationFailed)
  end
end

describe 'logrotate global directives' do
  platform 'ubuntu', '24.04'
  step_into :logrotate_global
  recipe do
    logrotate_global 'defaults' do
      include_default false
      quote_paths true
      includes ['/custom', '/custom']
      parameters(minutes: 15, taboopat: '*.tmp', rotate: 5)
      scripts(postrotate: ['echo one', 'echo two'])
      paths('/srv/log file' => { taboopat: 'ignored', monthly: true, rotate: 3, missingok: false })
    end
  end

  it 'normalises keys, quotes paths with spaces and includes each directory once' do
    target = '/etc/logrotate.conf'
    ['minutes 15', 'rotate 5', 'taboopat *.tmp', 'postrotate', 'echo two', '"/srv/log file" {', 'monthly', 'rotate 3'].each do |line|
      is_expected.to render_file(target).with_content(/^ *#{Regexp.escape(line)}$/)
    end
    is_expected.not_to render_file(target).with_content(%r{ignored|weekly|missingok|include /etc|include /custom.*include /custom}m)
    is_expected.to render_file(target).with_content(%r{^include /custom$})
  end
end

describe 'logrotate size and compression' do
  platform 'ubuntu', '24.04'
  step_into :logrotate_app
  recipe do
    logrotate_app 'worker' do
      path '/var/log/worker.log'
      size '20M'
      options %w(compress monthly)
      compressoptions %w(-6 -n)
    end
    logrotate_app 'api' do
      path '/var/log/api.log'
      minsize '1M'
    end
  end

  it { is_expected.to render_file('/etc/logrotate.d/worker').with_content(/^  size 20M$/) }
  it { is_expected.not_to render_file('/etc/logrotate.d/worker').with_content(/weekly|monthly/) }
  it { is_expected.to render_file('/etc/logrotate.d/worker').with_content(/^  compressoptions -6 -n$/) }
  it { is_expected.to render_file('/etc/logrotate.d/api').with_content(/weekly/) }
end

describe 'logrotate path policies' do
  platform 'ubuntu', '24.04'
  step_into :logrotate_global
  recipe do
    logrotate_global 'defaults' do
      parameters(size: '1M', compressoptions: %w(-6 -n))
      paths('/var/log/web.log' => { weekly: 0, ignoreduplicates: true },
            '/var/log/api.log' => { size: '100k', daily: true, ignoreduplicates: false, compressoptions: %w(-9 -n) })
    end
  end

  it 'preserves option arguments and removes conflicting intervals' do
    target = '/etc/logrotate.conf'
    ['weekly 0', 'ignoreduplicates', 'compressoptions -6 -n', 'compressoptions -9 -n', 'size 100k'].each do |line|
      is_expected.to render_file(target).with_content(/^ *#{Regexp.escape(line)}$/)
    end
    is_expected.not_to render_file(target).with_content(/^ *(weekly|daily)$/)
  end

  it 'rejects invalid intervals before writing configuration' do
    resource = chef_run.find_resource(:logrotate_global, 'defaults')
    expect { resource.parameters(minutes: 0) }.to raise_error(ArgumentError, /minutes/)
    expect { resource.paths('/var/log/test' => { minutes: '-1' }) }.to raise_error(ArgumentError, /minutes/)
    expect { resource.paths('/var/log/test' => { weekly: 8 }) }.to raise_error(ArgumentError, /weekly/)
  end
end
