import java.io.FileWriter;
import java.io.IOException;
import java.util.Random;

public class ExceptionFileWriter {
    public static void main(String[] args) {
        try {
            // Simulando uma exceção
            throw new IllegalArgumentException("Esta é uma exceção de exemplo");
        } catch (IllegalArgumentException e) {
            System.out.println("Exceção capturada: " + e.getMessage());
            
            // Gerar um nome de arquivo aleatório
            String fileName = generateRandomFileName();
            
            try (FileWriter writer = new FileWriter(fileName)) {
                writer.write("Exceção lançada e capturada:\n");
                writer.write("Tipo: " + e.getClass().getName() + "\n");
                writer.write("Mensagem: " + e.getMessage() + "\n");
                writer.write("StackTrace:\n");
                
                // Escrever o stack trace no arquivo
                for (StackTraceElement element : e.getStackTrace()) {
                    writer.write("  at " + element.toString() + "\n");
                }
                
                System.out.println("Exceção salva no arquivo: " + fileName);
                
            } catch (IOException ioException) {
                System.err.println("Erro ao escrever no arquivo: " + ioException.getMessage());
            }
        }
    }
    
    private static String generateRandomFileName() {
        String characters = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
        StringBuilder fileName = new StringBuilder();
        Random random = new Random();
        
        // Gerar um nome aleatório com 10 caracteres
        for (int i = 0; i < 10; i++) {
            fileName.append(characters.charAt(random.nextInt(characters.length())));
        }
        
        fileName.append(".txt");
        return fileName.toString();
    }
}