class DriveLog < ApplicationRecord
  validates :date, presence: true
  validates :start_km, presence: true
  validates :status, presence: true
  validate :only_one_in_progress, if: -> { status == "in_progress" }
  validate :end_km_not_less_than_previous_start_km, if: -> { end_km.present? }
  validate :start_km_not_less_than_previous_end_km, on: :create, if: -> { start_km.present? }

  enum :status, {
    in_progress: "in_progress",
    completed: "completed"
  }

  private

  def only_one_in_progress
    if DriveLog.where(status: "in_progress").where.not(id: id).exists?
      errors.add(:status, "can only be 'in_progress' for one drive log at a time")
    end
  end

  def end_km_not_less_than_previous_start_km
    previous_log = DriveLog.where("created_at < ?", created_at).order(created_at: :desc).first
    if previous_log && end_km < previous_log.start_km
      errors.add(:end_km, "End km must not be lower than previous start_km")
    end
  end

  def start_km_not_less_than_previous_end_km
    previous_log = DriveLog.where("created_at < ?", created_at).order(created_at: :desc).first
    if previous_log && previous_log.end_km.present? && start_km < previous_log.end_km
      errors.add(:start_km, "Start km must not be lower than previous end_km")
    end
  end
end
