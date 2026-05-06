class Validators {
  // ── E-mail ────────────────────────────────────────────────────────────────
  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Informe o e-mail';
    }

    final trimmed = value.trim();
    final emailRegex = RegExp(r'^[a-zA-Z0-9._%+\-]+@[a-zA-Z0-9.\-]+\.[a-zA-Z]{2,}$');
    if (!emailRegex.hasMatch(trimmed)) {
      return 'E-mail inválido';
    }

    return null;
  }

  // ── Senha ─────────────────────────────────────────────────────────────────
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Informe a senha';
    }

    if (value.length < 6) {
      return 'A senha deve ter pelo menos 6 caracteres';
    }

    if (value.length > 128) {
      return 'A senha deve ter no máximo 128 caracteres';
    }

    return null;
  }

  // ── Confirmação de senha ──────────────────────────────────────────────────
  static String? Function(String?) validateConfirmPassword(String? original) {
    return (String? value) {
      if (value == null || value.isEmpty) {
        return 'Confirme a senha';
      }
      if (value != original) {
        return 'As senhas não coincidem';
      }
      return null;
    };
  }

  // ── Nome ──────────────────────────────────────────────────────────────────
  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Informe o nome';
    }

    if (value.trim().length < 2) {
      return 'O nome deve ter pelo menos 2 caracteres';
    }

    if (value.trim().length > 100) {
      return 'O nome deve ter no máximo 100 caracteres';
    }

    final nameRegex = RegExp(r"^[a-zA-ZÀ-ÿ\s'\-]+$");
    if (!nameRegex.hasMatch(value.trim())) {
      return 'O nome deve conter apenas letras';
    }

    return null;
  }

  // ── Campo obrigatório genérico ────────────────────────────────────────────
  static String? validateRequired(String? value, {String fieldName = 'Campo'}) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName é obrigatório';
    }
    return null;
  }

  // ── Telefone ──────────────────────────────────────────────────────────────
  static String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Informe o telefone';
    }

    final digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.length < 10 || digits.length > 11) {
      return 'Telefone inválido (10 ou 11 dígitos)';
    }

    return null;
  }

  // ── CPF ───────────────────────────────────────────────────────────────────
  static String? validateCpf(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Informe o CPF';
    }

    final digits = value.replaceAll(RegExp(r'\D'), '');

    if (digits.length != 11) {
      return 'CPF inválido';
    }

    if (RegExp(r'^(\d)\1{10}$').hasMatch(digits)) {
      return 'CPF inválido';
    }

    int sum = 0;
    for (int i = 0; i < 9; i++) {
      sum += int.parse(digits[i]) * (10 - i);
    }
    int remainder = (sum * 10) % 11;
    if (remainder == 10 || remainder == 11) remainder = 0;
    if (remainder != int.parse(digits[9])) return 'CPF inválido';

    sum = 0;
    for (int i = 0; i < 10; i++) {
      sum += int.parse(digits[i]) * (11 - i);
    }
    remainder = (sum * 10) % 11;
    if (remainder == 10 || remainder == 11) remainder = 0;
    if (remainder != int.parse(digits[10])) return 'CPF inválido';

    return null;
  }
}
