package demo.basics;

public class ProductDiscount {
    public static void main(String[] args) {
        Product pr = new Product();
        pr.setName("Riya");
        String name = pr.getName();
        
        pr.setCategory("Electronic");
        String cat = pr.getCategory(); 
        
        pr.setPrice(80000);
        double price = pr.getPrice();
        
        if (price> 20000) {
            double discount = price * 0.10; 
            pr.setDiscount(discount);       
        }
        
        
        System.out.println("Product: " + name);
        System.out.println("Category: " + cat);
        System.out.println("Original Price: " + price);
        System.out.println("Discount: " + pr.getDiscount()); 
    }
}