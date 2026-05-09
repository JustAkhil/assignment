import 'package:assignment/detail_bloc/detail_bloc.dart';
import 'package:assignment/detail_bloc/detail_event.dart';
import 'package:assignment/detail_bloc/detail_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DetailPage extends StatefulWidget {
  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    int id = ModalRoute.of(context)!.settings.arguments as int;
    context.read<DetailBloc>().add(FetchDetailEvent(id: id));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Story Detail"),
        centerTitle: true,
      ),
      body: BlocBuilder<DetailBloc, DetailState>(
        builder: (context, state) {
          if (state is DetailLoadingState) {
            return Center(child: CircularProgressIndicator());
          }
          if (state is DetailErrorState) {
            return Center(child: Text(state.errMsg));
          }
          if (state is DetailLoadedState) {
            return SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    state.story.title ?? "No Title",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),

                  Text("By: ${state.story.by ?? "Unknown"}"),
                  SizedBox(height: 8),

                  Text("Score: ${state.story.score ?? 0}"),
                  SizedBox(height: 16),

                  if (state.story.url != null)
                    Text(
                      state.story.url!,
                      style: TextStyle(color: Colors.blue),
                    ),
                  SizedBox(height: 16),

                  Text(
                    "Comments (${state.comments.length})",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),

                  ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: state.comments.length,
                    itemBuilder: (context, index) {
                      return Card(
                        margin: EdgeInsets.symmetric(vertical: 6),
                        child: ListTile(
                          leading: CircleAvatar(
                            child: Text("${index + 1}"),
                          ),
                          title: Text(state.comments[index].by ?? "Anonymous"),
                          subtitle: Text(state.comments[index].text ?? ""),
                        ),
                      );
                    },
                  ),
                ],
              ),
            );
          }
          return SizedBox();
        },
      ),
    );
  }
}