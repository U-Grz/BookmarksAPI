class Bookmark < ApplicationRecord
	validates :url, presence: true
	validates :title, presensce: true
	validates :description, length: { maximum: 500 }, allow_blank: true

	before_save :normalize_url

	def normalize_url
		return if url.blank?
		self.url = url.strip
		self.url = "https://#{url}" unless url.match?(/\Ahttps?:\/\//)
	end
end
