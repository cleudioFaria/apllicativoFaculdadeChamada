import 'package:chamada_app/perfil_usuario.dart';
import 'package:chamada_app/viewmodels/login_viewmodel.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late LoginViewModel viewModel;

  setUp(() {
    viewModel = LoginViewModel();
  });

  group('LoginViewModel', () {
    test('formularioValido exige identificador e senha', () {
      expect(
        viewModel.formularioValido(
          identificador: '',
          senha: '',
          perfil: PerfilUsuario.aluno,
        ),
        isFalse,
      );
      expect(
        viewModel.formularioValido(
          identificador: '2024001',
          senha: 'secret',
          perfil: PerfilUsuario.aluno,
        ),
        isTrue,
      );
    });

    test('validarIdentificador delega para AuthValidators', () {
      expect(
        viewModel.validarIdentificador('', PerfilUsuario.motorista),
        'Informe o Identificador (motorista)',
      );
      expect(
        viewModel.validarIdentificador('M-001', PerfilUsuario.motorista),
        isNull,
      );
    });

    test('loginDemonstracaoValido aceita credenciais de demo', () {
      expect(
        viewModel.loginDemonstracaoValido('teste@email.com', '123456'),
        isTrue,
      );
      expect(
        viewModel.loginDemonstracaoValido('outro@email.com', '123456'),
        isFalse,
      );
    });
  });
}
