#!/usr/bin/env rv run ruby
require_relative '../lib/wikk_configuration.rb' # For preinstall testing
# require 'wikk_configuration.rb' #For post install testing

require "minitest/autorun"
require_relative 'common_tests.rb'

class TestWikkConfigurationCommented < Minitest::Test
  include CommonTests

  def setup
    @config_original = base_config
    @config_loaded = WIKK::Configuration.new("#{__dir__}/conf/conf-with-comments.json")
  end

  def teardown
    # Nothing to do
  end
end
