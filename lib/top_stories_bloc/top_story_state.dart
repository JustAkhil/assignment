import 'package:assignment/model/story_model.dart';

abstract class FetchState{}
class FetchInitialState extends FetchState{}
class FetchLoadingState extends FetchState{}
class FetchSuccessState extends FetchState{
  List<StoryModel> data;
  FetchSuccessState({required this.data});
}
class FetchErrorState extends FetchState{
  final String error;
  FetchErrorState({required this.error});
}