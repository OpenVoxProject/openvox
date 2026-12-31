# frozen_string_literal: true

require 'digest/sha1'

Puppet::Parser::Functions.newfunction(:sha1, :type => :rvalue, :arity => 1, :doc => "Returns a SHA1 hash value from a provided string.

  *Deprecated:* this function will be removed in a future release. Use the
  `sha256()` function instead. Note that `sha256()` returns a different
  (and longer) value, so any resource titles, file names, or other data
  derived from the result of `sha1()` will change.") do |args|
  file, line = Puppet::Pops::PuppetStack.top_of_stack
  Puppet.puppet_deprecation_warning(
    _("The sha1() function is deprecated and will be removed in a future release. Use the sha256() function instead."),
    key: "sha1-function-#{file}:#{line}", file: file, line: line
  )
  Digest::SHA1.hexdigest(args[0])
end
