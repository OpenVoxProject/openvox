require 'spec_helper'

describe "TestHelper" do
  context "#after_each_test" do
    it "restores the original environment" do
      varname = 'test_helper_spec-test_variable'
      ENV[varname] = "\u16A0"

      expect(ENV[varname]).to eq("\u16A0")

      # Prematurely trigger the after_each_test method
      Puppet::Test::TestHelper.after_each_test

      expect(ENV[varname]).to be_nil
    end

    it "restores $LOAD_PATH when a test changed it" do
      original = $LOAD_PATH.dup
      $LOAD_PATH.unshift('/a/directory/added/by/a/test')

      Puppet::Test::TestHelper.after_each_test

      expect($LOAD_PATH).to eq(original)
    end

    it "leaves $LOAD_PATH alone when a test did not change it" do
      expect($LOAD_PATH).not_to receive(:clear)

      Puppet::Test::TestHelper.after_each_test
    end
  end
end
