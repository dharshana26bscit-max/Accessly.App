import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../../core/theme/app_theme.dart';
import '../../services/location_service.dart';

class _NearbyPlace {
  final String name;
  final String category;
  final String features;
  final double lat;
  final double lng;

  const _NearbyPlace({
    required this.name,
    required this.category,
    required this.features,
    required this.lat,
    required this.lng,
  });
}

class NearbyLocationScreen extends StatefulWidget {
  const NearbyLocationScreen({super.key});

  @override
  State<NearbyLocationScreen> createState() => _NearbyLocationScreenState();
}

class _NearbyLocationScreenState extends State<NearbyLocationScreen> {
  final _locationService = LocationService();
  Position? _position;
  bool _isLoading = false;
  String? _statusMessage;

  static const List<_NearbyPlace> _places = [
    _NearbyPlace(
      name: 'Central Library',
      category: 'Wheelchair Access',
      features: 'Ramp, elevator, tactile entrance',
      lat: 11.0168,
      lng: 76.9558,
    ),
    _NearbyPlace(
      name: 'City General Hospital',
      category: 'Public Facilities',
      features: 'Reserved parking, accessible restrooms',
      lat: 11.0046,
      lng: 76.9616,
    ),
    _NearbyPlace(
      name: 'Metro Station North',
      category: 'Elevators',
      features: 'Braille lift buttons, audio alerts',
      lat: 11.0283,
      lng: 76.9665,
    ),
    _NearbyPlace(
      name: 'RS Puram Plaza',
      category: 'Parking',
      features: 'Step-free footpaths, 6 blue bays',
      lat: 11.0089,
      lng: 76.9498,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _detectLocation();
  }

  Future<void> _detectLocation() async {
    setState(() {
      _isLoading = true;
      _statusMessage = null;
    });

    try {
      final pos = await _locationService.getCurrentPosition();
      if (!mounted) return;
      setState(() {
        _position = pos;
        _statusMessage = pos == null
            ? 'Location permission denied or GPS disabled. Showing nearby defaults.'
            : null;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _statusMessage = 'Unable to read GPS right now. Showing nearby defaults.';
      });
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nearby Accessibility'),
        actions: [
          IconButton(
            tooltip: 'Refresh GPS location',
            onPressed: _isLoading ? null : _detectLocation,
            icon: const Icon(Icons.my_location_rounded),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppTheme.primaryBlue, AppTheme.royalBlue],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppTheme.pureWhite.withValues(alpha: 0.18),
                      shape: BoxShape.circle,
                    ),
                    child: _isLoading
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                AppTheme.pureWhite,
                              ),
                            ),
                          )
                        : const Icon(
                            Icons.gps_fixed_rounded,
                            color: AppTheme.pureWhite,
                          ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _position != null
                              ? 'GPS Location Active'
                              : 'Detecting Nearby Area',
                          style: const TextStyle(
                            color: AppTheme.pureWhite,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _position != null
                              ? '${_position!.latitude.toStringAsFixed(4)}, ${_position!.longitude.toStringAsFixed(4)}'
                              : (_statusMessage ?? 'Searching for GPS signal...'),
                          style: TextStyle(
                            color: AppTheme.pureWhite.withValues(alpha: 0.9),
                            fontSize: 12.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Accessible Places Near You',
              style: TextStyle(
                color: AppTheme.deepNavy,
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            ..._places.map((place) {
              final distance = _position != null
                  ? '${_locationService.distanceInKm(
                        startLat: _position!.latitude,
                        startLng: _position!.longitude,
                        endLat: place.lat,
                        endLng: place.lng,
                      ).toStringAsFixed(1)} km'
                  : 'Nearby';
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Card(
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(14),
                    leading: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: AppTheme.skyTint,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.location_on_rounded,
                        color: AppTheme.primaryBlue,
                      ),
                    ),
                    title: Text(
                      place.name,
                      style: const TextStyle(
                        color: AppTheme.deepNavy,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        '${place.category} • ${place.features}',
                        style: const TextStyle(
                          color: AppTheme.mutedText,
                          fontSize: 12.5,
                        ),
                      ),
                    ),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.skyTint,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        distance,
                        style: const TextStyle(
                          color: AppTheme.primaryBlue,
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
