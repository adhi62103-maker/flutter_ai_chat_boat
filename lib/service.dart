import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiService {
  static String apikey = "AIzaSyAQ49F3y1xdDBSQVGL98u1ac-MwCVJFtyY";
  static final Uri link = Uri.parse(
    "https://generativelanguage.googleapis.com/v1/models/gemini-2.5-flash:generateContent?key=$apikey",
  );
  Future<String> sentmessege(String usermessage) async {
  final headers = {'Content-Type': 'application/json'};
  final body = jsonEncode({
    "contents": [
      {
        "parts": [
          {"text": usermessage},
        ],
      },
    ],
  });

  final response = await http.post(link, headers: headers, body: body);
  print(response.statusCode);

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
      String reply =
        data["candidates"][0]["content"]["parts"][0]["text"];

    reply = reply.replaceAll('*', '');

    return reply;
  } 
  else {
    return "faild to fetch";
  }
}

}
