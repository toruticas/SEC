class EventsController < ApplicationController
  before_action :authenticate_admin!
  before_action :set_edition
  before_action :set_event, only: %i(show edit update destroy)

  layout "admin"

  # GET /events
  # GET /events.json
  def index
    @events = Event.all
  end

  # GET /events/1
  # GET /events/1.json
  def show
  end

  # GET /events/new
  def new
    @event = Event.new
  end

  # GET /events/1/edit
  def edit
  end

  # POST /events
  # POST /events.json
  def create
    @event = Event.new(event_params)
    @event.edition = @edition

    respond_to do |format|
      if @event.save
        format.html {
          redirect_to [@edition, @event],
                      notice: "Event was successfully created."
        }
      else
        format.html { render :new }
      end
    end
  end

  # PATCH/PUT /events/1
  # PATCH/PUT /events/1.json
  def update
    respond_to do |format|
      if @event.update(event_params)
        format.html {
          redirect_to [@edition, @event],
                      notice: "Event was successfully updated."
        }
      else
        format.html { render :edit }
      end
    end
  end

  # DELETE /events/1
  # DELETE /events/1.json
  def destroy
    @event.destroy
    respond_to do |format|
      format.html {
        redirect_to edition_events_url(@edition),
                            notice: "Event was successfully destroyed."
      }
    end
  end

  private

  def set_edition
    @edition = Edition.find(params[:edition_id])
  end

  # Use callbacks to share common setup or constraints between actions.
  def set_event
    @event = Event.find(params[:id])
  end

  # Never trust parameters from the scary internet, only allow the white list through.
  def event_params
    params.require(:event).permit(
      :name, :image, :brief, :description, :start_at, :end_at, :edition_id, :event_category_id
    )
  end
end
