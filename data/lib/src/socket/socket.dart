library data.socket;

import 'package:helpers/helpers.dart';
import 'package:socket_io_client/socket_io_client.dart';

typedef VoidCallback = void Function();

class WebSocket {
  final String _url;
  Map<String, dynamic> queryParams;
  Socket? _socket;
  VoidCallback? onConnected, onDisconnect;

  WebSocket(this._url, [this.queryParams = const {}]);

  bool get isConnected => _socket?.connected ?? false;

  void disconnect() {
    _socket?.disconnect();
    _socket = null;
  }

  Future<void> connect([query = const {}]) async {
    try {
      queryParams = query;
      var options = OptionBuilder()
          .setTransports(['websocket'])
          .setExtraHeaders({'Connection': 'upgrade', 'Upgrade': 'websocket'})
          .enableAutoConnect()
          .disableAutoConnect()
          .enableReconnection()
          .setReconnectionAttempts(10)
          .setReconnectionDelay(1000)
          .setReconnectionDelayMax(5000)
          .enableForceNew()
          .enableForceNewConnection()
          .setQuery(queryParams)
          //.setTimeout(600000)
          .build();

      _socket = io(_url, options);

      _socket?.onConnectError((data) {
        //  Log.debug("WebSocket.onConnectError: $data");
      });
      _socket?.onConnect((data) {
        onConnected?.call();
         _socket!.onAny((event, data) {
          print(
            ' =====================>> > > > Event : $event   $data',
          );
          // print(
          //   '=====================>> > > > Data : $data',
          // );
          // print(
          //   '\x1B[6m\x1B[33mSocket event: $event\n\x1B[6m\x1B[32mData: $data\x1B[0m',
          // );
        });
        // Log.debug("WebSocket.onConnect: ${_socket?.id} ${_socket?.connected}");
      });
      _socket?.onReconnect((data) {
        onConnected?.call();
        Log.debug(
            "WebSocket.onReconnect: ${_socket?.id} ${_socket?.connected}");
      });
      _socket?.onDisconnect((data) {
        onDisconnect?.call();
        // Log.debug("WebSocket.onDisconnect: $data");
      });
      _socket?.connect();
      _socket!.onAny((event, data) {
        print( 
          ' =====================>> > > > Event : $event   $data',
        );
        // print(
        //   '=====================>> > > > Data : $data',
        // );
        // print(
        //   '\x1B[6m\x1B[33mSocket event: $event\n\x1B[6m\x1B[32mData: $data\x1B[0m',
        // );
      });

      //Log.debug("WebSocket Connecting... $_url ${_socket?.opts}");
    } catch (error) {
      Log.error("WebSocket.connect -> $error");
    }
  }

  void emit(event, [data]) {
    print('==============>>>> > > > > data : $data');
    print('==============>>>> > > > > event : $event');
    _socket?.emit(event, data);
    // Log.debug("WebSocket Send :: $event -> $data");
  }

  void emitWithAck(event, {data, Function(dynamic data)? handler}) {
    print('==============>>>> > > >Event : $event :: Data : $data');
    _socket?.emitWithAck(event, data, ack: handler);
    //Log.debug("WebSocket Send :: $event -> $data");
  }

  void on(String event, void Function(dynamic data) handler) {
    // Log.debug("WebSocket listening on : $event");
    _socket?.on(event, (data) {
      //   Log.debug("WebSocket on : $event -> $data");
      handler.call(data);
    });
  }

  void off(String event) {
    // Log.debug("WebSocket off : $event");
    _socket?.off(event);
  }

  void close() {
    _socket?.disconnect();
  }

  void join(List<String> rooms) {
    _socket?.emit("join", {"rooms": rooms});
  }
}
