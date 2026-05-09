  import 'package:assignment/constants/app_routes/app_routes.dart';
  import 'package:assignment/top_stories_bloc/top_story_bloc.dart';
  import 'package:assignment/top_stories_bloc/top_story_event.dart';
  import 'package:assignment/top_stories_bloc/top_story_state.dart';
  import 'package:flutter/material.dart';
  import 'package:flutter_bloc/flutter_bloc.dart';
  class HomePage extends StatefulWidget {
    @override
    State<HomePage> createState() => _HomePageState();
  }

  class _HomePageState extends State<HomePage> {

    @override
    void initState() {
      super.initState();
      context.read<FetchBloc>().add(FetchIdEvent());
    }

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          title: Text("Trending News"),
          centerTitle: true,
        ),

        body: BlocBuilder<FetchBloc, FetchState>(
          builder: (context, state) {
            if (state is FetchLoadingState) {
              return Center(child: CircularProgressIndicator());
            }
            if (state is FetchErrorState) {
              return Center(child: Text(state.error));
            }
            if (state is FetchSuccessState) {
              return ListView.builder(
                itemCount: state.data.length,
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),

                    child: ListTile(
                      leading: CircleAvatar(
                        child: Text("${index + 1}"),
                      ),

                      title: Text(
                        state.data[index].title ?? "No Title",
                        style: TextStyle(fontWeight: FontWeight.bold),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),

                      subtitle: Text(
                        "By: ${state.data[index].by ?? "Unknown"}",
                      ),

                      trailing: Icon(Icons.arrow_forward_ios),

                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          AppRoutes.detailPage,
                          arguments: state.data[index].id,
                        );
                      },
                    ),
                  );
                },
              );
            }

            return SizedBox();
          },
        ),
      );
    }
  }