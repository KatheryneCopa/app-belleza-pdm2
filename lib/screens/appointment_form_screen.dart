import 'package:flutter/material.dart';
import '../models/estilista_model.dart';
import '../models/cita_model.dart';
import '../services/api_service.dart';
import '../services/security_service.dart';
import '../services/appointment_service.dart';

class AppointmentFormScreen extends StatefulWidget {
  final Estilista estilista;

  const AppointmentFormScreen({super.key, required this.estilista});

  @override
  State<AppointmentFormScreen> createState() => _AppointmentFormScreenState();
}

class _AppointmentFormScreenState extends State<AppointmentFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _correoController = TextEditingController();
  final TextEditingController _telefonoController = TextEditingController();
  final TextEditingController _direccionController = TextEditingController();

  TimeOfDay? _horaPreferida;
  DateTime? _fechaCita;
  bool _enviando = false;

  final List<String> _servicios = [
    'Corte de Cabello',
    'Manicure',
    'Maquillaje en casa',
    'Pedicure',
    'Tratamiento Facial',
  ];

  String _servicioSeleccionado = 'Corte de Cabello';

  Future<void> _seleccionarFecha() async {
    final DateTime? fechaSeleccionada = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 60)),
    );
    
    if (fechaSeleccionada != null) {
      setState(() {
        _fechaCita = fechaSeleccionada;
      });
    }
  }

  Future<void> _seleccionarHora() async {
    final TimeOfDay? horaSeleccionada = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    
    if (horaSeleccionada != null) {
      setState(() {
        _horaPreferida = horaSeleccionada;
      });
    }
  }

  Future<void> _agendarCita() async {
    if (!_formKey.currentState!.validate()) return;
    if (_fechaCita == null || _horaPreferida == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor seleccione fecha y hora'),
        ),
      );
      return;
    }

    setState(() {
      _enviando = true;
    });

    // Simular envío a API
    final citaData = {
      'nombre': _nombreController.text,
      'correo': _correoController.text,
      'telefono': _telefonoController.text,
      'servicio': _servicioSeleccionado,
      'estilista': widget.estilista.nombre,
      'fecha': _fechaCita.toString(),
      'hora': _horaPreferida.toString(),
    };

    final exito = await ApiService.enviarCita(citaData);

    setState(() {
      _enviando = false;
    });

    if (exito) {
      // Guardar localmente
      final nuevaCita = Cita(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        nombreUsuario: _nombreController.text,
        correoUsuario: _correoController.text,
        telefonoUsuario: _telefonoController.text,
        direccionUsuario: _direccionController.text,
        servicio: _servicioSeleccionado,
        estilistaId: widget.estilista.id,
        fecha: _fechaCita!,
        hora: _horaPreferida!,
        precio: widget.estilista.precio,
        fechaCreacion: DateTime.now(),
      );

      AppointmentService.agregarCita(nuevaCita);

      // Mostrar confirmación
      _mostrarConfirmacion();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Error al agendar la cita'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _mostrarConfirmacion() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cita Agendada'),
        content: Text(
          'Su cita con ${widget.estilista.nombre} '
          'para $_servicioSeleccionado ha sido agendada exitosamente.\n\n'
          'Precio: Bs.${widget.estilista.precio}',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Cerrar diálogo
              Navigator.pop(context); // Volver al home
            },
            child: const Text('Aceptar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Agendar con ${widget.estilista.nombre}'),
      ),
      body: _enviando
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: ListView(
                  children: [
                    // Información del estilista
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Estilista Seleccionado:',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text('Nombre: ${widget.estilista.nombre}'),
                            Text('Experiencia: ${widget.estilista.experiencia}'),
                            Text('Especialidad: ${widget.estilista.especialidad}'),
                            Text(
                              'Precio: Bs.${widget.estilista.precio}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.pink,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Campos del formulario
                    TextFormField(
                      controller: _nombreController,
                      decoration: const InputDecoration(
                        labelText: 'Nombre Completo',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Por favor ingrese su nombre';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    TextFormField(
                      controller: _correoController,
                      decoration: const InputDecoration(
                        labelText: 'Correo Electrónico',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Por favor ingrese su correo';
                        }
                        if (!SecurityService.validarEmail(value)) {
                          return 'Ingrese un correo válido';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    TextFormField(
                      controller: _telefonoController,
                      decoration: const InputDecoration(
                        labelText: 'Teléfono',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.phone,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Por favor ingrese su teléfono';
                        }
                        if (!SecurityService.validarTelefono(value)) {
                          return 'Ingrese un teléfono válido';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    TextFormField(
                      controller: _direccionController,
                      decoration: const InputDecoration(
                        labelText: 'Dirección',
                        border: OutlineInputBorder(),
                      ),
                      maxLines: 2,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Por favor ingrese su dirección';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),

                    // Selección de servicio
                    const Text(
                      'Seleccione el servicio:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    ..._servicios.map((servicio) => RadioListTile<String>(
                          title: Text(servicio),
                          value: servicio,
                          groupValue: _servicioSeleccionado,
                          onChanged: (value) {
                            setState(() {
                              _servicioSeleccionado = value!;
                            });
                          },
                        )),
                    const SizedBox(height: 20),

                    // Selección de fecha y hora
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            _fechaCita == null
                                ? 'Fecha no seleccionada'
                                : 'Fecha: ${_fechaCita!.day}/${_fechaCita!.month}/${_fechaCita!.year}',
                          ),
                        ),
                        ElevatedButton(
                          onPressed: _seleccionarFecha,
                          child: const Text('Seleccionar Fecha'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            _horaPreferida == null
                                ? 'Hora no seleccionada'
                                : 'Hora: ${_horaPreferida!.format(context)}',
                          ),
                        ),
                        ElevatedButton(
                          onPressed: _seleccionarHora,
                          child: const Text('Seleccionar Hora'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),

                    // Botón de agendar
                    ElevatedButton(
                      onPressed: _agendarCita,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pink,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text(
                        'Agendar Cita',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}