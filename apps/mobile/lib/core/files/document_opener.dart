import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../config/app_config.dart';
import '../network/api_client.dart';
import '../network/api_exception.dart';

/// Opens server-rendered PDFs (receipts, invoices, statements, report cards)
/// and signed links (notes). PDFs need the session cookie, so they are
/// downloaded through [ApiClient] and handed to the system viewer; signed
/// note URLs are self-authorising and open in the browser / video app.
class DocumentOpener {
  DocumentOpener(this._api, this._config);
  final ApiClient _api;
  final AppConfig _config;

  /// Downloads `path` (e.g. `/api/documents/receipts/<id>.pdf`) and opens it.
  Future<void> openPdf(String path, {required String fileName}) async {
    if (kIsWeb) {
      // Same-origin web build: the browser sends the cookie itself.
      await _launch(_config.resolve(path));
      return;
    }
    final bytes = await _api.getBytes(path);
    final dir = await getTemporaryDirectory();
    final safe = fileName.replaceAll(RegExp(r'[^A-Za-z0-9._-]+'), '_');
    final file = File('${dir.path}/$safe');
    await file.writeAsBytes(bytes, flush: true);
    final result = await OpenFilex.open(file.path, type: 'application/pdf');
    if (result.type != ResultType.done) {
      throw ApiException(code: 'OPEN_FAILED', message: result.message.isEmpty ? 'No app on this phone can open PDFs' : result.message);
    }
  }

  /// Opens a signed or public URL outside the app.
  Future<void> openUrl(String url) => _launch(Uri.parse(url));

  Future<void> _launch(Uri uri) async {
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok) throw const ApiException(code: 'OPEN_FAILED', message: 'Could not open the link on this device');
  }
}
