class GeneralController < ApplicationController
  layout "admin", only: :dashboard

  before_action :authenticate_admin!, only: %i(dashboard)
  after_action :track_action, except: :dashboard

  def blog
    @edition = Edition.last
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
    @information = @edition.information.where(is_main: false)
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
    @all_editions = Edition.all[0..-1].reverse
    @edition = @all_editions.first

    @editions = {}
    @last_edition = {
      edition: @edition.edition,
      gallery: @edition.gallery.map {|item| { src: item.image.url, h: item.height, w: item.width }}
    }

    puts @last_edition

    @all_editions.each do |edition|
      @editions[edition.edition] = edition.gallery.map {|item| { src: item.image.url, h: item.height, w: item.width }}
    end
  end

  def dashboard
    @current_edition = Edition.last
    @visitors = {
      intro: Ahoy::Event.where(name: "Viewed /current_edition").size,
      about: Ahoy::Event.where(name: "Viewed /information").size,
      blog: Ahoy::Event.where(name: "Viewed /blog").size,
      information: Ahoy::Event.where(name: "Viewed /information").size,
      partners: Ahoy::Event.where(name: "Viewed /partners").size,
      previous: Ahoy::Event.where(name: "Viewed /previous_editions").size,
      schedule: Ahoy::Event.where(name: "Viewed /events").size,
    }
    case params[:line_chart]
    when "all"
      @line_chart = Visit.group_by_month(:started_at, last: 12).count
      @period = "all"
    when "week"
      @line_chart = Visit.group_by_day(:started_at, last: 7).count
      @period = "week"
    else
      @line_chart = Visit.group_by_hour(:started_at, last: 24).count
      @period = "24"
    end

    @plataform = {}
    @plataform[:mobile] = Ahoy::Event.where(name: "PLATFORM=$MOBILE").size
    @plataform[:desktop] = Ahoy::Event.where(name: "PLATFORM=$DESKTOP").size
    @plataform[:total] = @plataform[:mobile] + @plataform[:desktop]
    @plataform[:mobile] = @plataform[:mobile] / @plataform[:total] * 100
    @plataform[:desktop] = @plataform[:desktop] / @plataform[:total] * 100
  end

  protected

  def track_action
    ahoy.track_visit unless current_visit
    ahoy.track "Viewed /#{action_name}"
    ahoy.track "PLATFORM=#{mobile_device? ? "$MOBILE" : "$DESKTOP"}"
  end

  def mobile_device?
    if session[:mobile_param]
      session[:mobile_param] == "1"
    else
      request.user_agent =~ /Mobile|webOS/
    end
  end
end
