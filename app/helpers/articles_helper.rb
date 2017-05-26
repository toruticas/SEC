module ArticlesHelper
  def article_tag(article, headersize = :h3)
    elements =
      [article_header(article, headersize), image_tag(article.avatar, class: "img img-responsive")]

    content_tag(:div, safe_join(elements), class: "article-card")
  end

  def article_header(article, size = :h3)
    elements =
      [article.title, tag(:br), content_tag(:small, article.updated_at.strftime("%d/%m/%Y"))]

    content_tag(size, safe_join(elements))
  end

  def articles_list_tag(articles)
    articles_list = []

    articles.each do |article|
      articles_list << content_tag(:div,
                                   link_to(article) { article_tag(article) },
                                   class: "col-sm-4")
    end

    content_tag(:div, safe_join(articles_list), class: "row")
  end

  def articles_grid_tag(articles)
    articles_list = []

    articles.each do |article|
      articles_list << content_tag(:div,
                                   link_to(edit_article_path(article)) { article_tag(article, :h6) },
                                   class: "col-sm-2")
    end

    content_tag(:div, safe_join(articles_list), class: "row")
  end

  # def article_tag article
  #   Article.new(self, article).html
  # end
  #
  # class Article
  #   def initialize(view, article)
  #     @view = view
  #     @article = article
  #   end
  #
  #   def html
  #     content_tag(:div, safe_join([header, avatar]), class: "article-card")
  #   end
  #
  #   private
  #
  #   attr_accessor :view, :article
  #   delegate :link_to, :content_tag, :image_tag, :safe_join, to: :view
  #
  #   def updated
  #     article.updated_at.strftime("%d/%m/%Y")
  #   end
  #
  #   def header
  #     content_tag(:h3, safe_join(article.title, updated))
  #   end
  #
  #   def avatar
  #     image_tag(article.avatar, class: "img img-responsive")
  #   end
  # end
end
