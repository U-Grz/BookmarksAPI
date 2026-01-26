class Bookmark < ApplicationRecord
	validates :url, presence: true, format: { with: URI:DEFAULT_PARSER.make_regexp }
	validates :title, presensce: true, length: { minimum: 1, maximum: 255 }
	validates :description, length: { maximum: 1000 }, allow_blank: true

	scope :recent, -> { order(created_at: :desc) }
	scope :alphabetical, { order(title: :asc) }
end
