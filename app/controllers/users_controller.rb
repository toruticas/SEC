class UsersController < ApplicationController
  before_action :authenticate_admin!
  before_action :set_admin, only: %i(show edit update destroy)
  before_action :set_list, only: %i(index show new edit)

  layout "admin"

  # GET /admin
  # GET /admin.json
  def index
    @admins = Admin.all
  end

  # GET /admin/1
  # GET /admin/1.json
  def show
  end

  # GET /admin/new
  def new
    @admin = Admin.new
  end

  # GET /admin/1/edit
  def edit
    @password = Devise.friendly_token.first(8)
    @admin.update(password: @password)
  end

  # POST /admin
  # POST /admin.json
  def create
    @admin = Admin.new(admin_params)

    respond_to do |format|
      if @admin.save
        format.html {
          redirect_to users_path,
          notice: "Admin was successfully created."
        }
      else
        format.html { render :new }
      end
    end
  end

  # PATCH/PUT /admin/1
  # PATCH/PUT /admin/1.json
  def update
    respond_to do |format|
      if @admin.update(admin_params)
        format.html {
          redirect_to [@edition, @admin],
          notice: "Admin was successfully updated."
        }
      else
        format.html { render :edit }
      end
    end
  end

  def destroy
    @admin.destroy
    respond_to do |format|
      format.html {
        redirect_to edition_admin_index_url(@edition),
        notice: "Admin was successfully destroyed."
      }
      format.json { head :no_content }
    end
  end

  private

  def set_list
    @admins = Admin.all
  end

  def set_admin
    @admin = Admin.find(params[:id])
  end

  def admin_params
    params.require(:admin).permit(:email, :password)
  end
end
