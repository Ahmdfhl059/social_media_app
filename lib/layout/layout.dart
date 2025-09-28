import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:social_media_app/layout/layout_cubit/layout_cubit.dart';
import 'package:social_media_app/shared/components/components.dart';
import 'package:social_media_app/shared/styles/icons_broken.dart';
import 'package:social_media_app/utils/constants.dart';
import 'package:social_media_app/view/new_post/new_post_screen.dart';

class Layout extends StatelessWidget {
  const Layout({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LayoutCubit, LayoutState>(
      listener: (context, state) {
        if(state is NewPostState){
          navigateTo(context, NewPostScreen());
        }
      },
      builder: (context, state) {
        var cubit = LayoutCubit.get(context);
        return Scaffold(
          appBar: AppBar(
            title: Text(cubit.titles[cubit.currentIndex]),
            actions: [
              DefaultIconButton(
                onPressed: () {},
                icon: Icon(IconlyBroken.notification),
              ),
              DefaultIconButton(
                onPressed: () {},
                icon: Icon(IconlyBroken.search),
              ),
            ],
          ),
          body: cubit.screens[cubit.currentIndex],
          bottomNavigationBar: GNav(
            tabs: [
              GButton(icon: IconlyBroken.home),
              GButton(icon: IconlyBroken.chat),
              GButton(icon: IconlyBroken.paperPlus),
              GButton(icon: IconlyBroken.location),
              GButton(icon: IconlyBroken.setting),
            ],
            selectedIndex: cubit.currentIndex,
            onTabChange: (index) {
              cubit.changeBottomNav(index);
            },
            color: Colors.grey,
            activeColor: defaultColor,
            iconSize: 30,
            hoverColor: defaultColor,
          ),
        );
      },
    );
  }
}
