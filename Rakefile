#!/usr/bin/env rv run ruby
# -*- ruby -*-

# Hack to add back in has_rdoc until Hoe stops calling it.
# It got deprecated in Ruby 4.0, being obsolete for years
class Gem::Specification
  def has_rdoc=(val); end
end
# hoe-yard is still calling exists?
unless File.respond_to?(:exists?)
  File.singleton_class.alias_method :exists?, :exist?
end
require 'hoe'
Hoe.plugin :yard

Hoe.spec 'wikk_configuration' do
  self.version = "0.1.6"
  self.readme_file = "README.md"
  self.developer( "Rob Burrowes","rob@wikarekare.org")
  self.homepage = 'https://github.com/wikarekare/wikk_configuration'
  remote_rdoc_dir = '' # Release to root

  self.yard_title = 'wikk_configuration'
  self.yard_options = ['--markup', 'markdown', '--protected']

  self.dependency "wikk_json", "~> 0.1.0"
  self.dependency "json", ">= 2.20.0"
end


#Validate manfest.txt
#rake check_manifest

#Local checking. Creates pkg/
#rake gem

#create doc/
#rake docs
#In directory docs/
#scp -r . rbur004@rubyforge.org:/var/www/gforge-projects/versioncheck/

#Copy up to rubygem.org
#rake release VERSION=1.0.1
