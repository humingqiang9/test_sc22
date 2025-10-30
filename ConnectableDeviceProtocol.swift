import Foundation

/// Protocolo que define la funcionalidad básica para dispositivos conectables
protocol ConnectableDevice {
    /// Estado de conexión del dispositivo
    var isConnected: Bool { get }
    
    /// Nombre del dispositivo
    var deviceName: String { get }
    
    /// ID único del dispositivo
    var deviceId: String { get }
    
    /// Conecta al dispositivo
    /// - Returns: Booleano que indica si la conexión fue exitosa
    func connect() -> Bool
    
    /// Desconecta del dispositivo
    /// - Returns: Booleano que indica si la desconexión fue exitosa
    func disconnect() -> Bool
    
    /// Verifica si el dispositivo está disponible
    /// - Returns: Booleano que indica si el dispositivo está disponible
    func isAvailable() -> Bool
}

/// Extensión con implementación por defecto para métodos opcionales
extension ConnectableDevice {
    func isAvailable() -> Bool {
        return isConnected
    }
}