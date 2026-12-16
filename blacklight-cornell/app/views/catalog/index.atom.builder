# this is the atom builder for catalog.atom
xml.instruct!(:xml, :encoding => "UTF-8")

# Optional export format (e.g. marcxml) to embed in each entry's <content>
content_format = params[:content_format].to_s.presence

xml.feed("xmlns" => "http://www.w3.org/2005/Atom",
         "xmlns:opensearch"=>"http://a9.com/-/spec/opensearch/1.1/") do

  xml.title   t('blacklight.search.title', :application_name => application_name)
  # an author is required, so we'll just use the app name
  xml.author { xml.name application_name }

  xml.link    "rel" => "self", "href" => url_for(search_state.to_h.merge(:only_path => false, :content_format => content_format))
  xml.link    "rel" => "alternate", "href" => url_for(search_state.to_h.merge(:only_path => false, :format => "html")), "type" => "text/html"
  xml.id      url_for(search_state.to_h.merge(:only_path => false, :format => "html", :content_format => nil, "type" => "text/html"))
  xml.link( "rel" => "first",
            "href" => url_for(search_state.to_h.merge(:only_path => false, :page => "1", :content_format => content_format)))

  xml.link( "rel" => "search",
            "type" => "application/opensearchdescription+xml",
            "href" => url_for(:controller=>'catalog',:action => 'opensearch', :format => 'xml', :only_path => false))

  # updated is required, for now we'll just set it to now, sorry
  xml.updated Time.now.strftime("%Y-%m-%dT%H:%M:%SZ")
  controller = @controller.class.to_s.downcase.sub('controller','')
  search_service = Blacklight::SearchService.new(config: blacklight_config, user_params: search_state.to_h)
  @response.documents.each do |doc|
    xml.entry do
      xml.title   doc.to_semantic_values[:title][0] || doc.id
      dl = search_service.fetch(doc.id)
      # updated is required, for now we'll just set it to now, sorry
      xml.updated Time.now.strftime("%Y-%m-%dT%H:%M:%SZ")
      xml.link    "rel" => "alternate", "type" => "text/html", "href" => url_for(:controller=>'catalog',:action => 'show',  :id => doc.id )
      # add other doc-specific formats, atom only lets us have one per
      # content type, so the first one in the list wins.
      #xml << render_link_rel_alternates(doc, :unique => true)
      xml.id     root_url + "#{controller}/" + doc.id
      if doc.to_semantic_values[:author][0]
        xml.author { xml.name(doc.to_semantic_values[:author][0]) }
      end
      #If they asked for a format, give it to them.
      if (content_format &&
          doc.export_formats[content_format.to_sym])

          type = doc.export_formats[content_format.to_sym][:content_type]

          xml.content :type => type do |content_element|
            data = dl.export_as(content_format)

            # encode properly. See:
            # http://tools.ietf.org/html/rfc4287#section-4.1.3.3
            type = type.to_s
            if (type.downcase =~ /\+|\/xml$/)
              # xml, just put it right in
              content_element << data
            elsif (type.downcase =~ /text\//)
              # text, escape
              content_element.text! data
            else
              #something else, base64 encode it
              content_element << Base64.encode64(data)
            end
          end

      end


    end
  end

end
