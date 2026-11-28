#!/usr/bin/env rv run ruby
require_relative '../lib/wikk_configuration.rb' # For preinstall testing
# require 'wikk_configuration.rb' #For post install testing

require "minitest/autorun"
require_relative 'common_tests.rb'

class TestWikkConfigurationSave < Minitest::Test
  include CommonTests

  # Create a config from the base_config
  # Save it to a file
  # Reload the file
  # Test to see if it matches the original base_config
  def setup
    @config_original = base_config
    new_config = WIKK::Configuration.new(base_config)
    test_config_filename = "#{__dir__}/conf/conf_generated.out"
    new_config.save(test_config_filename)
    @config_loaded = WIKK::Configuration.new(test_config_filename)
  end

  def teardown
    # Nothing to do
  end
end
