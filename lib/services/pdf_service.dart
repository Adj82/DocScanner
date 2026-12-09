import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class PdfService {
  Future<File> generatePdf(List<File> images, String fileName) async {
    final pdf = pw.Document();

    for (var imageFile in images) {
      final bytes = await imageFile.readAsBytes();
      final image = pw.MemoryImage(bytes);
      pdf.addPage(
        pw.Page(
          build: (pw.Context context) {
            return pw.Center(
              child: pw.Image(image, fit: pw.BoxFit.contain),
            );
          },
        ),
      );
    }

    if (kIsWeb) {
      return File('$fileName.pdf');
    }

    final output = await getExternalStorageDirectory() ?? await getApplicationDocumentsDirectory();
    final folioDir = Directory(p.join(output.path, 'Exports'));

    if (!await folioDir.exists()) {
      await folioDir.create(recursive: true);
    }

    final file = File(p.join(folioDir.path, '$fileName.pdf'));
    await file.writeAsBytes(await pdf.save());
    return file;
  }
}