When /^I fill in the authorities search box with '(.*?)'$/ do |query|
  query.gsub!(/\\"/, '"')
  fill_in('authq', :with => query)
end

Given /^I request the personal name author item view for (.*?)$/ do |author|
	visit "/browse/info?authq=#{CGI.escape(author)}&browse_type=Author&headingtype=Personal%20Name"
end

Given /^I request the geographic name subject item view for (.*?)$/ do |subject|
	visit "/browse/info?authq=#{CGI.escape(subject)}&browse_type=Subject&headingtype=Geographic%20Name"
end

Given /^I request the author title item view for (.*?)$/ do |at|
  visit browse_info_path(authq: at, browse_type: 'Author-Title')
end

Given /^I click a link with text '(.*?)' within '(.*?)'$/ do |text, id|
  find(:xpath, "//div[@id='#{id}']//a[text()='#{text}']", visible:false).click
end

Then("call number {string} should be available in {string}") do |title, location|
  # check that both are in the same table row
  row = find('tr', text: title, visible: :all)
  expect(row).to have_css('td', text: location, visible: :all)
end

Given /^I click '(.*?)' in the first page navigator$/ do |text|
  within(:xpath, "(//div[contains(@class, 'results-count')])[1]") do
    click_link(text)
  end
end

Given /^I click '(.*?)' in the last page navigator$/ do |text|
  within(:xpath, "(//div[contains(@class, 'results-count')])[last()]") do
    click_link(text)
  end
end

Then("the first browse heading {string} should show {string} titles") do |string, string2|
  within (".headings-list") do
    expect(first(:xpath, "//tr", :text => string, :visible => :all).first(:xpath, "//td", :visible => :all)).to have_content(string2)
  end
end

Then("the item page should have a catalog URL") do
  expect(page).to have_current_path(%r{\A/catalog/\d+\z}, ignore_query: true)
end

# virtual-browse.js increments these counters when it loads the neighboring items
Then("the virtual shelf should be initialized") do
  expect(page).to have_css('#classification:not([data-prev-count="0"]):not([data-next-count="0"])')
end

Then('I should see {string} in the primary virtual shelf slide') do |string|
  within(".slides > .inner-container-primary") do
    expect(page).to have_content(string)
  end
end

When('I select {string} from the call number selector') do |option|
  find("select#call-number-sel").find(:option, option).select_option
end
