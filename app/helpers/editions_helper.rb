module EditionsHelper
  def gallery_board(edition, include_header)
    image = image_tag(edition.gallery.first.image, class: "img img-responsive")
    if include_header
      header = content_tag(:h4, edition.edition)
      content_tag(:div, safe_join([header, image]), class: "col-lg-6", align: "center")
    else
      content_tag(:div, image, class: "col-lg-6")
    end
  end

  def gallery_board_full edition
    content_tag(:div, class: "col-lg-12") do
      content_tag(:div, class: "row") do
        safe_join(
          [
            content_tag(:div, class: "col-lg-12", align: "center") do
              content_tag(:h4, edition.edition)
            end,
            gallery_board(edition, false),
            content_tag(:div, "HELLO WORLD", class: "col-lg-6")
          ]
        )
      end
    end
  end
end
