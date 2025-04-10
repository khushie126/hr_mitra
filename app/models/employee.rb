class Employee < ApplicationRecord
  has_many :documents
  validates :first_name, :last_name , presence: true
  validates :email , presence: true, uniqueness: true 
  validates :city , :state , :country , :pincode , :address_line_1, presence: true

  def name
    "#{first_name} #{last_name}".strip
  end

  def address
    "#{address_line_1} #{city} , #{state}, #{country} , #{pincode}".strip
  end

  def name_with_email
    "#{name}(#{email})"
  end
end
