import 'dart:io';
import 'package:uuid/uuid.dart';

// Instance globale pour générer des identifiants uniques
const uuid = Uuid();

class Endroit {
  final String id;
  final String nom;
  final File image;
  final double? latitude;
  final double? longitude;
  final String? adresse;

  Endroit({
    required this.nom,
    required this.image,
    this.latitude,
    this.longitude,
    this.adresse,
  }) : id = uuid.v4();

  // Retourne true si les coordonnées GPS sont disponibles
  bool get aLocalisation => latitude != null && longitude != null;
}
