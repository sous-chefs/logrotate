logrotate_package ''

# Minimal Leap images omit both groups used by the sample rotation rules.
if platform_family?('suse')
  group 'adm'
  group 'utmp'
end

2.times { |t| file "/var/log/global_log_#{t}" }

include_recipe '::global'
include_recipe '::app'
