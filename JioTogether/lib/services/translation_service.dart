import 'package:grpc/grpc.dart';
import 'package:jio_together/services/grpc/riva/riva/proto/riva_common.pb.dart';
import 'package:jio_together/services/grpc/riva/riva/proto/riva_nmt.pbgrpc.dart';

class TranslationService {
  late final ClientChannel _channel;
  late final RivaTranslationClient _translationClient;
  final Map<String, String> _metadata;

  TranslationService()
      : _metadata = {
          'authorization':
              'Bearer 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',
          'function-id': "647147c1-9c23-496c-8304-2e29e7574510"
        } {
    _channel = ClientChannel(
      'grpc.nvcf.nvidia.com',
      port: 443,
      options: const ChannelOptions(credentials: ChannelCredentials.secure()),
    );
    _translationClient = RivaTranslationClient(_channel);
  }
// NVAPI =

  Future<List<Translation>> translate(
      String text, String targetLanguage) async {
    try {
      TranslateTextRequest request = TranslateTextRequest(
        texts: [text],
        sourceLanguage: 'en',
        targetLanguage: targetLanguage,
        model: '',
        id: RequestId(value: "2188b49d-2aa4-4209-b8b2-28f92ec65b8e"),
      );

      final response = await _translationClient.translateText(
        request,
        options: CallOptions(metadata: _metadata),
      );

      return response.translations;
    } catch (e) {
      print(e);
      print("error");
      return [Translation()];
    }
  }
}
