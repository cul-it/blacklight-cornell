require 'rails_helper'
require 'rexml/document'

RSpec.describe 'catalog/index.atom.builder', type: :view do
  let(:blacklight_config) { CatalogController.blacklight_config.deep_copy }
  let(:document_list) do
    search_service = Blacklight::SearchService.new(config: blacklight_config)
    %w[17388424 17642300].map { |id| search_service.fetch(id) }
  end

  # Raw request params, including ones that shouldn't make it into feed links
  let(:request_params) { { q: 'cats', foo: 'bar', host: 'evil.example' } }

  let(:response_xml) { REXML::Document.new(rendered) }
  let(:entries) { response_xml.elements.to_a('/feed/entry') }

  def link_href(rel)
    response_xml.elements["/feed/link[@rel='#{rel}']"].attributes['href']
  end

  before do
    @response = Blacklight::Solr::Response.new({ response: { numFound: 2 } }, {})
    allow(@response).to receive(:documents).and_return(document_list)

    controller.params.merge!(request_params.merge(controller: 'catalog', action: 'index'))
    search_state = BlacklightCornell::SearchState.new(controller.params, blacklight_config)

    # These are controller helper_methods, which a view spec's bare view doesn't have
    without_partial_double_verification do
      allow(view).to receive_messages(blacklight_config:, search_state:)
    end
  end

  describe 'feed links' do
    before { render template: 'catalog/index', formats: [:atom] }

    it 'keeps search params in the self link' do
      expect(link_href('self')).to include('q=cats')
    end

    it 'drops params not in the search state allowlist' do
      expect(link_href('self')).not_to include('foo=bar')
      expect(link_href('self')).not_to include('host=evil.example')
    end

    it 'does not let a host param change the link host' do
      expect(link_href('self')).to start_with('http://test.host/')
      expect(link_href('first')).to start_with('http://test.host/')
    end

    it 'links first to page 1 with the same search' do
      expect(link_href('first')).to include('page=1').and include('q=cats')
    end

    it 'omits content_format when not requested' do
      expect(link_href('self')).not_to include('content_format')
      expect(link_href('first')).not_to include('content_format')
    end

    it 'has an entry per document with no embedded content' do
      expect(entries.size).to eq 2
      expect(entries.map { |e| e.elements['content'] }).to all(be_nil)
    end
  end

  # Every SolrDocument exports oai_dc_xml (Blacklight::Document::DublinCore)
  context 'when a supported content_format is requested' do
    let(:request_params) { super().merge(content_format: 'oai_dc_xml') }

    before { render template: 'catalog/index', formats: [:atom] }

    it 'keeps content_format in the self and first links' do
      expect(link_href('self')).to include('content_format=oai_dc_xml')
      expect(link_href('first')).to include('content_format=oai_dc_xml')
    end

    it 'embeds the export in each entry' do
      entries.each do |entry|
        content = entry.elements['content']
        expect(content.attributes['type']).to eq 'text/xml'
        expect(content.to_s).to include('oai_dc:dc')
      end
    end
  end

  context 'when an unsupported content_format is requested' do
    let(:request_params) { super().merge(content_format: 'not_a_format') }

    before { render template: 'catalog/index', formats: [:atom] }

    it 'does not embed content' do
      expect(entries.map { |e| e.elements['content'] }).to all(be_nil)
    end
  end

  context 'when content_format is a nested param' do
    let(:request_params) { super().merge(content_format: { 'x' => 'y' }) }

    it 'renders without error and ignores it' do
      expect { render template: 'catalog/index', formats: [:atom] }.not_to raise_error
      expect(entries.map { |e| e.elements['content'] }).to all(be_nil)
    end
  end
end
