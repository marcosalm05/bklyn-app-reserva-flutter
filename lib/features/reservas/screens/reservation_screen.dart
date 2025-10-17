import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/providers/app_providers.dart';
import '../../../../data/models/branch_model.dart';
import '../../../../data/models/reservation_model.dart';
import '../../../core/theme/app_theme.dart';

class ReservationScreen extends ConsumerStatefulWidget {
  final Branch branch;

  const ReservationScreen({super.key, required this.branch});

  @override
  ConsumerState<ReservationScreen> createState() => _ReservationScreenState();
}

class _ReservationScreenState extends ConsumerState<ReservationScreen> {
  final _formKey = GlobalKey<FormBuilderState>();
  final _horarios = [
    '13:00',
    '14:00',
    '15:00',
    '16:00',
    '17:00',
    '18:00',
    '19:00',
    '20:00',
    '21:00',
    '22:00',
  ];

  String? _requiredValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Este campo es obligatorio';
    }
    return null;
  }

  String? _emailValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'El email es requerido';
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Ingrese un email válido';
    }
    return null;
  }

  String? _phoneValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'El teléfono es requerido';
    }
    final phoneRegex = RegExp(r'^\+?[0-9]{7,15}$');
    if (!phoneRegex.hasMatch(value)) {
      return 'Ingresa un teléfono válido';
    }
    return null;
  }

  Future<void> _sendToWhatsApp(Reservation reservation) async {
    final phone = widget.branch.phone.replaceAll(RegExp(r'[^0-9]'), '');
    final message =
        '''
*Nueva Reserva en Brooklyn*
Sucursal: ${widget.branch.name}
Nombre: ${reservation.nombre} ${reservation.apellido}
Email: ${reservation.email}
Teléfono: ${reservation.telefono}
Fecha: ${DateFormat('dd-MM-yyyy').format(reservation.fecha)}
Hora: ${reservation.horario}
Personas: ${reservation.cantidad}
Mensaje: ${reservation.adicionales}
''';

    final url = 'https://wa.me/$phone?text=${Uri.encodeComponent(message)}';

    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('No se pudo abrir WhatsApp')));
    }
  }

  void _submitForm() {
    if (_formKey.currentState?.saveAndValidate() ?? false) {
      final formData = _formKey.currentState!.value;

      final reservation = Reservation(
        branchId: widget.branch.id,
        nombre: formData['nombre'],
        apellido: formData['apellido'],
        email: formData['email'],
        telefono: formData['telefono'],
        fecha: formData['fecha'],
        horario: formData['horario'],
        cantidad: formData['cantidad'],
        adicionales: formData['adicionales'] ?? '',
      );

      // Guardar en el provider
      ref.read(reservationProvider.notifier).setReservation(reservation);

      // Enviar por WhatsApp
      _sendToWhatsApp(reservation);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Reserva - ${widget.branch.name}')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: FormBuilder(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Información de la sucursal
              _BranchInfo(branch: widget.branch),
              const SizedBox(height: 24),

              // Formulario
              Text(
                'Información de Reserva',
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              const SizedBox(height: 16),

              // Nombre y Apellido
              Row(
                children: [
                  Expanded(
                    child: FormBuilderTextField(
                      name: 'nombre',
                      decoration: const InputDecoration(
                        labelText: 'Nombre',
                        prefixIcon: Icon(Icons.person),
                      ),
                      validator: _requiredValidator,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: FormBuilderTextField(
                      name: 'apellido',
                      decoration: const InputDecoration(labelText: 'Apellido'),
                      validator: _requiredValidator,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Email
              FormBuilderTextField(
                name: 'email',
                decoration: const InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.email),
                ),
                validator: _emailValidator,
              ),
              const SizedBox(height: 16),

              // Teléfono
              FormBuilderTextField(
                name: 'telefono',
                decoration: const InputDecoration(
                  labelText: 'Teléfono',
                  prefixIcon: Icon(Icons.phone),
                ),
                keyboardType: TextInputType.phone,
                validator: _phoneValidator,
              ),
              const SizedBox(height: 16),

              // Fecha y Hora
              Row(
                children: [
                  Expanded(
                    child: FormBuilderDateTimePicker(
                      name: 'fecha',
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(const Duration(days: 365)),
                      inputType: InputType.date,
                      format: DateFormat('dd/MM/yyyy'),
                      decoration: const InputDecoration(
                        labelText: 'Fecha',
                        prefixIcon: Icon(Icons.calendar_today),
                      ),
                      validator: (value) {
                        if (value == null) {
                          return 'La fecha es obligatoria';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: FormBuilderDropdown(
                      name: 'horario',
                      decoration: const InputDecoration(
                        labelText: 'Horario',
                        prefixIcon: Icon(Icons.schedule),
                      ),
                      items: _horarios
                          .map(
                            (horario) => DropdownMenuItem(
                              value: horario,
                              child: Text(horario),
                            ),
                          )
                          .toList(),
                      validator: (value) {
                        if (value == null) return 'Selecciona un horario';
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Cantidad de personas
              FormBuilderSlider(
                name: 'cantidad',
                min: 1,
                max: 20,
                initialValue: 2,
                divisions: 19,
                label: 'Personas: {value}',
                decoration: const InputDecoration(
                  labelText: 'Cantidad de Personas',
                  prefixIcon: Icon(Icons.group),
                ),
              ),
              const SizedBox(height: 16),

              // Mensaje adicional
              FormBuilderTextField(
                name: 'adicionales',
                decoration: const InputDecoration(
                  labelText: 'Mensaje adicional (opcional)',
                  prefixIcon: Icon(Icons.message),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 32),

              // Botón de enviar
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: BklynColors.green,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'Confirmar Reserva por WhatsApp',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BranchInfo extends StatelessWidget {
  final Branch branch;

  const _BranchInfo({required this.branch});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: CachedNetworkImage(
                imageUrl: branch.image,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    branch.name,
                    style: Theme.of(
                      context,
                    ).textTheme.headlineLarge?.copyWith(fontSize: 18),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    branch.address,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    branch.hours,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.copyWith(color: BklynColors.beige),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
