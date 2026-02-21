Elasticsearch::Model.client = Elasticsearch::Client.new(
  url: "https://elastic:*+H2MfhHIPKAGhP75+WI@localhost:9200",
  transport_options: {
    ssl: { verify: false }
  }
)
