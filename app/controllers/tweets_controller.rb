class TweetsController < ApplicationController
  def show
    @tweet = Tweet.find(params[:id])
  end

  def new
    @tweet = Tweet.new
  end

  def create
    @tweet = Tweet.new(tweet_params)
    chat = RubyLLM.chat
    @tweet.shortened = chat.ask("Generate a tweet from this text: #{@tweet.long}").content
    if @tweet.save
      redirect_to tweet_path(@tweet), notice: "Successfully created the tweet"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def tweet_params
    params.require(:tweet).permit(:long)
  end
end
