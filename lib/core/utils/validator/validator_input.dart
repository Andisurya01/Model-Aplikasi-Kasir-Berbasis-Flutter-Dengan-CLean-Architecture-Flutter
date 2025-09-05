typedef Validator = String? Function(String? value);

class ValidatorInput {
  /// Validasi email
  static String? email(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email tidak boleh kosong';
    }

    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Format email tidak valid';
    }

    return null;
  }

  /// Validasi password sederhana
  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password tidak boleh kosong';
    }

    if (value.length < 8) {
      return 'Password minimal 8 karakter';
    }

    final lowerCase = RegExp(r'(?=.*[a-z])');
    final upperCase = RegExp(r'(?=.*[A-Z])');
    final number = RegExp(r'(?=.*[0-9])');
    final symbol = RegExp(r'(?=.*[!@#$%^&*])');

    if (!lowerCase.hasMatch(value)) {
      return 'Password harus mengandung huruf kecil';
    }
    if (!upperCase.hasMatch(value)) {
      return 'Password harus mengandung huruf besar';
    }
    if (!number.hasMatch(value)) {
      return 'Password harus mengandung angka';
    }
    if (!symbol.hasMatch(value)) {
      return 'Password harus mengandung simbol (!@#\$%^&*)';
    }

    return null; 
  }

  /// Validator field wajib isi (tanpa nama field khusus)
  static String? notEmpty(String? value) {
    if (value == null || value.isEmpty) {
      return 'Field tidak boleh kosong';
    }
    return null;
  }

  /// Validator notEmpty tapi bisa kasih nama field (gunakan closure)
  static Validator notEmptyWithName(String fieldName) {
    return (String? value) {
      if (value == null || value.isEmpty) {
        return '$fieldName tidak boleh kosong';
      }
      return null;
    };
  }

  /// Validator panjang minimal
  static Validator minLength(int min) {
    return (String? value) {
      if (value == null || value.isEmpty) {
        return 'Field tidak boleh kosong';
      }
      if (value.length < min) {
        return 'Minimal $min karakter';
      }
      return null;
    };
  }

  /// Validator angka
  static String? isNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Field tidak boleh kosong';
    }
    if (int.tryParse(value) == null) {
      return 'Harus berupa angka';
    }
    return null;
  }
}
