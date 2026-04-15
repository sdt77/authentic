import 'dart:convert';
import 'package:authentic/Widget/recy.dart';
import 'package:web_socket_channel/web_socket_channel.dart';


class SocketService {
  static const String _url = 'ws://192.168.4.1:81';
  WebSocketChannel? _channel;
  bool _isConnected = false;

  // Stream pour écouter les données
  Stream<Recy_data> get dataStream => _channel?.stream
      .where((data) => data is String)
      .map((data) => Recy_data.fromJson(json.decode(data)))
      .handleError((error) => print('WebSocket error: $error'))
      ?? Stream.error('Not connected');

  Future<void> connect(Null Function(dynamic data) param0) async {
    try {
      _channel = WebSocketChannel.connect(Uri.parse(_url));
      _isConnected = true;
      print('WebSocket connected');
    } catch (e) {
      print('Connection error: $e');
      _isConnected = false;
      rethrow;
    }
  }

  Future<void> sendCommand(String command) async {
    if (_isConnected && _channel != null) {
      _channel!.sink.add(command);
    }
  }

  Future<void> disconnect() async {
    await _channel?.sink.close();
    _isConnected = false;
  }
}