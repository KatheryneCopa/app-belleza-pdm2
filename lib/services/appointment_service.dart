import '../models/cita_model.dart';

class AppointmentService {
  static final List<Cita> _citas = [];

  static List<Cita> obtenerCitas() {
    return List<Cita>.from(_citas);
  }

  static void agregarCita(Cita cita) {
    _citas.add(cita);
  }

  static void eliminarCita(String id) {
    _citas.removeWhere((cita) => cita.id == id);
  }

  static Cita? obtenerCitaPorId(String id) {
    try {
      return _citas.firstWhere((cita) => cita.id == id);
    } catch (e) {
      return null;
    }
  }
}