require 'rails_helper'

RSpec.describe ExternalDataHelper, type: :helper do
  let(:author_title) { 'Beethoven, Ludwig van, 1770-1827. | Symphonies, no. 9, op. 125, D minor' }
  let(:exclude_entities) do
    {
      'Simon, David, 1957-' => nil,
      'Inoue, Naoki, 1972-' => ['description'],
      author_title => ['opus', 'tonalityLabel'],
      '111' => nil,
      222 => ['opus'],
    }
  end

  before { allow(helper).to receive(:load_yaml).and_return(exclude_entities) }

  describe '#check_permissions' do
    it 'returns an empty hash for a blank key' do
      expect(helper.check_permissions('')).to eq({})
    end

    it 'does not exclude a heading missing from the yaml' do
      expect(helper.check_permissions('Twain, Mark, 1835-1910')).to eq({ exclusion: false })
    end

    it 'excludes all linked data for a heading with no properties' do
      expect(helper.check_permissions('Simon, David, 1957-')).to eq({ exclusion: true })
    end

    it 'excludes only the listed properties for an author heading' do
      expect(helper.check_permissions('Inoue, Naoki, 1972-')).to eq({ exclusion: true, properties: ['description'] })
    end

    it 'excludes only the listed properties for an author-title heading' do
      expect(helper.check_permissions(author_title)).to eq({ exclusion: true, properties: ['opus', 'tonalityLabel'] })
    end

    it 'excludes a catalog id' do
      expect(helper.check_permissions('111')).to eq({ exclusion: true })
    end

    it 'excludes a catalog id that is unquoted in the yaml' do
      expect(helper.check_permissions('222')).to eq({ exclusion: true, properties: ['opus'] })
    end
  end

  describe 'public/excludeEntities.yml' do
    it 'parses into a hash' do
      allow(helper).to receive(:load_yaml).and_call_original
      expect(helper.load_yaml).to be_a(Hash)
    end
  end
end
