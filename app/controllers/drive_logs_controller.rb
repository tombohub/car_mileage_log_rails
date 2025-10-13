class DriveLogsController < ApplicationController
  before_action :set_drive_log, only: %i[show edit update destroy destroy_confirm]
  def index
    @drive_logs = DriveLog.completed
  end

  def new
    @drive_log = DriveLog.new
  end

  def create
    @drive_log = DriveLog.new(drive_log_params)
    @drive_log.status = "completed"
    if @drive_log.save
      redirect_to drive_logs_path, notice: "Drive log created"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def show
  end

  def update
  end

  def destroy_confirm
  end

  def destroy
    @drive_log.destroy
    redirect_to drive_logs_path, notice: "Drive Log deleted #{@drive_log.date}"
  end

  private
  def drive_log_params
    params.expect(drive_log: [ :id, :date, :start_km, :end_km, :status ])
  end

  def set_drive_log
    @drive_log = DriveLog.find(params[:id])
  end
end
