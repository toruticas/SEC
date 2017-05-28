class InformationController < ApplicationController
  before_action :authenticate_admin!
  before_action :set_edition
  before_action :set_information, only: %i(show edit update destroy)

  layout "admin"

  # GET /information
  # GET /information.json
  def index
  end

  # GET /information/1
  # GET /information/1.json
  def show
  end

  # GET /information/new
  def new
    @information = Information.new
  end

  # GET /information/1/edit
  def edit
  end

  # POST /information
  # POST /information.json
  def create
    @information = Information.new(information_params)
    @information.edition = @edition

    respond_to do |format|
      if @information.save
        format.html {
          redirect_to [@edition, @information],
          notice: "Information was successfully created."
        }
      else
        format.html { render :new }
      end
    end
  end

  # PATCH/PUT /information/1
  # PATCH/PUT /information/1.json
  def update
    respond_to do |format|
      if @information.update(information_params)
        format.html {
          redirect_to [@edition, @information],
          notice: "Information was successfully updated."
        }
      else
        format.html { render :edit }
      end
    end
  end

  # DELETE /information/1
  # DELETE /information/1.json
  def destroy
    @information.destroy
    respond_to do |format|
      format.html {
        redirect_to edition_information_index_url(@edition),
        notice: "Information was successfully destroyed."
      }
      format.json { head :no_content }
    end
  end

  private

  def set_edition
    @edition = Edition.find(params[:edition_id])
  end

  def set_information
    @information = Information.find(params[:id])
  end

  def information_params
    params.require(:information).permit(:title, :image, :description, :is_main, :edition_id)
  end
end
