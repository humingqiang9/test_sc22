/**
 * Tipo TypeScript para representar una respuesta de API estándar
 */
type ApiResponse<T = any> = {
  /**
   * Indica si la solicitud fue exitosa
   */
  success: boolean;
  
  /**
   * Código de estado HTTP
   */
  status: number;
  
  /**
   * Mensaje descriptivo del resultado
   */
  message: string;
  
  /**
   * Datos devueltos por la API
   */
  data?: T;
  
  /**
   * Errores en caso de falla
   */
  errors?: Array<{
    field?: string;
    message: string;
  }>;
  
  /**
   * Timestamp de cuando se generó la respuesta
   */
  timestamp: string;
};

// Ejemplo de uso:
// const exampleResponse: ApiResponse<User[]> = {
//   success: true,
//   status: 200,
//   message: "Usuarios obtenidos exitosamente",
//   data: [{ id: 1, name: "John Doe" }],
//   timestamp: new Date().toISOString()
// };