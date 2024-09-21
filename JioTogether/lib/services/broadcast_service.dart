import 'dart:async';

import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:uuid/uuid.dart';

class BroadcastService {
  // ignore: constant_identifier_names
  static const String BASE_URL =
      'https://broadcast-service-sit.apps.hackathon.cnasg.dellcsc.com';

  Future<Map<String, dynamic>?> sendBroadcast(
    String sender,
    String receipient,
    String subject,
    String message,
    bool isBroadcast,
  ) async {
    final Uri uri = Uri.parse("$BASE_URL/update");
    final key = const Uuid().v4();

    try {
      http.Response response = await http.post(uri, body: {
        'key': key,
        'sender': sender,
        'receipient': isBroadcast ? "*" : receipient,
        'subject': subject,
        'message': message,
      });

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
