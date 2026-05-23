package demo.basics;

public class EmployeeSalary
{

public static void main(String[] args)
{
//	object creation using prarameterised constructor
	
	Employee e=new Employee("Riya",50000);
	double sal=e.getSalary();
	double gross=sal+sal*.05f+sal*.10f-sal*12f;
	String name=e.getName();
	//	System.out.println("Gross salary of "+e.getName());
	System.out.println("Gross salary of " + name + " is " + gross);
}
}
