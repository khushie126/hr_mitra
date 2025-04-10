class EmployeesController < ApplicationController
  before_action :set_employee, only: [:edit, :update, :show, :destroy]
  def index
    @employees = Employee.all
  end

  def new
    @employees = Employee.new
  end

  def create
    @employees =Employee.new(employee_params)
    if @employees.save
      redirect_to employees_path, notice: "Employee has been created successfully"
    else
      render :new
    end
  end

  def edit
  end

  def show
  end

  def destroy 
    if @employees.destroy
      redirect_to employees_path, notice: "Employee has been deleted successfully"
    end
  end

  def update
    if @employees.update(employee_params)
      redirect_to employees_path, notice: "Employee has been updated successfully"
    else
      render :edit
    end
  end

  private
  def employee_params
    params.require(:employee).permit(:first_name,:last_name,:middle_name,:email,:city,:state,:country,:pincode,:address_line_1,:address_line_2)
end

def set_employee
  @employees =Employee.find(params[:id])
rescue ActiveRecord::RecordNotFound => error
  redirect_to employees_path, notice:error
end

end