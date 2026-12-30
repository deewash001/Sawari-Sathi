class VehicleDocument {
  const VehicleDocument({
    required this.name,
    required this.vehicle,
    required this.expiryDate,
    required this.status,
    required this.label,
  });

  final String name;
  final String vehicle;
  final String expiryDate;
  final String status; // Valid, Expiring Soon or Expired
  final String label; // text inside the tag
}

class DocumentsState {
  const DocumentsState({
    required this.documents,
    this.vehicle = 'All vehicles',
    this.status = 'All statuses',
  });

  final List<VehicleDocument> documents;
  final String vehicle;
  final String status;

  List<VehicleDocument> get visibleDocuments {
    return documents.where((VehicleDocument doc) {
      final bool vehicleOk =
          vehicle == 'All vehicles' || doc.vehicle == vehicle;
      final bool statusOk = status == 'All statuses' || doc.status == status;
      return vehicleOk && statusOk;
    }).toList();
  }

  int countStatus(String wantedStatus) {
    return documents
        .where((VehicleDocument doc) => doc.status == wantedStatus)
        .length;
  }

  DocumentsState copyWith({String? vehicle, String? status}) {
    return DocumentsState(
      documents: documents,
      vehicle: vehicle ?? this.vehicle,
      status: status ?? this.status,
    );
  }
}
