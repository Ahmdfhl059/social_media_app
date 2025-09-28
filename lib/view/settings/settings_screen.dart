import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_media_app/layout/layout_cubit/layout_cubit.dart';
import 'package:social_media_app/shared/components/components.dart';
import 'package:social_media_app/shared/styles/icons_broken.dart';
import 'package:social_media_app/utils/constants.dart';
import 'package:social_media_app/view/edit_profile/edit_profile_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LayoutCubit, LayoutState>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        var userModel = LayoutCubit.get(context).userModel;
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              SizedBox(
                height: 240,
                child: Stack(
                  alignment: AlignmentDirectional.bottomCenter,
                  children: [
                    Align(
                      alignment: AlignmentDirectional.topCenter,
                      child: Container(
                        height: 180.0,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(4),
                            topRight: Radius.circular(4),
                          ),
                          image: DecorationImage(
                            image: NetworkImage(userModel.cover),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    CircleAvatar(
                      radius: 74,
                      backgroundColor: Theme.of(
                        context,
                      ).scaffoldBackgroundColor,
                      child: CircleAvatar(
                        radius: 70,
                        backgroundColor: Theme.of(
                          context,
                        ).scaffoldBackgroundColor,
                        backgroundImage: NetworkImage(userModel.image),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 5),
              DefaultText(
                text: userModel.name,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              DefaultText(
                text: userModel.bio,
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20.0),
                child: Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () {},
                        child: Column(
                          children: [
                            DefaultText(
                              text: '100',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            DefaultText(
                              text: 'Posts',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: InkWell(
                        onTap: () {},
                        child: Column(
                          children: [
                            DefaultText(
                              text: '265',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            DefaultText(
                              text: 'Photos',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: InkWell(
                        onTap: () {},
                        child: Column(
                          children: [
                            DefaultText(
                              text: '10k',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            DefaultText(
                              text: 'Followers',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: InkWell(
                        onTap: () {},
                        child: Column(
                          children: [
                            DefaultText(
                              text: '64',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            DefaultText(
                              text: 'Followings',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: DefaultButton(
                      background: Theme.of(context).scaffoldBackgroundColor,
                      onPress: () {},
                      style: BorderStyle.solid,
                      textColor: defaultColor,
                      text: 'Add Photos',
                      height: 45,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(width: 10),
                  DefaultButton(
                    height: 45,
                    width: 80,
                    background: Theme.of(context).scaffoldBackgroundColor,
                    icons: IconlyBroken.edit,
                    onPress: () {
                      navigateTo(context, EditProfileScreen());
                    },
                    style: BorderStyle.solid,
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
