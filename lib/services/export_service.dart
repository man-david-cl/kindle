import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:docx_template/docx_template.dart';

class ExportService {
  static Future<void> exportToPDF(String content) async {
    final pdf = pw.Document();
    pdf.addPage(
      pw.Page(
        build: (pw.Context context) => pw.Text(content),
      ),
    );

    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/exported_content.pdf');
    await file.writeAsBytes(await pdf.save());
    print('PDF saved at: ${file.path}');
  }

  static Future<void> exportToWord(String content) async {
    final dir = await getApplicationDocumentsDirectory();
    final template = await _createBasicDocxTemplate(content);
    final file = File('${dir.path}/exported_content.docx');
    await file.writeAsBytes(template);
    print('Word file saved at: ${file.path}');
  }

  static Future<List<int>> _createBasicDocxTemplate(String content) async {
    final docx = await DocxTemplate.fromAsset('assets/template.docx');
    Content c = Content();
    c.add(TextContent("body", content));

    final generated = await docx.generate(c);
    return generated!;
  }
}
