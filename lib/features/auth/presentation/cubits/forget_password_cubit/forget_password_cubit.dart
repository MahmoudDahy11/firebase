import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../domain/repo/auth_repo.dart';

part 'forget_password_state.dart';

class ForgetPasswordCubit extends Cubit<ForgetPasswordState> {
  ForgetPasswordCubit(this._firebaseAuthrepo) : super(ForgetPasswordInitial());
  final FirebaseAuthRepo _firebaseAuthrepo;

  Future<void> sendResetLink(String email) async {
    if (isClosed) return;
    emit(ForgetPasswordLoading());
    final result = await _firebaseAuthrepo.sendPasswordResetEmail(email);
    if (isClosed) return;
    result.fold(
      (failure) => emit(ForgetPasswordFailure(errMessage: failure.errMessage)),
      (_) => emit(
        const ForgetPasswordSuccess(
          message: 'Password reset link sent to your email',
        ),
      ),
    );
  }
}
