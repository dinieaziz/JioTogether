//
//  Generated code. Do not modify.
//  source: user.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use userDescriptor instead')
const User$json = {
  '1': 'User',
  '2': [
    {'1': 'username', '3': 1, '4': 1, '5': 9, '10': 'username'},
    {'1': 'firstname', '3': 2, '4': 1, '5': 9, '10': 'firstname'},
    {'1': 'lastname', '3': 3, '4': 1, '5': 9, '10': 'lastname'},
    {'1': 'dob', '3': 4, '4': 1, '5': 9, '10': 'dob'},
    {'1': 'email', '3': 5, '4': 1, '5': 9, '10': 'email'},
    {'1': 'contact', '3': 6, '4': 1, '5': 9, '10': 'contact'},
    {'1': 'password', '3': 7, '4': 1, '5': 9, '10': 'password'},
    {'1': 'role', '3': 8, '4': 1, '5': 5, '10': 'role'},
    {'1': 'points', '3': 9, '4': 1, '5': 5, '10': 'points'},
    {'1': 'referralid', '3': 10, '4': 1, '5': 9, '10': 'referralid'},
    {'1': 'interests', '3': 11, '4': 3, '5': 9, '10': 'interests'},
    {'1': 'qrhash', '3': 12, '4': 1, '5': 9, '10': 'qrhash'},
    {'1': 'qrfile', '3': 13, '4': 1, '5': 9, '10': 'qrfile'},
    {'1': 'description', '3': 14, '4': 1, '5': 9, '10': 'description'},
  ],
};

/// Descriptor for `User`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List userDescriptor = $convert.base64Decode(
    'CgRVc2VyEhoKCHVzZXJuYW1lGAEgASgJUgh1c2VybmFtZRIcCglmaXJzdG5hbWUYAiABKAlSCW'
    'ZpcnN0bmFtZRIaCghsYXN0bmFtZRgDIAEoCVIIbGFzdG5hbWUSEAoDZG9iGAQgASgJUgNkb2IS'
    'FAoFZW1haWwYBSABKAlSBWVtYWlsEhgKB2NvbnRhY3QYBiABKAlSB2NvbnRhY3QSGgoIcGFzc3'
    'dvcmQYByABKAlSCHBhc3N3b3JkEhIKBHJvbGUYCCABKAVSBHJvbGUSFgoGcG9pbnRzGAkgASgF'
    'UgZwb2ludHMSHgoKcmVmZXJyYWxpZBgKIAEoCVIKcmVmZXJyYWxpZBIcCglpbnRlcmVzdHMYCy'
    'ADKAlSCWludGVyZXN0cxIWCgZxcmhhc2gYDCABKAlSBnFyaGFzaBIWCgZxcmZpbGUYDSABKAlS'
    'BnFyZmlsZRIgCgtkZXNjcmlwdGlvbhgOIAEoCVILZGVzY3JpcHRpb24=');

@$core.Deprecated('Use protoUserDescriptor instead')
const ProtoUser$json = {
  '1': 'ProtoUser',
  '2': [
    {'1': '_id', '3': 1, '4': 1, '5': 9, '10': 'Id'},
    {'1': 'username', '3': 2, '4': 1, '5': 9, '10': 'username'},
    {'1': 'firstname', '3': 3, '4': 1, '5': 9, '10': 'firstname'},
    {'1': 'lastname', '3': 4, '4': 1, '5': 9, '10': 'lastname'},
    {'1': 'dob', '3': 5, '4': 1, '5': 9, '10': 'dob'},
    {'1': 'email', '3': 6, '4': 1, '5': 9, '10': 'email'},
    {'1': 'contact', '3': 7, '4': 1, '5': 9, '10': 'contact'},
    {'1': 'password', '3': 8, '4': 1, '5': 9, '10': 'password'},
    {'1': 'role', '3': 9, '4': 1, '5': 5, '10': 'role'},
    {'1': 'points', '3': 10, '4': 1, '5': 5, '10': 'points'},
    {'1': 'referralid', '3': 11, '4': 1, '5': 9, '10': 'referralid'},
    {'1': 'interests', '3': 12, '4': 3, '5': 9, '10': 'interests'},
    {'1': 'qrhash', '3': 13, '4': 1, '5': 9, '10': 'qrhash'},
    {'1': 'qrfile', '3': 14, '4': 1, '5': 9, '10': 'qrfile'},
    {'1': 'description', '3': 15, '4': 1, '5': 9, '10': 'description'},
  ],
};

/// Descriptor for `ProtoUser`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List protoUserDescriptor = $convert.base64Decode(
    'CglQcm90b1VzZXISDwoDX2lkGAEgASgJUgJJZBIaCgh1c2VybmFtZRgCIAEoCVIIdXNlcm5hbW'
    'USHAoJZmlyc3RuYW1lGAMgASgJUglmaXJzdG5hbWUSGgoIbGFzdG5hbWUYBCABKAlSCGxhc3Ru'
    'YW1lEhAKA2RvYhgFIAEoCVIDZG9iEhQKBWVtYWlsGAYgASgJUgVlbWFpbBIYCgdjb250YWN0GA'
    'cgASgJUgdjb250YWN0EhoKCHBhc3N3b3JkGAggASgJUghwYXNzd29yZBISCgRyb2xlGAkgASgF'
    'UgRyb2xlEhYKBnBvaW50cxgKIAEoBVIGcG9pbnRzEh4KCnJlZmVycmFsaWQYCyABKAlSCnJlZm'
    'VycmFsaWQSHAoJaW50ZXJlc3RzGAwgAygJUglpbnRlcmVzdHMSFgoGcXJoYXNoGA0gASgJUgZx'
    'cmhhc2gSFgoGcXJmaWxlGA4gASgJUgZxcmZpbGUSIAoLZGVzY3JpcHRpb24YDyABKAlSC2Rlc2'
    'NyaXB0aW9u');

@$core.Deprecated('Use usersDescriptor instead')
const Users$json = {
  '1': 'Users',
  '2': [
    {'1': 'users', '3': 1, '4': 3, '5': 11, '6': '.user.ProtoUser', '10': 'users'},
  ],
};

/// Descriptor for `Users`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List usersDescriptor = $convert.base64Decode(
    'CgVVc2VycxIlCgV1c2VycxgBIAMoCzIPLnVzZXIuUHJvdG9Vc2VyUgV1c2Vycw==');

@$core.Deprecated('Use findUserRequestDescriptor instead')
const FindUserRequest$json = {
  '1': 'FindUserRequest',
  '2': [
    {'1': 'userid', '3': 1, '4': 1, '5': 9, '10': 'userid'},
    {'1': 'qrhash', '3': 2, '4': 1, '5': 9, '10': 'qrhash'},
  ],
};

/// Descriptor for `FindUserRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List findUserRequestDescriptor = $convert.base64Decode(
    'Cg9GaW5kVXNlclJlcXVlc3QSFgoGdXNlcmlkGAEgASgJUgZ1c2VyaWQSFgoGcXJoYXNoGAIgAS'
    'gJUgZxcmhhc2g=');

@$core.Deprecated('Use oneUserDescriptor instead')
const OneUser$json = {
  '1': 'OneUser',
  '2': [
    {'1': '_id', '3': 1, '4': 1, '5': 9, '10': 'Id'},
  ],
};

/// Descriptor for `OneUser`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List oneUserDescriptor = $convert.base64Decode(
    'CgdPbmVVc2VyEg8KA19pZBgBIAEoCVICSWQ=');

@$core.Deprecated('Use updateOneUserDescriptor instead')
const UpdateOneUser$json = {
  '1': 'UpdateOneUser',
  '2': [
    {'1': '_id', '3': 1, '4': 1, '5': 9, '10': 'Id'},
    {'1': 'username', '3': 2, '4': 1, '5': 9, '9': 0, '10': 'username', '17': true},
    {'1': 'firstname', '3': 3, '4': 1, '5': 9, '9': 1, '10': 'firstname', '17': true},
    {'1': 'lastname', '3': 4, '4': 1, '5': 9, '9': 2, '10': 'lastname', '17': true},
    {'1': 'dob', '3': 5, '4': 1, '5': 9, '9': 3, '10': 'dob', '17': true},
    {'1': 'email', '3': 6, '4': 1, '5': 9, '9': 4, '10': 'email', '17': true},
    {'1': 'contact', '3': 7, '4': 1, '5': 9, '9': 5, '10': 'contact', '17': true},
    {'1': 'password', '3': 8, '4': 1, '5': 9, '9': 6, '10': 'password', '17': true},
    {'1': 'role', '3': 9, '4': 1, '5': 5, '9': 7, '10': 'role', '17': true},
    {'1': 'points', '3': 10, '4': 1, '5': 5, '9': 8, '10': 'points', '17': true},
    {'1': 'referralid', '3': 11, '4': 1, '5': 9, '9': 9, '10': 'referralid', '17': true},
    {'1': 'interests', '3': 12, '4': 3, '5': 9, '10': 'interests'},
    {'1': 'qrhash', '3': 13, '4': 1, '5': 9, '9': 10, '10': 'qrhash', '17': true},
    {'1': 'qrfile', '3': 14, '4': 1, '5': 9, '9': 11, '10': 'qrfile', '17': true},
    {'1': 'description', '3': 15, '4': 1, '5': 9, '9': 12, '10': 'description', '17': true},
  ],
  '8': [
    {'1': '_username'},
    {'1': '_firstname'},
    {'1': '_lastname'},
    {'1': '_dob'},
    {'1': '_email'},
    {'1': '_contact'},
    {'1': '_password'},
    {'1': '_role'},
    {'1': '_points'},
    {'1': '_referralid'},
    {'1': '_qrhash'},
    {'1': '_qrfile'},
    {'1': '_description'},
  ],
};

/// Descriptor for `UpdateOneUser`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateOneUserDescriptor = $convert.base64Decode(
    'Cg1VcGRhdGVPbmVVc2VyEg8KA19pZBgBIAEoCVICSWQSHwoIdXNlcm5hbWUYAiABKAlIAFIIdX'
    'Nlcm5hbWWIAQESIQoJZmlyc3RuYW1lGAMgASgJSAFSCWZpcnN0bmFtZYgBARIfCghsYXN0bmFt'
    'ZRgEIAEoCUgCUghsYXN0bmFtZYgBARIVCgNkb2IYBSABKAlIA1IDZG9iiAEBEhkKBWVtYWlsGA'
    'YgASgJSARSBWVtYWlsiAEBEh0KB2NvbnRhY3QYByABKAlIBVIHY29udGFjdIgBARIfCghwYXNz'
    'd29yZBgIIAEoCUgGUghwYXNzd29yZIgBARIXCgRyb2xlGAkgASgFSAdSBHJvbGWIAQESGwoGcG'
    '9pbnRzGAogASgFSAhSBnBvaW50c4gBARIjCgpyZWZlcnJhbGlkGAsgASgJSAlSCnJlZmVycmFs'
    'aWSIAQESHAoJaW50ZXJlc3RzGAwgAygJUglpbnRlcmVzdHMSGwoGcXJoYXNoGA0gASgJSApSBn'
    'FyaGFzaIgBARIbCgZxcmZpbGUYDiABKAlIC1IGcXJmaWxliAEBEiUKC2Rlc2NyaXB0aW9uGA8g'
    'ASgJSAxSC2Rlc2NyaXB0aW9uiAEBQgsKCV91c2VybmFtZUIMCgpfZmlyc3RuYW1lQgsKCV9sYX'
    'N0bmFtZUIGCgRfZG9iQggKBl9lbWFpbEIKCghfY29udGFjdEILCglfcGFzc3dvcmRCBwoFX3Jv'
    'bGVCCQoHX3BvaW50c0INCgtfcmVmZXJyYWxpZEIJCgdfcXJoYXNoQgkKB19xcmZpbGVCDgoMX2'
    'Rlc2NyaXB0aW9u');

@$core.Deprecated('Use loginRequestDescriptor instead')
const LoginRequest$json = {
  '1': 'LoginRequest',
  '2': [
    {'1': 'username', '3': 1, '4': 1, '5': 9, '10': 'username'},
    {'1': 'password', '3': 2, '4': 1, '5': 9, '10': 'password'},
  ],
};

/// Descriptor for `LoginRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List loginRequestDescriptor = $convert.base64Decode(
    'CgxMb2dpblJlcXVlc3QSGgoIdXNlcm5hbWUYASABKAlSCHVzZXJuYW1lEhoKCHBhc3N3b3JkGA'
    'IgASgJUghwYXNzd29yZA==');

@$core.Deprecated('Use qRFileRequestDescriptor instead')
const QRFileRequest$json = {
  '1': 'QRFileRequest',
  '2': [
    {'1': 'qrfile', '3': 1, '4': 1, '5': 9, '10': 'qrfile'},
  ],
};

/// Descriptor for `QRFileRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List qRFileRequestDescriptor = $convert.base64Decode(
    'Cg1RUkZpbGVSZXF1ZXN0EhYKBnFyZmlsZRgBIAEoCVIGcXJmaWxl');

@$core.Deprecated('Use qRFileResponseDescriptor instead')
const QRFileResponse$json = {
  '1': 'QRFileResponse',
  '2': [
    {'1': 'file', '3': 1, '4': 1, '5': 12, '10': 'file'},
  ],
};

/// Descriptor for `QRFileResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List qRFileResponseDescriptor = $convert.base64Decode(
    'Cg5RUkZpbGVSZXNwb25zZRISCgRmaWxlGAEgASgMUgRmaWxl');

