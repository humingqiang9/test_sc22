import java.util.Random;

public class HelloWorld {
    public static void main(String[] args) {
        Random random = new Random();
        String fileName = "HelloWorld_" + Math.abs(random.nextLong()) + ".java";
        
        System.out.println("Hello, World!");
        System.out.println("This file is saved as: " + fileName);
    }
}
