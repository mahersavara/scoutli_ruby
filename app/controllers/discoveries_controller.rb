class DiscoveriesController < ApplicationController
  load_and_authorize_resource
  before_action :authenticate_user!, except: [:index, :show]

  # GET /discoveries or /discoveries.json
  def index
    if params[:latitude].present? && params[:longitude].present?
      radius = params[:radius].present? ? params[:radius].to_i : 5
      @discoveries = Discovery.near([params[:latitude], params[:longitude]], radius, units: :km)
      # Fallback to all if no results are found
      @discoveries = Discovery.all if @discoveries.empty?
    else
      @discoveries = Discovery.all
    end

    if params[:tag].present?
      @discoveries = @discoveries.tagged_with(params[:tag])
    end
  end

  # GET /discoveries/1 or /discoveries/1.json
  def show
  end

  # GET /discoveries/new
  def new
    @discovery = Discovery.new
  end

  # GET /discoveries/1/edit
  def edit
  end

  # POST /discoveries or /discoveries.json
  def create
    @discovery = Discovery.new(discovery_params)
    @discovery.user = current_user

    respond_to do |format|
      if @discovery.save
        format.html { redirect_to @discovery, notice: "Discovery was successfully created." }
        format.json { render :show, status: :created, location: @discovery }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @discovery.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /discoveries/1 or /discoveries/1.json
  def update
    respond_to do |format|
      if @discovery.update(discovery_params)
        format.html { redirect_to @discovery, notice: "Discovery was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @discovery }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @discovery.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /discoveries/1 or /discoveries/1.json
  def destroy
    @discovery.destroy!

    respond_to do |format|
      format.html { redirect_to discoveries_path, notice: "Discovery was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_discovery
      @discovery = Discovery.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def discovery_params
      params.require(:discovery).permit(:name, :description, :street_address, :district, :city, :country, :latitude, :longitude, :tag_list)
    end
end
