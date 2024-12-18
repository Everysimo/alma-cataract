

export 'Implementations/FileSaver_stub.dart'
if (dart.library.io) 'Implementations/FileSaver_mobile.dart'
if (dart.library.html) 'Implementations/FileSaver_web.dart';