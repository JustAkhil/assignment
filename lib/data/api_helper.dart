import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart'as http;

import 'app_exception.dart';
class ApiHelper{
  getApi({required String url}) async {
    try{
      var uri=Uri.parse(url);
      http.Response res=await http.get(uri);
      return handleResponse(response: res);
    }on SocketException catch(e){
      throw FetchDataException(errMsg: e.toString());
    }
  }
  dynamic handleResponse({required http.Response response}) {
    switch (response.statusCode) {
      case 200:
        return jsonDecode(response.body);
      case 400:
        throw BadRequestException(errMsg: response.body.toString());
      case 401:
      case 403:
        throw UnauthorisedException(errMsg: response.body.toString());
      default:
        throw FetchDataException(
          errMsg: "Error occurred with code : ${response.statusCode}",
        );
    }
  }
}