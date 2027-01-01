import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../models/film_location.dart';
import '../services/osm_geocoding_service.dart';
import '../theme/app_colors.dart';

class PickedFilmLocation {
  final String address;
  final double latitude;
  final double longitude;

  const PickedFilmLocation({
    required this.address,
    required this.latitude,
    required this.longitude,
  });
}

class MapPickerPage extends StatefulWidget {
  final List<FilmLocation> existingLocations;

  const MapPickerPage({super.key, required this.existingLocations});

  @override
  State<MapPickerPage> createState() => _MapPickerPageState();
}

class _MapPickerPageState extends State<MapPickerPage> {
  final OsmGeocodingService _geocoding = OsmGeocodingService();
  PickedFilmLocation? _selectedLocation;
  bool _isLoadingAddress = false;
  String? _error;

  Future<void> _selectPoint(LatLng point) async {
    if (_isLoadingAddress) return;
    setState(() {
      _isLoadingAddress = true;
      _selectedLocation = null;
      _error = null;
    });

    try {
      final address = await _geocoding.reverseGeocode(
        latitude: point.latitude,
        longitude: point.longitude,
      );
      if (!mounted) return;
      setState(() {
        _selectedLocation = PickedFilmLocation(
          address: address,
          latitude: point.latitude,
          longitude: point.longitude,
        );
      });
    } catch (error) {
      if (!mounted) return;
      setState(() => _error = error.toString());
    } finally {
      if (mounted) setState(() => _isLoadingAddress = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final initialCenter = widget.existingLocations.isEmpty
        ? const LatLng(-6.2, 106.8)
        : LatLng(
            widget.existingLocations.first.latitude,
            widget.existingLocations.first.longitude,
          );

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Pilih Lokasi Film'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: Stack(
        children: [
          FlutterMap(
            options: MapOptions(
              initialCenter: initialCenter,
              initialZoom: widget.existingLocations.isEmpty ? 5 : 13,
              onTap: (_, point) => _selectPoint(point),
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.mymovielist',
              ),
              MarkerLayer(
                markers: [
                  for (final location in widget.existingLocations)
                    Marker(
                      point: LatLng(location.latitude, location.longitude),
                      width: 40,
                      height: 48,
                      child: const Icon(
                        Icons.location_on,
                        color: AppColors.primary,
                        size: 40,
                      ),
                    ),
                  if (_selectedLocation case final selected?)
                    Marker(
                      point: LatLng(selected.latitude, selected.longitude),
                      width: 44,
                      height: 52,
                      child: const Icon(
                        Icons.location_on,
                        color: Colors.red,
                        size: 44,
                      ),
                    ),
                ],
              ),
            ],
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: SafeArea(
              minimum: const EdgeInsets.all(12),
              child: Card(
                color: AppColors.surface,
                surfaceTintColor: Colors.transparent,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (_isLoadingAddress)
                        const LinearProgressIndicator(
                          color: AppColors.primary,
                        ),
                      if (_error case final error?)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text(
                            error,
                            style: const TextStyle(color: Colors.red),
                          ),
                        ),
                      Text(
                        _selectedLocation?.address ??
                            'Ketuk peta untuk memilih titik.',
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (_selectedLocation case final selected?) ...[
                        const SizedBox(height: 4),
                        Text(
                          '${selected.latitude.toStringAsFixed(6)}, '
                          '${selected.longitude.toStringAsFixed(6)}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                      const SizedBox(height: 8),
                      const Text(
                        'Peta © OpenStreetMap contributors',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 11),
                      ),
                      const SizedBox(height: 8),
                      FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: _selectedLocation == null
                            ? null
                            : () =>
                                  Navigator.of(context).pop(_selectedLocation),
                        icon: const Icon(Icons.check),
                        label: const Text('Gunakan lokasi ini'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
