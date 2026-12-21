require 'minitest/autorun'
require_relative '../lib/version'
require_relative '../lib/multipart'

class MultipartTest < Minitest::Test
  def test_content_type_declares_the_boundary_used_in_the_body
    body, headers = Multipart::MultipartPost.new.prepare_query('name' => 'example')
    request = Net::HTTP::Post.new('/', headers)

    assert_equal 'multipart/form-data', request.content_type
    boundary = request.type_params.fetch('boundary')
    assert_equal "--#{boundary}", body.lines.first.chomp
    assert_equal "--#{boundary}--", body.lines.last.chomp
  end
end
