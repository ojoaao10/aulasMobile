import 'package:flutter_test/flutter_test.dart';
import 'package:untitled/routes/app_routes.dart';

void main() {
  group('AppRoutes — constantes de rota', () {
    test('rota login é "/"', () {
      expect(AppRoutes.login, '/');
    });

    test('rota home é "/home"', () {
      expect(AppRoutes.home, '/home');
    });

    test('rota register é "/register"', () {
      expect(AppRoutes.register, '/register');
    });

    test('rotas são distintas entre si', () {
      final routes = [AppRoutes.login, AppRoutes.home, AppRoutes.register];
      expect(routes.toSet().length, equals(routes.length));
    });
  });

  group('AppRoutes.routes — mapa de rotas', () {
    test('mapa contém a rota login', () {
      expect(AppRoutes.routes.containsKey(AppRoutes.login), isTrue);
    });

    test('mapa contém a rota home', () {
      expect(AppRoutes.routes.containsKey(AppRoutes.home), isTrue);
    });

    test('mapa contém a rota register', () {
      expect(AppRoutes.routes.containsKey(AppRoutes.register), isTrue);
    });

    test('mapa contém exatamente 3 rotas', () {
      expect(AppRoutes.routes.length, equals(3));
    });

    test('valores do mapa são WidgetBuilders (não nulos)', () {
      for (final builder in AppRoutes.routes.values) {
        expect(builder, isNotNull);
      }
    });
  });
}
