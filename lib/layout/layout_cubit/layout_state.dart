part of 'layout_cubit.dart';

@immutable
sealed class LayoutState {}

final class LayoutInitial extends LayoutState {}

class GetUserLoadingState extends LayoutState {}

class GetUserSuccessState extends LayoutState {}

class GetUserErrorState extends LayoutState {
  final String error;

  GetUserErrorState({required this.error});
}

class ChangeBottomNavState extends LayoutState {}

class NewPostState extends LayoutState {}

class ProfileImageSuccessState extends LayoutState {}

class ProfileImageErrorState extends LayoutState {}

class CoverImageSuccessState extends LayoutState {}

class CoverImageErrorState extends LayoutState {}
