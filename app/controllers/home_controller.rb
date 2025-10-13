class HomeController < ApplicationController
  def index
    unless DriveLog.in_progress.exists?
      redirect_to :start_drive
    else
      @drive_log = DriveLog.find_by(status: "in_progress")
      redirect_to end_drive_form_path(@drive_log)
    end
  end

  def start_drive_form
     @drive_log = DriveLog.new(date: Date.today)
    render "home/start_drive"
  end

  def start_drive_submit
    @drive_log = DriveLog.new(params.require(:drive_log).permit(:date, :start_km))
    @drive_log.status = "in_progress"
    if @drive_log.save
      redirect_to root_path, notice: "Drive started"
    else
      render :start_drive, status: :unprocessable_entity
    end
  end

  def end_drive_form
    @drive_log = DriveLog.find(params[:id])
    render "home/end_drive"
  end

  def end_drive_submit
    @drive_log = DriveLog.find(params[:id])
    if @drive_log.update(params.require(:drive_log).permit(:end_km).merge(status: "completed"))
      redirect_to root_path
    else
      render :end_drive, status: :unprocessable_entity
    end
  end

  private
end
