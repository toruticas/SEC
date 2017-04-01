module CarouselHelper
  def carousel_for(images, captions = [], ids = [])
    Carousel.new(self, images, captions, ids).html
  end

  class Carousel
    def initialize(view, images, captions, ids)
      @view = view
      @ids = ids
      @images = images
      @captions = captions
      @captions_is_enabled = @images.length == @captions.length
      @uid = SecureRandom.hex(6)
    end

    def html
      content = safe_join([indicators, slides, controls])
      content_tag(:div, content, id: uid, class: "carousel slide")
    end

    private

    attr_accessor :view, :images, :captions, :ids, :captions_is_enabled, :uid
    delegate :link_to, :content_tag, :image_tag, :safe_join, to: :view

    def indicators
      items = images.count.times.map {|index| indicator_tag(index) }
      content_tag(:ol, safe_join(items), class: "carousel-indicators")
    end

    def indicator_tag(index)
      options = {
        class: (index.zero? ? "active" : ""),
        data:  {
          target:   uid,
          slide_to: index
        }
      }

      content_tag(:li, "", options)
    end

    def slides
      items = images.map.with_index {|image, index| slide_tag(image, index) }
      content_tag(:div, safe_join(items), class: "carousel-inner")
    end

    def slide_tag(image, index)
      options = {
        class: (index.zero? ? "item active" : "item")
      }

      if captions_is_enabled

        caption = content_tag(:div, captions[index], class: "carousel-caption")
        content_tag(:div, safe_join([image_tag(image, image_options(index)), caption]), options)
      else
        content_tag(:div, image_tag(image), options)
      end
    end

    def controls
      safe_join([control_tag("left"), control_tag("right")])
    end

    def control_tag(direction)
      options = {
        class: "#{direction} carousel-control",
        data:  { slide: direction == "left" ? "prev" : "next" }
      }

      icon = content_tag(:i, "", class: "glyphicon glyphicon-chevron-#{direction}")
      link_to(icon, "##{uid}", options)
    end

    def image_options(index)
      image_opts = {}
      image_opts["data-event"] = ids[index] if ids.length > index
      image_opts
    end
  end
end
