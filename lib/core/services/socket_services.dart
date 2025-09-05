import 'package:project_skripsi/core/constant/crucial.dart';
import 'package:socket_io_client/socket_io_client.dart' as id;

class SocketService {
  static final SocketService _instance = SocketService._internal();
  factory SocketService() => _instance;
  SocketService._internal();

  id.Socket? socket;

  void connect() {
    socket = id.io(
      AppCrucial.baseUrlSocket,
      id.OptionBuilder()
          .setTransports(['websocket'])
          .disableAutoConnect()
          .build(),
    );

    socket!.connect();

    socket!.onConnect((_) {
      print("✅ Socket connected");
    });

    socket!.onDisconnect((_) {
      print("❌ Socket disconnected");
    });

    socket!.onConnectError((err) {
      print("⚠️ Connect error: $err");
    });

    socket!.onError((err) {
      print("⚠️ Socket error: $err");
    });
  }

  void disconnect() {
    socket?.disconnect();
  }
}
