package demo.basics;

public class Student 
{

	private String name;
	
	private Pen p;//HAS-A Relationship
	// when one class contains  another class as its variable 
	// or containership
	
	
	public Student()
	{
		
		
	}
	
	
	public Student(String name,Pen p)
	{
		System.out.println(p);
		this.name=name;
		this.p=p;
		
		
		
	}
	
	public void details()
	{
		
		System.out.println(name+ "has a pen with following details");
		System.out.println("Pen price is "+p.getPrice());
		System.out.println("Pen color is "+p.getColor());
		System.out.println("Pen company is"+p.getCompany());
	}
	
	public Pen getPen()
	{
		return p;//returning object of pen class refering by p
	}
	
}