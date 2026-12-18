import 'dart:convert';
import 'dart:io';

/// Real API responses (demo seed data) captured from the running API, so the
/// models are tested against what the server actually sends.
Map<String, dynamic> fixture(String name) =>
    jsonDecode(File('test/fixtures/$name.json').readAsStringSync()) as Map<String, dynamic>;
