import 'package:assignment/repository/project_repository.dart';
import 'package:assignment/top_stories_bloc/top_story_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../model/story_model.dart';
import 'top_story_state.dart';

class FetchBloc extends Bloc<FetchEvent, FetchState> {
  ProjectRepository projectRepository;

  FetchBloc({required this.projectRepository}) : super(FetchInitialState()) {
    on<FetchIdEvent>((event, emit) async {
      emit(FetchLoadingState());

      try {
        var ids = await projectRepository.getIds();
        List<StoryModel> stories = [];

        for (int id in ids.take(20)) {
          var data = await projectRepository.getDetail(id: id);
          stories.add(StoryModel.fromJson(data));
        }

        emit(FetchSuccessState(data: stories));
      } catch (e) {
        emit(FetchErrorState(error: e.toString()));
      }
    });
  }
}