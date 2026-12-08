require 'rails_helper'

RSpec.describe DisplayHelper, type: :helper do
  describe '#render_display_link' do
    before do
      without_partial_double_verification do
        allow(helper).to receive(:blacklight_config).and_return(CatalogController.blacklight_config)
        allow(helper).to receive(:process_online_title).and_return('Processed Title')
      end
    end

    context 'when links are provided in args[:value]' do
      let(:args) { { field: 'url_findingaid_display', value: ['http://example.com|Example'] } }

      it 'renders the display link' do
        result = helper.render_display_link(args)
        expect(result.first).to include('Processed Title')
        expect(result.first).to include('http://example.com')
      end
    end

    context 'when links are fetched from args[:document]' do
      let(:document) { { 'url_findingaid_display' => ['http://example.com|Example'] } }
      let(:args) { { field: 'url_findingaid_display', document: document } }

      it 'renders the display link' do
        result = helper.render_display_link(args)
        expect(result.first).to include('Processed Title')
        expect(result.first).to include('http://example.com')
      end
    end

    context 'when render_format is raw' do
      let(:args) { { field: 'url_findingaid_display', value: ['http://example.com|Example'], format: 'raw' } }

      it 'returns the raw value' do
        result = helper.render_display_link(args)
        expect(result).to be_an(Array)
        expect(result.first).to include('Processed Title')
        expect(result.first).to include('http://example.com')
      end
    end

    context 'when field is url_findingaid_display' do
      let(:args) { { field: 'url_findingaid_display', value: ['http://example.com|Example', 'http://example2.com|Example2'] } }

      it 'returns all the values' do
        result = helper.render_display_link(args)
        expect(result).to be_an(Array)
        expect(result.length).to eq(2)
        expect(result.first).to include('Processed Title')
        expect(result.first).to include('http://example.com')
        expect(result.last).to include('http://example2.com')
      end
    end

    context 'when field is url_other_display' do
      let(:args) { { field: 'url_other_display', value: ['http://example.com|Example', 'http://example2.com|Example2'] } }

      it 'returns values joined by <br/>' do
        result = helper.render_display_link(args)
        expect(result).to include('Processed Title')
        expect(result).to include('http://example.com')
        expect(result).to include('http://example2.com')
        expect(result).to include('<br/>')
      end
    end
  end

  describe '#render_language_code' do
    context 'when inputting a single language code string' do
      let(:lanuage_code) { 'fr' }

      it 'returns the language code' do
        expect(helper.render_language_code(lanuage_code)).to eq('lang=fr')
      end
    end

    context 'when a document is provided with language codes' do
      let(:document) { { 'language_iana_data' => ['fr', 'es'] } }

      it 'returns the first language code' do
        expect(helper.render_language_code(document['language_iana_data'])).to eq('lang=fr')
      end
    end

    context 'when a document is provided with an English language code' do
      let(:document) { { 'language_iana_data' => ['en'] } }

      it 'returns nil' do
        expect(helper.render_language_code(document['language_iana_data'])).to be_nil
      end
    end

    context 'when the document does not have a language code' do
      let(:document) { {} }

      it 'returns nil' do
        expect(helper.render_language_code(document['language_iana_data'])).to be_nil
      end
    end
  end
end
