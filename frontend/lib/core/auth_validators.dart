import '../perfil_usuario.dart';

/// Regras de validação de formulários (login e cadastro) — testáveis sem UI.
class AuthValidators {
  AuthValidators._();

  static String? identificador(String? value, PerfilUsuario perfil) {
    if (value == null || value.trim().isEmpty) {
      return perfil == PerfilUsuario.aluno
          ? 'Informe a Matrícula'
          : 'Informe o Identificador (motorista)';
    }
    return null;
  }

  static String? senhaLogin(String? value) {
    if (value == null || value.isEmpty) {
      return 'Informe a senha';
    }
    return null;
  }

  static String? senhaCadastro(String? value) {
    if (value == null || value.length < 6) {
      return 'Mínimo de 6 caracteres';
    }
    return null;
  }

  static String? confirmarSenha(String? value, String senha) {
    if (value != senha) {
      return 'As senhas não coincidem';
    }
    return null;
  }

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Informe o e-mail';
    }
    if (!value.contains('@')) {
      return 'E-mail inválido';
    }
    return null;
  }

  static String? nome(String? value) {
    if (value == null || value.trim().length < 3) {
      return 'Informe o nome completo';
    }
    return null;
  }

  static String? telefoneMotorista(String? value) {
    if (value == null || value.trim().length < 8) {
      return 'Informe um telefone válido';
    }
    return null;
  }

  /// Exemplo didático (documento de testes): par fixo aceito em demonstração.
  static bool loginDemonstracaoValido({
    required String email,
    required String senha,
    String emailEsperado = 'teste@email.com',
    String senhaEsperada = '123456',
  }) {
    return email == emailEsperado && senha == senhaEsperada;
  }
}
