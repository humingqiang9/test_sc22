import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class MyRestController {

    @GetMapping("/hello")
    public String getHello() {
        return "Hello, World!";
    }
    
    @GetMapping("/api/data")
    public String getData() {
        return "This is sample data from the REST API";
    }
}