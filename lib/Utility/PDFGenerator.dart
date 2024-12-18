import 'package:alma_calculator/Data/CalculationData.dart';
import 'package:alma_calculator/Data/TableRowData.dart';
import 'package:alma_calculator/Utility/TableDataCreator.dart';
import 'package:flutter/services.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pdf/pdf.dart';

class PDFGenerator {
  // Carica i font definiti nel pubspec.yaml
  late final pw.Font robotoRegular;
  late final pw.Font robotoBold;

  bool areFontsInitialized = false;

  Future<void> initFonts() async {
    robotoRegular =
        pw.Font.ttf(await rootBundle.load('assets/fonts/Roboto-Regular.ttf'));
    robotoBold = pw.Font.ttf(await rootBundle.load('assets/fonts/Roboto-Bold.ttf'));
    areFontsInitialized = true;
  }

  Future<Uint8List> generatePDF(String? patientName, String? dob,
      CalculationData? leftEyeData, CalculationData? rightEyeData) async {
    // Inizializza i font dal pubspec.yaml
    if(!areFontsInitialized)
      {
        await initFonts();
      }

    final pdf = pw.Document();

    if (leftEyeData != null) {
      pdf.addPage(
        pw.MultiPage(
          pageFormat: PdfPageFormat.a4,
          margin: const pw.EdgeInsets.all(20),
          build: (pw.Context context) {
            return [
              _buildHeader(patientName, dob),
              // Intestazione comune
              pw.SizedBox(height: 20),
              _buildEyeSection(leftEyeData, "Left Eye"),
              // Sezione occhio destro
            ];
          },
        ),
      );
    }

    // Aggiungi una nuova pagina per l'occhio destro
    if (rightEyeData != null) {
      pdf.addPage(
        pw.MultiPage(
          pageFormat: PdfPageFormat.a4,
          margin: const pw.EdgeInsets.all(20),
          build: (pw.Context context) {
            return [
              _buildHeader(patientName, dob),
              // Intestazione comune
              pw.SizedBox(height: 20),
              _buildEyeSection(rightEyeData, "Right Eye"),
              // Sezione occhio destro
            ];
          },
        ),
      );
    }
    return pdf.save();


  }

  // Funzione per la creazione dell'intestazione
  pw.Widget _buildHeader(String? patientName, String? dob) {
    return pw.Container(
      width: double.infinity, // Imposta la larghezza a tutta la pagina
      padding: const pw.EdgeInsets.all(30), // Più spazio per l'intestazione
      decoration: const pw.BoxDecoration(
        color: PdfColors.green,
        borderRadius: pw.BorderRadius.only(
          bottomLeft: pw.Radius.circular(20),
          bottomRight: pw.Radius.circular(20),
        ),
      ),
      child: pw.Column(
        mainAxisAlignment: pw.MainAxisAlignment.center, // Centra il contenuto
        crossAxisAlignment: pw.CrossAxisAlignment.center,
        children: [
          if(patientName != null)
          pw.Text(
            'Patient Name: $patientName',
            style: pw.TextStyle(
              fontSize: 24,
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.white,
              font: robotoBold,
            ),
          ),
          if (dob != null)
            pw.Text(
              'Date of Birth: $dob',
              style: pw.TextStyle(
                fontSize: 18,
                color: PdfColors.white,
                font: robotoRegular,
              ),
            ),
        ],
      ),
    );
  }

  // Funzione per costruire la sezione dell'occhio
  pw.Widget _buildEyeSection(CalculationData eyeData, String title) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        // Stampa il titolo dell'occhio (Left Eye / Right Eye)
        pw.Text(
          title,
          style: pw.TextStyle(
            fontSize: 18,
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.green,
            font: robotoBold,
          ),
        ),
        pw.SizedBox(height: 10),
        _buildResultTable(eyeData),
        // La tabella dei risultati
        pw.SizedBox(height: 10),
        _buildIOLTable(TableDataCreator.createTableRows(eyeData)),  // La tabella IOL (se presente)
      ],
    );
  }

  // Funzione per creare la tabella dei risultati
  pw.Widget _buildResultTable(CalculationData calculationData) {
    return pw.Table(
      border: pw.TableBorder.all(width: 1, color: PdfColors.grey),
      columnWidths: {
        0: const pw.FlexColumnWidth(1),
        1: const pw.FlexColumnWidth(1),
      },
      children: [
        pw.TableRow(
          decoration: const pw.BoxDecoration(color: PdfColors.green),
          children: [
            pw.Padding(
              padding: const pw.EdgeInsets.all(8),
              child: pw.Text(
                'Parameter',
                style: pw.TextStyle(
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.white,
                  font: robotoBold,
                ),
                textAlign: pw.TextAlign.center,
              ),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(8),
              child: pw.Text(
                'Value',
                style: pw.TextStyle(
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.white,
                  font: robotoBold,
                ),
                textAlign: pw.TextAlign.center,
              ),
            ),
          ],
        ),
        ...calculationData.toMap().entries.map((entry) {
          return pw.TableRow(
            decoration: const pw.BoxDecoration(color: PdfColors.white),
            children: [
              pw.Padding(
                padding: const pw.EdgeInsets.all(8),
                child: pw.Text(
                  entry.key,
                  style: pw.TextStyle(font: robotoRegular),
                  textAlign: pw.TextAlign.center,
                ),
              ),
              pw.Padding(
                padding: const pw.EdgeInsets.all(8),
                child: pw.Text(
                  entry.value.toString(),
                  style: pw.TextStyle(font: robotoRegular),
                  textAlign: pw.TextAlign.center,
                ),
              ),
            ],
          );
        }).toList(),
      ],
    );
  }

  // Funzione per creare la tabella IOL
  pw.Widget _buildIOLTable(List<TableRowData> iolTable) {
    return pw.Table(
      border: pw.TableBorder.all(width: 1, color: PdfColors.grey),
      columnWidths: {
        0: const pw.FlexColumnWidth(1),
        1: const pw.FlexColumnWidth(1),
      },
      children: [
        pw.TableRow(
          decoration: const pw.BoxDecoration(color: PdfColors.green),
          children: [
            pw.Padding(
              padding: const pw.EdgeInsets.all(8),
              child: pw.Text(
                'Power',
                style: pw.TextStyle(
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.white,
                  font: robotoBold,
                ),
                textAlign: pw.TextAlign.center,
              ),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(8),
              child: pw.Text(
                'Refraction',
                style: pw.TextStyle(
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.white,
                  font: robotoBold,
                ),
                textAlign: pw.TextAlign.center,
              ),
            ),
          ],
        ),
        ...iolTable.map((row) {
          return pw.TableRow(
            decoration: const pw.BoxDecoration(color: PdfColors.white),
            children: [
              pw.Padding(
                padding: const pw.EdgeInsets.all(8),
                child: pw.Text(
                  row.iolPower,
                  style: pw.TextStyle(font: robotoRegular),
                  textAlign: pw.TextAlign.center,
                ),
              ),
              pw.Padding(
                padding: const pw.EdgeInsets.all(8),
                child: pw.Text(
                  row.predictedRx,
                  style: pw.TextStyle(font: robotoRegular),
                  textAlign: pw.TextAlign.center,
                ),
              ),
            ],
          );
        }),
      ],
    );
  }
}
