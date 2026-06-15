import '../core/auth_validators.dart';
import '../perfil_usuario.dart';

/// Lógica de validação da tela de login (testável com testes unitários).
class LoginViewModel {
  String? validarIdentificador(String? value, PerfilUsuario perfil) {
    return AuthValidators.identificador(value, perfil);
  }

  String? validarSenha(String? value) {
    return AuthValidators.senhaLogin(value);
  }

  /// Formulário válido quando identificador e senha passam nas regras.
  bool formularioValido({
    required String identificador,
    required String senha,
    required PerfilUsuario perfil,
  }) {
    return validarIdentificador(identificador, perfil) == null &&
        validarSenha(senha) == null;
  }

  bool loginDemonstracaoValido(String email, String senha) {
    return AuthValidators.loginDemonstracaoValido(
      email: email,
      senha: senha,
    );
  }
}
