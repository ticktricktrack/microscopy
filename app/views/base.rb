# frozen_string_literal: true

class Views::Base < Components::Base
  include Phlex::Rails::Helpers::ContentFor
  include Phlex::Rails::Helpers::FormWith
  include Phlex::Rails::Helpers::TurboFrameTag
  include Phlex::Rails::Helpers::ButtonTo
  include Phlex::Rails::Helpers::URLFor

  def cache_store = Rails.cache
end
