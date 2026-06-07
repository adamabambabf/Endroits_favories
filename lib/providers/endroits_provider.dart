import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../modele/endroit.dart';

// Gestionnaire de la liste des endroits avec Riverpod v2
class EndroitsNotifier extends Notifier<List<Endroit>> {
  // État initial : liste vide
  @override
  List<Endroit> build() {
    return [];
  }

  // Ajouter un nouvel endroit en tête de liste
  void ajouterEndroit({
    required String nom,
    required File image,
    double? latitude,
    double? longitude,
    String? adresse,
  }) {
    final nouvelEndroit = Endroit(
      nom: nom,
      image: image,
      latitude: latitude,
      longitude: longitude,
      adresse: adresse,
    );
    state = [nouvelEndroit, ...state];
  }

  // Supprimer un endroit par son id
  void supprimerEndroit(String id) {
    state = state.where((e) => e.id != id).toList();
  }
}

// Provider global accessible dans toute l'application
final endroitsProvider = NotifierProvider<EndroitsNotifier, List<Endroit>>(
  EndroitsNotifier.new,
);
