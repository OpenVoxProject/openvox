require 'spec_helper'
require 'puppet_spec/compiler'

describe "the md5 function" do
  include PuppetSpec::Compiler

  let(:warnings) { @logs.select { |log| log.level == :warning }.map(&:message) }

  it "returns the md5 hex digest of a string" do
    expect(eval_and_collect_notices("notice(md5('hello'))")).to eq(['5d41402abc4b2a76b9719d911017c592'])
  end

  it "only accepts one argument" do
    expect { compile_to_catalog("md5('foo', 'bar')") }.to raise_error(Puppet::Error, /Wrong number of arguments given \(2 for 1\)/)
  end

  it "issues a deprecation warning that names the calling line" do
    compile_to_catalog("\$x = 1\n\$y = md5('hello')")
    expect(warnings).to include(/The md5\(\) function is deprecated.*Use the sha256\(\) function instead\..*line: 2/m)
  end

  it "warns once per call site" do
    compile_to_catalog("\$x = md5('a')\n\$y = md5('b')\n\$z = md5('c')")
    expect(warnings.grep(/The md5\(\) function is deprecated/).size).to eq(3)
  end

  it "does not warn when deprecations are disabled" do
    Puppet[:disable_warnings] = ['deprecations']
    compile_to_catalog("\$x = md5('hello')")
    expect(warnings.grep(/deprecated/)).to be_empty
  end
end
