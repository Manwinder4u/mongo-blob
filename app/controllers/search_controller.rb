class SearchController < ApplicationController
  def users
    query = params[:q]
    result = ElasticsearchClient.client.search(
      index: UserSearchIndex::INDEX_NAME,
      body: {
        query: {
          multi_match: {
            query: query,
            fields: [
              "user_name",
              "email",
              "post_titles",
              "post_bodies"
            ]
          }
        }
      }
    )

    user_ids = result["hits"]["hits"].map { |h| h["_id"] }
    users = User.find(user_ids)
    render json: users
  end
end
