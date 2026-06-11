import 'package:http/http.dart';
import 'dart:convert';
class Networking {
  Networking(this.url);
  final String url;
Future  getData()async{
  Response response= await get (Uri.parse(url));
  return jsonDecode(response.body);
}
}