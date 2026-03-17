class TodoController < ApplicationController
    # GET /todos
    def index
        @todos = Todo.all
    end

    # GET /todos/:id
    def show
        @todo = Todo.find(params[:id])
    end

    # GET /todos/new
    def new
        @todo = Todo.new
    end

    # POST /todos
    def create
        @todo = Todo.new(todo_params)
        if @todo.save
            redirect_to @todo
        else
            render :new
        end
    end

    # GET /todos/:id/edit
    def edit
        @todo = Todo.find(params[:id])
    end

    # PATCH/PUT /todos/:id
    def update
        @todo = Todo.find(params[:id])
        if @todo.update(todo_params)
            redirect_to @todo
        else
            render :edit
        end
    end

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