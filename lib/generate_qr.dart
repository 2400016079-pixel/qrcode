import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class GenerateQRCodePage extends StatelessWidget {
  final String data = "https://is.uad.ac.id";
  const GenerateQRCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Generate QR Code")),
      body: Center(
        child: QrImageView(
          data: data, 
          version: QrVersions.auto, 
          size: 250
        ),
      ),
    );
  }
}