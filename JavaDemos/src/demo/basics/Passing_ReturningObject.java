package demo.basics;

public class Passing_ReturningObject {
	public static void main(String[] args) 
	{
		
		Pen p=new Pen("Pentonic","blue",10);
		System.out.println(p);
		//it will print has code of the object
		
		Student s=new Student("Riya",p);//passing object in a constructor
		s.details();
	Pen pn	=s.getPen();	//returning object from a 
	//method and holding in a variable of same type	
	
	System.out.println("--------after returing the pen data is -----");
	System.out.println("pen price is "+pn.getPrice());
	System.out.println("pen color is "+pn.getColor());
	System.out.println("pen company is "+pn.getCompany());
	}

}