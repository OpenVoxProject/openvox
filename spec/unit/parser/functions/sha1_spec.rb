require 'spec_helper'
require 'puppet_spec/compiler'

describe "the sha1 function" do
  include PuppetSpec::Compiler

  let(:warnings) { @logs.select { |log| log.level == :warning }.map(&:message) }

  it "returns the sha1 hex digest of a string" do
    expect(eval_and_collect_notices("notice(sha1('hello'))")).to eq(['aaf4c61ddcc5e8a2dabede0f3b482cd9aea9434d'])
  end

  it "only accepts one argument" do
    expect { compile_to_catalog("sha1('foo', 'bar')") }.to raise_error(Puppet::Error, /Wrong number of arguments given \(2 for 1\)/)
  end

  it "issues a deprecation warning that names the calling line" do
    compile_to_catalog("\$x = 1\n\$y = sha1('hello')")
    expect(warnings).to include(/The sha1\(\) function is deprecated.*Use the sha256\(\) function instead\..*line: 2/m)
  end

  it "warns once per call site" do
    compile_to_catalog("\$x = sha1('a')\n\$y = sha1('b')\n\$z = sha1('c')")
    expect(warnings.grep(/The sha1\(\) function is deprecated/).size).to eq(3)
  end

  it "does not warn when deprecations are disabled" do
    Puppet[:disable_warnings] = ['deprecations']
    compile_to_catalog("\$x = sha1('hello')")
    expect(warnings.grep(/deprecated/)).to be_empty
  end
end
