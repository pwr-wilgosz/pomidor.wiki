class TasksController < ApplicationController
  load_resource :list
  load_resource :task, through: :list
  before_action :set_task, only: [:show, :edit, :update, :destroy]

  respond_to :html

  def index
    @tasks = @list.tasks.all
    @q1_tasks = @list.tasks.quarter1
    @q2_tasks = @list.tasks.quarter2
    @q3_tasks = @list.tasks.quarter3
    @q4_tasks = @list.tasks.quarter4

    respond_with(@tasks)
  end

  def show
    respond_with(@task)
  end

  def new
    @task = @list.tasks.new
    respond_with(@task)
  end

  def edit
  end

  def create
    @task = @list.tasks.new(task_params)
    @task.save
    respond_with(@task, location: @list)
  end

  def update
    @task.update(task_params)
    respond_with(@task, location: @list)
  end

  def destroy
    @task.destroy
    respond_with(@task)
  end

  private
    def set_task
      @task = Task.find(params[:id])
    end

    def task_params
      params.require(:task).permit(:name, :list_id, :duration, :priority, :x, :y)
    end
end
