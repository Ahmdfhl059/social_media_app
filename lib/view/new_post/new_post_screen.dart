import 'package:flutter/material.dart';
import 'package:social_media_app/shared/components/components.dart';
import 'package:social_media_app/shared/styles/icons_broken.dart';

class NewPostScreen extends StatelessWidget {
  const NewPostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:defaultAppBar(context: context,title: 'Add Post'),
    );
  }
}
