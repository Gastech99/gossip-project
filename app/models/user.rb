class User < ApplicationRecord
  belongs_to :city
  
  has_many :gossips
  has_many :sent_messages, class_name: 'PrivateMessage', foreign_key: 'sender_id'
  has_many :comments
  has_many :likes
  
  has_many :private_message_recipients
  has_many :received_messages, through: :private_message_recipients, source: :private_message
end