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
