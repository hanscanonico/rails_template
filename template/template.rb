# frozen_string_literal: true

# Rails application template that pairs a new app with the shared design system.
#
# Usage:
#   rails new myapp --database=postgresql -T \
#     -m ~/Projets/rails_template/template/template.rb
#
# It vendors the design-system CSS (see ../README.md: vendor, don't package),
# drops in the default CLAUDE.md and everything under files/ (RuboCop config +
# custom cops, Callable concern, Capybara/Shoulda spec support, Claude Code
# quality-gate hook), wires the Editorial brand fonts and body reset, and sets
# up the RSpec + FactoryBot + Pagy stack the guide assumes.

TEMPLATE_DIR = __dir__
DESIGN_SYSTEM_DIR = File.expand_path("..", TEMPLATE_DIR)
FILES_DIR = File.join(TEMPLATE_DIR, "files")

Dir[File.join(DESIGN_SYSTEM_DIR, "css", "*.css")].sort.each do |path|
  create_file "app/assets/stylesheets/#{File.basename(path)}", File.read(path)
end

create_file "CLAUDE.md", File.read(File.join(TEMPLATE_DIR, "CLAUDE.md"))

Dir.glob("**/*", File::FNM_DOTMATCH, base: FILES_DIR).sort.each do |rel|
  src = File.join(FILES_DIR, rel)
  next unless File.file?(src)

  create_file rel, File.read(src), force: true
end

chmod "bin/rspec-auto", 0o755
chmod "bin/claude-quality-check", 0o755

insert_into_file "app/views/layouts/application.html.erb",
                 <<~HTML.gsub(/^/, "    "),
                   <link rel="preconnect" href="https://fonts.googleapis.com">
                   <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
                   <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=IBM+Plex+Mono:wght@400;500;600&family=Newsreader:ital,wght@0,400;0,500;0,600;1,400;1,500&display=swap" rel="stylesheet">
                 HTML
                 before: /^\s*<%= stylesheet_link_tag/

append_to_file "app/assets/stylesheets/application.css", <<~CSS

  body {
    margin: 0;
    padding: 0;
    background: var(--paper);
    color: var(--ink);
    font-family: var(--font-sans);
  }
CSS

gem "pagy", "~> 43.6"

# The generated Gemfile already has this group — append inside it rather than
# opening a duplicate (Bundler/DuplicatedGroup)
inject_into_file "Gemfile", <<-RUBY, after: /^group :development, :test do\n/
  gem "factory_bot_rails"
  gem "faker"
  gem "rspec-rails"
RUBY

gem_group :test do
  gem "capybara"
  gem "rails-controller-testing"
  gem "selenium-webdriver"
  gem "shoulda-matchers"
  gem "simplecov", require: false
end

inject_into_class "app/controllers/application_controller.rb", "ApplicationController",
                  "  include Pagy::Method\n"

after_bundle do
  remove_file "test"

  generate "rspec:install"

  # SimpleCov must start before app code loads, and rails_helper requires
  # spec_helper first — so the top of spec_helper is the one safe spot.
  prepend_to_file "spec/spec_helper.rb", <<~RUBY
    if ENV["COVERAGE"]
      require "simplecov"
      SimpleCov.start "rails"
    end

  RUBY

  insert_into_file "spec/rails_helper.rb",
                   "  config.include FactoryBot::Syntax::Methods\n",
                   after: /RSpec\.configure do \|config\|\n/

  # Load spec/support/** (shared examples, helpers) — uncomment whichever
  # glob line this rspec-rails version generated
  gsub_file "spec/rails_helper.rb",
            /^# (Rails\.root\.glob.+|Dir\[Rails\.root.+)$/,
            '\1'

  run "bundle exec rubocop -A"
end
