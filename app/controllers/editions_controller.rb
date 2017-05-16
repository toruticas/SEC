class EditionsController < ApplicationController
  before_action :authenticate_admin!, except: %i(last previous)
  before_action :set_edition, only: %i(show edit update destroy)

  # GET /editions
  # GET /editions.json
  def index
    @editions = Edition.all
  end

  # GET /editions/1
  # GET /editions/1.json
  def show
  end

  # GET /editions/new
  def new
    @edition = Edition.new
  end

  # GET /editions/1/edit
  def edit
  end

  # POST /editions
  # POST /editions.json
  def create
    @edition = Edition.new(edition_params)

    respond_to do |format|
      if @edition.save
        format.html { redirect_to @edition, notice: "Edition was successfully created." }
        format.json { render :show, status: :created, location: @edition }
      else
        format.html { render :new }
        format.json { render json: @edition.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /editions/1
  # PATCH/PUT /editions/1.json
  def update
    respond_to do |format|
      if @edition.update(edition_params)
        format.html { redirect_to @edition, notice: "Edition was successfully updated." }
        format.json { render :show, status: :ok, location: @edition }
      else
        format.html { render :edit }
        format.json { render json: @edition.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /editions/1
  # DELETE /editions/1.json
  def destroy
    @edition.destroy
    respond_to do |format|
      format.html { redirect_to editions_url, notice: "Edition was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  def last
    @edition = Edition.last
    @about = @edition.information.find_by_is_main(true)
    @articles = Article.all.order(:created_at).limit(3)
  end

  def previous
    e = Edition.last
    @last_edition = { edition: e.edition, gallery: e.gallery.map {|item| item.image.url } }
    @editions = {}

    Edition.all.order(edition: :desc).each do |edition|
      @editions[edition.edition] = edition.gallery.map {|item| item.image.url }
    end
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_edition
    @edition = Edition.find(params[:id])
  end

  # Never trust parameters from the scary internet, only allow the white list through.
  def edition_params
    params.require(:edition).permit(
      :name, :edition, :start_at, :end_at, :address, :fb_link, :in_link, :mail_link, :eesc_link
    )
  end
end
