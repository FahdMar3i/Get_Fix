import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:get_fix/features/customer/request_status/view_models/request_status_cubit/request_status_cubit.dart';
import 'package:get_fix/features/customer/request_status/view_models/request_status_cubit/request_status_state.dart';

class RequestStatusMap extends StatefulWidget {
  final bool isHeader;
  const RequestStatusMap({super.key, this.isHeader = false});

  @override
  State<RequestStatusMap> createState() => _RequestStatusMapState();
}

class _RequestStatusMapState extends State<RequestStatusMap> {
  late final MapController _mapController;

  @override
  void initState() {
    super.initState();
    _mapController = MapController();
  }

  @override
  void dispose() {
    _mapController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<RequestStatusCubit, RequestStatusState>(
      listenWhen: (previous, current) {
        if (current is RequestStatusAssigned && previous is RequestStatusAssigned) {
          return current.details.lat != previous.details.lat ||
              current.details.lng != previous.details.lng;
        }
        return false;
      },
      listener: (context, state) {
        if (state is RequestStatusAssigned && state.details.lat != null && state.details.lng != null) {
          _mapController.move(LatLng(state.details.lat!, state.details.lng!), 15);
        }
      },
      child: Container(
        height: widget.isHeader ? 400 : 250,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: widget.isHeader ? null : BorderRadius.circular(24),
        ),
        child: BlocBuilder<RequestStatusCubit, RequestStatusState>(
          builder: (context, state) {
            LatLng? technicianPos;

            if (state is RequestStatusAssigned) {
              if (state.details.lat != null && state.details.lng != null) {
                technicianPos = LatLng(state.details.lat!, state.details.lng!);
              }
            }

            return ClipRRect(
              borderRadius: widget.isHeader ? BorderRadius.zero : BorderRadius.circular(24),
              child: FlutterMap(
                mapController: _mapController,
                options: MapOptions(
                  initialCenter: technicianPos ?? const LatLng(30.0444, 31.2357),
                  initialZoom: 15.0,
                ),
                children: [
                  TileLayer(
                    urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName: 'com.getfix.app',
                  ),
                  MarkerLayer(
                    markers: [
                      if (technicianPos != null)
                        Marker(
                          point: technicianPos,
                          width: 140,
                          height: 60,
                          child: _buildTechnicianMarker(
                            state is RequestStatusAssigned ? state.details.assignedTechnicianName : null,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildTechnicianMarker(String? name) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Text(
            name ?? "Technician",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const Icon(Icons.location_on, color: Colors.blue, size: 30),
      ],
    );
  }
}
