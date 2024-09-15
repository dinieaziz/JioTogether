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

// Create a gRPC Client Channel to connect to the local server
Future<ClientChannel> createLocalChannel() async {
  return ClientChannel(
    'localhost', // Change this to 'localhost' or '127.0.0.1' for local connection
    port: 5001, // Port 5001 as defined in your server code
    options: const ChannelOptions(
      credentials: ChannelCredentials.insecure(), // Insecure for local testing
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
