import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/branch_model.dart';
import '../../data/models/reservation_model.dart';

// Mock data - en producción esto vendría de una API
final branchesProvider = FutureProvider<List<Branch>>((ref) async {
  await Future.delayed(const Duration(seconds: 1)); // Simular carga
  return [
    Branch(
      id: '1',
      name: 'Brooklyn Polanco',
      image: 'https://ejemplo.com/polanco.jpg',
      address: 'Av. Ejemplo 123, Polanco',
      phone: '+52 55 1234 5678',
      hours: 'Lun-Dom: 13:00 - 23:00',
      specialties: ['Cortes premium', 'Mariscos frescos'],
      foodImages: ['https...', 'https...'],
      drinkImages: ['https...', 'https...'],
      menuPdfUrl: 'https://ejemplo.com/menu-polanco.pdf',
    ),
    // Más sucursales...
  ];
});

// Provider para la reserva actual
class ReservationNotifier extends StateNotifier<Reservation?> {
  ReservationNotifier() : super(null);

  void setReservation(Reservation reservation) {
    state = reservation;
  }

  void clear() {
    state = null;
  }
}

final reservationProvider = StateNotifierProvider<ReservationNotifier, Reservation?>((ref) {
  return ReservationNotifier();
});