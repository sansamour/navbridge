/// HL365 iOS build: the Vietmap navigation SDK (vietmap_flutter_navigation) is
/// removed because its iOS pod no longer compiles with current Xcode
/// (VietMapNavigation/DashedLineView.swift: "Method does not override any
/// method from its superclass"), and it needs a paid key anyway. Same
/// constructor as before, so callers are unchanged; the screen just says so.
library;

import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart' as ll;

class VietmapNavScreen extends StatelessWidget {
  const VietmapNavScreen({
    super.key,
    required this.origin,
    required this.destination,
    this.destinationName,
  });

  final ll.LatLng origin;
  final ll.LatLng destination;
  final String? destinationName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(destinationName ?? 'Vietmap')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text('Dẫn đường Vietmap không có trong bản iOS này.',
              textAlign: TextAlign.center),
        ),
      ),
    );
  }
}
