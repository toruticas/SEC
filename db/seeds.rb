# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the rails db:seed command (or created alongside the database with db:setup).
#
# Examples:
#
#   movies = Movie.create([{ name: 'Star Wars' }, { name: 'Lord of the Rings' }])
#   Character.create(name: 'Luke', movie: movies.first)

Event.create({
  name: "Lorem Ipsum",
  edition: 2017,
  start_at: DateTime.now,
  end_at: DateTime.now + 100.days,
  address: "Lorem ipsum duos quo",
  fb_link: "www.example.com?fb",
  in_link: "www.example.com?in",
  mail_link: "www.example.com?mail",
  eesc_link: "www.example.com?eesc",
})

Event.last.event_images.create([
  { remote_image_url: "http://lorempixel.com/800/300/" },
  { remote_image_url: "http://lorempixel.com/800/300/" },
  { remote_image_url: "http://lorempixel.com/800/300/" },
])

Event.last.partners.create([
  {
    name: "A",
    remote_logo_url: "http://lorempixel.com/400/200/",
    link: "www.example.com#partner1",
    description: "Lorem ipsum",
    rowsize: 2,
    colsize: 1,
  }, {
    name: "B",
    remote_logo_url: "http://lorempixel.com/400/400/",
    link: "www.example.com#partner2",
    description: "Lorem ipsum",
    rowsize: 2,
    colsize: 2,
  }, {
    name: "C",
    remote_logo_url: "http://lorempixel.com/200/200/",
    link: "www.example.com#partner1",
    description: "Lorem ipsum",
    rowsize: 1,
    colsize: 1,
  }, {
    name: "D",
    remote_logo_url: "http://lorempixel.com/200/200/",
    link: "www.example.com#partner1",
    description: "Lorem ipsum",
    rowsize: 1,
    colsize: 1,
  }, {
    name: "E",
    remote_logo_url: "http://lorempixel.com/200/200/",
    link: "www.example.com#partner1",
    description: "Lorem ipsum",
    rowsize: 1,
    colsize: 1,
  }, {
    name: "F",
    remote_logo_url: "http://lorempixel.com/200/400/",
    link: "www.example.com#partner1",
    description: "Lorem ipsum",
    rowsize: 1,
    colsize: 2,
  }, {
    name: "G",
    remote_logo_url: "http://lorempixel.com/400/200/",
    link: "www.example.com#partner1",
    description: "Lorem ipsum",
    rowsize: 2,
    colsize: 1,
  }, {
    name: "H",
    remote_logo_url: "http://lorempixel.com/200/200/",
    link: "www.example.com#partner1",
    description: "Lorem ipsum",
    rowsize: 1,
    colsize: 1,
  }, {
    name: "I",
    remote_logo_url: "http://lorempixel.com/400/200/",
    link: "www.example.com#partner1",
    description: "Lorem ipsum",
    rowsize: 2,
    colsize: 1,
  }, {
    name: "J",
    remote_logo_url: "http://lorempixel.com/200/200/",
    link: "www.example.com#partner1",
    description: "Lorem ipsum",
    rowsize: 1,
    colsize: 1,
  }, {
    name: "K",
    remote_logo_url: "http://lorempixel.com/200/200/",
    link: "www.example.com#partner1",
    description: "Lorem ipsum",
    rowsize: 1,
    colsize: 1,
  }
])
