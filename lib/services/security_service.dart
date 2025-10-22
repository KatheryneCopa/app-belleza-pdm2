class SecurityService {
  // Validación de email mejorada
  static bool validarEmail(String email) {
    final regex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    return regex.hasMatch(email);
  }

  // Validación de teléfono
  static bool validarTelefono(String telefono) {
    final regex = RegExp(r'^[0-9]{8,12}$');
    return regex.hasMatch(telefono);
  }

  // Enmascarar datos sensibles para mostrar
  static String enmascararEmail(String email) {
    if (email.isEmpty) return '';
    final parts = email.split('@');
    if (parts.length != 2) return email;
    
    final username = parts[0];
    final domain = parts[1];
    
    if (username.length <= 2) {
      return '${'*' * username.length}@$domain';
    }
    
    return '${username[0]}${'*' * (username.length - 2)}${username[username.length - 1]}@$domain';
  }

  // Enmascarar teléfono
  static String enmascararTelefono(String telefono) {
    if (telefono.length < 4) return telefono;
    return '${'*' * (telefono.length - 4)}${telefono.substring(telefono.length - 4)}';
  }
}