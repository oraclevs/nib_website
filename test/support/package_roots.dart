import 'dart:convert';
import 'dart:io';

String resolvedPackageRoot(String name) {
  final config = File('.dart_tool/package_config.json').absolute;
  final packages = (jsonDecode(config.readAsStringSync())['packages'] as List)
      .cast<Map<String, dynamic>>();
  final package = packages.singleWhere((entry) => entry['name'] == name);
  return Directory.fromUri(
    config.parent.uri.resolve(package['rootUri'] as String),
  ).absolute.path;
}
