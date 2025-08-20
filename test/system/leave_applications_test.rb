require "application_system_test_case"

class LeaveApplicationsTest < ApplicationSystemTestCase
  setup do
    @leave_application = leave_applications(:one)
  end

  test "visiting the index" do
    visit leave_applications_url
    assert_selector "h1", text: "Leave applications"
  end

  test "should create leave application" do
    visit leave_applications_url
    click_on "New leave application"

    click_on "Create Leave application"

    assert_text "Leave application was successfully created"
    click_on "Back"
  end

  test "should update Leave application" do
    visit leave_application_url(@leave_application)
    click_on "Edit this leave application", match: :first

    click_on "Update Leave application"

    assert_text "Leave application was successfully updated"
    click_on "Back"
  end

  test "should destroy Leave application" do
    visit leave_application_url(@leave_application)
    accept_confirm { click_on "Destroy this leave application", match: :first }

    assert_text "Leave application was successfully destroyed"
  end
end
