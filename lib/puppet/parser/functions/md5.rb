# frozen_string_literal: true

require 'digest/md5'

Puppet::Parser::Functions.newfunction(:md5, :type => :rvalue, :arity => 1, :doc => "Returns a MD5 hash value from a provided string.

  *Deprecated:* this function will be removed in a future release. Use the
  `sha256()` function instead. Note that `sha256()` returns a different
  (and longer) value, so any resource titles, file names, or other data
  derived from the result of `md5()` will change.") do |args|
  file, line = Puppet::Pops::PuppetStack.top_of_stack
  Puppet.puppet_deprecation_warning(
    _("The md5() function is deprecated and will be removed in a future release. Use the sha256() function instead."),
    key: "md5-function-#{file}:#{line}", file: file, line: line
  )
  Digest::MD5.hexdigest(args[0])
end
