import 'package:flutter/foundation.dart'; // for kIsWeb
import 'dart:html' as html; // for web

class FileSaver {

  final String fileName;

  FileSaver(this.fileName);
  /// Salva il file a seconda della piattaforma
  Future<void> saveFile(Uint8List data) async {
    return _saveFileWeb(data, fileName);
  }

  /// Salvataggio per piattaforma mobile


  /// Salvataggio per piattaforma web
  void _saveFileWeb(Uint8List data, String fileName) {
    try {
      final blob = html.Blob([data]);

      final url = html.Url.createObjectUrlFromBlob(blob);

      final anchor = html.AnchorElement(href: url)
        ..target = 'blank'
        ..download = fileName;
        anchor.click();

      // Rimuovi l'oggetto URL
      html.Url.revokeObjectUrl(url);
    } catch (e) {
      print("Errore nel salvataggio web: $e");
    }
  }
}
