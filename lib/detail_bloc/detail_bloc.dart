import 'package:assignment/detail_bloc/detail_event.dart';
import 'package:assignment/detail_bloc/detail_state.dart';
import 'package:assignment/model/story_model.dart';
import 'package:assignment/repository/project_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DetailBloc extends Bloc<DetailEvent, DetailState> {
  final ProjectRepository projectRepository;

  DetailBloc({required this.projectRepository}) : super(DetailInitialState()) {
    on<FetchDetailEvent>((event, emit) async {
      emit(DetailLoadingState());

      try {
        var data = await projectRepository.getDetail(id: event.id);
        StoryModel storyModel = StoryModel.fromJson(data);
        List<StoryModel> comments = [];

        if (storyModel.kids != null) {
          for (int id in storyModel.kids!.take(10)) {
            var commentData = await projectRepository.getDetail(id: id);
            StoryModel comment = StoryModel.fromJson(commentData);
            if (comment.text != null) {
              comments.add(comment);
            }
          }
        }

        emit(DetailLoadedState(story: storyModel, comments: comments));
      } catch (e) {
        emit(DetailErrorState(errMsg: e.toString()));
      }
    });
  }
}