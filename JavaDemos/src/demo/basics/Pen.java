package demo.basics;

public class Pen {
	
	private String company,color;
	private float price;
	
	
	
	public Pen() {
		
		
	}
	
	public Pen(String company, String color, float price) {
		
		this.company = company;
		this.color = color;
		this.price = price;
	}



	public String getCompany() {
		return company;
	}
	public void setCompany(String company) {
		this.company = company;
	}
	public String getColor() {
		return color;
	}
	public void setColor(String color) {
		this.color = color;
	}
	public float getPrice() {
		return price;
	}
	public void setPrice(float price) {
		this.price = price;
	}
	
	

}