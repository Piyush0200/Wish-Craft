package demo.basics;

public class Child_Fruit {
	public static void main(String[] args) {
		
		Fruit f1 = new Fruit("Apple","Sweet","Red");
		Child c = new Child("Nobita",22);
		
	
		c.takeFruit(f1);
		
	}

}