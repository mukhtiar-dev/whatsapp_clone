// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_cached_pdfview/flutter_cached_pdfview.dart';

class PdfViewerScreen extends StatelessWidget {
  final String pdfUrl;
  const PdfViewerScreen({
    Key? key,
    required this.pdfUrl,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 35,
          backgroundColor: Colors.white,
          elevation: 1,
          iconTheme: const IconThemeData(color: Colors.black),
          title: const Text(
            "PDF Veiw",
            style: TextStyle(color: Colors.black, fontSize: 17),
          ),
        ),
        body: const PDF().cachedFromUrl(
          pdfUrl,
          placeholder: (progress) => Center(
            child: CircularProgressIndicator(
              value: progress / 100,
            ),
          ),
          errorWidget: (error) => const Center(
            child: Text("Failed to load PDF"),
          ),
        ),
      ),
    );
  }
}
