import java.io.FileWriter;
import java.io.IOException;
import java.util.Random;

public class ExcecaoAleatoria {
    public static void main(String[] args) {
        // Gerar um nome de arquivo aleatório
        String caracteres = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
        StringBuilder nomeArquivo = new StringBuilder();
        Random random = new Random();
        
        // Criar nome com 10 caracteres aleatórios
        for (int i = 0; i < 10; i++) {
            nomeArquivo.append(caracteres.charAt(random.nextInt(caracteres.length())));
        }
        nomeArquivo.append(".txt");
        
        System.out.println("Nome do arquivo gerado: " + nomeArquivo.toString());
        
        try {
            // Forçar uma exceção
            int resultado = 10 / 0; // Isso lançará ArithmeticException
        } catch (ArithmeticException e) {
            System.out.println("Exceção capturada: " + e.getMessage());
            
            // Salvar informações da exceção em um arquivo com nome aleatório
            try (FileWriter writer = new FileWriter(nomeArquivo.toString())) {
                writer.write("Exceção lançada e capturada:\n");
                writer.write("Tipo: " + e.getClass().getSimpleName() + "\n");
                writer.write("Mensagem: " + e.getMessage() + "\n");
                writer.write("StackTrace:\n");
                
                for (StackTraceElement element : e.getStackTrace()) {
                    writer.write("  at " + element.toString() + "\n");
                }
                
                System.out.println("Informações da exceção salvas no arquivo: " + nomeArquivo.toString());
            } catch (IOException ioException) {
                System.out.println("Erro ao escrever no arquivo: " + ioException.getMessage());
            }
        }
    }
}