class OutingsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_outing, only: %i[ show edit update destroy ]

  # GET /outings or /outings.json
  def index
    @outings = current_user.outings.with_attached_photos.order(date: :desc, created_at: :desc)
  end

  # GET /outings/1 or /outings/1.json
  def show
  end

  # GET /outings/new
  def new
    @outing = current_user.outings.build
  end

  # GET /outings/1/edit
  def edit
  end

  # POST /outings or /outings.json
  def create
    @outing = current_user.outings.build(outing_params)

    respond_to do |format|
      if @outing.save
        format.html { redirect_to @outing, notice: "おでかけを登録しました" }
        format.json { render :show, status: :created, location: @outing }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @outing.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /outings/1 or /outings/1.json
  def update
    respond_to do |format|
      if @outing.update(outing_params)
        format.html { redirect_to @outing, notice: "おでかけを更新しました", status: :see_other }
        format.json { render :show, status: :ok, location: @outing }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @outing.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /outings/1 or /outings/1.json
  def destroy
    @outing.destroy!

    respond_to do |format|
      format.html { redirect_to outings_path, notice: "おでかけを削除しました", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_outing
      @outing = current_user.outings.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def outing_params
      params.expect(outing: [ :date, :place, :kimono_type, :dressing_time, :mobility, :reaction, :memo, photos: [] ])
    end
end
