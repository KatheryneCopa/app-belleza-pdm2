import 'package:flutter/material.dart';
import '../models/estilista_model.dart';
import '../services/api_service.dart';
import '../services/security_service.dart';
import '../services/appointment_service.dart';
import 'appointment_form_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Estilista> _estilistas = [];
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _cargarEstilistas();
  }

  Future<void> _cargarEstilistas() async {
    try {
      final estilistas = await ApiService.obtenerEstilistas();
      setState(() {
        _estilistas = estilistas;
        _cargando = false;
      });
    } catch (e) {
      setState(() {
        _cargando = false;
      });
      _mostrarError('Error al cargar estilistas');
    }
  }

  void _mostrarError(String mensaje) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensaje),
        backgroundColor: Colors.red,
      ),
    );
  }

  void _navegarAFormulario(Estilista estilista) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AppointmentFormScreen(estilista: estilista),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Servicios de Belleza'),
        actions: [
          IconButton(
            icon: const Icon(Icons.security),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Seguridad de Datos'),
                  content: const Text(
                    'Tus datos están protegidos:\n\n'
                    '• Validación de entrada\n'
                    '• Enmascaramiento de información sensible\n'
                    '• Protección de datos personales',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Entendido'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Text(
                    'Nuestros Estilistas',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: _estilistas.length,
                    itemBuilder: (context, index) {
                      final estilista = _estilistas[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        child: GestureDetector(
                          onTap: () {
                            // OnTap simple
                            _navegarAFormulario(estilista);
                          },
                          onDoubleTap: () {
                            // OnDoubleTap para acción rápida
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: Text(estilista.nombre),
                                content: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Precio: Bs.${estilista.precio}'),
                                    Text('Especialidad: ${estilista.especialidad}'),
                                  ],
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: const Text('Cerrar'),
                                  ),
                                ],
                              ),
                            );
                          },
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: Colors.pink,
                              backgroundImage: AssetImage(estilista.foto),
                              child: estilista.foto.contains('assets/')
                                  ? null
                                  : Text(
                                      estilista.foto,
                                      style: const TextStyle(color: Colors.white),
                                    ),
                            ),
                            title: Text(estilista.nombre),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Experiencia: ${estilista.experiencia}'),
                                Text('Especialidad: ${estilista.especialidad}'),
                                Text('Precio: Bs.${estilista.precio}'),
                              ],
                            ),
                            trailing: const Icon(Icons.arrow_forward_ios),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}