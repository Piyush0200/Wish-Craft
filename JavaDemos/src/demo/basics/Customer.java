package demo.basics;

public class Customer
{

	private String name;
	
	public Customer (String name)
	{
		
		this.name=name;
	}
	
	public void purchaseBook(Book bk)
	{
		System.out.println(name + " has purchased the book with the details");
		String bookName=bk.getName();
		
		System.out.println("Book  name is "+bookName);
		System.out.println("Author Name is "+bk.getAuthor());
		System.out.println("price is "+bk.getPrice());
	}
	
}