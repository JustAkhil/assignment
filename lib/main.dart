import 'package:assignment/constants/app_routes/app_routes.dart';
import 'package:assignment/data/api_helper.dart';
import 'package:assignment/detail_bloc/detail_bloc.dart';
import 'package:assignment/repository/project_repository.dart';
import 'package:assignment/top_stories_bloc/top_story_bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => FetchBloc(projectRepository:ProjectRepository(apiHelper: ApiHelper()))),
        BlocProvider(create: (_)=> DetailBloc(projectRepository: ProjectRepository(apiHelper: ApiHelper())))
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.homePage,
      routes: AppRoutes.routes(),
    );
  }
}
