module EditionsHelper
  def gallery_board(edition, gallery)
    unless edition
      return ""
    end

    content_tag(:div, class: "gallery-board") do
      header = content_tag(:h2, edition)
      image = gallery_image_tag(edition, gallery)

      if block_given?
        yield header, image
      else
        safe_join([header, image])
      end
    end
  end

  def gallery_image_tag(edition, gallery)
    image_tag(gallery.first[:src], class: "img img-responsive", data: { photoswipe: edition })
  end
end
