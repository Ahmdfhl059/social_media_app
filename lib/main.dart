import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_media_app/layout/layout_cubit/layout_cubit.dart';
import 'package:social_media_app/utils/constants.dart';
import 'package:social_media_app/utils/secure_storage.dart';
import 'package:social_media_app/view/login/login_screen.dart';
 import 'firebase_options.dart';
import 'layout/layout.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  uId=await SecureStorage.getUID();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => LayoutCubit()..getUserData())
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home:uId.isNotEmpty?Layout():LoginScreen(),
      ),
    );
  }
}
