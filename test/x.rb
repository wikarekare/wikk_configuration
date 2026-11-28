

require_relative '../lib/wikk_configuration.rb' # For preinstall testing
# require 'wikk_configuration.rb' #For post install testing

@config_loaded = WIKK::Configuration.new("#{__dir__}/conf/conf-with-comments.json")

#p @config_loaded.pjson
p @config_loaded.deeper['hash']
p @config_loaded.deeper[:hash]
