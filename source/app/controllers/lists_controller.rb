class ListsController < ApplicationController
  load_resource :list
  # before_filter :restrict_access, only: [:create, :update]

  def index
    @lists = @lists.page(current_page).per(per_page)
    respond_to do |format|
      format.html
      format.json { render json: @lists }
    end
  end

  def show
    @q1_tasks = @list.tasks.quarter1
    @q2_tasks = @list.tasks.quarter2
    @q3_tasks = @list.tasks.quarter3
    @q4_tasks = @list.tasks.quarter4
    respond_to do |format|
      format.html
      format.json { render json: @list }
    end
  end

  def new
    @list = List.new
  end

  def edit
  end

  def create
    @list = List.create(list_params)
    # @list.update_attributes(user_id: ApiKey.find_by_access_token(params[:access_token]).user.id)

    respond_with @list, serializer: ListSerializer
  end

  def update
    @list = List.find(params[:id]).update(title: params[:title])

    respond_with @list, serializer: ListSerializer
  end

  def destroy
    @list.destroy
    redirect_to lists_path
  end

  private

  def list_params
    params.require(:list).permit(:name)
  end

  def restrict_access
    # api_key = ApiKey.find_by_access_token(params[:access_token])

    # if params[:id].present?
    #   head :unauthorized unless api_key && List.find(params[:id]).user.api_key.access_token == params[:access_token]
    # else
    #   head :unauthorized unless api_key
    # end
  end
end
