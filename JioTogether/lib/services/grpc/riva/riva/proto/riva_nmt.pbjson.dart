//
//  Generated code. Do not modify.
//  source: riva/proto/riva_nmt.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use streamingTranslateSpeechToSpeechConfigDescriptor instead')
const StreamingTranslateSpeechToSpeechConfig$json = {
  '1': 'StreamingTranslateSpeechToSpeechConfig',
  '2': [
    {'1': 'asr_config', '3': 1, '4': 1, '5': 11, '6': '.nvidia.riva.asr.StreamingRecognitionConfig', '10': 'asrConfig'},
    {'1': 'tts_config', '3': 2, '4': 1, '5': 11, '6': '.nvidia.riva.nmt.SynthesizeSpeechConfig', '10': 'ttsConfig'},
    {'1': 'translation_config', '3': 3, '4': 1, '5': 11, '6': '.nvidia.riva.nmt.TranslationConfig', '10': 'translationConfig'},
  ],
};

/// Descriptor for `StreamingTranslateSpeechToSpeechConfig`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List streamingTranslateSpeechToSpeechConfigDescriptor = $convert.base64Decode(
    'CiZTdHJlYW1pbmdUcmFuc2xhdGVTcGVlY2hUb1NwZWVjaENvbmZpZxJKCgphc3JfY29uZmlnGA'
    'EgASgLMisubnZpZGlhLnJpdmEuYXNyLlN0cmVhbWluZ1JlY29nbml0aW9uQ29uZmlnUglhc3JD'
    'b25maWcSRgoKdHRzX2NvbmZpZxgCIAEoCzInLm52aWRpYS5yaXZhLm5tdC5TeW50aGVzaXplU3'
    'BlZWNoQ29uZmlnUgl0dHNDb25maWcSUQoSdHJhbnNsYXRpb25fY29uZmlnGAMgASgLMiIubnZp'
    'ZGlhLnJpdmEubm10LlRyYW5zbGF0aW9uQ29uZmlnUhF0cmFuc2xhdGlvbkNvbmZpZw==');

@$core.Deprecated('Use streamingTranslateSpeechToSpeechRequestDescriptor instead')
const StreamingTranslateSpeechToSpeechRequest$json = {
  '1': 'StreamingTranslateSpeechToSpeechRequest',
  '2': [
    {'1': 'config', '3': 1, '4': 1, '5': 11, '6': '.nvidia.riva.nmt.StreamingTranslateSpeechToSpeechConfig', '9': 0, '10': 'config'},
    {'1': 'audio_content', '3': 2, '4': 1, '5': 12, '9': 0, '10': 'audioContent'},
    {'1': 'id', '3': 100, '4': 1, '5': 11, '6': '.nvidia.riva.RequestId', '10': 'id'},
  ],
  '8': [
    {'1': 'streaming_request'},
  ],
};

/// Descriptor for `StreamingTranslateSpeechToSpeechRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List streamingTranslateSpeechToSpeechRequestDescriptor = $convert.base64Decode(
    'CidTdHJlYW1pbmdUcmFuc2xhdGVTcGVlY2hUb1NwZWVjaFJlcXVlc3QSUQoGY29uZmlnGAEgAS'
    'gLMjcubnZpZGlhLnJpdmEubm10LlN0cmVhbWluZ1RyYW5zbGF0ZVNwZWVjaFRvU3BlZWNoQ29u'
    'ZmlnSABSBmNvbmZpZxIlCg1hdWRpb19jb250ZW50GAIgASgMSABSDGF1ZGlvQ29udGVudBImCg'
    'JpZBhkIAEoCzIWLm52aWRpYS5yaXZhLlJlcXVlc3RJZFICaWRCEwoRc3RyZWFtaW5nX3JlcXVl'
    'c3Q=');

@$core.Deprecated('Use translationConfigDescriptor instead')
const TranslationConfig$json = {
  '1': 'TranslationConfig',
  '2': [
    {'1': 'source_language_code', '3': 1, '4': 1, '5': 9, '10': 'sourceLanguageCode'},
    {'1': 'target_language_code', '3': 2, '4': 1, '5': 9, '10': 'targetLanguageCode'},
    {'1': 'model_name', '3': 3, '4': 1, '5': 9, '10': 'modelName'},
  ],
};

/// Descriptor for `TranslationConfig`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List translationConfigDescriptor = $convert.base64Decode(
    'ChFUcmFuc2xhdGlvbkNvbmZpZxIwChRzb3VyY2VfbGFuZ3VhZ2VfY29kZRgBIAEoCVISc291cm'
    'NlTGFuZ3VhZ2VDb2RlEjAKFHRhcmdldF9sYW5ndWFnZV9jb2RlGAIgASgJUhJ0YXJnZXRMYW5n'
    'dWFnZUNvZGUSHQoKbW9kZWxfbmFtZRgDIAEoCVIJbW9kZWxOYW1l');

@$core.Deprecated('Use synthesizeSpeechConfigDescriptor instead')
const SynthesizeSpeechConfig$json = {
  '1': 'SynthesizeSpeechConfig',
  '2': [
    {'1': 'encoding', '3': 1, '4': 1, '5': 14, '6': '.nvidia.riva.AudioEncoding', '10': 'encoding'},
    {'1': 'sample_rate_hz', '3': 2, '4': 1, '5': 5, '10': 'sampleRateHz'},
    {'1': 'voice_name', '3': 3, '4': 1, '5': 9, '10': 'voiceName'},
    {'1': 'language_code', '3': 4, '4': 1, '5': 9, '10': 'languageCode'},
    {'1': 'prosody_rate', '3': 5, '4': 1, '5': 9, '10': 'prosodyRate'},
    {'1': 'prosody_pitch', '3': 6, '4': 1, '5': 9, '10': 'prosodyPitch'},
    {'1': 'prosody_volume', '3': 7, '4': 1, '5': 9, '10': 'prosodyVolume'},
  ],
};

/// Descriptor for `SynthesizeSpeechConfig`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List synthesizeSpeechConfigDescriptor = $convert.base64Decode(
    'ChZTeW50aGVzaXplU3BlZWNoQ29uZmlnEjYKCGVuY29kaW5nGAEgASgOMhoubnZpZGlhLnJpdm'
    'EuQXVkaW9FbmNvZGluZ1IIZW5jb2RpbmcSJAoOc2FtcGxlX3JhdGVfaHoYAiABKAVSDHNhbXBs'
    'ZVJhdGVIehIdCgp2b2ljZV9uYW1lGAMgASgJUgl2b2ljZU5hbWUSIwoNbGFuZ3VhZ2VfY29kZR'
    'gEIAEoCVIMbGFuZ3VhZ2VDb2RlEiEKDHByb3NvZHlfcmF0ZRgFIAEoCVILcHJvc29keVJhdGUS'
    'IwoNcHJvc29keV9waXRjaBgGIAEoCVIMcHJvc29keVBpdGNoEiUKDnByb3NvZHlfdm9sdW1lGA'
    'cgASgJUg1wcm9zb2R5Vm9sdW1l');

@$core.Deprecated('Use streamingTranslateSpeechToSpeechResponseDescriptor instead')
const StreamingTranslateSpeechToSpeechResponse$json = {
  '1': 'StreamingTranslateSpeechToSpeechResponse',
  '2': [
    {'1': 'speech', '3': 1, '4': 1, '5': 11, '6': '.nvidia.riva.tts.SynthesizeSpeechResponse', '10': 'speech'},
    {'1': 'id', '3': 100, '4': 1, '5': 11, '6': '.nvidia.riva.RequestId', '10': 'id'},
  ],
};

/// Descriptor for `StreamingTranslateSpeechToSpeechResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List streamingTranslateSpeechToSpeechResponseDescriptor = $convert.base64Decode(
    'CihTdHJlYW1pbmdUcmFuc2xhdGVTcGVlY2hUb1NwZWVjaFJlc3BvbnNlEkEKBnNwZWVjaBgBIA'
    'EoCzIpLm52aWRpYS5yaXZhLnR0cy5TeW50aGVzaXplU3BlZWNoUmVzcG9uc2VSBnNwZWVjaBIm'
    'CgJpZBhkIAEoCzIWLm52aWRpYS5yaXZhLlJlcXVlc3RJZFICaWQ=');

@$core.Deprecated('Use streamingTranslateSpeechToTextRequestDescriptor instead')
const StreamingTranslateSpeechToTextRequest$json = {
  '1': 'StreamingTranslateSpeechToTextRequest',
  '2': [
    {'1': 'config', '3': 1, '4': 1, '5': 11, '6': '.nvidia.riva.nmt.StreamingTranslateSpeechToTextConfig', '9': 0, '10': 'config'},
    {'1': 'audio_content', '3': 2, '4': 1, '5': 12, '9': 0, '10': 'audioContent'},
    {'1': 'id', '3': 100, '4': 1, '5': 11, '6': '.nvidia.riva.RequestId', '10': 'id'},
  ],
  '8': [
    {'1': 'streaming_request'},
  ],
};

/// Descriptor for `StreamingTranslateSpeechToTextRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List streamingTranslateSpeechToTextRequestDescriptor = $convert.base64Decode(
    'CiVTdHJlYW1pbmdUcmFuc2xhdGVTcGVlY2hUb1RleHRSZXF1ZXN0Ek8KBmNvbmZpZxgBIAEoCz'
    'I1Lm52aWRpYS5yaXZhLm5tdC5TdHJlYW1pbmdUcmFuc2xhdGVTcGVlY2hUb1RleHRDb25maWdI'
    'AFIGY29uZmlnEiUKDWF1ZGlvX2NvbnRlbnQYAiABKAxIAFIMYXVkaW9Db250ZW50EiYKAmlkGG'
    'QgASgLMhYubnZpZGlhLnJpdmEuUmVxdWVzdElkUgJpZEITChFzdHJlYW1pbmdfcmVxdWVzdA==');

@$core.Deprecated('Use streamingTranslateSpeechToTextResponseDescriptor instead')
const StreamingTranslateSpeechToTextResponse$json = {
  '1': 'StreamingTranslateSpeechToTextResponse',
  '2': [
    {'1': 'results', '3': 1, '4': 3, '5': 11, '6': '.nvidia.riva.asr.StreamingRecognitionResult', '10': 'results'},
    {'1': 'id', '3': 100, '4': 1, '5': 11, '6': '.nvidia.riva.RequestId', '10': 'id'},
  ],
};

/// Descriptor for `StreamingTranslateSpeechToTextResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List streamingTranslateSpeechToTextResponseDescriptor = $convert.base64Decode(
    'CiZTdHJlYW1pbmdUcmFuc2xhdGVTcGVlY2hUb1RleHRSZXNwb25zZRJFCgdyZXN1bHRzGAEgAy'
    'gLMisubnZpZGlhLnJpdmEuYXNyLlN0cmVhbWluZ1JlY29nbml0aW9uUmVzdWx0UgdyZXN1bHRz'
    'EiYKAmlkGGQgASgLMhYubnZpZGlhLnJpdmEuUmVxdWVzdElkUgJpZA==');

@$core.Deprecated('Use streamingTranslateSpeechToTextConfigDescriptor instead')
const StreamingTranslateSpeechToTextConfig$json = {
  '1': 'StreamingTranslateSpeechToTextConfig',
  '2': [
    {'1': 'asr_config', '3': 1, '4': 1, '5': 11, '6': '.nvidia.riva.asr.StreamingRecognitionConfig', '10': 'asrConfig'},
    {'1': 'translation_config', '3': 2, '4': 1, '5': 11, '6': '.nvidia.riva.nmt.TranslationConfig', '10': 'translationConfig'},
  ],
};

/// Descriptor for `StreamingTranslateSpeechToTextConfig`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List streamingTranslateSpeechToTextConfigDescriptor = $convert.base64Decode(
    'CiRTdHJlYW1pbmdUcmFuc2xhdGVTcGVlY2hUb1RleHRDb25maWcSSgoKYXNyX2NvbmZpZxgBIA'
    'EoCzIrLm52aWRpYS5yaXZhLmFzci5TdHJlYW1pbmdSZWNvZ25pdGlvbkNvbmZpZ1IJYXNyQ29u'
    'ZmlnElEKEnRyYW5zbGF0aW9uX2NvbmZpZxgCIAEoCzIiLm52aWRpYS5yaXZhLm5tdC5UcmFuc2'
    'xhdGlvbkNvbmZpZ1IRdHJhbnNsYXRpb25Db25maWc=');

@$core.Deprecated('Use translateTextRequestDescriptor instead')
const TranslateTextRequest$json = {
  '1': 'TranslateTextRequest',
  '2': [
    {'1': 'texts', '3': 1, '4': 3, '5': 9, '10': 'texts'},
    {'1': 'model', '3': 2, '4': 1, '5': 9, '10': 'model'},
    {'1': 'source_language', '3': 3, '4': 1, '5': 9, '10': 'sourceLanguage'},
    {'1': 'target_language', '3': 4, '4': 1, '5': 9, '10': 'targetLanguage'},
    {'1': 'id', '3': 100, '4': 1, '5': 11, '6': '.nvidia.riva.RequestId', '10': 'id'},
  ],
};

/// Descriptor for `TranslateTextRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List translateTextRequestDescriptor = $convert.base64Decode(
    'ChRUcmFuc2xhdGVUZXh0UmVxdWVzdBIUCgV0ZXh0cxgBIAMoCVIFdGV4dHMSFAoFbW9kZWwYAi'
    'ABKAlSBW1vZGVsEicKD3NvdXJjZV9sYW5ndWFnZRgDIAEoCVIOc291cmNlTGFuZ3VhZ2USJwoP'
    'dGFyZ2V0X2xhbmd1YWdlGAQgASgJUg50YXJnZXRMYW5ndWFnZRImCgJpZBhkIAEoCzIWLm52aW'
    'RpYS5yaXZhLlJlcXVlc3RJZFICaWQ=');

@$core.Deprecated('Use translationDescriptor instead')
const Translation$json = {
  '1': 'Translation',
  '2': [
    {'1': 'text', '3': 1, '4': 1, '5': 9, '10': 'text'},
    {'1': 'language', '3': 2, '4': 1, '5': 9, '10': 'language'},
  ],
};

/// Descriptor for `Translation`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List translationDescriptor = $convert.base64Decode(
    'CgtUcmFuc2xhdGlvbhISCgR0ZXh0GAEgASgJUgR0ZXh0EhoKCGxhbmd1YWdlGAIgASgJUghsYW'
    '5ndWFnZQ==');

@$core.Deprecated('Use translateTextResponseDescriptor instead')
const TranslateTextResponse$json = {
  '1': 'TranslateTextResponse',
  '2': [
    {'1': 'translations', '3': 1, '4': 3, '5': 11, '6': '.nvidia.riva.nmt.Translation', '10': 'translations'},
    {'1': 'id', '3': 100, '4': 1, '5': 11, '6': '.nvidia.riva.RequestId', '10': 'id'},
  ],
};

/// Descriptor for `TranslateTextResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List translateTextResponseDescriptor = $convert.base64Decode(
    'ChVUcmFuc2xhdGVUZXh0UmVzcG9uc2USQAoMdHJhbnNsYXRpb25zGAEgAygLMhwubnZpZGlhLn'
    'JpdmEubm10LlRyYW5zbGF0aW9uUgx0cmFuc2xhdGlvbnMSJgoCaWQYZCABKAsyFi5udmlkaWEu'
    'cml2YS5SZXF1ZXN0SWRSAmlk');

@$core.Deprecated('Use availableLanguageRequestDescriptor instead')
const AvailableLanguageRequest$json = {
  '1': 'AvailableLanguageRequest',
  '2': [
    {'1': 'model', '3': 1, '4': 1, '5': 9, '10': 'model'},
  ],
};

/// Descriptor for `AvailableLanguageRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List availableLanguageRequestDescriptor = $convert.base64Decode(
    'ChhBdmFpbGFibGVMYW5ndWFnZVJlcXVlc3QSFAoFbW9kZWwYASABKAlSBW1vZGVs');

@$core.Deprecated('Use availableLanguageResponseDescriptor instead')
const AvailableLanguageResponse$json = {
  '1': 'AvailableLanguageResponse',
  '2': [
    {'1': 'languages', '3': 1, '4': 3, '5': 11, '6': '.nvidia.riva.nmt.AvailableLanguageResponse.LanguagesEntry', '10': 'languages'},
  ],
  '3': [AvailableLanguageResponse_LanguagePair$json, AvailableLanguageResponse_LanguagesEntry$json],
};

@$core.Deprecated('Use availableLanguageResponseDescriptor instead')
const AvailableLanguageResponse_LanguagePair$json = {
  '1': 'LanguagePair',
  '2': [
    {'1': 'src_lang', '3': 1, '4': 3, '5': 9, '10': 'srcLang'},
    {'1': 'tgt_lang', '3': 2, '4': 3, '5': 9, '10': 'tgtLang'},
  ],
};

@$core.Deprecated('Use availableLanguageResponseDescriptor instead')
const AvailableLanguageResponse_LanguagesEntry$json = {
  '1': 'LanguagesEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 11, '6': '.nvidia.riva.nmt.AvailableLanguageResponse.LanguagePair', '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `AvailableLanguageResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List availableLanguageResponseDescriptor = $convert.base64Decode(
    'ChlBdmFpbGFibGVMYW5ndWFnZVJlc3BvbnNlElcKCWxhbmd1YWdlcxgBIAMoCzI5Lm52aWRpYS'
    '5yaXZhLm5tdC5BdmFpbGFibGVMYW5ndWFnZVJlc3BvbnNlLkxhbmd1YWdlc0VudHJ5UglsYW5n'
    'dWFnZXMaRAoMTGFuZ3VhZ2VQYWlyEhkKCHNyY19sYW5nGAEgAygJUgdzcmNMYW5nEhkKCHRndF'
    '9sYW5nGAIgAygJUgd0Z3RMYW5nGnUKDkxhbmd1YWdlc0VudHJ5EhAKA2tleRgBIAEoCVIDa2V5'
    'Ek0KBXZhbHVlGAIgASgLMjcubnZpZGlhLnJpdmEubm10LkF2YWlsYWJsZUxhbmd1YWdlUmVzcG'
    '9uc2UuTGFuZ3VhZ2VQYWlyUgV2YWx1ZToCOAE=');

