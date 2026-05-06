import 'package:flutter_test/flutter_test.dart';
import 'package:untitled/utils/image_paths.dart';

void main() {
  group('ImagePaths', () {
    test('logo aponta para o caminho correto', () {
      expect(ImagePaths.logo, 'assets/images/logo.png');
    });

    test('banner aponta para o caminho correto', () {
      expect(ImagePaths.banner, 'assets/images/banner.jpg');
    });

    test('userPlaceholder aponta para o caminho correto', () {
      expect(ImagePaths.userPlaceholder, 'assets/images/user_placeholder.png');
    });

    test('nenhum caminho é vazio', () {
      expect(ImagePaths.logo.isNotEmpty, isTrue);
      expect(ImagePaths.banner.isNotEmpty, isTrue);
      expect(ImagePaths.userPlaceholder.isNotEmpty, isTrue);
    });

    test('caminhos começam com assets/', () {
      expect(ImagePaths.logo.startsWith('assets/'), isTrue);
      expect(ImagePaths.banner.startsWith('assets/'), isTrue);
      expect(ImagePaths.userPlaceholder.startsWith('assets/'), isTrue);
    });
  });
}
