class TeachersController < ApplicationController
  before_action :authenticate_user!

  # GET /teachers
  def index
    authorize! :index, :teachers
    @students = User.joins(:tasks).where(role: :student, tasks: { teacher_id: current_user.id}).distinct
    @tasks = Task.where(teacher_id: current_user.id)

    
  end
end



