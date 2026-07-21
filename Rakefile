require_relative 'config/environment'

task :default => :spec

begin
  require 'rspec/core/rake_task'
  RSpec::Core::RakeTask.new(:spec) do |spec|
    spec.pattern = FileList['spec/**/*_spec.rb']
  end
rescue LoadError
  desc 'Run RSpec'
  task :spec do
    puts 'RSpec is not available'
  end
end