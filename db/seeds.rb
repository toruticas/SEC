# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the rails db:seed command (or created alongside the database with db:setup).
#
# Examples:
#
#   movies = Movie.create([{ name: 'Star Wars' }, { name: 'Lord of the Rings' }])
#   Character.create(name: 'Luke', movie: movies.first)

Edition.create([
    {
      name: "Lorem Ipsum",
      edition: 2015,
      start_at: DateTime.now - 2.years,
      end_at: DateTime.now + 100.days - 2.years,
      address: "Lorem ipsum duos quo",
      fb_link: "www.example.com?fb",
      in_link: "www.example.com?in",
      mail_link: "www.example.com?mail",
      eesc_link: "www.example.com?eesc",
      gratitude: """
        <h1>Texto de agradecimento aqui!!!</h1>
        <h1>Texto de agradecimento aqui!!!</h1>
        <h1>Texto de agradecimento aqui!!!</h1>
        <h1>Texto de agradecimento aqui!!!</h1>
      """,
    }, {
    name: "Lorem Ipsum",
    edition: 2016,
    start_at: DateTime.now - 1.years,
    end_at: DateTime.now + 100.days - 1.years,
    address: "Lorem ipsum duos quo",
    fb_link: "www.example.com?fb",
    in_link: "www.example.com?in",
    mail_link: "www.example.com?mail",
    eesc_link: "www.example.com?eesc",
    gratitude: """
      <h1>Texto de agradecimento aqui!!!</h1>
      <h1>Texto de agradecimento aqui!!!</h1>
      <h1>Texto de agradecimento aqui!!!</h1>
      <h1>Texto de agradecimento aqui!!!</h1>
    """,
  }, {
    name: "Lorem Ipsum",
    edition: 2017,
    start_at: DateTime.now,
    end_at: DateTime.now + 100.days,
    address: "Lorem ipsum duos quo",
    fb_link: "www.example.com?fb",
    in_link: "www.example.com?in",
    mail_link: "www.example.com?mail",
    eesc_link: "www.example.com?eesc",
    gratitude: """
      <h1>Texto de agradecimento aqui!!!</h1>
      <h1>Texto de agradecimento aqui!!!</h1>
      <h1>Texto de agradecimento aqui!!!</h1>
      <h1>Texto de agradecimento aqui!!!</h1>
    """,
  }
])

Edition.find_by_edition(2015).gallery.create([
  { remote_image_url: "http://lorempixel.com/800/300/" },
  { remote_image_url: "http://lorempixel.com/800/300/" },
  { remote_image_url: "http://lorempixel.com/800/300/" },
])

Edition.find_by_edition(2016).gallery.create([
  { remote_image_url: "http://lorempixel.com/800/300/" },
  { remote_image_url: "http://lorempixel.com/800/300/" },
  { remote_image_url: "http://lorempixel.com/800/300/" },
])

Edition.find_by_edition(2017).gallery.create([
  { remote_image_url: "http://lorempixel.com/800/300/" },
  { remote_image_url: "http://lorempixel.com/800/300/" },
  { remote_image_url: "http://lorempixel.com/800/300/" },
])

Edition.last.edition_images.create([
  { remote_image_url: "http://lorempixel.com/800/300/" },
  { remote_image_url: "http://lorempixel.com/800/300/" },
  { remote_image_url: "http://lorempixel.com/800/300/" },
])

Edition.last.partners.create([
  {
    name: "A",
    remote_logo_url: "http://lorempixel.com/300/150/",
    link: "www.example.com#partner1",
    description: "Lorem ipsum",
    rowsize: 1,
    colsize: 2,
  }, {
    name: "B",
    remote_logo_url: "http://lorempixel.com/300/300/",
    link: "www.example.com#partner2",
    description: "Lorem ipsum",
    rowsize: 2,
    colsize: 2,
  }, {
    name: "C",
    remote_logo_url: "http://lorempixel.com/150/150/",
    link: "www.example.com#partner1",
    description: "Lorem ipsum",
    rowsize: 1,
    colsize: 1,
  }, {
    name: "D",
    remote_logo_url: "http://lorempixel.com/150/150/",
    link: "www.example.com#partner1",
    description: "Lorem ipsum",
    rowsize: 1,
    colsize: 1,
  }, {
    name: "E",
    remote_logo_url: "http://lorempixel.com/150/150/",
    link: "www.example.com#partner1",
    description: "Lorem ipsum",
    rowsize: 1,
    colsize: 1,
  }, {
    name: "F",
    remote_logo_url: "http://lorempixel.com/150/300/",
    link: "www.example.com#partner1",
    description: "Lorem ipsum",
    rowsize: 2,
    colsize: 1,
  }, {
    name: "G",
    remote_logo_url: "http://lorempixel.com/300/150/",
    link: "www.example.com#partner1",
    description: "Lorem ipsum",
    rowsize: 1,
    colsize: 2,
  }, {
    name: "H",
    remote_logo_url: "http://lorempixel.com/150/150/",
    link: "www.example.com#partner1",
    description: "Lorem ipsum",
    rowsize: 1,
    colsize: 1,
  }, {
    name: "I",
    remote_logo_url: "http://lorempixel.com/300/150/",
    link: "www.example.com#partner1",
    description: "Lorem ipsum",
    rowsize: 1,
    colsize: 2,
  }, {
    name: "J",
    remote_logo_url: "http://lorempixel.com/150/150/",
    link: "www.example.com#partner1",
    description: "Lorem ipsum",
    rowsize: 1,
    colsize: 1,
  }, {
    name: "K",
    remote_logo_url: "http://lorempixel.com/150/150/",
    link: "www.example.com#partner1",
    description: "Lorem ipsum",
    rowsize: 1,
    colsize: 1,
  }
])

Edition.last.information.create([
  {
    title: "Sobre",
    remote_image_url: "http://lorempixel.com/1024/768/",
    description: "Text " * 200,
    is_main: true
  }, {
    title: "Quem somos",
    remote_image_url: "http://lorempixel.com/1024/768/",
    description: "Text " * 200,
    is_main: false
  }, {
    title: "A Semana",
    remote_image_url: "http://lorempixel.com/1024/768/",
    description: "Text " * 200,
    is_main: false
  }, {
    title: "Sustentabilidade",
    remote_image_url: "http://lorempixel.com/1024/768/",
    description: "Text " * 200,
    is_main: false
  }, {
    title: "Ações sociais",
    remote_image_url: "http://lorempixel.com/1024/768/",
    description: "Text " * 200,
    is_main: false
  }, {
    title: "Visão e valores",
    remote_image_url: "http://lorempixel.com/1024/768/",
    description: "Text " * 200,
    is_main: false
  }
])

Edition.last.event_categories.create([
  { name: "Minicursos e Workshop" },
  { name: "Palestras" },
  { name: "Viagens técnicas" },
])

Edition.last.events.create([
  {
    name: "Evento 1",
    remote_image_url: "http://lorempixel.com/400/300/",
    brief: "evento um " * 8,
    description: "evento um descricao " * 50,
    start_at: DateTime.new(2017, 5, 11, 8),
    end_at: DateTime.new(2017, 5, 11, 9),
    event_category_id: 1,
  }, {
    name: "Evento 2",
    remote_image_url: "http://lorempixel.com/400/300/",
    brief: "evento dois " * 8,
    description: "evento dois descricao " * 50,
    start_at: DateTime.new(2017, 5, 11, 9),
    end_at: DateTime.new(2017, 5, 11, 10),
    event_category_id: 2,
  }, {
    name: "Evento 3",
    remote_image_url: "http://lorempixel.com/400/300/",
    brief: "evento tres " * 8,
    description: "evento tres descricao " * 50,
    start_at: DateTime.new(2017, 5, 11, 9),
    end_at: DateTime.new(2017, 5, 11, 10),
    event_category_id: 2,
  }, {
    name: "Evento 4",
    remote_image_url: "http://lorempixel.com/400/300/",
    brief: "evento quatro " * 8,
    description: "evento quatro descricao " * 50,
    start_at: DateTime.new(2017, 5, 12, 10),
    end_at: DateTime.new(2017, 5, 12, 11),
    event_category_id: 3,
  }, {
    name: "Evento 5",
    remote_image_url: "http://lorempixel.com/400/300/",
    brief: "evento cinco " * 8,
    description: "evento cincp descricao " * 50,
    start_at: DateTime.new(2017, 5, 12, 8),
    end_at: DateTime.new(2017, 5, 12, 9),
    event_category_id: 1,
  }, {
    name: "Evento 6",
    remote_image_url: "http://lorempixel.com/400/300/",
    brief: "evento seis " * 8,
    description: "evento seis descricao " * 50,
    start_at: DateTime.new(2017, 5, 12, 9),
    end_at: DateTime.new(2017, 5, 12, 10),
    event_category_id: 2,
  }, {
    name: "Evento 7",
    remote_image_url: "http://lorempixel.com/400/300/",
    brief: "evento sete " * 8,
    description: "evento sete descricao " * 50,
    start_at: DateTime.new(2017, 5, 12, 9),
    end_at: DateTime.new(2017, 5, 12, 10),
    event_category_id: 2,
  }, {
    name: "Evento 8",
    remote_image_url: "http://lorempixel.com/400/300/",
    brief: "evento oitro " * 8,
    description: "evento oitro descricao " * 50,
    start_at: DateTime.new(2017, 5, 12, 10),
    end_at: DateTime.new(2017, 5, 12, 11),
    event_category_id: 3,
  },
])

Article.create([
  {
    title: "Primeira notícia cadastrada",
    body: "Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto.",
    remote_avatar_url: "http://lorempixel.com/400/300/",
  }, {
    title: "Segunda notícia cadastrada",
    body: "Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto.",
    remote_avatar_url: "http://lorempixel.com/400/300/",
  }, {
    title: "Terceira notícia cadastrada",
    body: "Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto.",
    remote_avatar_url: "http://lorempixel.com/400/300/",
  }, {
    title: "Quarta notícia cadastrada",
    body: "Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto... Lorem ipsum duos quoto.",
    remote_avatar_url: "http://lorempixel.com/400/300/",
  },
])

Admin.create([
  {email: "toruticas@gmail.com", password: "q1w2e3r4"},
  {email: "lorem@ipsum.com", password: "12345678"},
])
