import 'package:flutter/widgets.dart';
import 'package:stomp_dart_client/stomp_dart_client.dart';
import 'package:track_my_vehicle_driver/constant/AppApiData.dart';

class StompClientConfig {
  StompClientConfig._();

  static final StompClientConfig _instance =
      StompClientConfig._(); // Fixed singleton
  factory StompClientConfig.instance() => _instance;
  late StompClient _stompClient;

  StompClient get client => _stompClient;
  bool connected = false;

  void connect(Function(StompFrame frame) onConnect) {
    debugPrint('========================$connected=============');
    if (connected) return;

    _stompClient = StompClient(
      config: StompConfig(
        url: AppApiData.WEB_SOCKET_URL,
        onConnect: (frame) {
          debugPrint('STOMP: Connected successfully');
          connected = true;
          onConnect(frame);
        },
        onWebSocketError: (e) => debugPrint('STOMP: Web Socket Error: $e'),
        onStompError: (f) => debugPrint('STOMP: Stomp Error: ${f.body}'),
        onDisconnect: (f) => connected = false,
      ),
    );

    _stompClient.activate();
  }
}
