class User
  include Mongoid::Document
  include Mongoid::Timestamps
  field :email, type: String
  field :name, type: String

  embeds_many :posts

  index({ email: 1 }, unique: true)

  validates :email, presence: true
end
