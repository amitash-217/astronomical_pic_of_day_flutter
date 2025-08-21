import 'dart:convert';

import 'package:http/http.dart' as http;

class Logger {
  bool enabled = true;
  Future<void> log(String logMessage) async {
    if (enabled) {
      var url = Uri.http('localhost:4051', '/log');
      var headers = {"Content-Type": "application/json"};
      await http.post(url,
          headers: headers, body: jsonEncode({"message": logMessage}));
    }
  }
}
