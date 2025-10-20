import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

Future<List<int>> generatePatientPdf({
  required Map<String, dynamic> patient,
  required Map<String, dynamic> prediction,
}) async {
  final pdf = pw.Document();
  final font = await PdfGoogleFonts.robotoRegular();
  final image = (await rootBundle.load('assets/image.png')).buffer.asUint8List();

  pdf.addPage(
    pw.Page(
      pageFormat: PdfPageFormat.a4,
      build: (pw.Context context) {
        return pw.Container(
          padding: const pw.EdgeInsets.all(5),
          child: pw.Column(
            children: [
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.center,
                children: [
                  pw.ClipRRect(
                    child: pw.Container(
                      padding: const pw.EdgeInsets.all(5),
                      margin: const pw.EdgeInsets.all(10),
                      decoration: pw.BoxDecoration(
                        color: PdfColors.white,
                        borderRadius: pw.BorderRadius.all(
                          pw.Radius.circular(100),
                        ),
                        boxShadow: [
                          pw.BoxShadow(
                            color: PdfColors.white,
                            spreadRadius: 2,
                            blurRadius: 5,
                            offset: const PdfPoint(0, 3),
                          ),
                        ],
                      ),
                      child: pw.Container(
                        width: 100,
                        height: 100,
                        decoration: pw.BoxDecoration(
                          shape: pw.BoxShape.circle,
                          color: PdfColors.grey100,
                          image: pw.DecorationImage(
                            image: pw.MemoryImage(image),
                            fit: pw.BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ),
                  pw.Expanded(
                    child: pw.Column(
                      mainAxisAlignment: pw.MainAxisAlignment.start,
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          "Résultat de Mr/Mme ${patient['nom']}",
                          style: pw.TextStyle(
                            fontSize: 26,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                        pw.Text(
                          "Vos résultats sont disponibles, n'hésitez pas à "
                              "consulter un spécialiste pour des renseignement "
                              "sur votre état de santé",
                          style: pw.TextStyle(
                            fontSize: 16,
                            color: PdfColors.grey700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              pw.SizedBox(height: 10),
              pw.Container(
                padding: const pw.EdgeInsets.symmetric(horizontal: 30),
                child: pw.Divider(),
              ),
              pw.SizedBox(height: 10),
              pw.Row(
                children: [
                  pw.Expanded(
                    child: pw.Row(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text("Nom", style: pw.TextStyle(fontSize: 16)),
                            pw.SizedBox(height: 10),
                            pw.Text(
                              "Profession",
                              style: pw.TextStyle(fontSize: 16),
                            ),
                            pw.SizedBox(height: 10),
                            pw.Text("Tel", style: pw.TextStyle(fontSize: 16)),
                            pw.SizedBox(height: 10),
                            pw.Text(
                              "Date de naissance",
                              style: pw.TextStyle(fontSize: 16),
                            ),
                            pw.SizedBox(height: 10),
                            pw.Text(
                              "Lieu d'habitation   ",
                              style: pw.TextStyle(fontSize: 16),
                            ),
                            pw.SizedBox(height: 10),
                            pw.Text("Âge", style: pw.TextStyle(fontSize: 16)),
                          ],
                        ),
                        pw.Expanded(
                          child: pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text(
                                " : ${patient['nom']}",
                                style: pw.TextStyle(
                                  fontSize: 17,
                                  fontWeight: pw.FontWeight.bold,
                                ),
                                maxLines: 1,
                              ),
                              pw.SizedBox(height: 6),
                              pw.Text(
                                " : ${patient['profession']}",
                                style: pw.TextStyle(
                                  fontSize: 17,
                                  fontWeight: pw.FontWeight.bold,
                                ),
                                maxLines: 1,
                              ),
                              pw.SizedBox(height: 8),
                              pw.Text(
                                " : ${patient['tel']}",
                                style: pw.TextStyle(
                                  fontSize: 17,
                                  fontWeight: pw.FontWeight.bold,
                                ),
                                maxLines: 1,
                              ),
                              pw.SizedBox(height: 9),
                              pw.Text(
                                " : ${patient['date']}",
                                style: pw.TextStyle(
                                  fontSize: 17,
                                  fontWeight: pw.FontWeight.bold,
                                ),
                                maxLines: 1,
                              ),
                              pw.SizedBox(height: 8),
                              pw.Text(
                                " : ${patient['lieu']}",
                                style: pw.TextStyle(
                                  fontSize: 17,
                                  fontWeight: pw.FontWeight.bold,
                                ),
                                maxLines: 1,
                              ),
                              pw.SizedBox(height: 8),
                              pw.Text(
                                " : ${patient['age']} ans",
                                style: pw.TextStyle(
                                  fontSize: 17,
                                  fontWeight: pw.FontWeight.bold,
                                ),
                                maxLines: 1,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  pw.Container(
                    padding: const pw.EdgeInsets.symmetric(horizontal: 30),
                    height: 120,
                    width: 80,
                    decoration: pw.BoxDecoration(
                      color: PdfColors.blue,
                      borderRadius: pw.BorderRadius.circular(10),
                    ),
                  ),
                ],
              ),
              pw.SizedBox(height: 10),
              pw.Container(
                padding: const pw.EdgeInsets.symmetric(horizontal: 30),
                child: pw.Divider(),
              ),
              pw.SizedBox(height: 10),
              pw.Text(
                "Résumé des testes éffectués",
                style: pw.TextStyle(
                  fontSize: 20,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 10),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Row(
                    children: [
                      pw.Column(
                        mainAxisAlignment: pw.MainAxisAlignment.start,
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(
                            "Nombres d'enfants",
                            style: pw.TextStyle(fontSize: 16),
                          ),
                          pw.SizedBox(height: 5),
                          pw.Text(
                            "Taux de glycémie",
                            style: pw.TextStyle(fontSize: 16),
                          ),
                          pw.SizedBox(height: 5),
                          pw.Text(
                            "Pression artérielle",
                            style: pw.TextStyle(fontSize: 16),
                          ),
                          pw.SizedBox(height: 5),
                          pw.Text(
                            "Epaisseur de la peau",
                            style: pw.TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
                      pw.Column(
                        mainAxisAlignment: pw.MainAxisAlignment.start,
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(
                            " : ${patient['pregnancies']}",
                            style: pw.TextStyle(
                              fontSize: 16,
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                          pw.SizedBox(height: 5),
                          pw.Text(
                            " : ${patient['glucose']}",
                            style: pw.TextStyle(
                              fontSize: 16,
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                          pw.SizedBox(height: 5),
                          pw.Text(
                            " : ${patient['blood_pressure']}",
                            style: pw.TextStyle(
                              fontSize: 16,
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                          pw.SizedBox(height: 5),
                          pw.Text(
                            " : ${patient['skin_thickness']}",
                            style: pw.TextStyle(
                              fontSize: 16,
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  pw.Row(
                    children: [
                      pw.Column(
                        mainAxisAlignment: pw.MainAxisAlignment.start,
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(
                            "Taux d'insuline",
                            style: pw.TextStyle(fontSize: 16),
                          ),
                          pw.SizedBox(height: 5),
                          pw.Text("BMI", style: pw.TextStyle(fontSize: 16)),
                          pw.SizedBox(height: 5),
                          pw.Text(
                            "Risque de diabète",
                            style: pw.TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
                      pw.Column(
                        mainAxisAlignment: pw.MainAxisAlignment.start,
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(
                            " : ${patient['insulin']}",
                            style: pw.TextStyle(
                              fontSize: 16,
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                          pw.SizedBox(height: 5),
                          pw.Text(
                            " : ${patient['BMI']}",
                            style: pw.TextStyle(
                              fontSize: 16,
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                          pw.SizedBox(height: 5),
                          pw.Text(
                            " : ${patient['diabetes_pedigree_function']}",
                            style: pw.TextStyle(
                              fontSize: 16,
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              pw.SizedBox(height: 10),
              pw.Container(
                padding: const pw.EdgeInsets.symmetric(horizontal: 30),
                child: pw.Divider(),
              ),
              pw.SizedBox(height: 10),
              pw.Text(
                "D'après les testes éffectués, votre résultat est : ",
                style: pw.TextStyle(fontSize: 20),
              ),
              pw.SizedBox(height: 10),
              pw.Center(
                child: pw.Text(
                  prediction['resultats'] == 0 ? "Négatif" : "Positif",
                  style: pw.TextStyle(
                    fontSize: 30,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),
              pw.SizedBox(height: 10),
              pw.Center(
                child: pw.Text(
                  prediction['resultats'] == 0
                      ? "Vous n'êtes pas atteint du diabète"
                      : "Vous êtez diabétique",
                  style: pw.TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        );
      },
    ),
  );

  return pdf.save();
}
