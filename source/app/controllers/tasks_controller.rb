class TasksController < ApplicationController
  load_resource :list
  load_resource :task, through: :list
  before_action :set_task, only: [:show, :edit, :update, :destroy]

  respond_to :html

  def index
    @tasks = @list.tasks.all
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
    @task = Task.new(task_params)
    @task.save
    respond_with(@task)
  end

  def update
    @task.update(task_params)
    respond_with(@task)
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
      params.require(:task).permit(:name, :list_id, :duration, :priority)
    end
end
