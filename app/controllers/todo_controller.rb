class TodoController < ApplicationController
    # Called when the index page is accessed
    # GET /todos
    def index
        @todos = Todo.all
    end

    # Called when todo is viewed from index page
    # GET /todos/:id
    def show
        @todo = Todo.find(params[:id])
    end

    # Called from index page when "New Todo" is clicked
    # GET /todos/new
    def new
        @todo = Todo.new
    end

    # Called from new page when form is submitted
    # POST /todos
    def create
        @todo = Todo.new(todo_params)
        if @todo.save
            redirect_to @todo
        else
            render :new
        end
    end

    # Called from show page when "Edit" is clicked
    # GET /todos/:id/edit
    def edit
        @todo = Todo.find(params[:id])
    end

    # Called from edit page when form is submitted
    # PATCH/PUT /todos/:id
    def update
        @todo = Todo.find(params[:id])
        if @todo.update(todo_params)
            redirect_to @todo
        else
            render :edit
        end
    end

    # Called from show page when "Delete" is clicked
    # DELETE /todos/:id
    def destroy
        @todo = Todo.find(params[:id])
        @todo.destroy
        redirect_to todos_path
    end

    private

    # Only allow a list of trusted parameters through.
    def todo_params
        params.require(:todo).permit(:title, :description, :completed)
    end
end