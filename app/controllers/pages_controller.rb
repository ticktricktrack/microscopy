class PagesController < ApplicationController
  def about
    render Views::Pages::AboutView.new
  end

  def microscope
    render Views::Pages::MicroscopeView.new
  end
end
