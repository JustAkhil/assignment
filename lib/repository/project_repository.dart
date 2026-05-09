  import 'dart:async';

  import 'package:assignment/data/api_helper.dart';
  import 'package:assignment/data/app_urls.dart';

  class ProjectRepository {
    ApiHelper apiHelper;

    ProjectRepository({required this.apiHelper});

    Future<dynamic> getDetail({required int id}) async{
      try {
        String url = "${AppUrls.STORY_DETAIL_URL}$id.json";
        return await apiHelper.getApi(url: url);
      } catch (e) {
        rethrow;
      }
    }
    Future<dynamic> getIds()async{
      return await apiHelper.getApi(url: AppUrls.TOP_STORIES_URL);
    }
  }
