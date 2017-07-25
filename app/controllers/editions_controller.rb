class EditionsController < ApplicationController
  before_action :authenticate_admin!
  before_action :set_edition, except: %i(index new create)

  layout "admin"

  # GET /editions
  # GET /editions.json
  def index
    @order = params.has_key?(:order) && ["name", "edition", "start_at", "end_at"].include?(params[:order]) ? params[:order] : "id"
    @direction = params.has_key?(:direction) ? params[:direction] : "DESC"
    @editions = Edition.all.order("#{@order} #{@direction}")
  end

  # GET /editions/1
  # GET /editions/1.json
  def show
    @images = @edition.edition_images.map{|r| {id: r.id, img: r.image.url, link: r.link} }.to_json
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
      else
        format.html { render :new }
      end
    end
  end

  # PATCH/PUT /editions/1
  # PATCH/PUT /editions/1.json
  def update
    respond_to do |format|
      if @edition.update(edition_params)
        format.html { redirect_to @edition, notice: "Edition was successfully updated." }
      else
        format.html { render :edit }
      end
    end
  end

  # DELETE /editions/1
  # DELETE /editions/1.json
  def destroy
    @edition.destroy
    respond_to do |format|
      format.html { redirect_to editions_url, notice: "Edition was successfully destroyed." }
    end
  end

  def upload_image
    @image = @edition.gallery.new
    @image.image = params[:edition_image_file]
    respond_to do |format|
      if @image.save
        format.html { redirect_to @edition, notice: "Image uploaded successfully" }
      else
        format.html { redirect_to @edition, notice: "ERROR" }
      end
    end
  end

  def remove_image
    @image = @edition.gallery.find(params[:img_id])
    @image.destroy
    respond_to do |format|
      format.html { redirect_to @edition, notice: "Image was successfully destroyed." }
    end
  end

  def upload_supporter
    @image = @edition.supporters.new
    @image.image = params[:edition_image_file]
    respond_to do |format|
      if @image.save
        format.html { redirect_to edition_partners_path(@edition), notice: "Image uploaded successfully" }
      else
        format.html { redirect_to edition_partners_path(@edition), notice: "ERROR" }
      end
    end
  end

  def remove_supporter
    @image = @edition.supporters.find(params[:img_id])
    @image.destroy
    respond_to do |format|
      format.html { redirect_to edition_partners_path(@edition), notice: "Image was successfully destroyed." }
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
      :name, :edition, :start_at, :end_at, :address, :fb_link, :in_link, :mail_link, :eesc_link,
      :gratitude, :inscription_link, :inscription_visible, :partners_banner, :youtube_id
    )
  end
end
