import 'package:bidworks/data/mock_data.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('money formats thousands and cents', () {
    expect(money(3650), r'$3,650');
    expect(money(3325, cents: true), r'$3,325.00');
    expect(money(-175, cents: true), r'-$175.00');
    expect(money(1234567.5, cents: true), r'$1,234,567.50');
  });

  test('bid net payout deducts the 5% platform fee', () {
    final bid = ActivityData.bids.first;
    expect(bid.net, closeTo(1140, 0.001));
  });
}
