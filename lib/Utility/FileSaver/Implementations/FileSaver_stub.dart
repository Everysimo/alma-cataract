import 'package:flutter/foundation.dart'; // for kIsWeb

class FileSaver {

  final String fileName;

  FileSaver(this.fileName);
  /// Salva il file a seconda della piattaforma
  Future<void> saveFile(Uint8List data) async {
    throw UnimplementedError();
  }


}
