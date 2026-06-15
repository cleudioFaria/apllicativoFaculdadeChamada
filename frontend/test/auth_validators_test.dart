import 'package:chamada_app/core/auth_validators.dart';
import 'package:chamada_app/perfil_usuario.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AuthValidators', () {
    test('identificador vazio retorna mensagem por perfil', () {
      expect(
        AuthValidators.identificador('', PerfilUsuario.aluno),
        'Informe a Matrícula',
      );
      expect(
        AuthValidators.identificador('', PerfilUsuario.motorista),
        'Informe o Identificador (motorista)',
      );
    });

    test('senhaLogin vazia retorna erro', () {
      expect(AuthValidators.senhaLogin(''), 'Informe a senha');
      expect(AuthValidators.senhaLogin('abc'), isNull);
    });

    test('senhaCadastro exige mínimo de 6 caracteres', () {
      expect(AuthValidators.senhaCadastro('12345'), 'Mínimo de 6 caracteres');
      expect(AuthValidators.senhaCadastro('123456'), isNull);
    });

    test('confirmarSenha compara com senha original', () {
      expect(
        AuthValidators.confirmarSenha('outra', '123456'),
        'As senhas não coincidem',
      );
      expect(AuthValidators.confirmarSenha('123456', '123456'), isNull);
    });

    test('email valida presença e formato', () {
      expect(AuthValidators.email(''), 'Informe o e-mail');
      expect(AuthValidators.email('invalido'), 'E-mail inválido');
      expect(AuthValidators.email('a@b.com'), isNull);
    });

    test('loginDemonstracaoValido aceita par fixo', () {
      expect(
        AuthValidators.loginDemonstracaoValido(
          email: 'teste@email.com',
          senha: '123456',
        ),
        isTrue,
      );
      expect(
        AuthValidators.loginDemonstracaoValido(
          email: 'outro@email.com',
          senha: '123456',
        ),
        isFalse,
      );
    });
  });
}
