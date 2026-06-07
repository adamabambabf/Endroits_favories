import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImagePrise extends StatefulWidget {
  final void Function(File image) onPhotoSelectionnee;

  const ImagePrise({super.key, required this.onPhotoSelectionnee});

  @override
  State<ImagePrise> createState() => _ImagePriseState();
}

class _ImagePriseState extends State<ImagePrise> {
  File? _photoSelectionnee;

  // Ouvre la caméra et récupère la photo
  Future<void> _prendrePhoto() async {
    final imagePicker = ImagePicker();
    final imageCapturee = await imagePicker.pickImage(
      source: ImageSource.camera,
      maxWidth: 600,
    );

    if (imageCapturee == null) return;

    setState(() {
      _photoSelectionnee = File(imageCapturee.path);
    });

    widget.onPhotoSelectionnee(_photoSelectionnee!);
  }

  @override
  Widget build(BuildContext context) {
    // Si pas de photo, affiche le bouton
    if (_photoSelectionnee == null) {
      return TextButton.icon(
        onPressed: _prendrePhoto,
        icon: const Icon(Icons.camera_alt),
        label: const Text('Prendre une photo'),
      );
    }

    // Si photo disponible, affiche l'aperçu
    return GestureDetector(
      onTap: _prendrePhoto,
      child: Image.file(
        _photoSelectionnee!,
        width: double.infinity,
        height: 200,
        fit: BoxFit.cover,
      ),
    );
  }
}
