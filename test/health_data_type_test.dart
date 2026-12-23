import 'package:flutter_test/flutter_test.dart';
import 'package:open_wearables_health_sdk/health_data_type.dart';

void main() {
  test('every id equals its enum name', () {
    for (final type in HealthDataType.values) {
      expect(type.id, type.name);
    }
  });
}
