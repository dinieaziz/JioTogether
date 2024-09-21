//
//  Generated code. Do not modify.
//  source: riva/proto/riva_tts.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use rivaSynthesisConfigRequestDescriptor instead')
const RivaSynthesisConfigRequest$json = {
  '1': 'RivaSynthesisConfigRequest',
  '2': [
    {'1': 'model_name', '3': 1, '4': 1, '5': 9, '10': 'modelName'},
  ],
};

/// Descriptor for `RivaSynthesisConfigRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rivaSynthesisConfigRequestDescriptor = $convert.base64Decode(
    'ChpSaXZhU3ludGhlc2lzQ29uZmlnUmVxdWVzdBIdCgptb2RlbF9uYW1lGAEgASgJUgltb2RlbE'
    '5hbWU=');

@$core.Deprecated('Use rivaSynthesisConfigResponseDescriptor instead')
const RivaSynthesisConfigResponse$json = {
  '1': 'RivaSynthesisConfigResponse',
  '2': [
    {'1': 'model_config', '3': 1, '4': 3, '5': 11, '6': '.nvidia.riva.tts.RivaSynthesisConfigResponse.Config', '10': 'modelConfig'},
  ],
  '3': [RivaSynthesisConfigResponse_Config$json],
};

@$core.Deprecated('Use rivaSynthesisConfigResponseDescriptor instead')
const RivaSynthesisConfigResponse_Config$json = {
  '1': 'Config',
  '2': [
    {'1': 'model_name', '3': 1, '4': 1, '5': 9, '10': 'modelName'},
    {'1': 'parameters', '3': 2, '4': 3, '5': 11, '6': '.nvidia.riva.tts.RivaSynthesisConfigResponse.Config.ParametersEntry', '10': 'parameters'},
  ],
  '3': [RivaSynthesisConfigResponse_Config_ParametersEntry$json],
};

@$core.Deprecated('Use rivaSynthesisConfigResponseDescriptor instead')
const RivaSynthesisConfigResponse_Config_ParametersEntry$json = {
  '1': 'ParametersEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `RivaSynthesisConfigResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rivaSynthesisConfigResponseDescriptor = $convert.base64Decode(
    'ChtSaXZhU3ludGhlc2lzQ29uZmlnUmVzcG9uc2USVgoMbW9kZWxfY29uZmlnGAEgAygLMjMubn'
    'ZpZGlhLnJpdmEudHRzLlJpdmFTeW50aGVzaXNDb25maWdSZXNwb25zZS5Db25maWdSC21vZGVs'
    'Q29uZmlnGssBCgZDb25maWcSHQoKbW9kZWxfbmFtZRgBIAEoCVIJbW9kZWxOYW1lEmMKCnBhcm'
    'FtZXRlcnMYAiADKAsyQy5udmlkaWEucml2YS50dHMuUml2YVN5bnRoZXNpc0NvbmZpZ1Jlc3Bv'
    'bnNlLkNvbmZpZy5QYXJhbWV0ZXJzRW50cnlSCnBhcmFtZXRlcnMaPQoPUGFyYW1ldGVyc0VudH'
    'J5EhAKA2tleRgBIAEoCVIDa2V5EhQKBXZhbHVlGAIgASgJUgV2YWx1ZToCOAE=');

@$core.Deprecated('Use zeroShotDataDescriptor instead')
const ZeroShotData$json = {
  '1': 'ZeroShotData',
  '2': [
    {'1': 'audio_prompt', '3': 1, '4': 1, '5': 12, '10': 'audioPrompt'},
    {'1': 'sample_rate_hz', '3': 2, '4': 1, '5': 5, '10': 'sampleRateHz'},
    {'1': 'encoding', '3': 3, '4': 1, '5': 14, '6': '.nvidia.riva.AudioEncoding', '10': 'encoding'},
    {'1': 'quality', '3': 4, '4': 1, '5': 5, '10': 'quality'},
  ],
};

/// Descriptor for `ZeroShotData`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List zeroShotDataDescriptor = $convert.base64Decode(
    'CgxaZXJvU2hvdERhdGESIQoMYXVkaW9fcHJvbXB0GAEgASgMUgthdWRpb1Byb21wdBIkCg5zYW'
    '1wbGVfcmF0ZV9oehgCIAEoBVIMc2FtcGxlUmF0ZUh6EjYKCGVuY29kaW5nGAMgASgOMhoubnZp'
    'ZGlhLnJpdmEuQXVkaW9FbmNvZGluZ1IIZW5jb2RpbmcSGAoHcXVhbGl0eRgEIAEoBVIHcXVhbG'
    'l0eQ==');

@$core.Deprecated('Use synthesizeSpeechRequestDescriptor instead')
const SynthesizeSpeechRequest$json = {
  '1': 'SynthesizeSpeechRequest',
  '2': [
    {'1': 'text', '3': 1, '4': 1, '5': 9, '10': 'text'},
    {'1': 'language_code', '3': 2, '4': 1, '5': 9, '10': 'languageCode'},
    {'1': 'encoding', '3': 3, '4': 1, '5': 14, '6': '.nvidia.riva.AudioEncoding', '10': 'encoding'},
    {'1': 'sample_rate_hz', '3': 4, '4': 1, '5': 5, '10': 'sampleRateHz'},
    {'1': 'voice_name', '3': 5, '4': 1, '5': 9, '10': 'voiceName'},
    {'1': 'zero_shot_data', '3': 6, '4': 1, '5': 11, '6': '.nvidia.riva.tts.ZeroShotData', '10': 'zeroShotData'},
    {'1': 'custom_dictionary', '3': 7, '4': 1, '5': 9, '10': 'customDictionary'},
    {'1': 'id', '3': 100, '4': 1, '5': 11, '6': '.nvidia.riva.RequestId', '10': 'id'},
  ],
};

/// Descriptor for `SynthesizeSpeechRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List synthesizeSpeechRequestDescriptor = $convert.base64Decode(
    'ChdTeW50aGVzaXplU3BlZWNoUmVxdWVzdBISCgR0ZXh0GAEgASgJUgR0ZXh0EiMKDWxhbmd1YW'
    'dlX2NvZGUYAiABKAlSDGxhbmd1YWdlQ29kZRI2CghlbmNvZGluZxgDIAEoDjIaLm52aWRpYS5y'
    'aXZhLkF1ZGlvRW5jb2RpbmdSCGVuY29kaW5nEiQKDnNhbXBsZV9yYXRlX2h6GAQgASgFUgxzYW'
    '1wbGVSYXRlSHoSHQoKdm9pY2VfbmFtZRgFIAEoCVIJdm9pY2VOYW1lEkMKDnplcm9fc2hvdF9k'
    'YXRhGAYgASgLMh0ubnZpZGlhLnJpdmEudHRzLlplcm9TaG90RGF0YVIMemVyb1Nob3REYXRhEi'
    'sKEWN1c3RvbV9kaWN0aW9uYXJ5GAcgASgJUhBjdXN0b21EaWN0aW9uYXJ5EiYKAmlkGGQgASgL'
    'MhYubnZpZGlhLnJpdmEuUmVxdWVzdElkUgJpZA==');

@$core.Deprecated('Use synthesizeSpeechResponseMetadataDescriptor instead')
const SynthesizeSpeechResponseMetadata$json = {
  '1': 'SynthesizeSpeechResponseMetadata',
  '2': [
    {'1': 'text', '3': 1, '4': 1, '5': 9, '10': 'text'},
    {'1': 'processed_text', '3': 2, '4': 1, '5': 9, '10': 'processedText'},
    {'1': 'predicted_durations', '3': 8, '4': 3, '5': 2, '10': 'predictedDurations'},
  ],
};

/// Descriptor for `SynthesizeSpeechResponseMetadata`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List synthesizeSpeechResponseMetadataDescriptor = $convert.base64Decode(
    'CiBTeW50aGVzaXplU3BlZWNoUmVzcG9uc2VNZXRhZGF0YRISCgR0ZXh0GAEgASgJUgR0ZXh0Ei'
    'UKDnByb2Nlc3NlZF90ZXh0GAIgASgJUg1wcm9jZXNzZWRUZXh0Ei8KE3ByZWRpY3RlZF9kdXJh'
    'dGlvbnMYCCADKAJSEnByZWRpY3RlZER1cmF0aW9ucw==');

@$core.Deprecated('Use synthesizeSpeechResponseDescriptor instead')
const SynthesizeSpeechResponse$json = {
  '1': 'SynthesizeSpeechResponse',
  '2': [
    {'1': 'audio', '3': 1, '4': 1, '5': 12, '10': 'audio'},
    {'1': 'meta', '3': 2, '4': 1, '5': 11, '6': '.nvidia.riva.tts.SynthesizeSpeechResponseMetadata', '10': 'meta'},
    {'1': 'id', '3': 100, '4': 1, '5': 11, '6': '.nvidia.riva.RequestId', '10': 'id'},
  ],
};

/// Descriptor for `SynthesizeSpeechResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List synthesizeSpeechResponseDescriptor = $convert.base64Decode(
    'ChhTeW50aGVzaXplU3BlZWNoUmVzcG9uc2USFAoFYXVkaW8YASABKAxSBWF1ZGlvEkUKBG1ldG'
    'EYAiABKAsyMS5udmlkaWEucml2YS50dHMuU3ludGhlc2l6ZVNwZWVjaFJlc3BvbnNlTWV0YWRh'
    'dGFSBG1ldGESJgoCaWQYZCABKAsyFi5udmlkaWEucml2YS5SZXF1ZXN0SWRSAmlk');

