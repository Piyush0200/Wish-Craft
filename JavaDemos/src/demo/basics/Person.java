package demo.basics;

public class Person {
	private String name;
	private int age;
	private Car car;
	
	public Person(String name, int age, Car car) {
		
		this.name = name;
		this.age = age;
		this.car = car;
	}
	public void getDetails() {
		System.out.println("the name of persor is :"+name);
		System.out.println("the person's age is:"+age);
		System.out.println("Car model is:"+car.getModel());
		
		System.out.println("Car color is:"+car.getColor());
		System.out.println("Car price is:"+car.getPrice());
	}
	
	

}