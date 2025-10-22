import '../models/estilista_model.dart';

class ApiService {
  // Simulación de llamada API con delay
  static Future<List<Estilista>> obtenerEstilistas() async {
    await Future.delayed(const Duration(seconds: 1)); // Simula delay de red
    
    // Datos mock que simulan respuesta de API
    final datosMock = [
    {
      'id': '1',
      'nombre': 'Laura Flores',
      'experiencia': '5 años',
      'foto': 'assets/laura.png',  // ← Cambiar a PNG
      'precio': 80,
      'especialidad': 'Corte y Color'
    },
    {
      'id': '2',
      'nombre': 'Sofía Camacho', 
      'experiencia': '3 años',
      'foto': 'assets/sofia.png',  // ← Cambiar a PNG
      'precio': 65,
      'especialidad': 'Manicure'
    },
    {
      'id': '3',
      'nombre': 'Camila Mamani',
      'experiencia': '6 años',
      'foto': 'assets/camila.png',  // ← Cambiar a PNG
      'precio': 90,
      'especialidad': 'Maquillaje'
    },
  ];

    return datosMock.map((json) => Estilista.fromJson(json)).toList();
  }

  // Simulación de envío de datos a API
  static Future<bool> enviarCita(Map<String, dynamic> datosCita) async {
    await Future.delayed(const Duration(seconds: 2)); // Simula delay de red
    print('Cita enviada a API: $datosCita');
    return true; // Simula éxito
  }
}