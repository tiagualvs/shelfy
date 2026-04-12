part of 'shelfy.dart';

abstract class WebSocket extends Injectable {
  final String path;
  final Set<WebSocketClient> _clients = {};

  WebSocket(this.path);

  shelf.Handler call() {
    return shelf_websocket.webSocketHandler((ws, _) {
      late StreamSubscription subscription;

      final client = WebSocketClient.fromChannel(ws);

      if (_clients.add(client)) onConnect(client);

      subscription = ws.stream.listen(
        (event) {
          final message = WebSocketMessage.decode(event);
          if (message.isEmpty) return;
          return onMessage(client, message);
        },
        onDone: () async {
          onDisconnect(client);
          _clients.removeWhere((c) => c.id == client.id);
          subscription.cancel();
          return await ws.sink.close();
        },
        onError: (err) async {
          onDisconnect(client);
          _clients.removeWhere((c) => c.id == client.id);
          subscription.cancel();
          return ws.sink.close();
        },
        cancelOnError: true,
      );
    });
  }

  /// The number of clients connected.
  int get length => _clients.length;

  /// Called when a client connects.
  void onConnect(WebSocketClient client);

  /// Called when a client sends a message.
  void onMessage(WebSocketClient client, WebSocketMessage message);

  /// Called when a client disconnects.
  void onDisconnect(WebSocketClient client);
}

class WebSocketClient {
  final String id;
  final ws.WebSocketChannel _channel;

  const WebSocketClient._(this.id, this._channel);

  factory WebSocketClient.fromChannel(ws.WebSocketChannel channel) {
    return WebSocketClient._(UuidV7().generate(), channel);
  }

  void send(WebSocketMessage message) => _channel.sink.add(message.toJson());

  @override
  bool operator ==(covariant WebSocketClient other) {
    if (identical(this, other)) return true;

    return other.id == id && other._channel == _channel;
  }

  @override
  int get hashCode => id.hashCode ^ _channel.hashCode;
}

class WebSocketMessage {
  final String type;
  final Map<String, dynamic> data;

  const WebSocketMessage({required this.type, required this.data});

  const WebSocketMessage.empty() : this(type: '', data: const {});

  const WebSocketMessage.connect(Map<String, dynamic> data) : this(type: 'connect', data: data);

  const WebSocketMessage.disconnect(Map<String, dynamic> data) : this(type: 'disconnect', data: data);

  static WebSocketMessage decode(dynamic message) {
    if (message is! String) return WebSocketMessage.empty();
    try {
      final data = json.decode(message);
      return WebSocketMessage(type: data['type'] ?? '', data: data['data'] ?? {});
    } catch (e) {
      return WebSocketMessage.empty();
    }
  }

  bool get isEmpty => type.isEmpty && data.isEmpty;

  bool get isNotEmpty => !isEmpty;

  String toJson() => json.encode({'type': type, 'data': data});

  @override
  bool operator ==(covariant WebSocketMessage other) {
    if (identical(this, other)) return true;
    bool mapEquals(Map<String, dynamic> a, Map<String, dynamic> b) {
      if (a.length != b.length) return false;
      for (var key in a.keys) {
        if (a[key] != b[key]) return false;
      }
      return true;
    }

    return other.type == type && mapEquals(other.data, data);
  }

  @override
  String toString() {
    return 'WebSocketMessage(type: $type, data: $data)';
  }

  @override
  int get hashCode => type.hashCode ^ data.hashCode;
}
