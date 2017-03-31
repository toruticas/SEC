module ArticlesHelper
  def article_tag(article)
    content_tag(:div, safe_join([
      content_tag(:h3, safe_join([
        article.title,
        tag(:br),
        content_tag(:small, article.updated_at.strftime("%d/%m/%Y"))
      ])),
      image_tag(article.avatar, class: "img img-responsive")
    ]), class: "article-card")
  end

  def articles_list_tag(articles)
    articles_list = []

    @articles.each do |article|
      articles_list << content_tag(:div, link_to(article) { article_tag(article) }, class: "col-sm-4")
    end

    content_tag(:div, safe_join(articles_list), class: "row")
  end
end
