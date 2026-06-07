import 'package:flutter/material.dart';
import '../modele/endroit.dart';
import '../vue/endroit_detail.dart';

class EndroitsList extends StatelessWidget {
  final List<Endroit> endroits;

  const EndroitsList({super.key, required this.endroits});

  @override
  Widget build(BuildContext context) {
    // Liste vide
    if (endroits.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.location_off, size: 60, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              'Aucun endroit favori pour le moment.',
              style: TextStyle(color: Colors.grey),
            ),
            Text(
              'Appuyez sur + pour en ajouter un.',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      );
    }

    // Liste des endroits
    return ListView.builder(
      itemCount: endroits.length,
      itemBuilder: (context, index) {
        final endroit = endroits[index];
        return ListTile(
          leading: CircleAvatar(
            backgroundImage: FileImage(endroit.image),
            radius: 28,
          ),
          title: Text(
            endroit.nom,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            endroit.adresse ?? 'Pas de localisation',
            style: const TextStyle(color: Colors.grey),
          ),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (ctx) => EndroitDetail(endroit: endroit),
              ),
            );
          },
        );
      },
    );
  }
}
