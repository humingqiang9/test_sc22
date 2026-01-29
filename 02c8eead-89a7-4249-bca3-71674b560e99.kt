/**
 * Classe selada Kotlin para representar diferentes estados de uma aplicação.
 * 
 * Uma sealed class permite definir uma hierarquia de classes restringindo
 * a quantos e quais tipos de estados são possíveis.
 */
sealed class Estado {
    
    /**
     * Estado inicial - quando a aplicação ou componente foi criado,
     * mas ainda não realizou nenhuma operação.
     */
    object Inicial : Estado()
    
    /**
     * Estado de carregamento - quando uma operação assíncrona está em andamento.
     */
    data class Carregando(val mensagem: String = "Carregando...") : Estado()
    
    /**
     * Estado de sucesso - quando uma operação foi concluída com sucesso.
     */
    data class Sucesso(val dados: Any?, val mensagem: String? = null) : Estado()
    
    /**
     * Estado de erro - quando uma operação falhou.
     */
    data class Erro(val exception: Exception, val mensagem: String? = null) : Estado()
    
    /**
     * Estado vazio - quando não há dados disponíveis.
     */
    object Vazio : Estado()
    
    /**
     * Estado de finalizado - quando o processo foi concluído.
     */
    object Finalizado : Estado()
}
