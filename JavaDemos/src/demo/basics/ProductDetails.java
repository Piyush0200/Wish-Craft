package demo.basics;

public class ProductDetails {
	
	public static void main(String[] args) {
		Product p = new Product("Riya", "Electronic",200000,20000);
		String name = p.getName();
		String cat = p.getCategory();
		double pri = p.getPrice();
		
		
		System.out.println("The details are :" + name + ", the product choosen with category is :" + cat + " with price:" +pri);
		
	}

}
	