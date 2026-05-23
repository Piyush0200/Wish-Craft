package demo.basics;

public class PassingObject {
	public static void main(String[] agrs)
	{
		Book b=new Book("java","kaithysierra",1000);
		Customer c= new Customer("Riya");
		
		c.purchaseBook(b);
		
		Book b1=new Book("HeadFirst","kaithysierra",600.00);
		c.purchaseBook(b1);
		
		
	}

}