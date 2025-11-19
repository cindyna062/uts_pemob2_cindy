import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiApiService {
  // GANTI dengan API Key Anda yang sebenarnya
  static const String _apiKey = 'YOUR_API_KEY'; 

  final model = GenerativeModel(
    model: 'gemini-2.5-flash', 
    apiKey: _apiKey,
  );

  Future<String> generateContent(String prompt) async {
    if (_apiKey.isEmpty || _apiKey == 'YOUR_API_KEY') {
      return 'ERROR: API Key belum diatur. Harap ganti YOUR_API_KEY di api_service.dart.';
    }
    
    try {
      final content = [Content.text(prompt)];
      final response = await model.generateContent(content);
      return response.text ?? 'Tidak ada respons dari model.';
    } catch (e) {
      return 'Terjadi kesalahan: $e';
    }
  }
}