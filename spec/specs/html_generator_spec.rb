require 'spec_helper'
require 'tmpdir'
require 'moonrope'
require 'moonrope/html_generator'

describe Moonrope::HtmlGenerator do
  let(:root) { File.expand_path('../../..', __FILE__) }
  let(:base) { Moonrope::Base.load(File.join(root, 'example')) }

  it "renders every documentation page from the templates" do
    Dir.mktmpdir do |output|
      described_class.new(base, File.join(root, 'templates', 'basic')).generate(output)

      expect(File.read(File.join(output, 'index.html'))).to include('<title>Welcome - API Documentation</title>')
      expect(File.read(File.join(output, 'controllers', 'users.html'))).to include('<title>Users API - API Documentation</title>')
      expect(File.exist?(File.join(output, 'controllers', 'users', 'show.html'))).to be(true)
      expect(File.exist?(File.join(output, 'structures', 'user.html'))).to be(true)
    end
  end
end
