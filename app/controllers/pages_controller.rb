require "ruby_rhymes"

class PagesController < ApplicationController
  def menu
    @feat = cookies[:feature].present? # To be added to all feature views
    @white = cookies[:white_paper].present?
  end

  def whitepaper
    cookies[:white_paper] = true
  end

  def paperwhite
  end

  def search
    if params[:query]
      cookies[:feature] = true
      search = WikipediaSearch.new(params[:query])
      @search_info = search.search_info
      @results = search.results
    end
  end

  def suggestions
  end

  def suggested
    if params[:suggestion]
      cookies[:feature] = true
      Suggestion.create(suggestion: params[:suggestion], author: params[:author])
      @thanks = "Thank you for your suggestion."
    end
  end

  def genie1
  end

  def genie2
    if params[:verse1]
      if params[:verse1].to_phrase.syllables == 5
        cookies[:feature] = true
        @haiku = Haiku.create(verse1: params[:verse1])
      else
        flash[:notice] = "This does not seem to have the correct number of syllables. Try again!"
        redirect_to("/genie1")
      end
    end
  end

  def genie3
    if params[:verse2]
      if params[:verse2].to_phrase.syllables == 7
        cookies[:feature] = true
        @haiku = Haiku.update(verse2: params[:verse2])
      else
        flash[:notice] = "This does not seem to have the correct number of syllables. Try again!"
        redirect_to("/genie2")
      end
    end
  end

  def genie4
    if params[:verse3]
      if params[:verse3].to_phrase.syllables == 5
        cookies[:feature] = true
        @haiku = Haiku.update(verse3: params[:verse3])
      else
        flash[:notice] = "This does not seem to have the correct number of syllables. Try again!"
        redirect_to("/genie3")
      end
    end
  end
end
