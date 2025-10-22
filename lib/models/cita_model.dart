import 'package:flutter/material.dart';

class Cita {
  final String id;
  final String nombreUsuario;
  final String correoUsuario;
  final String telefonoUsuario;
  final String direccionUsuario;
  final String servicio;
  final String estilistaId;
  final DateTime fecha;
  final TimeOfDay hora;
  final double precio;
  final DateTime fechaCreacion;

  Cita({
    required this.id,
    required this.nombreUsuario,
    required this.correoUsuario,
    required this.telefonoUsuario,
    required this.direccionUsuario,
    required this.servicio,
    required this.estilistaId,
    required this.fecha,
    required this.hora,
    required this.precio,
    required this.fechaCreacion,
  });

  // Método para formatear fecha y hora
  String get fechaFormateada => '${fecha.day}/${fecha.month}/${fecha.year}';
  String get horaFormateada => '${hora.hour}:${hora.minute.toString().padLeft(2, '0')}';
}