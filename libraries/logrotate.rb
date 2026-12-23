#
# Cookbook:: logrotate
# Library:: logrotate
#
# Copyright:: 2013-2019, Chef Software, Inc.
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

module Logrotate
  module Cookbook
    module LogrotateHelpers
      OPTIONS ||= %w(compress copy copytruncate daily dateext
                     datehourago dateyesterday delaycompress hourly ifempty ignoreduplicates mailfirst maillast
                     missingok monthly nocompress nocopy nocopytruncate nocreate nocreateolddir
                     nodelaycompress nodateext nomail nomissingok noolddir
                     nosharedscripts noshred notifempty renamecopy sharedscripts shred weekly
                     yearly).freeze

      PARAMETERS ||= %w(compresscmd uncompresscmd compressext compressoptions
                        minage addextension minutes taboopat create createolddir dateformat include mail extension maxage minsize maxsize
                        rotate size shredcycles start tabooext su olddir).freeze

      SCRIPTS ||= %w(firstaction prerotate postrotate lastaction preremove).freeze

      PARAMETERS_AND_OPTIONS_AND_SCRIPTS ||= PARAMETERS + OPTIONS + SCRIPTS

      def parameters_from(hash)
        parameters = hash.transform_keys(&:to_s).sort.select { |k, _| PARAMETERS.include?(k) }.to_h
        if parameters.key?('minutes') && !parameters['minutes'].to_s.match?(/\A[1-9]\d*\z/)
          raise ArgumentError, 'minutes must be a positive integer'
        end

        normalize_compression(parameters)
      end

      def normalize_compression(parameters)
        parameters['compressoptions'] = parameters['compressoptions'].join(' ') if parameters['compressoptions'].is_a?(Array)
        parameters
      end

      def options_from(values)
        return values.map(&:to_s).uniq if values.is_a?(Array)

        values.transform_keys(&:to_s).each_with_object([]) do |(key, value), options|
          next unless OPTIONS.include?(key) && value != false
          if key == 'weekly' && value.is_a?(Integer)
            raise ArgumentError, 'weekly must be in the range 0 to 7' unless (0..7).cover?(value)

            options << "weekly #{value}"
          else
            options << key
          end
        end
      end

      def interval_options(options, parameters)
        return options unless parameters.key?('minutes') || parameters.key?('size')

        options.reject { |option| option.match?(/\A(?:hourly|daily|weekly(?: [0-7])?|monthly|yearly)\z/) }
      end

      def paths_from(hash)
        hash.transform_keys(&:to_s).sort.select { |k, _| !PARAMETERS_AND_OPTIONS_AND_SCRIPTS.include?(k) }.map do |path, config|
          parameters = parameters_from(config).reject { |key, _| key == 'taboopat' }
          [path, { 'options' => interval_options(options_from(config), parameters), 'parameters' => parameters, 'scripts' => scripts_from(config) }]
        end.to_h
      end

      def scripts_from(hash)
        hash.transform_keys(&:to_s).sort.select { |k, _| SCRIPTS.include?(k) }.map do |script, lines|
          [script, lines.respond_to?(:join) ? lines.join("\n") : lines]
        end.to_h
      end
    end
  end
end
