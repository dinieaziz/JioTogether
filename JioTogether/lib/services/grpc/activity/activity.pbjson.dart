//
//  Generated code. Do not modify.
//  source: activity.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use activityDescriptor instead')
const Activity$json = {
  '1': 'Activity',
  '2': [
    {'1': 'organiserid', '3': 1, '4': 1, '5': 9, '10': 'organiserid'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'description', '3': 3, '4': 1, '5': 9, '10': 'description'},
    {'1': 'noparticipants', '3': 4, '4': 1, '5': 5, '10': 'noparticipants'},
    {'1': 'novolunteers', '3': 5, '4': 1, '5': 5, '10': 'novolunteers'},
    {'1': 'startdate', '3': 6, '4': 1, '5': 9, '10': 'startdate'},
    {'1': 'enddate', '3': 7, '4': 1, '5': 9, '10': 'enddate'},
    {'1': 'locationname', '3': 8, '4': 1, '5': 9, '10': 'locationname'},
    {'1': 'locationline1', '3': 9, '4': 1, '5': 9, '10': 'locationline1'},
    {'1': 'locationline2', '3': 10, '4': 1, '5': 9, '10': 'locationline2'},
    {'1': 'locationpostal', '3': 11, '4': 1, '5': 9, '10': 'locationpostal'},
    {'1': 'media', '3': 12, '4': 3, '5': 9, '10': 'media'},
    {'1': 'tags', '3': 13, '4': 3, '5': 9, '10': 'tags'},
  ],
};

/// Descriptor for `Activity`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List activityDescriptor = $convert.base64Decode(
    'CghBY3Rpdml0eRIgCgtvcmdhbmlzZXJpZBgBIAEoCVILb3JnYW5pc2VyaWQSEgoEbmFtZRgCIA'
    'EoCVIEbmFtZRIgCgtkZXNjcmlwdGlvbhgDIAEoCVILZGVzY3JpcHRpb24SJgoObm9wYXJ0aWNp'
    'cGFudHMYBCABKAVSDm5vcGFydGljaXBhbnRzEiIKDG5vdm9sdW50ZWVycxgFIAEoBVIMbm92b2'
    'x1bnRlZXJzEhwKCXN0YXJ0ZGF0ZRgGIAEoCVIJc3RhcnRkYXRlEhgKB2VuZGRhdGUYByABKAlS'
    'B2VuZGRhdGUSIgoMbG9jYXRpb25uYW1lGAggASgJUgxsb2NhdGlvbm5hbWUSJAoNbG9jYXRpb2'
    '5saW5lMRgJIAEoCVINbG9jYXRpb25saW5lMRIkCg1sb2NhdGlvbmxpbmUyGAogASgJUg1sb2Nh'
    'dGlvbmxpbmUyEiYKDmxvY2F0aW9ucG9zdGFsGAsgASgJUg5sb2NhdGlvbnBvc3RhbBIUCgVtZW'
    'RpYRgMIAMoCVIFbWVkaWESEgoEdGFncxgNIAMoCVIEdGFncw==');

@$core.Deprecated('Use protoActivityDescriptor instead')
const ProtoActivity$json = {
  '1': 'ProtoActivity',
  '2': [
    {'1': '_id', '3': 1, '4': 1, '5': 9, '10': 'Id'},
    {'1': 'organiserid', '3': 2, '4': 1, '5': 9, '10': 'organiserid'},
    {'1': 'name', '3': 3, '4': 1, '5': 9, '10': 'name'},
    {'1': 'description', '3': 4, '4': 1, '5': 9, '10': 'description'},
    {'1': 'noparticipants', '3': 5, '4': 1, '5': 5, '10': 'noparticipants'},
    {'1': 'novolunteers', '3': 6, '4': 1, '5': 5, '10': 'novolunteers'},
    {'1': 'startdate', '3': 7, '4': 1, '5': 9, '10': 'startdate'},
    {'1': 'enddate', '3': 8, '4': 1, '5': 9, '10': 'enddate'},
    {'1': 'locationname', '3': 9, '4': 1, '5': 9, '10': 'locationname'},
    {'1': 'locationline1', '3': 10, '4': 1, '5': 9, '10': 'locationline1'},
    {'1': 'locationline2', '3': 11, '4': 1, '5': 9, '10': 'locationline2'},
    {'1': 'locationpostal', '3': 12, '4': 1, '5': 9, '10': 'locationpostal'},
    {'1': 'media', '3': 13, '4': 3, '5': 9, '10': 'media'},
    {'1': 'tags', '3': 14, '4': 3, '5': 9, '10': 'tags'},
  ],
};

/// Descriptor for `ProtoActivity`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List protoActivityDescriptor = $convert.base64Decode(
    'Cg1Qcm90b0FjdGl2aXR5Eg8KA19pZBgBIAEoCVICSWQSIAoLb3JnYW5pc2VyaWQYAiABKAlSC2'
    '9yZ2FuaXNlcmlkEhIKBG5hbWUYAyABKAlSBG5hbWUSIAoLZGVzY3JpcHRpb24YBCABKAlSC2Rl'
    'c2NyaXB0aW9uEiYKDm5vcGFydGljaXBhbnRzGAUgASgFUg5ub3BhcnRpY2lwYW50cxIiCgxub3'
    'ZvbHVudGVlcnMYBiABKAVSDG5vdm9sdW50ZWVycxIcCglzdGFydGRhdGUYByABKAlSCXN0YXJ0'
    'ZGF0ZRIYCgdlbmRkYXRlGAggASgJUgdlbmRkYXRlEiIKDGxvY2F0aW9ubmFtZRgJIAEoCVIMbG'
    '9jYXRpb25uYW1lEiQKDWxvY2F0aW9ubGluZTEYCiABKAlSDWxvY2F0aW9ubGluZTESJAoNbG9j'
    'YXRpb25saW5lMhgLIAEoCVINbG9jYXRpb25saW5lMhImCg5sb2NhdGlvbnBvc3RhbBgMIAEoCV'
    'IObG9jYXRpb25wb3N0YWwSFAoFbWVkaWEYDSADKAlSBW1lZGlhEhIKBHRhZ3MYDiADKAlSBHRh'
    'Z3M=');

@$core.Deprecated('Use activitiesDescriptor instead')
const Activities$json = {
  '1': 'Activities',
  '2': [
    {'1': 'activities', '3': 1, '4': 3, '5': 11, '6': '.activity.ProtoActivity', '10': 'activities'},
  ],
};

/// Descriptor for `Activities`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List activitiesDescriptor = $convert.base64Decode(
    'CgpBY3Rpdml0aWVzEjcKCmFjdGl2aXRpZXMYASADKAsyFy5hY3Rpdml0eS5Qcm90b0FjdGl2aX'
    'R5UgphY3Rpdml0aWVz');

@$core.Deprecated('Use oneActivityDescriptor instead')
const OneActivity$json = {
  '1': 'OneActivity',
  '2': [
    {'1': '_id', '3': 1, '4': 1, '5': 9, '10': 'Id'},
  ],
};

/// Descriptor for `OneActivity`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List oneActivityDescriptor = $convert.base64Decode(
    'CgtPbmVBY3Rpdml0eRIPCgNfaWQYASABKAlSAklk');

@$core.Deprecated('Use updateOneActivityDescriptor instead')
const UpdateOneActivity$json = {
  '1': 'UpdateOneActivity',
  '2': [
    {'1': '_id', '3': 1, '4': 1, '5': 9, '10': 'Id'},
    {'1': 'organiserid', '3': 2, '4': 1, '5': 9, '9': 0, '10': 'organiserid', '17': true},
    {'1': 'name', '3': 3, '4': 1, '5': 9, '9': 1, '10': 'name', '17': true},
    {'1': 'description', '3': 4, '4': 1, '5': 9, '9': 2, '10': 'description', '17': true},
    {'1': 'noparticipants', '3': 5, '4': 1, '5': 5, '9': 3, '10': 'noparticipants', '17': true},
    {'1': 'novolunteers', '3': 6, '4': 1, '5': 5, '9': 4, '10': 'novolunteers', '17': true},
    {'1': 'startdate', '3': 7, '4': 1, '5': 9, '9': 5, '10': 'startdate', '17': true},
    {'1': 'enddate', '3': 8, '4': 1, '5': 9, '9': 6, '10': 'enddate', '17': true},
    {'1': 'locationname', '3': 9, '4': 1, '5': 9, '9': 7, '10': 'locationname', '17': true},
    {'1': 'locationline1', '3': 10, '4': 1, '5': 9, '9': 8, '10': 'locationline1', '17': true},
    {'1': 'locationline2', '3': 11, '4': 1, '5': 9, '9': 9, '10': 'locationline2', '17': true},
    {'1': 'locationpostal', '3': 12, '4': 1, '5': 9, '9': 10, '10': 'locationpostal', '17': true},
    {'1': 'media', '3': 13, '4': 3, '5': 9, '10': 'media'},
    {'1': 'tags', '3': 14, '4': 3, '5': 9, '10': 'tags'},
  ],
  '8': [
    {'1': '_organiserid'},
    {'1': '_name'},
    {'1': '_description'},
    {'1': '_noparticipants'},
    {'1': '_novolunteers'},
    {'1': '_startdate'},
    {'1': '_enddate'},
    {'1': '_locationname'},
    {'1': '_locationline1'},
    {'1': '_locationline2'},
    {'1': '_locationpostal'},
  ],
};

/// Descriptor for `UpdateOneActivity`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateOneActivityDescriptor = $convert.base64Decode(
    'ChFVcGRhdGVPbmVBY3Rpdml0eRIPCgNfaWQYASABKAlSAklkEiUKC29yZ2FuaXNlcmlkGAIgAS'
    'gJSABSC29yZ2FuaXNlcmlkiAEBEhcKBG5hbWUYAyABKAlIAVIEbmFtZYgBARIlCgtkZXNjcmlw'
    'dGlvbhgEIAEoCUgCUgtkZXNjcmlwdGlvbogBARIrCg5ub3BhcnRpY2lwYW50cxgFIAEoBUgDUg'
    '5ub3BhcnRpY2lwYW50c4gBARInCgxub3ZvbHVudGVlcnMYBiABKAVIBFIMbm92b2x1bnRlZXJz'
    'iAEBEiEKCXN0YXJ0ZGF0ZRgHIAEoCUgFUglzdGFydGRhdGWIAQESHQoHZW5kZGF0ZRgIIAEoCU'
    'gGUgdlbmRkYXRliAEBEicKDGxvY2F0aW9ubmFtZRgJIAEoCUgHUgxsb2NhdGlvbm5hbWWIAQES'
    'KQoNbG9jYXRpb25saW5lMRgKIAEoCUgIUg1sb2NhdGlvbmxpbmUxiAEBEikKDWxvY2F0aW9ubG'
    'luZTIYCyABKAlICVINbG9jYXRpb25saW5lMogBARIrCg5sb2NhdGlvbnBvc3RhbBgMIAEoCUgK'
    'Ug5sb2NhdGlvbnBvc3RhbIgBARIUCgVtZWRpYRgNIAMoCVIFbWVkaWESEgoEdGFncxgOIAMoCV'
    'IEdGFnc0IOCgxfb3JnYW5pc2VyaWRCBwoFX25hbWVCDgoMX2Rlc2NyaXB0aW9uQhEKD19ub3Bh'
    'cnRpY2lwYW50c0IPCg1fbm92b2x1bnRlZXJzQgwKCl9zdGFydGRhdGVCCgoIX2VuZGRhdGVCDw'
    'oNX2xvY2F0aW9ubmFtZUIQCg5fbG9jYXRpb25saW5lMUIQCg5fbG9jYXRpb25saW5lMkIRCg9f'
    'bG9jYXRpb25wb3N0YWw=');

@$core.Deprecated('Use attendOneActivityDescriptor instead')
const AttendOneActivity$json = {
  '1': 'AttendOneActivity',
  '2': [
    {'1': 'userid', '3': 1, '4': 1, '5': 9, '10': 'userid'},
    {'1': 'activityid', '3': 2, '4': 1, '5': 9, '10': 'activityid'},
    {'1': 'datetime', '3': 3, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'datetime'},
    {'1': 'status', '3': 4, '4': 1, '5': 5, '10': 'status'},
    {'1': 'rating', '3': 5, '4': 1, '5': 5, '10': 'rating'},
  ],
};

/// Descriptor for `AttendOneActivity`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List attendOneActivityDescriptor = $convert.base64Decode(
    'ChFBdHRlbmRPbmVBY3Rpdml0eRIWCgZ1c2VyaWQYASABKAlSBnVzZXJpZBIeCgphY3Rpdml0eW'
    'lkGAIgASgJUgphY3Rpdml0eWlkEjYKCGRhdGV0aW1lGAMgASgLMhouZ29vZ2xlLnByb3RvYnVm'
    'LlRpbWVzdGFtcFIIZGF0ZXRpbWUSFgoGc3RhdHVzGAQgASgFUgZzdGF0dXMSFgoGcmF0aW5nGA'
    'UgASgFUgZyYXRpbmc=');

@$core.Deprecated('Use userActivityDescriptor instead')
const UserActivity$json = {
  '1': 'UserActivity',
  '2': [
    {'1': '_id', '3': 1, '4': 1, '5': 9, '10': 'Id'},
    {'1': 'userid', '3': 2, '4': 1, '5': 9, '10': 'userid'},
    {'1': 'activityid', '3': 3, '4': 1, '5': 9, '10': 'activityid'},
    {'1': 'datetime', '3': 4, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'datetime'},
    {'1': 'status', '3': 5, '4': 1, '5': 5, '10': 'status'},
    {'1': 'rating', '3': 6, '4': 1, '5': 5, '10': 'rating'},
  ],
};

/// Descriptor for `UserActivity`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List userActivityDescriptor = $convert.base64Decode(
    'CgxVc2VyQWN0aXZpdHkSDwoDX2lkGAEgASgJUgJJZBIWCgZ1c2VyaWQYAiABKAlSBnVzZXJpZB'
    'IeCgphY3Rpdml0eWlkGAMgASgJUgphY3Rpdml0eWlkEjYKCGRhdGV0aW1lGAQgASgLMhouZ29v'
    'Z2xlLnByb3RvYnVmLlRpbWVzdGFtcFIIZGF0ZXRpbWUSFgoGc3RhdHVzGAUgASgFUgZzdGF0dX'
    'MSFgoGcmF0aW5nGAYgASgFUgZyYXRpbmc=');

