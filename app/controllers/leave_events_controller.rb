class LeaveEventsController < ApplicationController
  before_action :set_leave_event, only: [:show, :edit, :update, :destroy]

  def index
    @leave_events = LeaveEvent.all
  end

  def show
  end

  def new
    @leave_event = LeaveEvent.new
  end

  def edit
  end

  def create
    @leave_event = LeaveEvent.new(leave_event_params)

    respond_to do |format|
      if @leave_event.save
        format.html { redirect_to @leave_event, notice: 'Leave event was successfully created.' }
        format.json { render :show, status: :created, location: @leave_event }
      else
        format.html { render :new }
        format.json { render json: @leave_event.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /leave_events/1
  # PATCH/PUT /leave_events/1.json
  def update
    respond_to do |format|
      if @leave_event.update(leave_event_params)
        format.html { redirect_to @leave_event, notice: 'Leave event was successfully updated.' }
        format.json { render :show, status: :ok, location: @leave_event }
      else
        format.html { render :edit }
        format.json { render json: @leave_event.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /leave_events/1
  # DELETE /leave_events/1.json
  def destroy
    @leave_event.destroy
    respond_to do |format|
      format.html { redirect_to leave_events_url, notice: 'Leave event was successfully destroyed.' }
      format.json { head :no_content }
    end
  end

  private
    def set_leave_event
      @leave_event = LeaveEvent.find(params[:id])
    end

    def leave_event_params
      params.require(:leave_event).permit(:name, :description, :leave_type)
    end
end
