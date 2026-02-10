/// Contrato para la sesión de usuario.
/// Permite que los módulos accedan a la información del usuario logueado
/// sin depender de la implementación concreta del Portal.
abstract class IUserSession {
  /// Devuelve true si hay una sesión activa.
  bool get estaLogueado;

  /// Devuelve el token de autenticación actual (si existe).
  String? get token;

  /// Devuelve información básica del usuario logueado.
  UserData? get usuario;

  /// Cierra la sesión actual.
  Future<void> logout();
}

/// DTO (Data Transfer Object) opaco para transportar datos del usuario
/// sin acoplarse a la clase Usuario del Portal.
class UserData {
  final String nombre;
  final String apellido;
  final String email;
  final int? idOrganismo;
  final String? nombreOrganismo; // Opcional, por si se necesita mostrar
  final List<String> roles; // Opcional, lista de roles o permisos simplificada

  const UserData({
    required this.nombre,
    required this.apellido,
    required this.email,
    this.idOrganismo,
    this.nombreOrganismo,
    this.roles = const [],
  });
  
  String get nombreCompleto => '$nombre $apellido';
}
