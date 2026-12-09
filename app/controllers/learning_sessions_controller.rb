class LearningSessionsController < ApplicationController
  before_action :set_learning_session, only: %i[ show edit update destroy ]

  # GET /learning_sessions or /learning_sessions.json
  def index
    @learning_sessions = LearningSession.all
  end

  # GET /learning_sessions/1 or /learning_sessions/1.json
  def show
  end

  # GET /learning_sessions/new
  def new
    @learning_session = LearningSession.new
  end

  # GET /learning_sessions/1/edit
  def edit
  end

  # POST /learning_sessions or /learning_sessions.json
  def create
    @learning_session = LearningSession.new(learning_session_params)

    respond_to do |format|
      if @learning_session.save
        format.html { redirect_to @learning_session, notice: "Learning session was successfully created." }
        format.json { render :show, status: :created, location: @learning_session }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @learning_session.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /learning_sessions/1 or /learning_sessions/1.json
  def update
    respond_to do |format|
      if @learning_session.update(learning_session_params)
        format.html { redirect_to @learning_session, notice: "Learning session was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @learning_session }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @learning_session.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /learning_sessions/1 or /learning_sessions/1.json
  def destroy
    @learning_session.destroy!

    respond_to do |format|
      format.html { redirect_to learning_sessions_path, notice: "Learning session was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_learning_session
      @learning_session = LearningSession.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def learning_session_params
      params.expect(learning_session: [ :skill_id, :help_request_id, :scheduled_at, :status ])
    end
end
