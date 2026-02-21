require_relative '../substrings'

describe '#substrings' do
  let(:dictionary) { ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"] }

  it 'returns a hash with a single word match' do
    expect(substrings("below", dictionary)).to eq({ "below" => 1, "low" => 1 })
  end

  it 'handles multiple words and punctuation' do
    expected_output = { 
      "down" => 1, "go" => 1, "going" => 1, "how" => 2, "howdy" => 1, 
      "it" => 2, "i" => 3, "own" => 1, "part" => 1, "partner" => 1, "sit" => 1 
    }
    expect(substrings("Howdy partner, sit down! How's it going?", dictionary)).to eq(expected_output)
  end

  it 'is case insensitive' do
    expect(substrings("BELOW", dictionary)).to eq({ "below" => 1, "low" => 1 })
  end

  it 'returns an empty hash if no matches are found' do
    expect(substrings("xyz", dictionary)).to eq({})
  end

  it 'works with an empty string' do
    expect(substrings("", dictionary)).to eq({})
  end

  it 'finds substrings that are parts of larger words' do
    # "partner" contains "part" and "partner"
    expect(substrings("partner", dictionary)).to eq({ "part" => 1, "partner" => 1 })
  end
end