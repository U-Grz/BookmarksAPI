class Bookmark < ApplicationRecord
	validates :url, presence: true, format: { with: URI::DEFAULT_PARSER.make_regexp }
	validates :title, presensce: true, length: { maximum: 255 }
	validates :description, length: { maximum: 500 }, allow_blank: true

	before_save :normalize_url

	scope :recent, -> { order(created_at: :desc) }
	scope :alphabetical, { order(title: :asc) }

	def normalize_url
		self.url = url.strip
		self.url = "https://#{url}" unless url.match?(/\Ahttps?:\/\//)
	end
end
