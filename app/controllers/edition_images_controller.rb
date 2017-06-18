class EditionImagesController < ApplicationController
  layout "admin"

  before_action :authenticate_admin!
  before_action :set_edition
  before_action :set_image, only: %i(show edit update destroy)

  def index
  end

  def show
  end

  def new
    @image = EditionImage.new
  end

  def edit
  end

  def create
    @image = @edition.edition_images.new(image_params)

    respond_to do |format|
      if @image.save
        format.html {
          redirect_to [@edition, @image],
                      notice: "Image was successfully created."
        }
      else
        format.html { render :new }
      end
    end
  end

  def update
    respond_to do |format|
      if @image.update(image_params)
        format.html {
          redirect_to [@edition, @image],
                      notice: "Image was successfully updated."
        }
      else
        format.html { render :edit }
      end
    end
  end

  def destroy
    @image.destroy
    respond_to do |format|
      format.html {
        redirect_to edition_edition_images_url(@edition),
                            notice: "Image was successfully destroyed."
      }
    end
  end

  private

  def set_edition
    @edition = Edition.find(params[:edition_id])
  end

  def set_image
    @image = @edition.edition_images.find(params[:id])
  end

  def image_params
    params.require(:edition_image).permit(:link, :image)
  end
end
