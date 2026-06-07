import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class LocalisationPrise extends StatefulWidget {
  final void Function(double lat, double lng, String adresse)
  onLocalisationSelectionnee;

  const LocalisationPrise({
    super.key,
    required this.onLocalisationSelectionnee,
  });

  @override
  State<LocalisationPrise> createState() => _LocalisationPriseState();
}

class _LocalisationPriseState extends State<LocalisationPrise> {
  double? _latitude;
  double? _longitude;
  String? _adresse;
  bool _chargement = false;

  // Obtenir la position GPS et l'adresse
  Future<void> _obtenirLocalisation() async {
    setState(() => _chargement = true);

    // Vérifier et demander les permissions
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      setState(() => _chargement = false);
      return;
    }

    // Obtenir la position actuelle
    final position = await Geolocator.getCurrentPosition();

    // Convertir les coordonnées en adresse lisible
    final placemarks = await placemarkFromCoordinates(
      position.latitude,
      position.longitude,
    );

    final adresse = '${placemarks[0].locality}, ${placemarks[0].country}';

    setState(() {
      _latitude = position.latitude;
      _longitude = position.longitude;
      _adresse = adresse;
      _chargement = false;
    });

    widget.onLocalisationSelectionnee(_latitude!, _longitude!, _adresse!);
  }

  @override
  Widget build(BuildContext context) {
    // Affiche un indicateur de chargement
    if (_chargement) {
      return const Center(child: CircularProgressIndicator());
    }

    // Affiche la mini-carte si position disponible
    if (_latitude != null && _longitude != null) {
      return Column(
        children: [
          SizedBox(
            height: 180,
            child: GoogleMap(
              initialCameraPosition: CameraPosition(
                target: LatLng(_latitude!, _longitude!),
                zoom: 14,
              ),
              markers: {
                Marker(
                  markerId: const MarkerId('position'),
                  position: LatLng(_latitude!, _longitude!),
                ),
              },
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _adresse ?? '',
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.grey),
          ),
        ],
      );
    }

    // Affiche le bouton par défaut
    return TextButton.icon(
      onPressed: _obtenirLocalisation,
      icon: const Icon(Icons.location_on),
      label: const Text('Obtenir ma localisation'),
    );
  }
}
