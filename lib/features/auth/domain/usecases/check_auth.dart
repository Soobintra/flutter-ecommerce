import '../../../../core/usecases/usecase.dart';
import '../repositories/auth_repository.dart';

class CheckAuth {
  final AuthRepository repository;

  CheckAuth(this.repository);

  Future<bool> call(NoParams params) async {
    return await repository.isAuthenticated();
  }
}
