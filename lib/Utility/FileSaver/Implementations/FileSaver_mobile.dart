import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart'; // for mobile

class FileSaver {

  final String fileName;

  FileSaver(this.fileName);
  /// Salva il file a seconda della piattaforma
  Future<void> saveFile(Uint8List data) async {
    return _saveFileMobile(data, fileName);
  }

  /// Salvataggio per piattaforma mobile
  Future<void> _saveFileMobile(Uint8List data, String fileName) async {
    try {
      // Ottieni il percorso dei documenti
      final directory = await getApplicationDocumentsDirectory();
      final filePath = '${directory.path}/$fileName';

      // Crea il file
      final file = File(filePath);
      await file.writeAsBytes(data);
      print("file salvato in $filePath");
    } catch (e) {
      print('Errore nel salvataggio su mobile: $e');
    }
  }

}
