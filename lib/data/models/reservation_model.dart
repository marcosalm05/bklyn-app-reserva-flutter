class Reservation {
  final String branchId;
  final String nombre;
  final String apellido;
  final String email;
  final String telefono;
  final DateTime fecha;
  final String horario;
  final int cantidad;
  final String adicionales;
  Reservation({
    required this.branchId,
    required this.nombre,
    required this.apellido,
    required this.email,
    required this.telefono,
    required this.fecha,
    required this.horario,
    required this.cantidad,
    required this.adicionales,
  });
}

