import 'dart:async';
import 'dart:io';

import 'package:path/path.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class AiService {
  // ignore: constant_identifier_names
  static const String BASE_URL =
      'https://ai-service-sit.apps.hackathon.cnasg.dellcsc.com';

  Future<Map<String, dynamic>?> parseImage(File image) async {
    final Uri uri = Uri.parse("$BASE_URL/parse-activity");

    // Open a bytestream
    http.ByteStream stream = http.ByteStream(image.openRead().cast());

    // Get file length
    int length = await image.length();

    try {
      http.MultipartRequest request = http.MultipartRequest("POST", uri);

      // Multipart that takes file
      var multipartFile = http.MultipartFile('image', stream, length,
          filename: basename(image.path));

      // Add file to multipart
      request.files.add(multipartFile);

      // Send
      final streamedResponse = await request.send().timeout(
            const Duration(seconds: 120),
            onTimeout: () => throw TimeoutException("timeout"),
          );

      String body = await streamedResponse.stream.bytesToString();
      Map<String, dynamic> decodedResponse = jsonDecode(body);

      if (!decodedResponse['status']) {
        return null;
      }

      String dataString = decodedResponse['data'];
      Map<String, dynamic> dataMap = jsonDecode(dataString);

      return dataMap;
    } catch (e) {
      return null;
    }
  }

  Future<Map<String, dynamic>?> getInsights(
      String username, String email) async {
    final Uri uri = Uri.parse("$BASE_URL/get-insights");

    try {
      http.Response response =
          await http.post(uri, body: {'username': username, 'email': email});

      Map<String, dynamic> decodedResponse = jsonDecode(response.body);

      if (!decodedResponse['status']) {
        return null;
      }

      return decodedResponse;
    } catch (e) {
      return null;
    }
  }
}
