class UserSearchIndex
  INDEX_NAME = "user_search"

  # def self.client
  #   ElasticsearchClient.client
  # end

  def self.index(user)
    ElasticsearchClient.client.index(
      index: UserSearchIndex::INDEX_NAME,
      id: user.id.to_s,
      body: {
        user_id: user.id.to_s,
        user_name: user.name,
        email: user.email,
        post_titles: user.posts.map(&:title),
        post_bodies: user.posts.map(&:body)
      }
    )
  end
end
