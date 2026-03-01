class Post
  include Mongoid::Document
  include Mongoid::Timestamps

  field :title, type: String
  field :body, type: String
  field :tags, type: Array
  field :likes, type: Integer
  field :published, type: Boolean, default: false

  embedded_in :user

  validates :title, presence: true
end
