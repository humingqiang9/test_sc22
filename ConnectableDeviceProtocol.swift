import Foundation

/// Protocolo que define las capacidades de un dispositivo conectable
protocol ConnectableDevice {
    /// Nombre del dispositivo
    var name: String { get }
    
    /// Indica si el dispositivo está actualmente conectado
    var isConnected: Bool { get }
    
    /// Intenta conectar el dispositivo
    /// - Returns: `true` si la conexión fue exitosa, `false` en caso contrario
    func connect() -> Bool
    
    /// Desconecta el dispositivo
    /// - Returns: `true` si la desconexión fue exitosa, `false` en caso contrario
    func disconnect() -> Bool
    
    /// Verifica si el dispositivo está disponible para conexión
    /// - Returns: `true` si el dispositivo está disponible, `false` en caso contrario
    func isAvailable() -> Bool
}

// Ejemplo de implementación
class BluetoothDevice: ConnectableDevice {
    let name: String
    var isConnected: Bool = false
    private var available: Bool = true
    
    init(name: String) {
        self.name = name
    }
    
    func connect() -> Bool {
        guard isAvailable() && !isConnected else {
            return false
        }
        isConnected = true
        print("Conectado al dispositivo: \(name)")
        return true
    }
    
    func disconnect() -> Bool {
        guard isConnected else {
            return false
        }
        isConnected = false
        print("Desconectado del dispositivo: \(name)")
        return true
    }
    
    func isAvailable() -> Bool {
        return available
    }
}