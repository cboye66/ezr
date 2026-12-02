// Integration test entry point — wires the app with mock Supabase and
// runs all integration test groups.
import 'package:integration_test/integration_test.dart';

import 'checkout_flow_test.dart' as checkout;
import 'auth_flow_test.dart' as auth;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  auth.main();
  checkout.main();
}
