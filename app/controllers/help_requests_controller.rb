class HelpRequestsController < ApplicationController
  before_action :set_help_request, only: %i[ show edit update destroy ]

  # GET /help_requests or /help_requests.json
  def index
    @help_requests = HelpRequest.all
  end

  # GET /help_requests/1 or /help_requests/1.json
  def show
  end

  # GET /help_requests/new
  def new
    @help_request = HelpRequest.new
  end

  # GET /help_requests/1/edit
  def edit
  end

  # POST /help_requests or /help_requests.json
  def create
    @help_request = HelpRequest.new(help_request_params)

    respond_to do |format|
      if @help_request.save
        format.html { redirect_to @help_request, notice: "Help request was successfully created." }
        format.json { render :show, status: :created, location: @help_request }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @help_request.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /help_requests/1 or /help_requests/1.json
  def update
    respond_to do |format|
      if @help_request.update(help_request_params)
        format.html { redirect_to @help_request, notice: "Help request was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @help_request }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @help_request.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /help_requests/1 or /help_requests/1.json
  def destroy
    @help_request.destroy!

    respond_to do |format|
      format.html { redirect_to help_requests_path, notice: "Help request was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_help_request
      @help_request = HelpRequest.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def help_request_params
      params.expect(help_request: [ :student_id, :topic, :description, ])
    end
end
