import 'dart:io' as io;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

class Place {
  const Place({
    required this.title,
    this.imageFile,
    this.imageBytes,
    this.location,
  });

  final String title;
  final io.File? imageFile;
  final Uint8List? imageBytes;
  final LatLng? location;

  ImageProvider get imageProvider {
    if (kIsWeb && imageBytes != null) {
      return MemoryImage(imageBytes!);
    } else if (imageFile != null) {
      return FileImage(imageFile!);
    } else {
      return const AssetImage('assets/images/placeholder.png');
    }
  }
}
