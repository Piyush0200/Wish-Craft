package demo.basics;

public class PersonDemo {
    public static void main(String[] args) {
    	
        Car c = new Car("Scorpio","white", 2100000);
        Person pn = new Person("Riya", 23,c);
        pn.getDetails(); 
        
    }
}