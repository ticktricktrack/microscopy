# frozen_string_literal: true

class Views::Base < Components::Base
  include Phlex::Rails::Helpers::ContentFor
  include Phlex::Rails::Helpers::FormWith

  def cache_store = Rails.cache
end
