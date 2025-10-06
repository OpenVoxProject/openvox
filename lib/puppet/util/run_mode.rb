# frozen_string_literal: true

require 'etc'

module Puppet
  module Util
    class RunMode
      def initialize(name, root = nil, expand = true)
        @name = name.to_sym
        @root = root.nil? ? Puppet.features.root? : root
        @expand = expand
      end

      attr_reader :name

      def self.[](name)
        @run_modes ||= {}
        if Puppet::Util::Platform.windows?
          @run_modes[name] ||= WindowsRunMode.new(name)
        elsif Puppet::Util::Platform.linux?
          @run_modes[name] ||= LinuxRunMode.new(name)
        else
          @run_modes[name] ||= UnixRunMode.new(name)
        end
      end

      def server?
        name == :master || name == :server
      end

      def master?
        name == :master || name == :server
      end

      def agent?
        name == :agent
      end

      def user?
        name == :user
      end

      def run_dir
        RunMode[name].run_dir
      end

      def log_dir
        RunMode[name].log_dir
      end

      private

      ##
      # select the system or the user directory depending on the context of
      # this process.  The most common use is determining filesystem path
      # values for confdir and vardir.  The intended semantics are:
      # {https://projects.puppetlabs.com/issues/16637 #16637} for Puppet 3.x
      #
      # @todo this code duplicates {Puppet::Settings#which\_configuration\_file}
      #   as described in {https://projects.puppetlabs.com/issues/16637 #16637}
      def which_dir(system, user)
        value = @root ? system : user
        @expand ? File.expand_path(value) : value
      end
    end

    class UnixRunMode < RunMode
      def conf_dir
        which_dir("/etc/puppetlabs/puppet", "~/.puppetlabs/etc/puppet")
      end

      def code_dir
        which_dir("/etc/puppetlabs/code", "~/.puppetlabs/etc/code")
      end

      def var_dir
        which_dir("/opt/puppetlabs/puppet/cache", "~/.puppetlabs/opt/puppet/cache")
      end

      def public_dir
        which_dir("/opt/puppetlabs/puppet/public", "~/.puppetlabs/opt/puppet/public")
      end

      def run_dir
        ENV.fetch('RUNTIME_DIRECTORY') { which_dir("/var/run/puppetlabs", "~/.puppetlabs/var/run") }
      end

      def log_dir
        which_dir("/var/log/puppetlabs/puppet", "~/.puppetlabs/var/log")
      end

      def pkg_config_path
        '/opt/puppetlabs/puppet/lib/pkgconfig'
      end

      def gem_cmd
        '/opt/puppetlabs/puppet/bin/gem'
      end

      def common_module_dir
        '/opt/puppetlabs/puppet/modules'
      end

      def vendor_module_dir
        '/opt/puppetlabs/puppet/vendor_modules'
      end
    end

    class WindowsRunMode < RunMode
      def conf_dir
        which_dir("puppet/etc", "etc/puppet")
      end

      def code_dir
        which_dir("code", "etc/code")
      end

      def var_dir
        which_dir("puppet/cache", "opt/puppet/cache")
      end

      def public_dir
        which_dir("puppet/public", "opt/puppet/public")
      end

      def run_dir
        which_dir("puppet/var/run", "var/run")
      end

      def log_dir
        which_dir("puppet/var/log", "var/log")
      end

      def pkg_config_path
        nil
      end

      def gem_cmd
        if (puppet_dir = ENV.fetch('PUPPET_DIR', nil))
          File.join(puppet_dir.to_s, 'bin', 'gem.bat')
        else
          File.join(Gem.default_bindir, 'gem.bat')
        end
      end

      def common_module_dir
        "#{installdir}/puppet/modules" if installdir
      end

      def vendor_module_dir
        "#{installdir}\\puppet\\vendor_modules" if installdir
      end

      private

      def which_dir(system, user)
        super(File.join(windows_common_base(system)), File.join('~/.puppetlabs', user))
      end

      def installdir
        ENV.fetch('FACTER_env_windows_installdir', nil)
      end

      def windows_common_base(*extra)
        [ENV.fetch('ALLUSERSPROFILE', 'C:\ProgramData'), "PuppetLabs"] + extra
      end
    end

    # A Linux runmode, using systemd, FHS and XDG standards
    #
    # This first attempts systemd environment variables. If those don't exist
    # it falls back to using hardcoded directories for root and XDG directories
    # for non-root users. XDG describes various environment variables with
    # recommended fallbacks.
    #
    # @see https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectory=
    # @see https://specifications.freedesktop.org/basedir-spec/latest/
    class LinuxRunMode < RunMode
      def conf_dir
        ENV.fetch('CONFIGURATION_DIRECTORY') do
          config_home = which_dir("/etc", ENV.fetch("XDG_CONFIG_HOME", "~/.config"))
          File.join(config_home, packaging_name)
        end
      end

      def code_dir
        File.join(conf_dir, 'code')
      end

      def var_dir
        if (state_directory = ENV.get('STATE_DIRECTORY'))
          state_directory.split(":").first
        else
          data_home = which_dir("/var/lib", ENV.fetch("XDG_DATA_HOME", "~/.local/share"))
          File.join(data_home, packaging_name)
        end
      end

      def cache_directory
        ENV.fetch('CACHE_DIRECTORY') do
          cache_home = which_dir("/var/cache", ENV.fetch("XDG_CACHE_HOME", "~/.cache"))
          File.join(cache_home, packaging_name)
        end
      end

      def public_dir
        File.join(cache_directory, 'public')
      end

      def run_dir
        ENV.fetch('RUNTIME_DIRECTORY') do
          runtime_dir = which_dir("/run", ENV.fetch("XDG_RUNTIME_DIR") { File.join('/run', 'user', ::Process.uid.to_s) })
          File.join(runtime_dir, packaging_name)
        end
      end

      def log_dir
        ENV.fetch('LOGS_DIRECTORY') do
          which_dir(File.join('/var', 'log', packaging_name),
                    File.join(ENV.fetch("XDG_STATE_HOME", "~/.local/state"), packaging_name, "logs"))
        end
      end

      def pkg_config_path
        # automatically picked up
      end

      def gem_cmd
        '/usr/bin/gem'
      end

      def data_dir
        File.join('/usr', 'share', packaging_name)
      end

      def common_module_dir
        File.join(data_dir, 'modules')
      end

      def vendor_module_dir
        File.join(data_dir, 'vendor_modules')
      end

      private

      def packaging_name
        'puppet'
      end
    end
  end
end
