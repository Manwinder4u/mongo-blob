class ElasticsearchClient
  def self.client
    @client ||= Elasticsearch::Client.new(
      url: ENV.fetch("ELASTICSEARCH_URL")
    )
  end
end
