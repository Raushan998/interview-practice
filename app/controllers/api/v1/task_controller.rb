module Api
    module V1
        class TaskController < ApplicationController
            before_action :set_user, only: :index
            before_action :set_task, only: [:update_status, :add_comments]
            def index
                @tasks = if params[:status]
                            Task.joins(:task_users).where(task_users: {user_id: @user.id}).where(status: params[:status])
                         else
                            Task.joins(:task_users).where(task_users: {user_id: @user.id})
                         end
                render json: {tasks: @tasks}, status: :ok
            end

            def create
                @task = Task.new(create_params)
                if @task.save
                    render json: {message: 'Task has been created successfully!'}, status: :ok
                else
                    render json: {error: @task.errrors.full_messages}, status: :unprocessable_entity
                end
            end

            def update_status
                @task.update(status: params[:status])
                render json: {message: 'status has been updated'}, status: :ok
            end

            def add_comments
                @comments = @task.comments.create!(user_id: params[:user_id], description: params[:description])
                render json: {message: "Comments has been added successfully"}, status: :created
            end

            def assign_task
                @task_user = TaskUser.find_or_initialize_by(assign_params)
                if @task_user.save
                    render json: {message: "assigned the task"}, status: :ok
                else
                    render json: {error: @task_user.errors.full_messages}, status: :unprocessable_entity
                end
            end

            private
            def create_params
                params.require(:task).permit(
                    :title, 
                    :project_id, 
                    :description,
                    task_user_attributes: [:user_id],
                    attachment_attributes: [:user]
                )
            end

            def assign_params
                params.require(:task_user).permit(
                    :user_id,
                    :task_id
                ).tap do |task_user_param|
                    task_user_params[:status] = 'member'
                end
            end

            def set_user
                @user = User.find(params[:user_id])
            rescue ActiveRecord::RecordNotFound => e
                render json: {error: 'user not valid'}, status: :unprocessable_entity
            end

            def set_task
                @task = Task.find(params[:id])
            rescue ActiveRecord::RecordNotFound => e
                render json: {error: 'Task not valid'}, status: :unprocessable_entity
            end
        end
    end
end