package demo.basics;

public class Employee  // bean class
{
	
private String name;//null
private double salary;//0.0



public Employee(String name, double salary) {
	this.name = name;
	this.salary = salary;
}


public Employee()
{
System.out.println("it is default constructor");
}


public String getName() {
	return name;
}
public void setName(String name) {
	this.name = name;
}
public double getSalary() {
	return salary;
}
public void setSalary(double salary) {
	this.salary = salary;
}



}
