import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:untitled/utils/app_colors.dart';

void main() {
  group('AppColors', () {
    test('primary é uma Color válida', () {
      expect(AppColors.primary, isA<Color>());
    });

    test('secondary é uma Color válida', () {
      expect(AppColors.secondary, isA<Color>());
    });

    test('background é uma Color válida', () {
      expect(AppColors.background, isA<Color>());
    });

    test('textDark é uma Color válida', () {
      expect(AppColors.textDark, isA<Color>());
    });

    test('primary tem valor correto #1565C0', () {
      expect(AppColors.primary.value, equals(const Color(0xFF1565C0).value));
    });

    test('secondary tem valor correto #42A5F5', () {
      expect(AppColors.secondary.value, equals(const Color(0xFF42A5F5).value));
    });

    test('background tem valor correto #F5F7FA', () {
      expect(AppColors.background.value, equals(const Color(0xFFF5F7FA).value));
    });

    test('textDark tem valor correto #1F2937', () {
      expect(AppColors.textDark.value, equals(const Color(0xFF1F2937).value));
    });
  });
}
