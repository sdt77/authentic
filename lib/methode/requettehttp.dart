import 'dart:async';
import 'dart:io';
import 'package:http/http.dart' as http;

class ESP32Client {
  final String baseUrl;
  final Duration timeout;

  // Constructeur avec paramètres optionnels
  ESP32Client({
    this.baseUrl = 'http://192.168.4.1', // IP par défaut
    this.timeout = const Duration(seconds: 5),
  });

  // Méthode générique pour les requêtes GET
  Future<String> getData({String endpoint = '/'}) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl$endpoint'),
      ).timeout(timeout);

      if (response.statusCode == 200) {
        return response.body;
      } else {
        throw HttpException(
          'Erreur HTTP: ${response.statusCode}',
          uri: Uri.parse('$baseUrl$endpoint'),
        );
      }
    } on http.ClientException catch (e) {
      throw HttpException(
        'Erreur de connexion: ${e.message}',
        uri: Uri.parse('$baseUrl$endpoint'),
      );
    } on TimeoutException {
      throw TimeoutException(
        'La requête a expiré après ${timeout.inSeconds} secondes',
      );
    } catch (e) {
      throw Exception('Erreur inattendue: $e');
    }
  }
}



// Exemple d'utilisation
