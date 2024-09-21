//
//  Generated code. Do not modify.
//  source: riva/proto/riva_asr.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use rivaSpeechRecognitionConfigRequestDescriptor instead')
const RivaSpeechRecognitionConfigRequest$json = {
  '1': 'RivaSpeechRecognitionConfigRequest',
  '2': [
    {'1': 'model_name', '3': 1, '4': 1, '5': 9, '10': 'modelName'},
  ],
};

/// Descriptor for `RivaSpeechRecognitionConfigRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rivaSpeechRecognitionConfigRequestDescriptor = $convert.base64Decode(
    'CiJSaXZhU3BlZWNoUmVjb2duaXRpb25Db25maWdSZXF1ZXN0Eh0KCm1vZGVsX25hbWUYASABKA'
    'lSCW1vZGVsTmFtZQ==');

@$core.Deprecated('Use rivaSpeechRecognitionConfigResponseDescriptor instead')
const RivaSpeechRecognitionConfigResponse$json = {
  '1': 'RivaSpeechRecognitionConfigResponse',
  '2': [
    {'1': 'model_config', '3': 1, '4': 3, '5': 11, '6': '.nvidia.riva.asr.RivaSpeechRecognitionConfigResponse.Config', '10': 'modelConfig'},
  ],
  '3': [RivaSpeechRecognitionConfigResponse_Config$json],
};

@$core.Deprecated('Use rivaSpeechRecognitionConfigResponseDescriptor instead')
const RivaSpeechRecognitionConfigResponse_Config$json = {
  '1': 'Config',
  '2': [
    {'1': 'model_name', '3': 1, '4': 1, '5': 9, '10': 'modelName'},
    {'1': 'parameters', '3': 2, '4': 3, '5': 11, '6': '.nvidia.riva.asr.RivaSpeechRecognitionConfigResponse.Config.ParametersEntry', '10': 'parameters'},
  ],
  '3': [RivaSpeechRecognitionConfigResponse_Config_ParametersEntry$json],
};

@$core.Deprecated('Use rivaSpeechRecognitionConfigResponseDescriptor instead')
const RivaSpeechRecognitionConfigResponse_Config_ParametersEntry$json = {
  '1': 'ParametersEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `RivaSpeechRecognitionConfigResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rivaSpeechRecognitionConfigResponseDescriptor = $convert.base64Decode(
    'CiNSaXZhU3BlZWNoUmVjb2duaXRpb25Db25maWdSZXNwb25zZRJeCgxtb2RlbF9jb25maWcYAS'
    'ADKAsyOy5udmlkaWEucml2YS5hc3IuUml2YVNwZWVjaFJlY29nbml0aW9uQ29uZmlnUmVzcG9u'
    'c2UuQ29uZmlnUgttb2RlbENvbmZpZxrTAQoGQ29uZmlnEh0KCm1vZGVsX25hbWUYASABKAlSCW'
    '1vZGVsTmFtZRJrCgpwYXJhbWV0ZXJzGAIgAygLMksubnZpZGlhLnJpdmEuYXNyLlJpdmFTcGVl'
    'Y2hSZWNvZ25pdGlvbkNvbmZpZ1Jlc3BvbnNlLkNvbmZpZy5QYXJhbWV0ZXJzRW50cnlSCnBhcm'
    'FtZXRlcnMaPQoPUGFyYW1ldGVyc0VudHJ5EhAKA2tleRgBIAEoCVIDa2V5EhQKBXZhbHVlGAIg'
    'ASgJUgV2YWx1ZToCOAE=');

@$core.Deprecated('Use recognizeRequestDescriptor instead')
const RecognizeRequest$json = {
  '1': 'RecognizeRequest',
  '2': [
    {'1': 'config', '3': 1, '4': 1, '5': 11, '6': '.nvidia.riva.asr.RecognitionConfig', '10': 'config'},
    {'1': 'audio', '3': 2, '4': 1, '5': 12, '10': 'audio'},
    {'1': 'id', '3': 100, '4': 1, '5': 11, '6': '.nvidia.riva.RequestId', '10': 'id'},
  ],
};

/// Descriptor for `RecognizeRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List recognizeRequestDescriptor = $convert.base64Decode(
    'ChBSZWNvZ25pemVSZXF1ZXN0EjoKBmNvbmZpZxgBIAEoCzIiLm52aWRpYS5yaXZhLmFzci5SZW'
    'NvZ25pdGlvbkNvbmZpZ1IGY29uZmlnEhQKBWF1ZGlvGAIgASgMUgVhdWRpbxImCgJpZBhkIAEo'
    'CzIWLm52aWRpYS5yaXZhLlJlcXVlc3RJZFICaWQ=');

@$core.Deprecated('Use streamingRecognizeRequestDescriptor instead')
const StreamingRecognizeRequest$json = {
  '1': 'StreamingRecognizeRequest',
  '2': [
    {'1': 'streaming_config', '3': 1, '4': 1, '5': 11, '6': '.nvidia.riva.asr.StreamingRecognitionConfig', '9': 0, '10': 'streamingConfig'},
    {'1': 'audio_content', '3': 2, '4': 1, '5': 12, '9': 0, '10': 'audioContent'},
    {'1': 'id', '3': 100, '4': 1, '5': 11, '6': '.nvidia.riva.RequestId', '10': 'id'},
  ],
  '8': [
    {'1': 'streaming_request'},
  ],
};

/// Descriptor for `StreamingRecognizeRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List streamingRecognizeRequestDescriptor = $convert.base64Decode(
    'ChlTdHJlYW1pbmdSZWNvZ25pemVSZXF1ZXN0ElgKEHN0cmVhbWluZ19jb25maWcYASABKAsyKy'
    '5udmlkaWEucml2YS5hc3IuU3RyZWFtaW5nUmVjb2duaXRpb25Db25maWdIAFIPc3RyZWFtaW5n'
    'Q29uZmlnEiUKDWF1ZGlvX2NvbnRlbnQYAiABKAxIAFIMYXVkaW9Db250ZW50EiYKAmlkGGQgAS'
    'gLMhYubnZpZGlhLnJpdmEuUmVxdWVzdElkUgJpZEITChFzdHJlYW1pbmdfcmVxdWVzdA==');

@$core.Deprecated('Use endpointingConfigDescriptor instead')
const EndpointingConfig$json = {
  '1': 'EndpointingConfig',
  '2': [
    {'1': 'start_history', '3': 1, '4': 1, '5': 5, '9': 0, '10': 'startHistory', '17': true},
    {'1': 'start_threshold', '3': 2, '4': 1, '5': 2, '9': 1, '10': 'startThreshold', '17': true},
    {'1': 'stop_history', '3': 3, '4': 1, '5': 5, '9': 2, '10': 'stopHistory', '17': true},
    {'1': 'stop_threshold', '3': 4, '4': 1, '5': 2, '9': 3, '10': 'stopThreshold', '17': true},
    {'1': 'stop_history_eou', '3': 5, '4': 1, '5': 5, '9': 4, '10': 'stopHistoryEou', '17': true},
    {'1': 'stop_threshold_eou', '3': 6, '4': 1, '5': 2, '9': 5, '10': 'stopThresholdEou', '17': true},
  ],
  '8': [
    {'1': '_start_history'},
    {'1': '_start_threshold'},
    {'1': '_stop_history'},
    {'1': '_stop_threshold'},
    {'1': '_stop_history_eou'},
    {'1': '_stop_threshold_eou'},
  ],
};

/// Descriptor for `EndpointingConfig`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List endpointingConfigDescriptor = $convert.base64Decode(
    'ChFFbmRwb2ludGluZ0NvbmZpZxIoCg1zdGFydF9oaXN0b3J5GAEgASgFSABSDHN0YXJ0SGlzdG'
    '9yeYgBARIsCg9zdGFydF90aHJlc2hvbGQYAiABKAJIAVIOc3RhcnRUaHJlc2hvbGSIAQESJgoM'
    'c3RvcF9oaXN0b3J5GAMgASgFSAJSC3N0b3BIaXN0b3J5iAEBEioKDnN0b3BfdGhyZXNob2xkGA'
    'QgASgCSANSDXN0b3BUaHJlc2hvbGSIAQESLQoQc3RvcF9oaXN0b3J5X2VvdRgFIAEoBUgEUg5z'
    'dG9wSGlzdG9yeUVvdYgBARIxChJzdG9wX3RocmVzaG9sZF9lb3UYBiABKAJIBVIQc3RvcFRocm'
    'VzaG9sZEVvdYgBAUIQCg5fc3RhcnRfaGlzdG9yeUISChBfc3RhcnRfdGhyZXNob2xkQg8KDV9z'
    'dG9wX2hpc3RvcnlCEQoPX3N0b3BfdGhyZXNob2xkQhMKEV9zdG9wX2hpc3RvcnlfZW91QhUKE1'
    '9zdG9wX3RocmVzaG9sZF9lb3U=');

@$core.Deprecated('Use recognitionConfigDescriptor instead')
const RecognitionConfig$json = {
  '1': 'RecognitionConfig',
  '2': [
    {'1': 'encoding', '3': 1, '4': 1, '5': 14, '6': '.nvidia.riva.AudioEncoding', '10': 'encoding'},
    {'1': 'sample_rate_hertz', '3': 2, '4': 1, '5': 5, '10': 'sampleRateHertz'},
    {'1': 'language_code', '3': 3, '4': 1, '5': 9, '10': 'languageCode'},
    {'1': 'max_alternatives', '3': 4, '4': 1, '5': 5, '10': 'maxAlternatives'},
    {'1': 'profanity_filter', '3': 5, '4': 1, '5': 8, '10': 'profanityFilter'},
    {'1': 'speech_contexts', '3': 6, '4': 3, '5': 11, '6': '.nvidia.riva.asr.SpeechContext', '10': 'speechContexts'},
    {'1': 'audio_channel_count', '3': 7, '4': 1, '5': 5, '10': 'audioChannelCount'},
    {'1': 'enable_word_time_offsets', '3': 8, '4': 1, '5': 8, '10': 'enableWordTimeOffsets'},
    {'1': 'enable_automatic_punctuation', '3': 11, '4': 1, '5': 8, '10': 'enableAutomaticPunctuation'},
    {'1': 'enable_separate_recognition_per_channel', '3': 12, '4': 1, '5': 8, '10': 'enableSeparateRecognitionPerChannel'},
    {'1': 'model', '3': 13, '4': 1, '5': 9, '10': 'model'},
    {'1': 'verbatim_transcripts', '3': 14, '4': 1, '5': 8, '10': 'verbatimTranscripts'},
    {'1': 'diarization_config', '3': 19, '4': 1, '5': 11, '6': '.nvidia.riva.asr.SpeakerDiarizationConfig', '10': 'diarizationConfig'},
    {'1': 'custom_configuration', '3': 24, '4': 3, '5': 11, '6': '.nvidia.riva.asr.RecognitionConfig.CustomConfigurationEntry', '10': 'customConfiguration'},
    {'1': 'endpointing_config', '3': 25, '4': 1, '5': 11, '6': '.nvidia.riva.asr.EndpointingConfig', '9': 0, '10': 'endpointingConfig', '17': true},
  ],
  '3': [RecognitionConfig_CustomConfigurationEntry$json],
  '8': [
    {'1': '_endpointing_config'},
  ],
};

@$core.Deprecated('Use recognitionConfigDescriptor instead')
const RecognitionConfig_CustomConfigurationEntry$json = {
  '1': 'CustomConfigurationEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `RecognitionConfig`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List recognitionConfigDescriptor = $convert.base64Decode(
    'ChFSZWNvZ25pdGlvbkNvbmZpZxI2CghlbmNvZGluZxgBIAEoDjIaLm52aWRpYS5yaXZhLkF1ZG'
    'lvRW5jb2RpbmdSCGVuY29kaW5nEioKEXNhbXBsZV9yYXRlX2hlcnR6GAIgASgFUg9zYW1wbGVS'
    'YXRlSGVydHoSIwoNbGFuZ3VhZ2VfY29kZRgDIAEoCVIMbGFuZ3VhZ2VDb2RlEikKEG1heF9hbH'
    'Rlcm5hdGl2ZXMYBCABKAVSD21heEFsdGVybmF0aXZlcxIpChBwcm9mYW5pdHlfZmlsdGVyGAUg'
    'ASgIUg9wcm9mYW5pdHlGaWx0ZXISRwoPc3BlZWNoX2NvbnRleHRzGAYgAygLMh4ubnZpZGlhLn'
    'JpdmEuYXNyLlNwZWVjaENvbnRleHRSDnNwZWVjaENvbnRleHRzEi4KE2F1ZGlvX2NoYW5uZWxf'
    'Y291bnQYByABKAVSEWF1ZGlvQ2hhbm5lbENvdW50EjcKGGVuYWJsZV93b3JkX3RpbWVfb2Zmc2'
    'V0cxgIIAEoCFIVZW5hYmxlV29yZFRpbWVPZmZzZXRzEkAKHGVuYWJsZV9hdXRvbWF0aWNfcHVu'
    'Y3R1YXRpb24YCyABKAhSGmVuYWJsZUF1dG9tYXRpY1B1bmN0dWF0aW9uElQKJ2VuYWJsZV9zZX'
    'BhcmF0ZV9yZWNvZ25pdGlvbl9wZXJfY2hhbm5lbBgMIAEoCFIjZW5hYmxlU2VwYXJhdGVSZWNv'
    'Z25pdGlvblBlckNoYW5uZWwSFAoFbW9kZWwYDSABKAlSBW1vZGVsEjEKFHZlcmJhdGltX3RyYW'
    '5zY3JpcHRzGA4gASgIUhN2ZXJiYXRpbVRyYW5zY3JpcHRzElgKEmRpYXJpemF0aW9uX2NvbmZp'
    'ZxgTIAEoCzIpLm52aWRpYS5yaXZhLmFzci5TcGVha2VyRGlhcml6YXRpb25Db25maWdSEWRpYX'
    'JpemF0aW9uQ29uZmlnEm4KFGN1c3RvbV9jb25maWd1cmF0aW9uGBggAygLMjsubnZpZGlhLnJp'
    'dmEuYXNyLlJlY29nbml0aW9uQ29uZmlnLkN1c3RvbUNvbmZpZ3VyYXRpb25FbnRyeVITY3VzdG'
    '9tQ29uZmlndXJhdGlvbhJWChJlbmRwb2ludGluZ19jb25maWcYGSABKAsyIi5udmlkaWEucml2'
    'YS5hc3IuRW5kcG9pbnRpbmdDb25maWdIAFIRZW5kcG9pbnRpbmdDb25maWeIAQEaRgoYQ3VzdG'
    '9tQ29uZmlndXJhdGlvbkVudHJ5EhAKA2tleRgBIAEoCVIDa2V5EhQKBXZhbHVlGAIgASgJUgV2'
    'YWx1ZToCOAFCFQoTX2VuZHBvaW50aW5nX2NvbmZpZw==');

@$core.Deprecated('Use streamingRecognitionConfigDescriptor instead')
const StreamingRecognitionConfig$json = {
  '1': 'StreamingRecognitionConfig',
  '2': [
    {'1': 'config', '3': 1, '4': 1, '5': 11, '6': '.nvidia.riva.asr.RecognitionConfig', '10': 'config'},
    {'1': 'interim_results', '3': 2, '4': 1, '5': 8, '10': 'interimResults'},
  ],
};

/// Descriptor for `StreamingRecognitionConfig`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List streamingRecognitionConfigDescriptor = $convert.base64Decode(
    'ChpTdHJlYW1pbmdSZWNvZ25pdGlvbkNvbmZpZxI6CgZjb25maWcYASABKAsyIi5udmlkaWEucm'
    'l2YS5hc3IuUmVjb2duaXRpb25Db25maWdSBmNvbmZpZxInCg9pbnRlcmltX3Jlc3VsdHMYAiAB'
    'KAhSDmludGVyaW1SZXN1bHRz');

@$core.Deprecated('Use speakerDiarizationConfigDescriptor instead')
const SpeakerDiarizationConfig$json = {
  '1': 'SpeakerDiarizationConfig',
  '2': [
    {'1': 'enable_speaker_diarization', '3': 1, '4': 1, '5': 8, '10': 'enableSpeakerDiarization'},
    {'1': 'max_speaker_count', '3': 2, '4': 1, '5': 5, '10': 'maxSpeakerCount'},
  ],
};

/// Descriptor for `SpeakerDiarizationConfig`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List speakerDiarizationConfigDescriptor = $convert.base64Decode(
    'ChhTcGVha2VyRGlhcml6YXRpb25Db25maWcSPAoaZW5hYmxlX3NwZWFrZXJfZGlhcml6YXRpb2'
    '4YASABKAhSGGVuYWJsZVNwZWFrZXJEaWFyaXphdGlvbhIqChFtYXhfc3BlYWtlcl9jb3VudBgC'
    'IAEoBVIPbWF4U3BlYWtlckNvdW50');

@$core.Deprecated('Use speechContextDescriptor instead')
const SpeechContext$json = {
  '1': 'SpeechContext',
  '2': [
    {'1': 'phrases', '3': 1, '4': 3, '5': 9, '10': 'phrases'},
    {'1': 'boost', '3': 4, '4': 1, '5': 2, '10': 'boost'},
  ],
};

/// Descriptor for `SpeechContext`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List speechContextDescriptor = $convert.base64Decode(
    'Cg1TcGVlY2hDb250ZXh0EhgKB3BocmFzZXMYASADKAlSB3BocmFzZXMSFAoFYm9vc3QYBCABKA'
    'JSBWJvb3N0');

@$core.Deprecated('Use recognizeResponseDescriptor instead')
const RecognizeResponse$json = {
  '1': 'RecognizeResponse',
  '2': [
    {'1': 'results', '3': 1, '4': 3, '5': 11, '6': '.nvidia.riva.asr.SpeechRecognitionResult', '10': 'results'},
    {'1': 'id', '3': 100, '4': 1, '5': 11, '6': '.nvidia.riva.RequestId', '10': 'id'},
  ],
};

/// Descriptor for `RecognizeResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List recognizeResponseDescriptor = $convert.base64Decode(
    'ChFSZWNvZ25pemVSZXNwb25zZRJCCgdyZXN1bHRzGAEgAygLMigubnZpZGlhLnJpdmEuYXNyLl'
    'NwZWVjaFJlY29nbml0aW9uUmVzdWx0UgdyZXN1bHRzEiYKAmlkGGQgASgLMhYubnZpZGlhLnJp'
    'dmEuUmVxdWVzdElkUgJpZA==');

@$core.Deprecated('Use speechRecognitionResultDescriptor instead')
const SpeechRecognitionResult$json = {
  '1': 'SpeechRecognitionResult',
  '2': [
    {'1': 'alternatives', '3': 1, '4': 3, '5': 11, '6': '.nvidia.riva.asr.SpeechRecognitionAlternative', '10': 'alternatives'},
    {'1': 'channel_tag', '3': 2, '4': 1, '5': 5, '10': 'channelTag'},
    {'1': 'audio_processed', '3': 3, '4': 1, '5': 2, '10': 'audioProcessed'},
  ],
};

/// Descriptor for `SpeechRecognitionResult`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List speechRecognitionResultDescriptor = $convert.base64Decode(
    'ChdTcGVlY2hSZWNvZ25pdGlvblJlc3VsdBJRCgxhbHRlcm5hdGl2ZXMYASADKAsyLS5udmlkaW'
    'Eucml2YS5hc3IuU3BlZWNoUmVjb2duaXRpb25BbHRlcm5hdGl2ZVIMYWx0ZXJuYXRpdmVzEh8K'
    'C2NoYW5uZWxfdGFnGAIgASgFUgpjaGFubmVsVGFnEicKD2F1ZGlvX3Byb2Nlc3NlZBgDIAEoAl'
    'IOYXVkaW9Qcm9jZXNzZWQ=');

@$core.Deprecated('Use speechRecognitionAlternativeDescriptor instead')
const SpeechRecognitionAlternative$json = {
  '1': 'SpeechRecognitionAlternative',
  '2': [
    {'1': 'transcript', '3': 1, '4': 1, '5': 9, '10': 'transcript'},
    {'1': 'confidence', '3': 2, '4': 1, '5': 2, '10': 'confidence'},
    {'1': 'words', '3': 3, '4': 3, '5': 11, '6': '.nvidia.riva.asr.WordInfo', '10': 'words'},
  ],
};

/// Descriptor for `SpeechRecognitionAlternative`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List speechRecognitionAlternativeDescriptor = $convert.base64Decode(
    'ChxTcGVlY2hSZWNvZ25pdGlvbkFsdGVybmF0aXZlEh4KCnRyYW5zY3JpcHQYASABKAlSCnRyYW'
    '5zY3JpcHQSHgoKY29uZmlkZW5jZRgCIAEoAlIKY29uZmlkZW5jZRIvCgV3b3JkcxgDIAMoCzIZ'
    'Lm52aWRpYS5yaXZhLmFzci5Xb3JkSW5mb1IFd29yZHM=');

@$core.Deprecated('Use wordInfoDescriptor instead')
const WordInfo$json = {
  '1': 'WordInfo',
  '2': [
    {'1': 'start_time', '3': 1, '4': 1, '5': 5, '10': 'startTime'},
    {'1': 'end_time', '3': 2, '4': 1, '5': 5, '10': 'endTime'},
    {'1': 'word', '3': 3, '4': 1, '5': 9, '10': 'word'},
    {'1': 'confidence', '3': 4, '4': 1, '5': 2, '10': 'confidence'},
    {'1': 'speaker_tag', '3': 5, '4': 1, '5': 5, '10': 'speakerTag'},
  ],
};

/// Descriptor for `WordInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List wordInfoDescriptor = $convert.base64Decode(
    'CghXb3JkSW5mbxIdCgpzdGFydF90aW1lGAEgASgFUglzdGFydFRpbWUSGQoIZW5kX3RpbWUYAi'
    'ABKAVSB2VuZFRpbWUSEgoEd29yZBgDIAEoCVIEd29yZBIeCgpjb25maWRlbmNlGAQgASgCUgpj'
    'b25maWRlbmNlEh8KC3NwZWFrZXJfdGFnGAUgASgFUgpzcGVha2VyVGFn');

@$core.Deprecated('Use streamingRecognizeResponseDescriptor instead')
const StreamingRecognizeResponse$json = {
  '1': 'StreamingRecognizeResponse',
  '2': [
    {'1': 'results', '3': 1, '4': 3, '5': 11, '6': '.nvidia.riva.asr.StreamingRecognitionResult', '10': 'results'},
    {'1': 'id', '3': 100, '4': 1, '5': 11, '6': '.nvidia.riva.RequestId', '10': 'id'},
  ],
};

/// Descriptor for `StreamingRecognizeResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List streamingRecognizeResponseDescriptor = $convert.base64Decode(
    'ChpTdHJlYW1pbmdSZWNvZ25pemVSZXNwb25zZRJFCgdyZXN1bHRzGAEgAygLMisubnZpZGlhLn'
    'JpdmEuYXNyLlN0cmVhbWluZ1JlY29nbml0aW9uUmVzdWx0UgdyZXN1bHRzEiYKAmlkGGQgASgL'
    'MhYubnZpZGlhLnJpdmEuUmVxdWVzdElkUgJpZA==');

@$core.Deprecated('Use streamingRecognitionResultDescriptor instead')
const StreamingRecognitionResult$json = {
  '1': 'StreamingRecognitionResult',
  '2': [
    {'1': 'alternatives', '3': 1, '4': 3, '5': 11, '6': '.nvidia.riva.asr.SpeechRecognitionAlternative', '10': 'alternatives'},
    {'1': 'is_final', '3': 2, '4': 1, '5': 8, '10': 'isFinal'},
    {'1': 'stability', '3': 3, '4': 1, '5': 2, '10': 'stability'},
    {'1': 'channel_tag', '3': 5, '4': 1, '5': 5, '10': 'channelTag'},
    {'1': 'audio_processed', '3': 6, '4': 1, '5': 2, '10': 'audioProcessed'},
  ],
};

/// Descriptor for `StreamingRecognitionResult`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List streamingRecognitionResultDescriptor = $convert.base64Decode(
    'ChpTdHJlYW1pbmdSZWNvZ25pdGlvblJlc3VsdBJRCgxhbHRlcm5hdGl2ZXMYASADKAsyLS5udm'
    'lkaWEucml2YS5hc3IuU3BlZWNoUmVjb2duaXRpb25BbHRlcm5hdGl2ZVIMYWx0ZXJuYXRpdmVz'
    'EhkKCGlzX2ZpbmFsGAIgASgIUgdpc0ZpbmFsEhwKCXN0YWJpbGl0eRgDIAEoAlIJc3RhYmlsaX'
    'R5Eh8KC2NoYW5uZWxfdGFnGAUgASgFUgpjaGFubmVsVGFnEicKD2F1ZGlvX3Byb2Nlc3NlZBgG'
    'IAEoAlIOYXVkaW9Qcm9jZXNzZWQ=');

