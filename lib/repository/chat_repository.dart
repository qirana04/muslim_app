// ignore: unused_import
import 'package:muslim_app2/services/gemini_services.dart';

class ChatRepository {
  final GeminiService _service;

  ChatRepository(this._service);

  Future<String> sendMessage(String message) async {
    return await _service.getResponse(message);
  }
}

class GeminiService {
  GeminiService(String s);

  getResponse(String message) {}
}