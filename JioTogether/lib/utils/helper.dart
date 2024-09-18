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

Future<ClientChannel> createUserChannel() async {
  return ClientChannel(
    'user-service-sit.apps.hackathon.cnasg.dellcsc.com',
    port: 443,
    options: ChannelOptions(
      credentials: ChannelCredentials.secure(
        onBadCertificate: (cert, host) {
          // Print and bypass certificate validation
          return true;
        },
      ),
    ),
  );
}

Future<ClientChannel> createActivityChannel() async {
  return ClientChannel(
    'activity-service-sit.apps.hackathon.cnasg.dellcsc.com',
    port: 443,
    options: ChannelOptions(
      credentials: ChannelCredentials.secure(
        onBadCertificate: (cert, host) {
          // Print and bypass certificate validation
          return true;
        },
      ),
    ),
  );
}

Future<ClientChannel> createAuthChannel() async {
  return ClientChannel(
    'authentication-service-sit.apps.hackathon.cnasg.dellcsc.com',
    port: 443,
    options: ChannelOptions(
      credentials: ChannelCredentials.secure(
        onBadCertificate: (cert, host) {
          // Print and bypass certificate validation
          return true;
        },
      ),
    ),
  );
}

Future<ClientChannel> createRewardChannel() async {
  return ClientChannel(
    'points-rewards-service-sit.apps.hackathon.cnasg.dellcsc.com',
    port: 443,
    options: ChannelOptions(
      credentials: ChannelCredentials.secure(
        onBadCertificate: (cert, host) {
          // Print and bypass certificate validation
          return true;
        },
      ),
    ),
  );
}
