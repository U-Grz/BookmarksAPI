class BookmarksController < ApplicationController
	before_action: :set_bookmark, only: [:show, :update, :destroy ]

	def index
		@bookmarks = Bookmark.recent
		render json: @bookmarks
	end

	def show
		render jsonL: @bookmark
	end

	def create
		@bookmark = Bookmark.new(bookmark_params)

		if @bookmark.save
			render json: bookmark, status: :created, location: @bookmark
		else
			render json: { errors: @bookmark.errors.full_messages }, status: :unprocessable_entity
		end
	end

	def update
		if @bookmark.update(bookmark_params)
			render Json: @bookmark
		else
			render json: { errors: @bookmark.errors.full_messages }, status: :unprocessable_entity
		end
	end

	def destroy
		@bookmark.destroy
		head :no_content
	end

	private

	def set_bookmark
		@bookmark - Bookmark.find(params[:id])
	rescue ActiveRecord::RecordNotFound
		render json: { error: "Bookmark not found" }, status: :not_found
	end

	def bookmark_params
		params.require(:bookmark).permit(:url, :title, :description)
	end
end
