import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScanQRPage extends StatefulWidget {
  const ScanQRPage({super.key});

  @override
  State<ScanQRPage> createState() => _ScanQRPageState();
}

class _ScanQRPageState extends State<ScanQRPage> {
  String scannedResult = "Belum ada hasil";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Scan QR Code")),
      body: Column(
        children: [
          Expanded(
            child: MobileScanner(
              onDetect: (capture) {
                final barcode = capture.barcodes.first.rawValue;
                if (barcode != null) {
                  setState(() {
                    scannedResult = barcode;
                  });
                }
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            child: Text(
              "Hasil Scan: $scannedResult",
              style: const TextStyle(fontSize: 18),
            ),
          ),
        ],
      ),
    );
  }
}