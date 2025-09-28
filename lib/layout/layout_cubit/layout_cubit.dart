import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:social_media_app/models/user_model.dart';
import 'package:social_media_app/utils/constants.dart';
import 'package:social_media_app/view/chats/chats_screen.dart';
import 'package:social_media_app/view/feeds/feeds_screen.dart';
import 'package:social_media_app/view/new_post/new_post_screen.dart';
import 'package:social_media_app/view/settings/settings_screen.dart';
import 'package:social_media_app/view/users/users_screen.dart';

part 'layout_state.dart';

class LayoutCubit extends Cubit<LayoutState> {
  LayoutCubit() : super(LayoutInitial());

  static LayoutCubit get(context) => BlocProvider.of(context);

  UserModel userModel = UserModel.initial();

  void getUserData() async {
    emit(GetUserLoadingState());
    try {
      var res = await FirebaseFirestore.instance
          .collection('users')
          .doc(uId)
          .get();
      print(res.data());
      userModel = UserModel.fromMap(res.data()!);
      emit(GetUserSuccessState());
    } catch (error) {
      emit(GetUserErrorState(error: error.toString()));
    }
  }

  int currentIndex = 0;

  List<Widget> screens = [
    FeedsScreen(),
    ChatsScreen(),
    NewPostScreen(),
    UsersScreen(),
    SettingsScreen(),
  ];
  List<String> titles = ['Home', 'Chats', 'Post', 'Users', 'Settings'];

  void changeBottomNav(int index) {
    if (index == 2) {
      emit(NewPostState());
    } else {
      currentIndex = index;
      emit(ChangeBottomNavState());
    }
  }

  File? profileImage;
  final pickerFileImage = ImagePicker();

  Future<void> getImageProfile() async {
    final pickerFile = await pickerFileImage.pickImage(
      source: ImageSource.gallery,
    );
    if (pickerFile != null) {
      profileImage = File(pickerFile.path);
      emit(ProfileImageSuccessState());
    } else {
      print('No image selected.');
      emit(ProfileImageErrorState());
    }
  }

  File? coverImage;
  final pickerCove = ImagePicker();

  Future<void> getImageCover() async {
    final pickerFile = await pickerCove.pickImage(source: ImageSource.gallery);
    if (pickerFile != null) {
      coverImage = File(pickerFile.path);
      emit(CoverImageSuccessState());
    } else {
      print('No image selected.');
      emit(CoverImageErrorState());
    }
  }

  void uploadProfileImage() async {
    try {
      var res = await firebase_storage.FirebaseStorage.instance
          .ref()
          .child('users${Uri.file(profileImage!.path).pathSegments.last}')
          .putFile(profileImage!);
      res.ref
          .getDownloadURL()
          .then((onValue) {
            print(onValue);
          })
          .catchError((onError) {});
    } catch (error) {}
  }
}
