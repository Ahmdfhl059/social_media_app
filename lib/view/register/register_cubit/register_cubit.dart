import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_media_app/models/user_model.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super(RegisterInitialState());

  static RegisterCubit get(context) => BlocProvider.of(context);

  void userRegister({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    try {
      emit(RegisterLoadingState());
      final res = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      print(res.user?.email);
      print(res.user?.uid);
      userCreate(name: name, email: email, phone: phone, uId: res.user!.uid);
    } catch (error) {
      emit(RegisterErrorState(error: error.toString()));
    }
  }

  void userCreate({
    required String name,
    required String email,
    required String phone,
    required String uId,
  }) async {
    try {
      UserModel model = UserModel(
        name: name,
        email: email,
        phone: phone,
        uId: uId,
        bio: 'write you bio ...',
        image: 'https://img.freepik.com/free-photo/portrait-person-attending-vibrant-techno-music-party_23-2150551577.jpg',
        cover: 'https://img.freepik.com/free-photo/portrait-person-attending-vibrant-techno-music-party_23-2150551577.jpg',
      );
      FirebaseFirestore.instance.collection('users').doc(uId).set(
        model.toMap(),
      );
      emit(CreateUserSuccessState());
    } catch (error) {
      emit(CreateUserErrorState(error: error.toString()));
    }
  }
}
