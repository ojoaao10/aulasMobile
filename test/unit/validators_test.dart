import 'package:flutter_test/flutter_test.dart';
import 'package:untitled/utils/validators.dart';

void main() {
  // ══════════════════════════════════════════════════════
  // validateEmail
  // ══════════════════════════════════════════════════════
  group('Validators.validateEmail', () {
    test('retorna erro quando valor é null', () {
      expect(Validators.validateEmail(null), 'Informe o e-mail');
    });

    test('retorna erro quando valor é vazio', () {
      expect(Validators.validateEmail(''), 'Informe o e-mail');
    });

    test('retorna erro quando valor é apenas espaços', () {
      expect(Validators.validateEmail('   '), 'Informe o e-mail');
    });

    test('retorna erro para e-mail sem @', () {
      expect(Validators.validateEmail('emailsemarroba.com'), 'E-mail inválido');
    });

    test('retorna erro para e-mail sem domínio', () {
      expect(Validators.validateEmail('email@'), 'E-mail inválido');
    });

    test('retorna erro para e-mail sem extensão', () {
      expect(Validators.validateEmail('email@dominio'), 'E-mail inválido');
    });

    test('retorna erro para e-mail com dois @', () {
      expect(Validators.validateEmail('a@@b.com'), 'E-mail inválido');
    });

    test('retorna null para e-mail válido', () {
      expect(Validators.validateEmail('usuario@email.com'), isNull);
    });

    test('retorna null para e-mail com subdomínio', () {
      expect(Validators.validateEmail('user@mail.empresa.com.br'), isNull);
    });

    test('retorna null para e-mail com pontos no usuário', () {
      expect(Validators.validateEmail('nome.sobrenome@dominio.org'), isNull);
    });

    test('retorna null para e-mail com letras maiúsculas', () {
      expect(Validators.validateEmail('Usuario@Email.COM'), isNull);
    });

    test('ignora espaços nas bordas', () {
      expect(Validators.validateEmail('  usuario@email.com  '), isNull);
    });
  });

  // ══════════════════════════════════════════════════════
  // validatePassword
  // ══════════════════════════════════════════════════════
  group('Validators.validatePassword', () {
    test('retorna erro quando valor é null', () {
      expect(Validators.validatePassword(null), 'Informe a senha');
    });

    test('retorna erro quando valor é vazio', () {
      expect(Validators.validatePassword(''), 'Informe a senha');
    });

    test('retorna erro quando senha tem menos de 6 caracteres', () {
      expect(Validators.validatePassword('abc'), 'A senha deve ter pelo menos 6 caracteres');
    });

    test('retorna erro quando senha tem exatamente 5 caracteres', () {
      expect(Validators.validatePassword('abcde'), 'A senha deve ter pelo menos 6 caracteres');
    });

    test('retorna erro quando senha excede 128 caracteres', () {
      final longa = 'a' * 129;
      expect(Validators.validatePassword(longa), 'A senha deve ter no máximo 128 caracteres');
    });

    test('retorna null para senha com exatamente 6 caracteres', () {
      expect(Validators.validatePassword('abc123'), isNull);
    });

    test('retorna null para senha válida normal', () {
      expect(Validators.validatePassword('senha@123'), isNull);
    });

    test('retorna null para senha com exatamente 128 caracteres', () {
      final maxima = 'a' * 128;
      expect(Validators.validatePassword(maxima), isNull);
    });

    test('retorna null para senha com caracteres especiais', () {
      expect(Validators.validatePassword('S3nh@!#\$%'), isNull);
    });
  });

  // ══════════════════════════════════════════════════════
  // validateConfirmPassword
  // ══════════════════════════════════════════════════════
  group('Validators.validateConfirmPassword', () {
    test('retorna erro quando valor é null', () {
      final validator = Validators.validateConfirmPassword('abc123');
      expect(validator(null), 'Confirme a senha');
    });

    test('retorna erro quando valor é vazio', () {
      final validator = Validators.validateConfirmPassword('abc123');
      expect(validator(''), 'Confirme a senha');
    });

    test('retorna erro quando senhas não coincidem', () {
      final validator = Validators.validateConfirmPassword('abc123');
      expect(validator('abc456'), 'As senhas não coincidem');
    });

    test('retorna null quando senhas coincidem', () {
      final validator = Validators.validateConfirmPassword('abc123');
      expect(validator('abc123'), isNull);
    });

    test('retorna erro quando original é null e confirmação é preenchida', () {
      final validator = Validators.validateConfirmPassword(null);
      expect(validator('abc123'), 'As senhas não coincidem');
    });
  });

  // ══════════════════════════════════════════════════════
  // validateName
  // ══════════════════════════════════════════════════════
  group('Validators.validateName', () {
    test('retorna erro quando valor é null', () {
      expect(Validators.validateName(null), 'Informe o nome');
    });

    test('retorna erro quando valor é vazio', () {
      expect(Validators.validateName(''), 'Informe o nome');
    });

    test('retorna erro quando valor é apenas espaços', () {
      expect(Validators.validateName('   '), 'Informe o nome');
    });

    test('retorna erro quando nome tem apenas 1 caractere', () {
      expect(Validators.validateName('A'), 'O nome deve ter pelo menos 2 caracteres');
    });

    test('retorna erro quando nome tem mais de 100 caracteres', () {
      final longo = 'A' * 101;
      expect(Validators.validateName(longo), 'O nome deve ter no máximo 100 caracteres');
    });

    test('retorna erro quando nome contém números', () {
      expect(Validators.validateName('Ana123'), 'O nome deve conter apenas letras');
    });

    test('retorna erro quando nome contém caracteres especiais inválidos', () {
      expect(Validators.validateName('Ana@Silva'), 'O nome deve conter apenas letras');
    });

    test('retorna null para nome válido simples', () {
      expect(Validators.validateName('Ana'), isNull);
    });

    test('retorna null para nome com sobrenome', () {
      expect(Validators.validateName('Ana Silva'), isNull);
    });

    test('retorna null para nome com acento', () {
      expect(Validators.validateName('João'), isNull);
    });

    test('retorna null para nome com hífen', () {
      expect(Validators.validateName('Ana-Paula'), isNull);
    });

    test('retorna null para nome com apóstrofo', () {
      expect(Validators.validateName("D'Avila"), isNull);
    });
  });

  // ══════════════════════════════════════════════════════
  // validateRequired
  // ══════════════════════════════════════════════════════
  group('Validators.validateRequired', () {
    test('retorna erro com nome padrão quando vazio', () {
      expect(Validators.validateRequired(''), 'Campo é obrigatório');
    });

    test('retorna erro com nome personalizado quando vazio', () {
      expect(
        Validators.validateRequired('', fieldName: 'Endereço'),
        'Endereço é obrigatório',
      );
    });

    test('retorna erro quando null', () {
      expect(Validators.validateRequired(null), 'Campo é obrigatório');
    });

    test('retorna null quando valor preenchido', () {
      expect(Validators.validateRequired('qualquer coisa'), isNull);
    });
  });

  // ══════════════════════════════════════════════════════
  // validatePhone
  // ══════════════════════════════════════════════════════
  group('Validators.validatePhone', () {
    test('retorna erro quando null', () {
      expect(Validators.validatePhone(null), 'Informe o telefone');
    });

    test('retorna erro quando vazio', () {
      expect(Validators.validatePhone(''), 'Informe o telefone');
    });

    test('retorna erro para telefone com menos de 10 dígitos', () {
      expect(Validators.validatePhone('98765432'), 'Telefone inválido (10 ou 11 dígitos)');
    });

    test('retorna erro para telefone com mais de 11 dígitos', () {
      expect(Validators.validatePhone('123456789012'), 'Telefone inválido (10 ou 11 dígitos)');
    });

    test('retorna null para telefone fixo (10 dígitos)', () {
      expect(Validators.validatePhone('6232001234'), isNull);
    });

    test('retorna null para celular (11 dígitos)', () {
      expect(Validators.validatePhone('62991234567'), isNull);
    });

    test('retorna null para número formatado com máscara', () {
      expect(Validators.validatePhone('(62) 99123-4567'), isNull);
    });
  });

  // ══════════════════════════════════════════════════════
  // validateCpf
  // ══════════════════════════════════════════════════════
  group('Validators.validateCpf', () {
    test('retorna erro quando null', () {
      expect(Validators.validateCpf(null), 'Informe o CPF');
    });

    test('retorna erro quando vazio', () {
      expect(Validators.validateCpf(''), 'Informe o CPF');
    });

    test('retorna erro para CPF com menos de 11 dígitos', () {
      expect(Validators.validateCpf('1234567890'), 'CPF inválido');
    });

    test('retorna erro para CPF com todos dígitos iguais', () {
      expect(Validators.validateCpf('11111111111'), 'CPF inválido');
      expect(Validators.validateCpf('00000000000'), 'CPF inválido');
    });

    test('retorna erro para CPF com dígito verificador inválido', () {
      expect(Validators.validateCpf('12345678900'), 'CPF inválido');
    });

    test('retorna null para CPF válido sem máscara', () {
      expect(Validators.validateCpf('52998224725'), isNull);
    });

    test('retorna null para CPF válido com máscara', () {
      expect(Validators.validateCpf('529.982.247-25'), isNull);
    });
  });
}
