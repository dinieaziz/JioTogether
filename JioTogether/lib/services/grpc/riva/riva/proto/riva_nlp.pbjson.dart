//
//  Generated code. Do not modify.
//  source: riva/proto/riva_nlp.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use rivaNLPConfigRequestDescriptor instead')
const RivaNLPConfigRequest$json = {
  '1': 'RivaNLPConfigRequest',
  '2': [
    {'1': 'model_name', '3': 1, '4': 1, '5': 9, '10': 'modelName'},
  ],
};

/// Descriptor for `RivaNLPConfigRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rivaNLPConfigRequestDescriptor = $convert.base64Decode(
    'ChRSaXZhTkxQQ29uZmlnUmVxdWVzdBIdCgptb2RlbF9uYW1lGAEgASgJUgltb2RlbE5hbWU=');

@$core.Deprecated('Use rivaNLPConfigResponseDescriptor instead')
const RivaNLPConfigResponse$json = {
  '1': 'RivaNLPConfigResponse',
  '2': [
    {'1': 'model_config', '3': 1, '4': 3, '5': 11, '6': '.nvidia.riva.nlp.RivaNLPConfigResponse.Config', '10': 'modelConfig'},
  ],
  '3': [RivaNLPConfigResponse_Config$json],
};

@$core.Deprecated('Use rivaNLPConfigResponseDescriptor instead')
const RivaNLPConfigResponse_Config$json = {
  '1': 'Config',
  '2': [
    {'1': 'model_name', '3': 1, '4': 1, '5': 9, '10': 'modelName'},
    {'1': 'parameters', '3': 2, '4': 3, '5': 11, '6': '.nvidia.riva.nlp.RivaNLPConfigResponse.Config.ParametersEntry', '10': 'parameters'},
  ],
  '3': [RivaNLPConfigResponse_Config_ParametersEntry$json],
};

@$core.Deprecated('Use rivaNLPConfigResponseDescriptor instead')
const RivaNLPConfigResponse_Config_ParametersEntry$json = {
  '1': 'ParametersEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `RivaNLPConfigResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rivaNLPConfigResponseDescriptor = $convert.base64Decode(
    'ChVSaXZhTkxQQ29uZmlnUmVzcG9uc2USUAoMbW9kZWxfY29uZmlnGAEgAygLMi0ubnZpZGlhLn'
    'JpdmEubmxwLlJpdmFOTFBDb25maWdSZXNwb25zZS5Db25maWdSC21vZGVsQ29uZmlnGsUBCgZD'
    'b25maWcSHQoKbW9kZWxfbmFtZRgBIAEoCVIJbW9kZWxOYW1lEl0KCnBhcmFtZXRlcnMYAiADKA'
    'syPS5udmlkaWEucml2YS5ubHAuUml2YU5MUENvbmZpZ1Jlc3BvbnNlLkNvbmZpZy5QYXJhbWV0'
    'ZXJzRW50cnlSCnBhcmFtZXRlcnMaPQoPUGFyYW1ldGVyc0VudHJ5EhAKA2tleRgBIAEoCVIDa2'
    'V5EhQKBXZhbHVlGAIgASgJUgV2YWx1ZToCOAE=');

@$core.Deprecated('Use nLPModelParamsDescriptor instead')
const NLPModelParams$json = {
  '1': 'NLPModelParams',
  '2': [
    {'1': 'model_name', '3': 1, '4': 1, '5': 9, '10': 'modelName'},
    {'1': 'language_code', '3': 3, '4': 1, '5': 9, '10': 'languageCode'},
  ],
};

/// Descriptor for `NLPModelParams`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List nLPModelParamsDescriptor = $convert.base64Decode(
    'Cg5OTFBNb2RlbFBhcmFtcxIdCgptb2RlbF9uYW1lGAEgASgJUgltb2RlbE5hbWUSIwoNbGFuZ3'
    'VhZ2VfY29kZRgDIAEoCVIMbGFuZ3VhZ2VDb2Rl');

@$core.Deprecated('Use textTransformRequestDescriptor instead')
const TextTransformRequest$json = {
  '1': 'TextTransformRequest',
  '2': [
    {'1': 'text', '3': 1, '4': 3, '5': 9, '10': 'text'},
    {'1': 'top_n', '3': 2, '4': 1, '5': 13, '10': 'topN'},
    {'1': 'model', '3': 3, '4': 1, '5': 11, '6': '.nvidia.riva.nlp.NLPModelParams', '10': 'model'},
    {'1': 'id', '3': 100, '4': 1, '5': 11, '6': '.nvidia.riva.RequestId', '10': 'id'},
  ],
};

/// Descriptor for `TextTransformRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List textTransformRequestDescriptor = $convert.base64Decode(
    'ChRUZXh0VHJhbnNmb3JtUmVxdWVzdBISCgR0ZXh0GAEgAygJUgR0ZXh0EhMKBXRvcF9uGAIgAS'
    'gNUgR0b3BOEjUKBW1vZGVsGAMgASgLMh8ubnZpZGlhLnJpdmEubmxwLk5MUE1vZGVsUGFyYW1z'
    'UgVtb2RlbBImCgJpZBhkIAEoCzIWLm52aWRpYS5yaXZhLlJlcXVlc3RJZFICaWQ=');

@$core.Deprecated('Use textTransformResponseDescriptor instead')
const TextTransformResponse$json = {
  '1': 'TextTransformResponse',
  '2': [
    {'1': 'text', '3': 1, '4': 3, '5': 9, '10': 'text'},
    {'1': 'id', '3': 100, '4': 1, '5': 11, '6': '.nvidia.riva.RequestId', '10': 'id'},
  ],
};

/// Descriptor for `TextTransformResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List textTransformResponseDescriptor = $convert.base64Decode(
    'ChVUZXh0VHJhbnNmb3JtUmVzcG9uc2USEgoEdGV4dBgBIAMoCVIEdGV4dBImCgJpZBhkIAEoCz'
    'IWLm52aWRpYS5yaXZhLlJlcXVlc3RJZFICaWQ=');

@$core.Deprecated('Use textClassRequestDescriptor instead')
const TextClassRequest$json = {
  '1': 'TextClassRequest',
  '2': [
    {
      '1': 'text',
      '3': 1,
      '4': 3,
      '5': 9,
      '8': {'3': true},
      '10': 'text',
    },
    {
      '1': 'top_n',
      '3': 2,
      '4': 1,
      '5': 13,
      '8': {'3': true},
      '10': 'topN',
    },
    {
      '1': 'model',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.nvidia.riva.nlp.NLPModelParams',
      '8': {'3': true},
      '10': 'model',
    },
    {
      '1': 'id',
      '3': 100,
      '4': 1,
      '5': 11,
      '6': '.nvidia.riva.RequestId',
      '8': {'3': true},
      '10': 'id',
    },
  ],
};

/// Descriptor for `TextClassRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List textClassRequestDescriptor = $convert.base64Decode(
    'ChBUZXh0Q2xhc3NSZXF1ZXN0EhYKBHRleHQYASADKAlCAhgBUgR0ZXh0EhcKBXRvcF9uGAIgAS'
    'gNQgIYAVIEdG9wThI5CgVtb2RlbBgDIAEoCzIfLm52aWRpYS5yaXZhLm5scC5OTFBNb2RlbFBh'
    'cmFtc0ICGAFSBW1vZGVsEioKAmlkGGQgASgLMhYubnZpZGlhLnJpdmEuUmVxdWVzdElkQgIYAV'
    'ICaWQ=');

@$core.Deprecated('Use classificationDescriptor instead')
const Classification$json = {
  '1': 'Classification',
  '2': [
    {
      '1': 'class_name',
      '3': 1,
      '4': 1,
      '5': 9,
      '8': {'3': true},
      '10': 'className',
    },
    {
      '1': 'score',
      '3': 2,
      '4': 1,
      '5': 2,
      '8': {'3': true},
      '10': 'score',
    },
  ],
};

/// Descriptor for `Classification`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List classificationDescriptor = $convert.base64Decode(
    'Cg5DbGFzc2lmaWNhdGlvbhIhCgpjbGFzc19uYW1lGAEgASgJQgIYAVIJY2xhc3NOYW1lEhgKBX'
    'Njb3JlGAIgASgCQgIYAVIFc2NvcmU=');

@$core.Deprecated('Use spanDescriptor instead')
const Span$json = {
  '1': 'Span',
  '2': [
    {
      '1': 'start',
      '3': 1,
      '4': 1,
      '5': 13,
      '8': {'3': true},
      '10': 'start',
    },
    {
      '1': 'end',
      '3': 2,
      '4': 1,
      '5': 13,
      '8': {'3': true},
      '10': 'end',
    },
  ],
};

/// Descriptor for `Span`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List spanDescriptor = $convert.base64Decode(
    'CgRTcGFuEhgKBXN0YXJ0GAEgASgNQgIYAVIFc3RhcnQSFAoDZW5kGAIgASgNQgIYAVIDZW5k');

@$core.Deprecated('Use classificationResultDescriptor instead')
const ClassificationResult$json = {
  '1': 'ClassificationResult',
  '2': [
    {
      '1': 'labels',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.nvidia.riva.nlp.Classification',
      '8': {'3': true},
      '10': 'labels',
    },
  ],
};

/// Descriptor for `ClassificationResult`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List classificationResultDescriptor = $convert.base64Decode(
    'ChRDbGFzc2lmaWNhdGlvblJlc3VsdBI7CgZsYWJlbHMYASADKAsyHy5udmlkaWEucml2YS5ubH'
    'AuQ2xhc3NpZmljYXRpb25CAhgBUgZsYWJlbHM=');

@$core.Deprecated('Use textClassResponseDescriptor instead')
const TextClassResponse$json = {
  '1': 'TextClassResponse',
  '2': [
    {
      '1': 'results',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.nvidia.riva.nlp.ClassificationResult',
      '8': {'3': true},
      '10': 'results',
    },
    {
      '1': 'id',
      '3': 100,
      '4': 1,
      '5': 11,
      '6': '.nvidia.riva.RequestId',
      '8': {'3': true},
      '10': 'id',
    },
  ],
};

/// Descriptor for `TextClassResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List textClassResponseDescriptor = $convert.base64Decode(
    'ChFUZXh0Q2xhc3NSZXNwb25zZRJDCgdyZXN1bHRzGAEgAygLMiUubnZpZGlhLnJpdmEubmxwLk'
    'NsYXNzaWZpY2F0aW9uUmVzdWx0QgIYAVIHcmVzdWx0cxIqCgJpZBhkIAEoCzIWLm52aWRpYS5y'
    'aXZhLlJlcXVlc3RJZEICGAFSAmlk');

@$core.Deprecated('Use tokenClassRequestDescriptor instead')
const TokenClassRequest$json = {
  '1': 'TokenClassRequest',
  '2': [
    {
      '1': 'text',
      '3': 1,
      '4': 3,
      '5': 9,
      '8': {'3': true},
      '10': 'text',
    },
    {
      '1': 'top_n',
      '3': 3,
      '4': 1,
      '5': 13,
      '8': {'3': true},
      '10': 'topN',
    },
    {
      '1': 'model',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.nvidia.riva.nlp.NLPModelParams',
      '8': {'3': true},
      '10': 'model',
    },
    {
      '1': 'id',
      '3': 100,
      '4': 1,
      '5': 11,
      '6': '.nvidia.riva.RequestId',
      '8': {'3': true},
      '10': 'id',
    },
  ],
};

/// Descriptor for `TokenClassRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tokenClassRequestDescriptor = $convert.base64Decode(
    'ChFUb2tlbkNsYXNzUmVxdWVzdBIWCgR0ZXh0GAEgAygJQgIYAVIEdGV4dBIXCgV0b3BfbhgDIA'
    'EoDUICGAFSBHRvcE4SOQoFbW9kZWwYBCABKAsyHy5udmlkaWEucml2YS5ubHAuTkxQTW9kZWxQ'
    'YXJhbXNCAhgBUgVtb2RlbBIqCgJpZBhkIAEoCzIWLm52aWRpYS5yaXZhLlJlcXVlc3RJZEICGA'
    'FSAmlk');

@$core.Deprecated('Use tokenClassValueDescriptor instead')
const TokenClassValue$json = {
  '1': 'TokenClassValue',
  '2': [
    {
      '1': 'token',
      '3': 1,
      '4': 1,
      '5': 9,
      '8': {'3': true},
      '10': 'token',
    },
    {
      '1': 'label',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.nvidia.riva.nlp.Classification',
      '8': {'3': true},
      '10': 'label',
    },
    {
      '1': 'span',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.nvidia.riva.nlp.Span',
      '8': {'3': true},
      '10': 'span',
    },
  ],
};

/// Descriptor for `TokenClassValue`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tokenClassValueDescriptor = $convert.base64Decode(
    'Cg9Ub2tlbkNsYXNzVmFsdWUSGAoFdG9rZW4YASABKAlCAhgBUgV0b2tlbhI5CgVsYWJlbBgCIA'
    'MoCzIfLm52aWRpYS5yaXZhLm5scC5DbGFzc2lmaWNhdGlvbkICGAFSBWxhYmVsEi0KBHNwYW4Y'
    'AyADKAsyFS5udmlkaWEucml2YS5ubHAuU3BhbkICGAFSBHNwYW4=');

@$core.Deprecated('Use tokenClassSequenceDescriptor instead')
const TokenClassSequence$json = {
  '1': 'TokenClassSequence',
  '2': [
    {
      '1': 'results',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.nvidia.riva.nlp.TokenClassValue',
      '8': {'3': true},
      '10': 'results',
    },
  ],
};

/// Descriptor for `TokenClassSequence`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tokenClassSequenceDescriptor = $convert.base64Decode(
    'ChJUb2tlbkNsYXNzU2VxdWVuY2USPgoHcmVzdWx0cxgBIAMoCzIgLm52aWRpYS5yaXZhLm5scC'
    '5Ub2tlbkNsYXNzVmFsdWVCAhgBUgdyZXN1bHRz');

@$core.Deprecated('Use tokenClassResponseDescriptor instead')
const TokenClassResponse$json = {
  '1': 'TokenClassResponse',
  '2': [
    {
      '1': 'results',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.nvidia.riva.nlp.TokenClassSequence',
      '8': {'3': true},
      '10': 'results',
    },
    {
      '1': 'id',
      '3': 100,
      '4': 1,
      '5': 11,
      '6': '.nvidia.riva.RequestId',
      '8': {'3': true},
      '10': 'id',
    },
  ],
};

/// Descriptor for `TokenClassResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tokenClassResponseDescriptor = $convert.base64Decode(
    'ChJUb2tlbkNsYXNzUmVzcG9uc2USQQoHcmVzdWx0cxgBIAMoCzIjLm52aWRpYS5yaXZhLm5scC'
    '5Ub2tlbkNsYXNzU2VxdWVuY2VCAhgBUgdyZXN1bHRzEioKAmlkGGQgASgLMhYubnZpZGlhLnJp'
    'dmEuUmVxdWVzdElkQgIYAVICaWQ=');

@$core.Deprecated('Use analyzeIntentContextDescriptor instead')
const AnalyzeIntentContext$json = {
  '1': 'AnalyzeIntentContext',
};

/// Descriptor for `AnalyzeIntentContext`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List analyzeIntentContextDescriptor = $convert.base64Decode(
    'ChRBbmFseXplSW50ZW50Q29udGV4dA==');

@$core.Deprecated('Use analyzeIntentOptionsDescriptor instead')
const AnalyzeIntentOptions$json = {
  '1': 'AnalyzeIntentOptions',
  '2': [
    {
      '1': 'previous_intent',
      '3': 1,
      '4': 1,
      '5': 9,
      '8': {'3': true},
      '9': 0,
      '10': 'previousIntent',
    },
    {
      '1': 'vectors',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.nvidia.riva.nlp.AnalyzeIntentContext',
      '8': {'3': true},
      '9': 0,
      '10': 'vectors',
    },
    {
      '1': 'domain',
      '3': 3,
      '4': 1,
      '5': 9,
      '8': {'3': true},
      '10': 'domain',
    },
    {
      '1': 'lang',
      '3': 4,
      '4': 1,
      '5': 9,
      '8': {'3': true},
      '10': 'lang',
    },
  ],
  '8': [
    {'1': 'context'},
  ],
};

/// Descriptor for `AnalyzeIntentOptions`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List analyzeIntentOptionsDescriptor = $convert.base64Decode(
    'ChRBbmFseXplSW50ZW50T3B0aW9ucxItCg9wcmV2aW91c19pbnRlbnQYASABKAlCAhgBSABSDn'
    'ByZXZpb3VzSW50ZW50EkUKB3ZlY3RvcnMYAiABKAsyJS5udmlkaWEucml2YS5ubHAuQW5hbHl6'
    'ZUludGVudENvbnRleHRCAhgBSABSB3ZlY3RvcnMSGgoGZG9tYWluGAMgASgJQgIYAVIGZG9tYW'
    'luEhYKBGxhbmcYBCABKAlCAhgBUgRsYW5nQgkKB2NvbnRleHQ=');

@$core.Deprecated('Use analyzeIntentRequestDescriptor instead')
const AnalyzeIntentRequest$json = {
  '1': 'AnalyzeIntentRequest',
  '2': [
    {
      '1': 'query',
      '3': 1,
      '4': 1,
      '5': 9,
      '8': {'3': true},
      '10': 'query',
    },
    {
      '1': 'options',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.nvidia.riva.nlp.AnalyzeIntentOptions',
      '8': {'3': true},
      '10': 'options',
    },
    {
      '1': 'id',
      '3': 100,
      '4': 1,
      '5': 11,
      '6': '.nvidia.riva.RequestId',
      '8': {'3': true},
      '10': 'id',
    },
  ],
};

/// Descriptor for `AnalyzeIntentRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List analyzeIntentRequestDescriptor = $convert.base64Decode(
    'ChRBbmFseXplSW50ZW50UmVxdWVzdBIYCgVxdWVyeRgBIAEoCUICGAFSBXF1ZXJ5EkMKB29wdG'
    'lvbnMYAiABKAsyJS5udmlkaWEucml2YS5ubHAuQW5hbHl6ZUludGVudE9wdGlvbnNCAhgBUgdv'
    'cHRpb25zEioKAmlkGGQgASgLMhYubnZpZGlhLnJpdmEuUmVxdWVzdElkQgIYAVICaWQ=');

@$core.Deprecated('Use analyzeIntentResponseDescriptor instead')
const AnalyzeIntentResponse$json = {
  '1': 'AnalyzeIntentResponse',
  '2': [
    {
      '1': 'intent',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.nvidia.riva.nlp.Classification',
      '8': {'3': true},
      '10': 'intent',
    },
    {
      '1': 'slots',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.nvidia.riva.nlp.TokenClassValue',
      '8': {'3': true},
      '10': 'slots',
    },
    {
      '1': 'domain_str',
      '3': 3,
      '4': 1,
      '5': 9,
      '8': {'3': true},
      '10': 'domainStr',
    },
    {
      '1': 'domain',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.nvidia.riva.nlp.Classification',
      '8': {'3': true},
      '10': 'domain',
    },
    {
      '1': 'id',
      '3': 100,
      '4': 1,
      '5': 11,
      '6': '.nvidia.riva.RequestId',
      '8': {'3': true},
      '10': 'id',
    },
  ],
};

/// Descriptor for `AnalyzeIntentResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List analyzeIntentResponseDescriptor = $convert.base64Decode(
    'ChVBbmFseXplSW50ZW50UmVzcG9uc2USOwoGaW50ZW50GAEgASgLMh8ubnZpZGlhLnJpdmEubm'
    'xwLkNsYXNzaWZpY2F0aW9uQgIYAVIGaW50ZW50EjoKBXNsb3RzGAIgAygLMiAubnZpZGlhLnJp'
    'dmEubmxwLlRva2VuQ2xhc3NWYWx1ZUICGAFSBXNsb3RzEiEKCmRvbWFpbl9zdHIYAyABKAlCAh'
    'gBUglkb21haW5TdHISOwoGZG9tYWluGAQgASgLMh8ubnZpZGlhLnJpdmEubmxwLkNsYXNzaWZp'
    'Y2F0aW9uQgIYAVIGZG9tYWluEioKAmlkGGQgASgLMhYubnZpZGlhLnJpdmEuUmVxdWVzdElkQg'
    'IYAVICaWQ=');

@$core.Deprecated('Use analyzeEntitiesOptionsDescriptor instead')
const AnalyzeEntitiesOptions$json = {
  '1': 'AnalyzeEntitiesOptions',
  '2': [
    {
      '1': 'lang',
      '3': 4,
      '4': 1,
      '5': 9,
      '8': {'3': true},
      '10': 'lang',
    },
  ],
};

/// Descriptor for `AnalyzeEntitiesOptions`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List analyzeEntitiesOptionsDescriptor = $convert.base64Decode(
    'ChZBbmFseXplRW50aXRpZXNPcHRpb25zEhYKBGxhbmcYBCABKAlCAhgBUgRsYW5n');

@$core.Deprecated('Use analyzeEntitiesRequestDescriptor instead')
const AnalyzeEntitiesRequest$json = {
  '1': 'AnalyzeEntitiesRequest',
  '2': [
    {
      '1': 'query',
      '3': 1,
      '4': 1,
      '5': 9,
      '8': {'3': true},
      '10': 'query',
    },
    {
      '1': 'options',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.nvidia.riva.nlp.AnalyzeEntitiesOptions',
      '8': {'3': true},
      '10': 'options',
    },
    {
      '1': 'id',
      '3': 100,
      '4': 1,
      '5': 11,
      '6': '.nvidia.riva.RequestId',
      '8': {'3': true},
      '10': 'id',
    },
  ],
};

/// Descriptor for `AnalyzeEntitiesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List analyzeEntitiesRequestDescriptor = $convert.base64Decode(
    'ChZBbmFseXplRW50aXRpZXNSZXF1ZXN0EhgKBXF1ZXJ5GAEgASgJQgIYAVIFcXVlcnkSRQoHb3'
    'B0aW9ucxgCIAEoCzInLm52aWRpYS5yaXZhLm5scC5BbmFseXplRW50aXRpZXNPcHRpb25zQgIY'
    'AVIHb3B0aW9ucxIqCgJpZBhkIAEoCzIWLm52aWRpYS5yaXZhLlJlcXVlc3RJZEICGAFSAmlk');

@$core.Deprecated('Use naturalQueryRequestDescriptor instead')
const NaturalQueryRequest$json = {
  '1': 'NaturalQueryRequest',
  '2': [
    {
      '1': 'query',
      '3': 1,
      '4': 1,
      '5': 9,
      '8': {'3': true},
      '10': 'query',
    },
    {
      '1': 'top_n',
      '3': 2,
      '4': 1,
      '5': 13,
      '8': {'3': true},
      '10': 'topN',
    },
    {
      '1': 'context',
      '3': 3,
      '4': 1,
      '5': 9,
      '8': {'3': true},
      '10': 'context',
    },
    {
      '1': 'id',
      '3': 100,
      '4': 1,
      '5': 11,
      '6': '.nvidia.riva.RequestId',
      '8': {'3': true},
      '10': 'id',
    },
  ],
};

/// Descriptor for `NaturalQueryRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List naturalQueryRequestDescriptor = $convert.base64Decode(
    'ChNOYXR1cmFsUXVlcnlSZXF1ZXN0EhgKBXF1ZXJ5GAEgASgJQgIYAVIFcXVlcnkSFwoFdG9wX2'
    '4YAiABKA1CAhgBUgR0b3BOEhwKB2NvbnRleHQYAyABKAlCAhgBUgdjb250ZXh0EioKAmlkGGQg'
    'ASgLMhYubnZpZGlhLnJpdmEuUmVxdWVzdElkQgIYAVICaWQ=');

@$core.Deprecated('Use naturalQueryResultDescriptor instead')
const NaturalQueryResult$json = {
  '1': 'NaturalQueryResult',
  '2': [
    {
      '1': 'answer',
      '3': 1,
      '4': 1,
      '5': 9,
      '8': {'3': true},
      '10': 'answer',
    },
    {
      '1': 'score',
      '3': 2,
      '4': 1,
      '5': 2,
      '8': {'3': true},
      '10': 'score',
    },
  ],
};

/// Descriptor for `NaturalQueryResult`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List naturalQueryResultDescriptor = $convert.base64Decode(
    'ChJOYXR1cmFsUXVlcnlSZXN1bHQSGgoGYW5zd2VyGAEgASgJQgIYAVIGYW5zd2VyEhgKBXNjb3'
    'JlGAIgASgCQgIYAVIFc2NvcmU=');

@$core.Deprecated('Use naturalQueryResponseDescriptor instead')
const NaturalQueryResponse$json = {
  '1': 'NaturalQueryResponse',
  '2': [
    {
      '1': 'results',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.nvidia.riva.nlp.NaturalQueryResult',
      '8': {'3': true},
      '10': 'results',
    },
    {
      '1': 'id',
      '3': 100,
      '4': 1,
      '5': 11,
      '6': '.nvidia.riva.RequestId',
      '8': {'3': true},
      '10': 'id',
    },
  ],
};

/// Descriptor for `NaturalQueryResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List naturalQueryResponseDescriptor = $convert.base64Decode(
    'ChROYXR1cmFsUXVlcnlSZXNwb25zZRJBCgdyZXN1bHRzGAEgAygLMiMubnZpZGlhLnJpdmEubm'
    'xwLk5hdHVyYWxRdWVyeVJlc3VsdEICGAFSB3Jlc3VsdHMSKgoCaWQYZCABKAsyFi5udmlkaWEu'
    'cml2YS5SZXF1ZXN0SWRCAhgBUgJpZA==');

