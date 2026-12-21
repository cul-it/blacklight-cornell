# frozen_string_literal: true
require 'rails_helper'

RSpec.describe RecordMailer do
  let(:documents) { RecordMailerPreview.new.documents }

  before do
    allow(described_class).to receive(:default).and_return(from: 'email-from@example.com')
  end

  describe "email" do
    subject(:email) do
      described_class.email_record(documents, details, host: 'example.com', protocol: 'http')
    end

    let(:details) do
      { to: 'email-to@example.com', message: "This is my message." }
    end

    it "receives the TO paramater and send the email to that address" do
      expect(email.to).to include 'email-to@example.com'
    end

    it "includes the message in the email body" do
      expect(email.body).to include "This is my message."
    end

    it "includes the formatted metadata in the email body" do
      expect(email.body).to include "Test Title"
      expect(email.body).to include "href=\"http://example.com/catalog/1234\""
      expect(email.body).to include "Author: Test Author"
      expect(email.body).to include "Format: Book; Video"
      expect(email.body).to include "Catherwood Library AB 123.45: Available"
    end

    it "includes the image logo in the email body" do
      expect(email.body).to include "src=\"http://example.com/img/CULibraryRed.svg\""
    end
  end
end
