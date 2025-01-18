import 'package:grpc/grpc.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<String?> getUserId() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  String? userId = prefs.getString('userid');
  return userId;
}

Future<void> setUserId(String userId) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  prefs.setString('userid', userId);
}

Future<void> removePref() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  prefs.remove('userid');
}

Future<ClientChannel> createLocalAuthChannel() async {
  return ClientChannel(
    '127.0.0.1', 
    port: 5000,
    options: const ChannelOptions(
      credentials: ChannelCredentials.insecure(),
    ),
  );
}

Future<ClientChannel> createLocalUserChannel() async {
  return ClientChannel(
    '127.0.0.1', 
    port: 5001, 
    options: const ChannelOptions(
      credentials: ChannelCredentials.insecure(), 
    ),
  );
}

Future<ClientChannel> createLocalActivityChannel() async {
  return ClientChannel(
    '127.0.0.1', 
    port: 5002, 
    options: const ChannelOptions(
      credentials: ChannelCredentials.insecure(), 
    ),
  );
}

Future<ClientChannel> createAuthChannel() async {
  return ClientChannel(
    '34.126.117.250',
    port: 31000,
    options: const ChannelOptions(credentials: ChannelCredentials.insecure()),
  );
}


Future<ClientChannel> createUserChannel() async {
  return ClientChannel(
    '34.126.117.250',
      port: 31001,
      options:
          const ChannelOptions(credentials: ChannelCredentials.insecure())
  );
}

Future<ClientChannel> createActivityChannel() async {
  return ClientChannel(
    '34.126.117.250',
    port: 31002,
    options: const ChannelOptions(credentials: ChannelCredentials.insecure()),
  );
}

Future<ClientChannel> createRewardChannel() async {
  return ClientChannel(
    '34.126.117.250',
    port: 31003,
    options: const ChannelOptions(credentials: ChannelCredentials.insecure()),
  );
}
