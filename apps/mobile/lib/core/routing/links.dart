import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../widgets/feedback.dart';

/// Opens a server-provided link (`/student/tests/<id>`, `/parent/attendance`…).
/// The app mirrors the web's portal paths, so these route directly; anything
/// else is a staff/web page and is not opened in the app.
void openPortalLink(BuildContext context, String? link) {
  if (link == null || link.isEmpty) return;
  final uri = Uri.tryParse(link);
  if (uri == null || uri.hasScheme) return;
  if (uri.path == '/student' || uri.path.startsWith('/student/') || uri.path == '/parent' || uri.path.startsWith('/parent/')) {
    context.go(link);
  } else {
    showToast(context, 'Open this on the Exatech web portal');
  }
}
