package demo.basics;

public class Fruit {

	private String name;
	private String taste;
	private String color;
	
	
	public Fruit() {
	
	}


	public Fruit(String name, String taste, String color) {
		
		this.name = name;
		this.taste = taste;
		this.color = color;
	}


	public String getName() {
		return name;
	}


	public void setName(String name) {
		this.name = name;
	}


	public String getTaste() {
		return taste;
	}


	public void setTaste(String taste) {
		this.taste = taste;
	}


	public String getColor() {
		return color;
	}


	public void setColor(String color) {
		this.color = color;
	}
	
	
	

}