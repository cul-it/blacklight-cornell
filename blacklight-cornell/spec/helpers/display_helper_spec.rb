require 'rails_helper'

RSpec.describe DisplayHelper, type: :helper do
  describe '#link_to_document' do
    let(:document) { SolrDocument.new(id: '16696445') }

    %w[bookmarks book_bags].each do |controller_name|
      it "links to the catalog item page from #{controller_name}" do
        allow(helper).to receive(:params).and_return({ controller: controller_name })

        link = Capybara.string(helper.link_to_document(document, 'A title', counter: 1))

        expect(link).to have_link('A title', href: '/catalog/16696445')
        # No click tracking: next/previous would otherwise run against the whole catalog
        expect(link).to have_no_css('a[data-context-href]')
      end
    end
  end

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

  describe 'render_document_label_fulltitle' do
    let(:document) { { 'fulltitle_display' => 'Full Title', 'fulltitle_vern_display' => 'Vernacular Full Title', 'language_iana_data' => 'fr' } }

    it 'returns the full title with a vernacular full title and language code' do
      expect(helper.render_document_label_fulltitle(document)).to eq("<span lang=\"fr\">Vernacular Full Title / Full Title</span>")
    end
  end

  describe 'render_document_show_title' do
    let(:document) { { 'title_display' => 'Title', 'title_vern_display' => 'Vernacular Title', 'language_iana_data' => 'fr' } }

    it 'returns the title with a vernacular title and language code' do
      expect(helper.render_document_show_title(document)).to eq("<span lang=\"fr\">Vernacular Title / Title</span>")
    end
  end

  describe 'render_document_show_subtitle' do
    let(:document) { { 'subtitle_display' => 'Subtitle', 'subtitle_vern_display' => 'Vernacular Subtitle', 'language_iana_data' => 'fr' } }

    it 'returns the subtitle with a vernacular subtitle and language code' do
      expect(helper.render_document_show_subtitle(document)).to eq("<span lang=\"fr\">Vernacular Subtitle / Subtitle</span>")
    end

    context 'with a subtitle that includes parallel title punctuation' do
      let(:document) { { 'subtitle_display' => 'Subtitle = Parallel Title', 'language_iana_data' => 'fr' } }

      it 'returns the subtitle with the language code, excluding the parallel title' do
        expect(helper.render_document_show_subtitle(document)).to eq("<span lang=\"fr\">Subtitle </span>= Parallel Title")
      end
    end

    context 'when the full title includes parallel title punctuation, but the subtitle does not' do
      let(:document) { { 'fulltitle_display' => 'Title = Parallel Title', 'subtitle_display' => 'Parallel Title', 'language_iana_data' => 'fr' } }

      it 'returns the full title with the language code, excluding the parallel title' do
        expect(helper.render_document_show_subtitle(document)).to eq("Parallel Title")
      end
    end
  end

  describe '#field_plus_vern' do
    context 'with the field and vernacular present' do
      let(:field) { 'Title' }
      let(:vern) { 'Vernacular Title' }

      it 'returns the vernacular title with the field' do
        expect(helper.field_plus_vern(field, vern)).to eq("Vernacular Title / Title")
      end
    end

    context 'with only the field present' do
      let(:field) { 'Title' }
      let(:vern) { nil }

      it 'returns the field without the vernacular' do
        expect(helper.field_plus_vern(field, vern)).to eq("Title")
      end
    end

    context 'with only the vernacular present' do
      let(:field) { nil }
      let(:vern) { 'Vernacular Title' }

      it 'returns the vernacular without the field' do
        expect(helper.field_plus_vern(field, vern)).to eq("Vernacular Title")
      end
    end
  end

  describe '#render_language_code' do
    let(:title) { 'Title' }

    context 'with a language code string' do
      let(:language_code) { 'fr' }

      it 'returns the title with the language code' do
        expect(helper.render_language_code(title, language_code)).to eq("<span lang=\"fr\">Title</span>")
      end
    end

    context 'with a language code in an array' do
      let(:language_code) { ['fr'] }

      it 'returns the title with the first language code' do
        expect(helper.render_language_code(title, language_code)).to eq("<span lang=\"fr\">Title</span>")
      end
    end

    context 'with an English language code' do
      let(:language_code) { ['en'] }

      it 'returns the title without the language code' do
        expect(helper.render_language_code(title, language_code)).to eq("Title")
      end
    end

    context 'without a language code' do
      let(:language_code) { [] }

      it 'returns the title without the language code' do
        expect(helper.render_language_code(title, language_code)).to eq("Title")
      end
    end

    context 'with a title that includes parallel title punctuation' do
      let(:title) { 'Title = Parallel Title' }
      let(:language_code) { ['fr'] }

      it 'returns the title with the language code, excluding the parallel title' do
        expect(helper.render_language_code(title, language_code)).to eq("<span lang=\"fr\">Title </span>= Parallel Title")
      end
    end
  end
end
