require "test_helper"

class DriveLogTest < ActiveSupport::TestCase
  test "allows only one in_progress drive log" do
    DriveLog.create(date: "2022-01-01", start_km: 100, status: "in_progress")
    second_log = DriveLog.new(date: "2022-01-02", start_km: 200, status: "in_progress")
    assert_not second_log.valid?
    assert_includes second_log.errors[:status], "can only be 'in_progress' for one drive log at a time"
  end

  test "allows multiple completed drive logs" do
    DriveLog.create(date: "2022-01-01", start_km: 100, status: "completed")
    second_log = DriveLog.new(date: "2022-01-02", start_km: 200, status: "completed")
    assert second_log.valid?
  end

  test "allows new in_progress after previous is completed" do
    log = DriveLog.create(date: "2022-01-01", start_km: 100, status: "in_progress")
    log.update(status: "completed")
    new_log = DriveLog.new(date: "2022-01-02", start_km: 200, status: "in_progress")
    assert new_log.valid?
  end
end
