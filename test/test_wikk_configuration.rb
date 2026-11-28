#!/usr/bin/env rv run ruby
require_relative '../lib/wikk_configuration.rb' # For preinstall testing
# require 'wikk_configuration.rb' #For post install testing

require "minitest/autorun"

class WikkConfigurationTest < Minitest::Test
    # Test accessor methods exist
    [ :base_directory, :hello, :world, :a_boolean, :a_string, :a_numeric, :deep, :deeper ].each do |m|
      define_method("test_#{m.name}") do
        assert_respond_to @config_loaded, m
      end
    end

    # Test the setter methods exist
    [ :base_directory=, :hello=, :world=, :a_boolean=, :a_string=, :a_numeric=, :deep=, :deeper= ].each do |m|
      define_method("test_#{m.name}") do
        assert_respond_to @config_loaded, m
      end
    end

    # Test what we loaded is the same as the test data
    [ :base_directory, :hello, :world, :a_boolean, :a_string, :a_numeric, :deep, :deeper ].each do |m|
      define_method("test_accessor_#{m.name}") do
        assert_equal @config_original[m], @config_loaded.send(m)
      end
    end

    # Test classes are correct
    [ :base_directory, :hello, :world, :a_boolean, :a_string, :a_numeric, :deep, :deeper ].each do |m|
      define_method("test_class_#{m.name}") do
        assert_instance_of config_original[m].class, config_loaded(m)
      end
    end

    def test_set_base_directory
      # Test a change to a loaded string
      new_directory = '/somewhere/else'
      config_loaded.base_directory = new_directory
      assert_equal new_directory, config_loaded.base_directory
    end

    def test_set_boolean
      # Test a change to a loaded boolean
      new_boolean = !config_original[:a_boolean]
      config_loaded.a_boolean = new_boolean
      assert_equal new_boolean, config_loaded.a_boolean
    end

    def test_set_numeric
      # Test a change to a loaded a numeric
      new_numeric = config_original[:a_numeric] + 101
      config_loaded.a_numeric = new_numeric
      assert_equal new_numeric, config_loaded.a_numeric
    end
end
