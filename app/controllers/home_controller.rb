class HomeController < ApplicationController
  def index
    @photos = []
    if params[:collection_id].present?
    @photos = search if params[:collection_id]
    end
  end
  private
  def search
    require "pexels"
    client = Pexels::Client.new(
      Rails.application.credentials.pexels[:PEXELS_API_KEY]
    )

    collection = client.collections.find(params[:collection_id])
    collection.media
  end
end
