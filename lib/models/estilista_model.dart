class Estilista {
  final String id;
  final String nombre;
  final String experiencia;
  final String foto;
  final double precio;
  final String especialidad;

  Estilista({
    required this.id,
    required this.nombre,
    required this.experiencia,
    required this.foto,
    required this.precio,
    required this.especialidad,
  });

  // Convertir de JSON a Estilista
  factory Estilista.fromJson(Map<String, dynamic> json) {
    return Estilista(
      id: json['id'] ?? '',
      nombre: json['nombre'] ?? '',
      experiencia: json['experiencia'] ?? '',
      foto: json['foto'] ?? '',
      precio: (json['precio'] ?? 0).toDouble(),
      especialidad: json['especialidad'] ?? '',
    );
  }
}