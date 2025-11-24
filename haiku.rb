require 'textstat'

class SyllableCount

  def test_syllable_count(text, number)
    Textstat.syllable_count(text) == number
  end

end
