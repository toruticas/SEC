class PartnersController < ApplicationController
  before_action :authenticate_admin!, except: %i(last)
  before_action :set_edition, except: [:last]
  before_action :set_partner, only: %i(show edit update destroy)

  # GET /partners
  # GET /partners.json
  def index
    @partners = Edition.find(params[:edition_id]).partners
  end

  # GET /partners/1
  # GET /partners/1.json
  def show
  end

  # GET /partners/new
  def new
    @partner = Partner.new
  end

  # GET /partners/1/edit
  def edit
  end

  # POST /partners
  # POST /partners.json
  def create
    @partner = Partner.new(partner_params)

    respond_to do |format|
      if @partner.save
        format.html { redirect_to @partner, notice: "Partner was successfully created." }
        format.json { render :show, status: :created, location: @partner }
      else
        format.html { render :new }
        format.json { render json: @partner.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /partners/1
  # PATCH/PUT /partners/1.json
  def update
    respond_to do |format|
      if @partner.update(partner_params)
        format.html { redirect_to @partner, notice: "Partner was successfully updated." }
        format.json { render :show, status: :ok, location: @partner }
      else
        format.html { render :edit }
        format.json { render json: @partner.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /partners/1
  # DELETE /partners/1.json
  def destroy
    @partner.destroy
    respond_to do |format|
      format.html { redirect_to partners_url, notice: "Partner was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  def last
    @edition = Edition.last
    @partners = @edition.partners.map do |r|
      {
        id: r.id, logo: r.logo.url, colsize: r.colsize, rowsize: r.rowsize, name: r.name,
        link: r.link, description: r.description
      }
    end.to_json
  end

  private

  def set_edition
    @edition = Edition.find(params[:edition_id])
  end

  def set_partner
    @partner = @edition.partners.find(params[:id])
  end

  def partner_params
    params.require(:partner).permit(:name, :logo, :link, :description, :rowsize, :colsize, :edition_id)
  end
end
