<?php

/**
 * Valida si un correo electrónico tiene un formato válido.
 * 
 * @param string $email El correo electrónico a validar
 * @return bool true si el correo es válido, false en caso contrario
 */
function validarCorreo($email) {
    if (filter_var($email, FILTER_VALIDATE_EMAIL)) {
        return true;
    }
    return false;
}

// Ejemplo de uso
$email = "usuario@example.com";
if (validarCorreo($email)) {
    echo "El correo '$email' es válido.\n";
} else {
    echo "El correo '$email' no es válido.\n";
}

?>