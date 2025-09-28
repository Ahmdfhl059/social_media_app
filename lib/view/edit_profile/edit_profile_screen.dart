import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_media_app/layout/layout_cubit/layout_cubit.dart';
import 'package:social_media_app/shared/components/components.dart';
import 'package:social_media_app/shared/styles/icons_broken.dart';
import 'package:social_media_app/utils/constants.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var nameController = TextEditingController();
    var bioController = TextEditingController();

    return BlocConsumer<LayoutCubit, LayoutState>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        var userModel = LayoutCubit.get(context).userModel;
        var profileImage = LayoutCubit.get(context).profileImage;
        var coverImage = LayoutCubit.get(context).coverImage;
        nameController.text=userModel.name;
        bioController.text=userModel.bio;
        return Scaffold(
          appBar: defaultAppBar(
            context: context,
            title: 'Edit Profile',
            actions: [
              DefaultIconButton(
                onPressed: () {
                  LayoutCubit.get(context).uploadProfileImage();
                },
                icon: Icon(Icons.check),
                size: 30,
                color: defaultColor,
              ),
            ],
          ),
          body: Padding(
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
                        child: Stack(
                          alignment: AlignmentDirectional.topEnd,
                          children: [
                            Container(
                              height: 180.0,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(4),
                                  topRight: Radius.circular(4),
                                ),
                                image: DecorationImage(
                                  image:coverImage==null? NetworkImage(userModel.cover):FileImage(coverImage),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: CircleAvatar(
                                radius: 18,
                                backgroundColor: defaultColor,
                                child: DefaultIconButton(
                                  onPressed: () {
                                    LayoutCubit.get(context).getImageCover();
                                  },
                                  icon: Icon(
                                    IconlyBroken.camera,
                                    size: 18,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Stack(
                        alignment: Alignment(.9, .8),
                        children: [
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
                              backgroundImage: profileImage==null
                                  ? NetworkImage(userModel.image)
                                  : FileImage(profileImage),
                            ),
                          ),
                          CircleAvatar(
                            radius: 18,
                            backgroundColor: defaultColor,
                            child: DefaultIconButton(
                              onPressed: () {
                                LayoutCubit.get(context).getImageProfile();
                              },
                              icon: Icon(
                                IconlyBroken.camera,
                                size: 20,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                CustomTextFormFiled(
                  controller: nameController,
                  type: TextInputType.name,
                  label: 'Name',
                  prefix: IconlyBroken.user2,
                  borderColor: defaultColor,
                  validate: (String? value) {
                    if (value!.isEmpty) {
                      return 'name must not be empty';
                    }
                  },
                ),
                SizedBox(height: 10),
                CustomTextFormFiled(
                  controller: bioController,
                  type: TextInputType.text,
                  label: 'Bio',
                  prefix: IconlyBroken.infoCircle,
                  borderColor: defaultColor,
                  validate: (String? value) {
                    if (value!.isEmpty) {
                      return 'bio must not be empty';
                    }
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
