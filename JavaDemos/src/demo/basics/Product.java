package demo.basics;

public class Product {
	private String name ;
	private String category;
	private double price;
	private double discount;
	
	public Product() {
		System.out.println("default constructor");
		
	}
	public Product(String name,String category,double price,double discount) {
		this.name=name;
		this.category=category;
		this.price=price;
		this.discount=discount;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getCategory() {
		return category;
	}
	public void setCategory(String category) {
		this.category = category;
	}
	public double getPrice() {
		return price;
	}
	public void setPrice(double price) {
		this.price = price;
	}
	public double getDiscount() {
		return discount;
	}
	public void setDiscount(double discount) {
		this.discount = discount;
	}

}
	