import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sawari_saathi/theme/app_theme.dart';
import 'package:sawari_saathi/view_model/documents_bloc.dart';
import 'package:sawari_saathi/view_model/documents_event.dart';
import 'package:sawari_saathi/view_model/documents_state.dart';
import 'package:sawari_saathi/widgets/app_inputs.dart';

const List<String> _vehicleFilters = <String>[
  'All vehicles',
  'Toyota Hilux',
  'Yamaha FZ V2',
];
const List<String> _statusFilters = <String>[
  'All statuses',
  'Valid',
  'Expiring Soon',
  'Expired',
];

class DocumentsTab extends StatelessWidget {
  const DocumentsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<DocumentsBloc>(
      create: (_) => DocumentsBloc(),
      child: const _DocumentsView(),
    );
  }
}

class _DocumentsView extends StatelessWidget {
  const _DocumentsView();

  Color _tagColor(String status) {
    if (status == 'Valid') {
      return const Color(0xFF8FD18F);
    } else if (status == 'Expiring Soon') {
      return const Color(0xFFDCD93A);
    }
    return const Color(0xFFE8A9A9);
  }

  Color _tagTextColor(String status) {
    if (status == 'Valid') {
      return darkGreen;
    } else if (status == 'Expiring Soon') {
      return const Color(0xFF5F5F00);
    }
    return const Color(0xFFC0392B);
  }

  Widget _buildCountBox(String label, int count) {
    return Container(
      height: 72,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.black, width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(label, maxLines: 2, style: const TextStyle(fontSize: 9.5)),
          const Spacer(),
          Text(
            count.toString().padLeft(2, '0'),
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentItem(VehicleDocument doc) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.black26)),
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  doc.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${doc.vehicle}  ${doc.expiryDate}',
                  style: const TextStyle(fontSize: 11, color: Colors.black54),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: _tagColor(doc.status),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: Colors.black54),
            ),
            child: Text(
              doc.label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: _tagTextColor(doc.status),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DocumentsBloc, DocumentsState>(
      builder: (BuildContext context, DocumentsState state) {
        final List<VehicleDocument> documents = state.visibleDocuments;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const PageHeader(
                smallText: 'Ready for the road',
                title: 'Documents & reminders',
                subtitle: 'Less paperwork stress. More peace of mind',
              ),
              const SizedBox(height: 20),
              Row(
                children: <Widget>[
                  Expanded(
                    child: _buildCountBox(
                      'Documents stored',
                      state.documents.length,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildCountBox(
                      'Valid documents',
                      state.countStatus('Valid'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildCountBox(
                      'Expiring soon',
                      state.countStatus('Expiring Soon'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildCountBox(
                      'Expired Document',
                      state.countStatus('Expired'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.black, width: 1.2),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Your documents library',
                      style: headingStyle.copyWith(fontSize: 15),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: AppDropdown(
                            value: state.vehicle,
                            items: _vehicleFilters,
                            onChanged: (String vehicle) {
                              context.read<DocumentsBloc>().add(
                                DocumentsVehicleChanged(vehicle),
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: AppDropdown(
                            value: state.status,
                            items: _statusFilters,
                            onChanged: (String status) {
                              context.read<DocumentsBloc>().add(
                                DocumentsStatusChanged(status),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    if (documents.isEmpty)
                      const Padding(
                        padding: EdgeInsets.all(16),
                        child: Center(child: Text('No documents found')),
                      )
                    else
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: documents.length,
                        itemBuilder: (BuildContext context, int index) {
                          return _buildDocumentItem(documents[index]);
                        },
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
