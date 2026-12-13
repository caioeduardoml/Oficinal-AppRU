import 'package:flutter_test/flutter_test.dart';
import 'package:app_ru_reverso/main.dart';

void main() {
  testWidgets(
    'Navega pelas 5 abas da UTFPR incluindo a aba RU da Ficha Virtual',
    (WidgetTester tester) async {
      await tester.pumpWidget(const UtfprApp());

      expect(find.text('GABRIEL HENRIQUE SILVA'), findsOneWidget);
      expect(find.text('RU'), findsOneWidget);

      await tester.tap(find.text('RU'));
      await tester.pumpAndSettle();

      expect(find.text('Saldo de Fichas: 12'), findsOneWidget);
      expect(find.text('Comprar Fichas'), findsOneWidget);
      expect(
        find.text(
          'Apresente este código no leitor do RU. Válido para 1 refeição neste turno.',
        ),
        findsOneWidget,
      );
    },
  );
}
