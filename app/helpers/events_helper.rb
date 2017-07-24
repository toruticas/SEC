module EventsHelper
  def events_carousel(events, category)
    images = []
    captions = []
    ids = []

    events.each do |event|
      next unless event.category == category
      images << event.image
      captions << event.name
      ids << event.id
    end

    return nil if images.size == 0

    safe_join([content_tag(:h3, Event::translate(category)), carousel_for(images, captions, ids)])
  end

  def events_carousel_for(events, category)
    sliders = events_carousel(events, category)

    return nil if sliders == nil

    content_tag(:div, sliders, class: "col-lg-4")
  end

  def get_max_columns hours
    max_columns = 0
    hours.each {|_k, events| max_columns = events.size if max_columns < events.size }
    max_columns
  end

  def day_schedule(day, hours)
    max_columns = get_max_columns(hours)

    output = "<table class=\"schedule-table\">"
    output += "<tr><th colspan=\"#{max_columns + 1}\">#{day}</th></tr>"
    hours.each do |hour, events|
      output += "<tr><td class=\"hour\">#{hour}</td>"
      events.each do |event|
        output += "<td class=\"event-clickable\" colspan=\"#{max_columns / events.size}\"" \
          "data-event=\"#{event.id}\">#{event.name}</td>"
      end
      output += "</tr>"
    end
    output += "</table>"
  end

  def events_to_hash events
    days = {}

    events.each do |event|
      date = I18n.t("date.day_names")[event.start_at.strftime("%w").to_i]
      date += " - #{event.start_at.strftime("%d/%m")}"
      hour = event.start_at.strftime("%H")
      if days[date]
        if days[date][hour]
          days[date][hour] << event
        else
          days[date][hour] = [event]
        end
        event
      else
        days[date] = {}
        days[date][hour] = [event]
      end
    end

    days
  end

  def schedule events
    output = ""
    days = events_to_hash(events)

    days.each do |key, value|
      output += day_schedule(key, value)
    end

    output
  end
end
