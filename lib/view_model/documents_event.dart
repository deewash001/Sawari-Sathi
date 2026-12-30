abstract class DocumentsEvent {
  const DocumentsEvent();
}

class DocumentsVehicleChanged extends DocumentsEvent {
  const DocumentsVehicleChanged(this.vehicle);

  final String vehicle;
}

class DocumentsStatusChanged extends DocumentsEvent {
  const DocumentsStatusChanged(this.status);

  final String status;
}
