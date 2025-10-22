import 'package:flutter/material.dart';
import '../models/cita_model.dart';
import '../services/appointment_service.dart';
import '../services/security_service.dart';

class AppointmentsScreen extends StatefulWidget {
  const AppointmentsScreen({super.key});

  @override
  State<AppointmentsScreen> createState() => _AppointmentsScreenState();
}

class _AppointmentsScreenState extends State<AppointmentsScreen> {
  List<Cita> _citas = [];

  @override
  void initState() {
    super.initState();
    _cargarCitas();
  }

  void _cargarCitas() {
    setState(() {
      _citas = AppointmentService.obtenerCitas();
    });
  }

  void _eliminarCita(String id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmar Eliminación'),
        content: const Text('¿Está seguro de eliminar esta cita?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              AppointmentService.eliminarCita(id);
              _cargarCitas();
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Cita eliminada'),
                  backgroundColor: Colors.red,
                ),
              );
            },
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }

  void _mostrarDetallesCita(Cita cita) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Detalles de la Cita'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Servicio: ${cita.servicio}'),
              Text('Fecha: ${cita.fechaFormateada}'),
              Text('Hora: ${cita.horaFormateada}'),
              Text('Precio: Bs.${cita.precio}'),
              const SizedBox(height: 10),
              const Text(
                'Datos de Contacto (Enmascarados):',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('Nombre: ${cita.nombreUsuario}'),
              Text('Correo: ${SecurityService.enmascararEmail(cita.correoUsuario)}'),
              Text('Teléfono: ${SecurityService.enmascararTelefono(cita.telefonoUsuario)}'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Citas Agendadas'),
      ),
      body: _citas.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.calendar_today, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'No hay citas agendadas',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                ],
              ),
            )
          : ListView.builder(
              itemCount: _citas.length,
              itemBuilder: (context, index) {
                final cita = _citas[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    leading: const Icon(Icons.calendar_today, color: Colors.pink),
                    title: Text(cita.servicio),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Fecha: ${cita.fechaFormateada}'),
                        Text('Hora: ${cita.horaFormateada}'),
                        Text('Precio: Bs.${cita.precio}'),
                      ],
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.visibility, color: Colors.blue),
                          onPressed: () => _mostrarDetallesCita(cita),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _eliminarCita(cita.id),
                        ),
                      ],
                    ),
                    onTap: () {
                      // OnTap para ver detalles rápidos
                      _mostrarDetallesCita(cita);
                    },
                    onLongPress: () {
                      // Long press para opción rápida de eliminar
                      _eliminarCita(cita.id);
                    },
                  ),
                );
              },
            ),
    );
  }
}