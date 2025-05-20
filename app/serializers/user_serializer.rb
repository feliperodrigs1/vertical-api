class UserSerializer < ActiveModel::Serializer
  attributes :user_id, :name
  has_many :orders

  def user_id
    object.id
  end
end
