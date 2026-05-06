import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:untitled/widgets/custom_text_field.dart';

Widget _wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  group('CustomTextField', () {
    testWidgets('renderiza o label corretamente', (tester) async {
      final ctrl = TextEditingController();
      await tester.pumpWidget(_wrap(CustomTextField(
        label: 'E-mail',
        icon: Icons.email,
        controller: ctrl,
      )));
      expect(find.text('E-mail'), findsOneWidget);
    });

    testWidgets('renderiza o ícone corretamente', (tester) async {
      final ctrl = TextEditingController();
      await tester.pumpWidget(_wrap(CustomTextField(
        label: 'E-mail',
        icon: Icons.email,
        controller: ctrl,
      )));
      expect(find.byIcon(Icons.email), findsOneWidget);
    });

    testWidgets('aceita entrada de texto', (tester) async {
      final ctrl = TextEditingController();
      await tester.pumpWidget(_wrap(CustomTextField(
        label: 'E-mail',
        icon: Icons.email,
        controller: ctrl,
      )));
      await tester.enterText(find.byType(TextFormField), 'teste@email.com');
      expect(ctrl.text, 'teste@email.com');
    });

    testWidgets('obscureText false por padrão (senha visível)', (tester) async {
      final ctrl = TextEditingController();
      await tester.pumpWidget(_wrap(CustomTextField(
        label: 'Campo',
        icon: Icons.text_fields,
        controller: ctrl,
      )));
      final field = tester.widget<TextFormField>(find.byType(TextFormField));
      expect(field.obscureText, isFalse);
    });

    testWidgets('obscureText true quando passado', (tester) async {
      final ctrl = TextEditingController();
      await tester.pumpWidget(_wrap(CustomTextField(
        label: 'Senha',
        icon: Icons.lock,
        controller: ctrl,
        obscureText: true,
      )));
      final field = tester.widget<TextFormField>(find.byType(TextFormField));
      expect(field.obscureText, isTrue);
    });

    testWidgets('exibe mensagem de erro quando validator falha', (tester) async {
      final ctrl = TextEditingController();
      final formKey = GlobalKey<FormState>();
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: Form(
            key: formKey,
            child: CustomTextField(
              label: 'E-mail',
              icon: Icons.email,
              controller: ctrl,
              validator: (v) => v == null || v.isEmpty ? 'Campo obrigatório' : null,
            ),
          ),
        ),
      ));
      formKey.currentState!.validate();
      await tester.pump();
      expect(find.text('Campo obrigatório'), findsOneWidget);
    });

    testWidgets('não exibe erro quando validator retorna null', (tester) async {
      final ctrl = TextEditingController();
      final formKey = GlobalKey<FormState>();
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: Form(
            key: formKey,
            child: CustomTextField(
              label: 'E-mail',
              icon: Icons.email,
              controller: ctrl,
              validator: (_) => null,
            ),
          ),
        ),
      ));
      ctrl.text = 'valido@email.com';
      formKey.currentState!.validate();
      await tester.pump();
      expect(find.text('Campo obrigatório'), findsNothing);
    });
  });
}
