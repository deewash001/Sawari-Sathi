import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari_saathi/view_model/documents_event.dart';
import 'package:sawari_saathi/view_model/documents_state.dart';

const List<VehicleDocument> _initialDocuments = <VehicleDocument>[
  VehicleDocument(
    name: 'Vehicle tax',
    vehicle: 'Toyota Hilux',
    expiryDate: '28 Nov 2026',
    status: 'Expired',
    label: 'Expired',
  ),
  VehicleDocument(
    name: 'Insurance',
    vehicle: 'Yamaha FZ V2',
    expiryDate: '2 Dec 2026',
    status: 'Expiring Soon',
    label: '12 days left',
  ),
  VehicleDocument(
    name: 'Blue book',
    vehicle: 'Yamaha FZ V2',
    expiryDate: '2 Dec 2026',
    status: 'Valid',
    label: 'Valid',
  ),
  VehicleDocument(
    name: 'Insurance',
    vehicle: 'Toyota Hilux',
    expiryDate: '28 Nov 2026',
    status: 'Valid',
    label: 'Valid',
  ),
];

class DocumentsBloc extends Bloc<DocumentsEvent, DocumentsState> {
  DocumentsBloc() : super(const DocumentsState(documents: _initialDocuments)) {
    on<DocumentsVehicleChanged>(_onVehicleChanged);
    on<DocumentsStatusChanged>(_onStatusChanged);
  }

  void _onVehicleChanged(
    DocumentsVehicleChanged event,
    Emitter<DocumentsState> emit,
  ) {
    emit(state.copyWith(vehicle: event.vehicle));
  }

  void _onStatusChanged(
    DocumentsStatusChanged event,
    Emitter<DocumentsState> emit,
  ) {
    emit(state.copyWith(status: event.status));
  }
}
