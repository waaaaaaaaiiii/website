# app/controllers/tags_controller.rb

class TagsController < ApplicationController
  # 認証など必要な場合は追加
  # before_action :authenticate_user!

  def create
    @tag = Tag.find_or_create_by(name: params[:tag_name])
    
    if @tag.persisted?
      # 成功した場合、作成したタグの情報をJSONで返す
      render json: { success: true, tag: @tag, html: render_to_string(partial: 'tag_checkbox', locals: { tag: @tag }) }
    else
      render json: { success: false, errors: @tag.errors.full_messages }, status: :unprocessable_entity
    end
  end
end