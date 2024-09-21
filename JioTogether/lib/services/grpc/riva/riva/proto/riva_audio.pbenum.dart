//
//  Generated code. Do not modify.
//  source: riva/proto/riva_audio.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

///
///  AudioEncoding specifies the encoding of the audio bytes in the encapsulating
///  message.
class AudioEncoding extends $pb.ProtobufEnum {
  static const AudioEncoding ENCODING_UNSPECIFIED = AudioEncoding._(0, _omitEnumNames ? '' : 'ENCODING_UNSPECIFIED');
  static const AudioEncoding LINEAR_PCM = AudioEncoding._(1, _omitEnumNames ? '' : 'LINEAR_PCM');
  static const AudioEncoding FLAC = AudioEncoding._(2, _omitEnumNames ? '' : 'FLAC');
  static const AudioEncoding MULAW = AudioEncoding._(3, _omitEnumNames ? '' : 'MULAW');
  static const AudioEncoding OGGOPUS = AudioEncoding._(4, _omitEnumNames ? '' : 'OGGOPUS');
  static const AudioEncoding ALAW = AudioEncoding._(20, _omitEnumNames ? '' : 'ALAW');

  static const $core.List<AudioEncoding> values = <AudioEncoding> [
    ENCODING_UNSPECIFIED,
    LINEAR_PCM,
    FLAC,
    MULAW,
    OGGOPUS,
    ALAW,
  ];

  static final $core.Map<$core.int, AudioEncoding> _byValue = $pb.ProtobufEnum.initByValue(values);
  static AudioEncoding? valueOf($core.int value) => _byValue[value];

  const AudioEncoding._($core.int v, $core.String n) : super(v, n);
}


const _omitEnumNames = $core.bool.fromEnvironment('protobuf.omit_enum_names');
