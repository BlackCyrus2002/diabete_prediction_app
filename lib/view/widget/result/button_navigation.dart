import 'dart:io';

import 'package:diabete_prediction/view/widget/result/pdf_file.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import '../../pages/home_page.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:path/path.dart' as path;

class ButtonNavigation extends StatefulWidget {
  const ButtonNavigation({
    super.key,
    required this.prediction,
    required this.patient,
  });

  final Map<String, dynamic> prediction;
  final Map<String, dynamic> patient;

  @override
  State<ButtonNavigation> createState() => _ButtonNavigationState();
}

class _ButtonNavigationState extends State<ButtonNavigation> {
  final pdf = pw.Document();
  dynamic pdfBytes; // Stocke les bytes du PDF

  @override
  void initState() {
    super.initState();
    _generatePdf();
  }

  Future<void> _generatePdf() async {
    pdfBytes = await generatePatientPdf(
      patient: widget.patient,
      prediction: widget.prediction,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (builder) => MyHomePage()),
                );
              },
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Nouveau teste'),
                  SizedBox(width: 5),
                  Icon(Icons.refresh),
                ],
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                foregroundColor: Colors.white,
              ),
              onPressed: _savePdf,
              child: const Text('Télécharger les données'),
            ),
            SizedBox(height: 10),
          ],
        ),
      ],
    );
  }

  Future<void> _savePdf() async {
    try {
      if (pdfBytes == null) {
        await _generatePdf();
      }

      if (Platform.isWindows || Platform.isMacOS || Platform.isLinux) {
        // --- Version Desktop: sauvegarde automatique dans Téléchargements ---
        Directory downloadsDir;

        if (Platform.isWindows) {
          downloadsDir = Directory(
            '${Platform.environment['USERPROFILE']}\\Downloads',
          );
        } else if (Platform.isMacOS || Platform.isLinux) {
          downloadsDir = Directory('${Platform.environment['HOME']}/Downloads');
        } else {
          downloadsDir = await getApplicationDocumentsDirectory();
        }

        String fileName =
            'rapport_patient_${widget.patient['nom'] ?? 'inconnu'}.pdf';
        String filePath = path.join(downloadsDir.path, fileName);

        final file = File(filePath);
        await file.writeAsBytes(pdfBytes!);

        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("PDF enregistré dans : $filePath"),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        // --- Version Mobile (Android / iOS) ---
        await Printing.sharePdf(
          bytes: pdfBytes,
          filename: 'rapport_patient_${widget.patient['nom'] ?? 'inconnu'}.pdf',
        );
      }
    } catch (e) {
      print("Erreur lors de la sauvegarde du PDF : $e");
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Erreur : $e"), backgroundColor: Colors.red),
      );
    }
  }
}
