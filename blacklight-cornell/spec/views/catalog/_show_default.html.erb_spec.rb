require 'rails_helper'

RSpec.describe 'catalog/_show_default.html.erb', type: :view do
  let(:heading) { 'Beethoven, Ludwig van, 1770-1827. | Septet, op. 20' }
  let(:document) { SolrDocument.new('id' => '2174743', 'authortitle_facet' => [heading]) }
  let(:exclusions) { JSON.parse(Capybara.string(rendered).find('#exclusions', visible: :all).value) }

  before do
    assign(:document, document)
    without_partial_double_verification do
      allow(view).to receive(:document_presenter).and_return(double(field_presenters: []))
    end
    allow(view).to receive(:render).and_call_original
    allow(view).to receive(:render).with(instance_of(Blacklight::DocumentMetadataComponent)).and_return('')
    allow(view).to receive(:load_yaml).and_return(exclude_entities)
    render partial: 'catalog/show_default', locals: { document: document }
  end

  context 'when nothing is excluded' do
    let(:exclude_entities) { { 'Simon, David, 1957-' => nil } }

    it { expect(exclusions).to eq({ 'exclusion' => false }) }
  end

  context 'when the catalog id is excluded' do
    let(:exclude_entities) { { '2174743' => nil } }

    it { expect(exclusions).to eq({ 'exclusion' => true }) }
  end

  context 'when properties are excluded for the catalog id' do
    let(:exclude_entities) { { '2174743' => ['opus'] } }

    it { expect(exclusions).to eq({ 'exclusion' => true, 'properties' => ['opus'] }) }
  end

  context 'when only the author-title heading is excluded' do
    let(:exclude_entities) { { heading => nil } }

    it { expect(exclusions).to eq({ 'exclusion' => false }) }
  end
end
