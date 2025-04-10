class Document < ApplicationRecord
  DOC_TYPE = ["Marksheet" , "Photo Id" ,"Address Proof","Personal Id","Others"].freeze
  belongs_to :employee
  has_one_attached :image
  validates :name, :doc_type , presence: true
end 
