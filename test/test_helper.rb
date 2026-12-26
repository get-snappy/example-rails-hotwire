# frozen_string_literal: true

ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"
require "rails/test_help"
require "view_component/test_case"
require "snappy_rails"

SnappyRails.configure do |config|
  config.layout_wrapper = lambda do |fragment|
    stylesheet = ActionController::Base.helpers.stylesheet_link_tag("application")
    <<~HTML
      <!DOCTYPE html>
      <html lang="en">
        <head>
          <meta charset="utf-8" />
          <meta name="viewport" content="width=device-width, initial-scale=1.0" />
          #{stylesheet}
        </head>
        <body class="component-preview">
          #{fragment}
        </body>
      </html>
    HTML
  end
end

class ActiveSupport::TestCase
  include SnappyRails::Minitest
end
