class GeneralController < ApplicationController
  layout "admin", only: :dashboard

  def blog
    @articles = Article.all.order(:created_at)
  end

  def partners
    @edition = Edition.last
    @partners = @edition.partners.map do |r|
      {
        id: r.id, logo: r.logo.url, colsize: r.colsize, rowsize: r.rowsize, name: r.name,
        link: r.link, description: r.description
      }
    end.to_json
  end

  def information
    @edition = Edition.last
    @information = @edition.information
    @main = @information.find_by_is_main(true)
  end

  def events
    @edition = Edition.last
    @events = @edition.events.order(:start_at)
    @categories = @edition.event_categories
  end

  def current_edition
    @edition = Edition.last
    @about = @edition.information.find_by_is_main(true)
    @articles = Article.all.order(:created_at).limit(3)
  end

  def previous_editions
    e = Edition.last
    @last_edition = { edition: e.edition, gallery: e.gallery.map {|item| item.image.url } }
    @editions = {}

    Edition.all.order(edition: :desc).each do |edition|
      @editions[edition.edition] = edition.gallery.map {|item| item.image.url }
    end
  end

  def dashboard
  end
end
