require "test_helper"

class HelpRequestsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @help_request = help_requests(:one)
  end

  test "should get index" do
    get help_requests_url
    assert_response :success
  end

  test "should get new" do
    get new_help_request_url
    assert_response :success
  end

  test "should create help_request" do
    assert_difference("HelpRequest.count") do
      post help_requests_url, params: { help_request: { description: @help_request.description, status: @help_request.status, student_id: @help_request.student_id, topic: @help_request.topic } }
    end

    assert_redirected_to help_request_url(HelpRequest.last)
  end

  test "should show help_request" do
    get help_request_url(@help_request)
    assert_response :success
  end

  test "should get edit" do
    get edit_help_request_url(@help_request)
    assert_response :success
  end

  test "should update help_request" do
    patch help_request_url(@help_request), params: { help_request: { description: @help_request.description, status: @help_request.status, student_id: @help_request.student_id, topic: @help_request.topic } }
    assert_redirected_to help_request_url(@help_request)
  end

  test "should destroy help_request" do
    assert_difference("HelpRequest.count", -1) do
      delete help_request_url(@help_request)
    end

    assert_redirected_to help_requests_url
  end
end
