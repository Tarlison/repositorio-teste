import 'package:flutter_test/flutter_test.dart';
import 'package:project_test/features/frete_calc/frete_calc.dart';

void main() {
  testWidgets("Teste de calculo nacional", (WidgetTester tester) async {
    // teste para peso menor ou igual a 5
    expect(calculateShippingCost(1, 'nacional'), 20.0);
    expect(calculateShippingCost(2, 'nacional'), 20.0);
    expect(calculateShippingCost(3, 'nacional'), 20.0);
    expect(calculateShippingCost(4, 'nacional'), 20.0);
    expect(calculateShippingCost(5, 'nacional'), 20.0);

    // teste para peso maior que 5
    expect(calculateShippingCost(6, 'nacional'), 25.0);
    expect(calculateShippingCost(7, 'nacional'), 30.0);
    expect(calculateShippingCost(8, 'nacional'), 35.0);
  });

  testWidgets("Teste de calculo internacional", (WidgetTester tester) async {
    // teste para peso menor ou igual a 5
    expect(calculateShippingCost(1, 'internacional'), 50.0);
    expect(calculateShippingCost(2, 'internacional'), 50.0);
    expect(calculateShippingCost(3, 'internacional'), 50.0);
    expect(calculateShippingCost(4, 'internacional'), 50.0);
    expect(calculateShippingCost(5, 'internacional'), 50.0);

    // teste para peso maior que 5
    expect(calculateShippingCost(6, 'internacional'), 60);
    expect(calculateShippingCost(7, 'internacional'), 70);
    expect(calculateShippingCost(8, 'internacional'), 80);
  });

  testWidgets("Teste para condições de erro", (WidgetTester tester) async {
    // teste para valor menor igual a 0
    expect(() => calculateShippingCost(0, 'nacional'), throwsArgumentError);
    expect(() => calculateShippingCost(-1, 'nacional'), throwsArgumentError);
    expect(() => calculateShippingCost(-5, 'nacional'), throwsArgumentError);

    // teste para destination != de nacional ou internacional
    expect(
      () => calculateShippingCost(20, 'australopitecus'),
      throwsArgumentError,
    );
    expect(
      () => calculateShippingCost(5, 'australopitecus'),
      throwsArgumentError,
    );
    expect(
      () => calculateShippingCost(0, 'australopitecus'),
      throwsArgumentError,
    );
    expect(
      () => calculateShippingCost(-1, 'australopitecus'),
      throwsArgumentError,
    );
  });
}
