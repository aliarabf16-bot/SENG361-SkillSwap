require "test_helper"

class LearningSessionsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @learning_session = learning_sessions(:one)
  end

  test "should get index" do
    get learning_sessions_url
    assert_response :success
  end

  test "should get new" do
    get new_learning_session_url
    assert_response :success
  end

  test "should create learning_session" do
    assert_difference("LearningSession.count") do
      post learning_sessions_url, params: { learning_session: { help_request_id: @learning_session.help_request_id, scheduled_at: @learning_session.scheduled_at, skill_id: @learning_session.skill_id, status: @learning_session.status } }
    end

    assert_redirected_to learning_session_url(LearningSession.last)
  end

  test "should show learning_session" do
    get learning_session_url(@learning_session)
    assert_response :success
  end

  test "should get edit" do
    get edit_learning_session_url(@learning_session)
    assert_response :success
  end

  test "should update learning_session" do
    patch learning_session_url(@learning_session), params: { learning_session: { help_request_id: @learning_session.help_request_id, scheduled_at: @learning_session.scheduled_at, skill_id: @learning_session.skill_id, status: @learning_session.status } }
    assert_redirected_to learning_session_url(@learning_session)
  end

  test "should destroy learning_session" do
    assert_difference("LearningSession.count", -1) do
      delete learning_session_url(@learning_session)
    end

    assert_redirected_to learning_sessions_url
  end
end
