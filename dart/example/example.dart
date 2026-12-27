// Example: credentials come from HITECHCLOUD_PKI_KEY.
// Run: dart run example/example.dart
import 'package:hitechcloud_pki/hitechcloud_pki.dart';

Future<void> main() async {
  final client = Pki();
  try {
    print('Client ready: ${client.transport.baseUrl}');
  } on ApiException catch (e) {
    print('HTTP ${e.status} ${e.code ?? ''}: ${e.message}');
  } finally {
    client.close();
  }
}
