import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_media_app/utils/secure_storage.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitialState());

  static LoginCubit get(context) => BlocProvider.of(context);

  void userLogin({required String email, required String password}) async {
    emit(LoginLoadingState());
    try {
      final res = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (res.user!.uid.isNotEmpty) {
        await SecureStorage.storeUID(res.user!.uid);
      }
      print(res.user!.uid);
      print(res.user?.email);
      emit(LoginSuccessState());
    } catch (error) {
      emit(LoginErrorState(error: error.toString()));
    }
  }
}
