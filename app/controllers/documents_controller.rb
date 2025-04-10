class DocumentsController < ApplicationController
  before_action :set_document, only: [:edit, :update, :show, :destroy]
  def index
    @documents = Document.all
  end

  def new
    @document = Document.new
  end

  def create
    @document =Document.new(documents_params)
    if @document.save
      redirect_to documents_path, notice: "Document has been created successfully"
    else
      render :new
    end
  end

  def edit
  end

  def show
  end

  def destroy 
    if @document.destroy
      redirect_to documents_path, notice: "Document has been deleted successfully"
    end
  end

  def update
    if @document.update(documents_params)
      redirect_to documents_path, notice: "Document has been updated successfully"
    else
      render :edit
    end
  end

  private
  def documents_params
    params.require(:document).permit(:name, :doc_type, :employee_id, :image)
  end

def set_document
  @document = Document.find(params[:id])
rescue ActiveRecord::RecordNotFound => error
  redirect_to documents_path, notice:error
end

end