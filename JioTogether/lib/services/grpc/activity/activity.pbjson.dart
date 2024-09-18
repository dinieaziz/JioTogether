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
    {'1': 'starttime', '3': 8, '4': 1, '5': 9, '10': 'starttime'},
    {'1': 'endtime', '3': 9, '4': 1, '5': 9, '10': 'endtime'},
    {'1': 'duration', '3': 10, '4': 1, '5': 9, '10': 'duration'},
    {'1': 'locationname', '3': 11, '4': 1, '5': 9, '10': 'locationname'},
    {'1': 'locationline1', '3': 12, '4': 1, '5': 9, '10': 'locationline1'},
    {'1': 'locationline2', '3': 13, '4': 1, '5': 9, '10': 'locationline2'},
    {'1': 'locationpostal', '3': 14, '4': 1, '5': 9, '10': 'locationpostal'},
    {'1': 'media', '3': 15, '4': 3, '5': 12, '10': 'media'},
    {'1': 'tags', '3': 16, '4': 3, '5': 9, '10': 'tags'},
  ],
};

/// Descriptor for `Activity`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List activityDescriptor = $convert.base64Decode(
    'CghBY3Rpdml0eRIgCgtvcmdhbmlzZXJpZBgBIAEoCVILb3JnYW5pc2VyaWQSEgoEbmFtZRgCIA'
    'EoCVIEbmFtZRIgCgtkZXNjcmlwdGlvbhgDIAEoCVILZGVzY3JpcHRpb24SJgoObm9wYXJ0aWNp'
    'cGFudHMYBCABKAVSDm5vcGFydGljaXBhbnRzEiIKDG5vdm9sdW50ZWVycxgFIAEoBVIMbm92b2'
    'x1bnRlZXJzEhwKCXN0YXJ0ZGF0ZRgGIAEoCVIJc3RhcnRkYXRlEhgKB2VuZGRhdGUYByABKAlS'
    'B2VuZGRhdGUSHAoJc3RhcnR0aW1lGAggASgJUglzdGFydHRpbWUSGAoHZW5kdGltZRgJIAEoCV'
    'IHZW5kdGltZRIaCghkdXJhdGlvbhgKIAEoCVIIZHVyYXRpb24SIgoMbG9jYXRpb25uYW1lGAsg'
    'ASgJUgxsb2NhdGlvbm5hbWUSJAoNbG9jYXRpb25saW5lMRgMIAEoCVINbG9jYXRpb25saW5lMR'
    'IkCg1sb2NhdGlvbmxpbmUyGA0gASgJUg1sb2NhdGlvbmxpbmUyEiYKDmxvY2F0aW9ucG9zdGFs'
    'GA4gASgJUg5sb2NhdGlvbnBvc3RhbBIUCgVtZWRpYRgPIAMoDFIFbWVkaWESEgoEdGFncxgQIA'
    'MoCVIEdGFncw==');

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
    {'1': 'starttime', '3': 9, '4': 1, '5': 9, '10': 'starttime'},
    {'1': 'endtime', '3': 10, '4': 1, '5': 9, '10': 'endtime'},
    {'1': 'duration', '3': 11, '4': 1, '5': 9, '10': 'duration'},
    {'1': 'locationname', '3': 12, '4': 1, '5': 9, '10': 'locationname'},
    {'1': 'locationline1', '3': 13, '4': 1, '5': 9, '10': 'locationline1'},
    {'1': 'locationline2', '3': 14, '4': 1, '5': 9, '10': 'locationline2'},
    {'1': 'locationpostal', '3': 15, '4': 1, '5': 9, '10': 'locationpostal'},
    {'1': 'media', '3': 16, '4': 3, '5': 9, '10': 'media'},
    {'1': 'tags', '3': 17, '4': 3, '5': 9, '10': 'tags'},
  ],
};

/// Descriptor for `ProtoActivity`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List protoActivityDescriptor = $convert.base64Decode(
    'Cg1Qcm90b0FjdGl2aXR5Eg8KA19pZBgBIAEoCVICSWQSIAoLb3JnYW5pc2VyaWQYAiABKAlSC2'
    '9yZ2FuaXNlcmlkEhIKBG5hbWUYAyABKAlSBG5hbWUSIAoLZGVzY3JpcHRpb24YBCABKAlSC2Rl'
    'c2NyaXB0aW9uEiYKDm5vcGFydGljaXBhbnRzGAUgASgFUg5ub3BhcnRpY2lwYW50cxIiCgxub3'
    'ZvbHVudGVlcnMYBiABKAVSDG5vdm9sdW50ZWVycxIcCglzdGFydGRhdGUYByABKAlSCXN0YXJ0'
    'ZGF0ZRIYCgdlbmRkYXRlGAggASgJUgdlbmRkYXRlEhwKCXN0YXJ0dGltZRgJIAEoCVIJc3Rhcn'
    'R0aW1lEhgKB2VuZHRpbWUYCiABKAlSB2VuZHRpbWUSGgoIZHVyYXRpb24YCyABKAlSCGR1cmF0'
    'aW9uEiIKDGxvY2F0aW9ubmFtZRgMIAEoCVIMbG9jYXRpb25uYW1lEiQKDWxvY2F0aW9ubGluZT'
    'EYDSABKAlSDWxvY2F0aW9ubGluZTESJAoNbG9jYXRpb25saW5lMhgOIAEoCVINbG9jYXRpb25s'
    'aW5lMhImCg5sb2NhdGlvbnBvc3RhbBgPIAEoCVIObG9jYXRpb25wb3N0YWwSFAoFbWVkaWEYEC'
    'ADKAlSBW1lZGlhEhIKBHRhZ3MYESADKAlSBHRhZ3M=');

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

@$core.Deprecated('Use mediaRequestDescriptor instead')
const MediaRequest$json = {
  '1': 'MediaRequest',
  '2': [
    {'1': 'media', '3': 1, '4': 3, '5': 9, '10': 'media'},
  ],
};

/// Descriptor for `MediaRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List mediaRequestDescriptor = $convert.base64Decode(
    'CgxNZWRpYVJlcXVlc3QSFAoFbWVkaWEYASADKAlSBW1lZGlh');

@$core.Deprecated('Use mediaResponseDescriptor instead')
const MediaResponse$json = {
  '1': 'MediaResponse',
  '2': [
    {'1': 'media', '3': 1, '4': 3, '5': 12, '10': 'media'},
  ],
};

/// Descriptor for `MediaResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List mediaResponseDescriptor = $convert.base64Decode(
    'Cg1NZWRpYVJlc3BvbnNlEhQKBW1lZGlhGAEgAygMUgVtZWRpYQ==');

@$core.Deprecated('Use findActivitiesRequestDescriptor instead')
const FindActivitiesRequest$json = {
  '1': 'FindActivitiesRequest',
  '2': [
    {'1': 'activityid', '3': 1, '4': 1, '5': 9, '10': 'activityid'},
    {'1': 'organiserid', '3': 2, '4': 1, '5': 9, '10': 'organiserid'},
  ],
};

/// Descriptor for `FindActivitiesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List findActivitiesRequestDescriptor = $convert.base64Decode(
    'ChVGaW5kQWN0aXZpdGllc1JlcXVlc3QSHgoKYWN0aXZpdHlpZBgBIAEoCVIKYWN0aXZpdHlpZB'
    'IgCgtvcmdhbmlzZXJpZBgCIAEoCVILb3JnYW5pc2VyaWQ=');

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
    {'1': 'starttime', '3': 9, '4': 1, '5': 9, '9': 7, '10': 'starttime', '17': true},
    {'1': 'endtime', '3': 10, '4': 1, '5': 9, '9': 8, '10': 'endtime', '17': true},
    {'1': 'duration', '3': 11, '4': 1, '5': 9, '9': 9, '10': 'duration', '17': true},
    {'1': 'locationname', '3': 12, '4': 1, '5': 9, '9': 10, '10': 'locationname', '17': true},
    {'1': 'locationline1', '3': 13, '4': 1, '5': 9, '9': 11, '10': 'locationline1', '17': true},
    {'1': 'locationline2', '3': 14, '4': 1, '5': 9, '9': 12, '10': 'locationline2', '17': true},
    {'1': 'locationpostal', '3': 15, '4': 1, '5': 9, '9': 13, '10': 'locationpostal', '17': true},
    {'1': 'media', '3': 16, '4': 3, '5': 9, '10': 'media'},
    {'1': 'tags', '3': 17, '4': 3, '5': 9, '10': 'tags'},
  ],
  '8': [
    {'1': '_organiserid'},
    {'1': '_name'},
    {'1': '_description'},
    {'1': '_noparticipants'},
    {'1': '_novolunteers'},
    {'1': '_startdate'},
    {'1': '_enddate'},
    {'1': '_starttime'},
    {'1': '_endtime'},
    {'1': '_duration'},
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
    'gGUgdlbmRkYXRliAEBEiEKCXN0YXJ0dGltZRgJIAEoCUgHUglzdGFydHRpbWWIAQESHQoHZW5k'
    'dGltZRgKIAEoCUgIUgdlbmR0aW1liAEBEh8KCGR1cmF0aW9uGAsgASgJSAlSCGR1cmF0aW9uiA'
    'EBEicKDGxvY2F0aW9ubmFtZRgMIAEoCUgKUgxsb2NhdGlvbm5hbWWIAQESKQoNbG9jYXRpb25s'
    'aW5lMRgNIAEoCUgLUg1sb2NhdGlvbmxpbmUxiAEBEikKDWxvY2F0aW9ubGluZTIYDiABKAlIDF'
    'INbG9jYXRpb25saW5lMogBARIrCg5sb2NhdGlvbnBvc3RhbBgPIAEoCUgNUg5sb2NhdGlvbnBv'
    'c3RhbIgBARIUCgVtZWRpYRgQIAMoCVIFbWVkaWESEgoEdGFncxgRIAMoCVIEdGFnc0IOCgxfb3'
    'JnYW5pc2VyaWRCBwoFX25hbWVCDgoMX2Rlc2NyaXB0aW9uQhEKD19ub3BhcnRpY2lwYW50c0IP'
    'Cg1fbm92b2x1bnRlZXJzQgwKCl9zdGFydGRhdGVCCgoIX2VuZGRhdGVCDAoKX3N0YXJ0dGltZU'
    'IKCghfZW5kdGltZUILCglfZHVyYXRpb25CDwoNX2xvY2F0aW9ubmFtZUIQCg5fbG9jYXRpb25s'
    'aW5lMUIQCg5fbG9jYXRpb25saW5lMkIRCg9fbG9jYXRpb25wb3N0YWw=');

@$core.Deprecated('Use userActivityDescriptor instead')
const UserActivity$json = {
  '1': 'UserActivity',
  '2': [
    {'1': 'userid', '3': 1, '4': 1, '5': 9, '10': 'userid'},
    {'1': 'activityid', '3': 2, '4': 1, '5': 9, '10': 'activityid'},
    {'1': 'datetime', '3': 3, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'datetime'},
    {'1': 'status', '3': 4, '4': 1, '5': 5, '10': 'status'},
    {'1': 'rating', '3': 5, '4': 1, '5': 5, '10': 'rating'},
  ],
};

/// Descriptor for `UserActivity`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List userActivityDescriptor = $convert.base64Decode(
    'CgxVc2VyQWN0aXZpdHkSFgoGdXNlcmlkGAEgASgJUgZ1c2VyaWQSHgoKYWN0aXZpdHlpZBgCIA'
    'EoCVIKYWN0aXZpdHlpZBI2CghkYXRldGltZRgDIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1l'
    'c3RhbXBSCGRhdGV0aW1lEhYKBnN0YXR1cxgEIAEoBVIGc3RhdHVzEhYKBnJhdGluZxgFIAEoBV'
    'IGcmF0aW5n');

@$core.Deprecated('Use protoUserActivityDescriptor instead')
const ProtoUserActivity$json = {
  '1': 'ProtoUserActivity',
  '2': [
    {'1': '_id', '3': 1, '4': 1, '5': 9, '10': 'Id'},
    {'1': 'userid', '3': 2, '4': 1, '5': 9, '10': 'userid'},
    {'1': 'activityid', '3': 3, '4': 1, '5': 9, '10': 'activityid'},
    {'1': 'datetime', '3': 4, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'datetime'},
    {'1': 'status', '3': 5, '4': 1, '5': 5, '10': 'status'},
    {'1': 'rating', '3': 6, '4': 1, '5': 5, '10': 'rating'},
  ],
};

/// Descriptor for `ProtoUserActivity`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List protoUserActivityDescriptor = $convert.base64Decode(
    'ChFQcm90b1VzZXJBY3Rpdml0eRIPCgNfaWQYASABKAlSAklkEhYKBnVzZXJpZBgCIAEoCVIGdX'
    'NlcmlkEh4KCmFjdGl2aXR5aWQYAyABKAlSCmFjdGl2aXR5aWQSNgoIZGF0ZXRpbWUYBCABKAsy'
    'Gi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUghkYXRldGltZRIWCgZzdGF0dXMYBSABKAVSBn'
    'N0YXR1cxIWCgZyYXRpbmcYBiABKAVSBnJhdGluZw==');

@$core.Deprecated('Use userActivitiesDescriptor instead')
const UserActivities$json = {
  '1': 'UserActivities',
  '2': [
    {'1': 'useractivities', '3': 1, '4': 3, '5': 11, '6': '.activity.ProtoUserActivity', '10': 'useractivities'},
  ],
};

/// Descriptor for `UserActivities`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List userActivitiesDescriptor = $convert.base64Decode(
    'Cg5Vc2VyQWN0aXZpdGllcxJDCg51c2VyYWN0aXZpdGllcxgBIAMoCzIbLmFjdGl2aXR5LlByb3'
    'RvVXNlckFjdGl2aXR5Ug51c2VyYWN0aXZpdGllcw==');

@$core.Deprecated('Use findUserActivitiesRequestDescriptor instead')
const FindUserActivitiesRequest$json = {
  '1': 'FindUserActivitiesRequest',
  '2': [
    {'1': 'activityid', '3': 1, '4': 1, '5': 9, '10': 'activityid'},
    {'1': 'userid', '3': 2, '4': 1, '5': 9, '10': 'userid'},
  ],
};

/// Descriptor for `FindUserActivitiesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List findUserActivitiesRequestDescriptor = $convert.base64Decode(
    'ChlGaW5kVXNlckFjdGl2aXRpZXNSZXF1ZXN0Eh4KCmFjdGl2aXR5aWQYASABKAlSCmFjdGl2aX'
    'R5aWQSFgoGdXNlcmlkGAIgASgJUgZ1c2VyaWQ=');

@$core.Deprecated('Use oneUserActivityDescriptor instead')
const OneUserActivity$json = {
  '1': 'OneUserActivity',
  '2': [
    {'1': '_id', '3': 1, '4': 1, '5': 9, '10': 'Id'},
  ],
};

/// Descriptor for `OneUserActivity`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List oneUserActivityDescriptor = $convert.base64Decode(
    'Cg9PbmVVc2VyQWN0aXZpdHkSDwoDX2lkGAEgASgJUgJJZA==');

@$core.Deprecated('Use updateOneUserActivityDescriptor instead')
const UpdateOneUserActivity$json = {
  '1': 'UpdateOneUserActivity',
  '2': [
    {'1': '_id', '3': 1, '4': 1, '5': 9, '10': 'Id'},
    {'1': 'userid', '3': 2, '4': 1, '5': 9, '9': 0, '10': 'userid', '17': true},
    {'1': 'activityid', '3': 3, '4': 1, '5': 9, '9': 1, '10': 'activityid', '17': true},
    {'1': 'datetime', '3': 4, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '9': 2, '10': 'datetime', '17': true},
    {'1': 'status', '3': 5, '4': 1, '5': 5, '9': 3, '10': 'status', '17': true},
    {'1': 'rating', '3': 6, '4': 1, '5': 5, '9': 4, '10': 'rating', '17': true},
  ],
  '8': [
    {'1': '_userid'},
    {'1': '_activityid'},
    {'1': '_datetime'},
    {'1': '_status'},
    {'1': '_rating'},
  ],
};

/// Descriptor for `UpdateOneUserActivity`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateOneUserActivityDescriptor = $convert.base64Decode(
    'ChVVcGRhdGVPbmVVc2VyQWN0aXZpdHkSDwoDX2lkGAEgASgJUgJJZBIbCgZ1c2VyaWQYAiABKA'
    'lIAFIGdXNlcmlkiAEBEiMKCmFjdGl2aXR5aWQYAyABKAlIAVIKYWN0aXZpdHlpZIgBARI7Cghk'
    'YXRldGltZRgEIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBIAlIIZGF0ZXRpbWWIAQ'
    'ESGwoGc3RhdHVzGAUgASgFSANSBnN0YXR1c4gBARIbCgZyYXRpbmcYBiABKAVIBFIGcmF0aW5n'
    'iAEBQgkKB191c2VyaWRCDQoLX2FjdGl2aXR5aWRCCwoJX2RhdGV0aW1lQgkKB19zdGF0dXNCCQ'
    'oHX3JhdGluZw==');

@$core.Deprecated('Use deleteUserActivityRequestDescriptor instead')
const DeleteUserActivityRequest$json = {
  '1': 'DeleteUserActivityRequest',
  '2': [
    {'1': 'activityid', '3': 1, '4': 1, '5': 9, '10': 'activityid'},
    {'1': 'userid', '3': 2, '4': 1, '5': 9, '10': 'userid'},
  ],
};

/// Descriptor for `DeleteUserActivityRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteUserActivityRequestDescriptor = $convert.base64Decode(
    'ChlEZWxldGVVc2VyQWN0aXZpdHlSZXF1ZXN0Eh4KCmFjdGl2aXR5aWQYASABKAlSCmFjdGl2aX'
    'R5aWQSFgoGdXNlcmlkGAIgASgJUgZ1c2VyaWQ=');

