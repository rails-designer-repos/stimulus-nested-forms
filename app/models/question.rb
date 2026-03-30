class Question < ApplicationRecord
  belongs_to :survey
  positioned on: :survey
end
