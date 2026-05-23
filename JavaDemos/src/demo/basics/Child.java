package demo.basics;

public class Child {

	private String name;
	private int age;
	
	public Child(String name, int age) {
		
		this.name = name;
		this.age = age;
	}
	
	public void takeFruit(Fruit f) {
		System.out.println("the child name is:"+name);
		System.out.println("Child age is:"+age);
		System.out.println("fruit 's name is :"+f.getName());
		System.out.println("fruit 's taste is :"+f.getTaste());
		System.out.println("fruit 's color is :"+f.getColor());

	}
	
}