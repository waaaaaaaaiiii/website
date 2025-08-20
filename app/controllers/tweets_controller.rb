class TweetsController < ApplicationController
  before_action :authenticate_user!, except: [:index, :show]
  before_action :set_tweet, only: [:show, :edit, :update, :destroy]
  def index
    @tweets = Tweet.all
    if params[:tag_ids].present?
      @tweets = Tweet.joins(:tags).where(tags: { id: params[:tag_ids] }).distinct
    end
  end

  def new
    @tweet = Tweet.new
  end

  def create
    @tweet = current_user.tweets.build(tweet_params)
    handle_new_tag_logic

    if @tweet.save
      redirect_to tweets_path, notice: '投稿が完了しました'
    else
      flash.now[:alert] = @tweet.errors.full_messages
      render :new, status: :unprocessable_entity
    end
  end

  def show
  end

  def edit
  end

  def update
    handle_new_tag_logic

    if @tweet.update(tweet_params)
      redirect_to tweet_path(@tweet), notice: '投稿が更新されました'
    else
      flash.now[:alert] = @tweet.errors.full_messages
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @tweet.destroy
    redirect_to tweets_path, notice: '投稿を削除しました'
  end

  private

  def set_tweet
    @tweet = Tweet.find(params[:id])
  end

  def tweet_params
    params.require(:tweet).permit(:title, :author, :date, :price, :story, :image, tag_ids: [], new_tag_name: [])
  end

  def handle_new_tag_logic
    new_tag_names = params[:tweet][:new_tag_name]

    if new_tag_names.is_a?(String)
      new_tag_names = new_tag_names.split(',').map(&:strip).reject(&:blank?)
    end

    if new_tag_names.is_a?(Array)
      new_tag_names.each do |tag_name|
        tag = Tag.find_or_create_by(name: tag_name)
        @tweet.tags << tag unless @tweet.tags.include?(tag)
      end
    end
  end
end