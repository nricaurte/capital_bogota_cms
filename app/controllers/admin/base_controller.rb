class Admin::BaseController < ApplicationController
  layout "admin"

  before_action :load_site

  private

  def load_site
    @site = Site.current
  end
end
