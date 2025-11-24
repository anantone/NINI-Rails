require "mediawiki_api"
require "wikipedia"
require_relative "language_codes"

class WikipediaSearch
  private

  attr_writer :url, :search_terms, :found_titles

  def initialize(search_terms, language = "English")
    self.url = WIKIPEDIA_LANGUAGES[language.to_sym] + ".wikipedia.org"
    self.search_terms = search_terms
    self.found_titles = search
  end

  def search
    client = MediawikiApi::Client.new("https://" + url + "/w/api.php")
    response = client.action :query, list: "search", srsearch: search_terms, srlimit: 5, srprop: "titlesnippet"
    response.data["search"].map { |page| page["title"] }
  end

  public

  attr_reader :url, :search_terms, :found_titles

  def search_info
    "Your search for \"#{search_terms}\" has returned these #{found_titles.length} possible answers. If these are not the droids you are looking for, please try again with more specific search terms."
  end

  def results
    wikipedia_config = Wikipedia::Configuration.new(domain: url)
    client = Wikipedia::Client.new(wikipedia_config)
    found_titles.map do |title|
        page = client.find(title)
        [ page.title, page.fullurl, page.summary ]
      end
  end
end
