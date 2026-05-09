import 'package:assignment/model/story_model.dart';

abstract class DetailState {}

class DetailInitialState extends DetailState {}

class DetailLoadingState extends DetailState {}

class DetailLoadedState extends DetailState {
  final StoryModel story;
  final List<StoryModel>comments;
  DetailLoadedState({required this.story,required this.comments});
}

class DetailErrorState extends DetailState {
  final String errMsg;

  DetailErrorState({required this.errMsg});
}