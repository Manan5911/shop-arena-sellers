import 'dart:typed_data';
import 'package:http/http.dart' as http;
import 'package:shop_arena_sellers/global_data.dart';

class ApiConsumer{
  Future<Uint8List> removeImageBackgroundApi(String imagePath) async{
    var requestApi = http.MultipartRequest(
      "POST",
      Uri.parse("https://api.remove.bg/v1.0/removebg")
    );

    requestApi.files.add(
      await http.MultipartFile.fromPath(
        "image_file",
        imagePath
      )
    );

    requestApi.headers.addAll(
      {
        "X-API-Key": apiKeyRemoveImageBackground
      }
    );

    final responseFromApi = await requestApi.send();

    if(responseFromApi.statusCode == 200){
      http.Response getTransparentImageFromResponse = await http.Response.fromStream(responseFromApi);
      return getTransparentImageFromResponse.bodyBytes;
    }
    else{
      throw Exception("Error Occured:: "+ responseFromApi.statusCode.toString());
    }
  }
}