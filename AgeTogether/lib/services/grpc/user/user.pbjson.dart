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
    {'1': 'Username', '3': 1, '4': 1, '5': 9, '10': 'Username'},
    {'1': 'FirstName', '3': 2, '4': 1, '5': 9, '10': 'FirstName'},
    {'1': 'LastName', '3': 3, '4': 1, '5': 9, '10': 'LastName'},
    {'1': 'DOB', '3': 4, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'DOB'},
    {'1': 'Email', '3': 5, '4': 1, '5': 9, '10': 'Email'},
    {'1': 'Contact', '3': 6, '4': 1, '5': 9, '10': 'Contact'},
    {'1': 'Password', '3': 7, '4': 1, '5': 9, '10': 'Password'},
    {'1': 'Role', '3': 8, '4': 1, '5': 9, '10': 'Role'},
    {'1': 'Points', '3': 9, '4': 1, '5': 5, '10': 'Points'},
    {'1': 'ReferralID', '3': 10, '4': 1, '5': 9, '10': 'ReferralID'},
    {'1': 'Interest', '3': 11, '4': 1, '5': 11, '6': '.google.protobuf.Struct', '10': 'Interest'},
  ],
};

/// Descriptor for `User`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List userDescriptor = $convert.base64Decode(
    'CgRVc2VyEhoKCFVzZXJuYW1lGAEgASgJUghVc2VybmFtZRIcCglGaXJzdE5hbWUYAiABKAlSCU'
    'ZpcnN0TmFtZRIaCghMYXN0TmFtZRgDIAEoCVIITGFzdE5hbWUSLAoDRE9CGAQgASgLMhouZ29v'
    'Z2xlLnByb3RvYnVmLlRpbWVzdGFtcFIDRE9CEhQKBUVtYWlsGAUgASgJUgVFbWFpbBIYCgdDb2'
    '50YWN0GAYgASgJUgdDb250YWN0EhoKCFBhc3N3b3JkGAcgASgJUghQYXNzd29yZBISCgRSb2xl'
    'GAggASgJUgRSb2xlEhYKBlBvaW50cxgJIAEoBVIGUG9pbnRzEh4KClJlZmVycmFsSUQYCiABKA'
    'lSClJlZmVycmFsSUQSMwoISW50ZXJlc3QYCyABKAsyFy5nb29nbGUucHJvdG9idWYuU3RydWN0'
    'UghJbnRlcmVzdA==');

@$core.Deprecated('Use protoUserDescriptor instead')
const ProtoUser$json = {
  '1': 'ProtoUser',
  '2': [
    {'1': 'UserID', '3': 1, '4': 1, '5': 5, '10': 'UserID'},
    {'1': 'Username', '3': 2, '4': 1, '5': 9, '10': 'Username'},
    {'1': 'FirstName', '3': 3, '4': 1, '5': 9, '10': 'FirstName'},
    {'1': 'LastName', '3': 4, '4': 1, '5': 9, '10': 'LastName'},
    {'1': 'DOB', '3': 5, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'DOB'},
    {'1': 'Email', '3': 6, '4': 1, '5': 9, '10': 'Email'},
    {'1': 'Contact', '3': 7, '4': 1, '5': 9, '10': 'Contact'},
    {'1': 'Password', '3': 8, '4': 1, '5': 9, '10': 'Password'},
    {'1': 'Role', '3': 9, '4': 1, '5': 9, '10': 'Role'},
    {'1': 'Points', '3': 10, '4': 1, '5': 5, '10': 'Points'},
    {'1': 'ReferralID', '3': 11, '4': 1, '5': 9, '10': 'ReferralID'},
    {'1': 'Interest', '3': 12, '4': 1, '5': 11, '6': '.google.protobuf.Struct', '10': 'Interest'},
  ],
};

/// Descriptor for `ProtoUser`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List protoUserDescriptor = $convert.base64Decode(
    'CglQcm90b1VzZXISFgoGVXNlcklEGAEgASgFUgZVc2VySUQSGgoIVXNlcm5hbWUYAiABKAlSCF'
    'VzZXJuYW1lEhwKCUZpcnN0TmFtZRgDIAEoCVIJRmlyc3ROYW1lEhoKCExhc3ROYW1lGAQgASgJ'
    'UghMYXN0TmFtZRIsCgNET0IYBSABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUgNET0'
    'ISFAoFRW1haWwYBiABKAlSBUVtYWlsEhgKB0NvbnRhY3QYByABKAlSB0NvbnRhY3QSGgoIUGFz'
    'c3dvcmQYCCABKAlSCFBhc3N3b3JkEhIKBFJvbGUYCSABKAlSBFJvbGUSFgoGUG9pbnRzGAogAS'
    'gFUgZQb2ludHMSHgoKUmVmZXJyYWxJRBgLIAEoCVIKUmVmZXJyYWxJRBIzCghJbnRlcmVzdBgM'
    'IAEoCzIXLmdvb2dsZS5wcm90b2J1Zi5TdHJ1Y3RSCEludGVyZXN0');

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

@$core.Deprecated('Use oneUserDescriptor instead')
const OneUser$json = {
  '1': 'OneUser',
  '2': [
    {'1': 'UserID', '3': 1, '4': 1, '5': 5, '10': 'UserID'},
  ],
};

/// Descriptor for `OneUser`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List oneUserDescriptor = $convert.base64Decode(
    'CgdPbmVVc2VyEhYKBlVzZXJJRBgBIAEoBVIGVXNlcklE');

@$core.Deprecated('Use updateOneUserDescriptor instead')
const UpdateOneUser$json = {
  '1': 'UpdateOneUser',
  '2': [
    {'1': 'UserID', '3': 1, '4': 1, '5': 5, '10': 'UserID'},
    {'1': 'Username', '3': 2, '4': 1, '5': 9, '9': 0, '10': 'Username', '17': true},
    {'1': 'FirstName', '3': 3, '4': 1, '5': 9, '9': 1, '10': 'FirstName', '17': true},
    {'1': 'LastName', '3': 4, '4': 1, '5': 9, '9': 2, '10': 'LastName', '17': true},
    {'1': 'DOB', '3': 5, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '9': 3, '10': 'DOB', '17': true},
    {'1': 'Email', '3': 6, '4': 1, '5': 9, '9': 4, '10': 'Email', '17': true},
    {'1': 'Contact', '3': 7, '4': 1, '5': 9, '9': 5, '10': 'Contact', '17': true},
    {'1': 'Password', '3': 8, '4': 1, '5': 9, '9': 6, '10': 'Password', '17': true},
    {'1': 'Role', '3': 9, '4': 1, '5': 9, '9': 7, '10': 'Role', '17': true},
    {'1': 'Points', '3': 10, '4': 1, '5': 5, '9': 8, '10': 'Points', '17': true},
    {'1': 'ReferralID', '3': 11, '4': 1, '5': 9, '9': 9, '10': 'ReferralID', '17': true},
    {'1': 'Interest', '3': 12, '4': 1, '5': 11, '6': '.google.protobuf.Struct', '9': 10, '10': 'Interest', '17': true},
  ],
  '8': [
    {'1': '_Username'},
    {'1': '_FirstName'},
    {'1': '_LastName'},
    {'1': '_DOB'},
    {'1': '_Email'},
    {'1': '_Contact'},
    {'1': '_Password'},
    {'1': '_Role'},
    {'1': '_Points'},
    {'1': '_ReferralID'},
    {'1': '_Interest'},
  ],
};

/// Descriptor for `UpdateOneUser`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateOneUserDescriptor = $convert.base64Decode(
    'Cg1VcGRhdGVPbmVVc2VyEhYKBlVzZXJJRBgBIAEoBVIGVXNlcklEEh8KCFVzZXJuYW1lGAIgAS'
    'gJSABSCFVzZXJuYW1liAEBEiEKCUZpcnN0TmFtZRgDIAEoCUgBUglGaXJzdE5hbWWIAQESHwoI'
    'TGFzdE5hbWUYBCABKAlIAlIITGFzdE5hbWWIAQESMQoDRE9CGAUgASgLMhouZ29vZ2xlLnByb3'
    'RvYnVmLlRpbWVzdGFtcEgDUgNET0KIAQESGQoFRW1haWwYBiABKAlIBFIFRW1haWyIAQESHQoH'
    'Q29udGFjdBgHIAEoCUgFUgdDb250YWN0iAEBEh8KCFBhc3N3b3JkGAggASgJSAZSCFBhc3N3b3'
    'JkiAEBEhcKBFJvbGUYCSABKAlIB1IEUm9sZYgBARIbCgZQb2ludHMYCiABKAVICFIGUG9pbnRz'
    'iAEBEiMKClJlZmVycmFsSUQYCyABKAlICVIKUmVmZXJyYWxJRIgBARI4CghJbnRlcmVzdBgMIA'
    'EoCzIXLmdvb2dsZS5wcm90b2J1Zi5TdHJ1Y3RIClIISW50ZXJlc3SIAQFCCwoJX1VzZXJuYW1l'
    'QgwKCl9GaXJzdE5hbWVCCwoJX0xhc3ROYW1lQgYKBF9ET0JCCAoGX0VtYWlsQgoKCF9Db250YW'
    'N0QgsKCV9QYXNzd29yZEIHCgVfUm9sZUIJCgdfUG9pbnRzQg0KC19SZWZlcnJhbElEQgsKCV9J'
    'bnRlcmVzdA==');

@$core.Deprecated('Use loginRequestDescriptor instead')
const LoginRequest$json = {
  '1': 'LoginRequest',
  '2': [
    {'1': 'Username', '3': 1, '4': 1, '5': 9, '10': 'Username'},
    {'1': 'Password', '3': 2, '4': 1, '5': 9, '10': 'Password'},
  ],
};

/// Descriptor for `LoginRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List loginRequestDescriptor = $convert.base64Decode(
    'CgxMb2dpblJlcXVlc3QSGgoIVXNlcm5hbWUYASABKAlSCFVzZXJuYW1lEhoKCFBhc3N3b3JkGA'
    'IgASgJUghQYXNzd29yZA==');

