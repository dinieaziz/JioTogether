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
    {'1': 'OrganiserID', '3': 1, '4': 1, '5': 5, '10': 'OrganiserID'},
    {'1': 'Name', '3': 2, '4': 1, '5': 9, '10': 'Name'},
    {'1': 'Description', '3': 3, '4': 1, '5': 9, '10': 'Description'},
    {'1': 'RegisterCode', '3': 4, '4': 1, '5': 9, '10': 'RegisterCode'},
    {'1': 'NoParticipants', '3': 5, '4': 1, '5': 5, '10': 'NoParticipants'},
    {'1': 'NoVolunteers', '3': 6, '4': 1, '5': 5, '10': 'NoVolunteers'},
    {'1': 'DateInfo', '3': 7, '4': 1, '5': 11, '6': '.google.protobuf.Struct', '10': 'DateInfo'},
    {'1': 'Location', '3': 8, '4': 1, '5': 11, '6': '.google.protobuf.Struct', '10': 'Location'},
    {'1': 'Media', '3': 9, '4': 1, '5': 11, '6': '.google.protobuf.Struct', '10': 'Media'},
    {'1': 'Tags', '3': 10, '4': 1, '5': 11, '6': '.google.protobuf.Struct', '10': 'Tags'},
  ],
};

/// Descriptor for `Activity`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List activityDescriptor = $convert.base64Decode(
    'CghBY3Rpdml0eRIgCgtPcmdhbmlzZXJJRBgBIAEoBVILT3JnYW5pc2VySUQSEgoETmFtZRgCIA'
    'EoCVIETmFtZRIgCgtEZXNjcmlwdGlvbhgDIAEoCVILRGVzY3JpcHRpb24SIgoMUmVnaXN0ZXJD'
    'b2RlGAQgASgJUgxSZWdpc3RlckNvZGUSJgoOTm9QYXJ0aWNpcGFudHMYBSABKAVSDk5vUGFydG'
    'ljaXBhbnRzEiIKDE5vVm9sdW50ZWVycxgGIAEoBVIMTm9Wb2x1bnRlZXJzEjMKCERhdGVJbmZv'
    'GAcgASgLMhcuZ29vZ2xlLnByb3RvYnVmLlN0cnVjdFIIRGF0ZUluZm8SMwoITG9jYXRpb24YCC'
    'ABKAsyFy5nb29nbGUucHJvdG9idWYuU3RydWN0UghMb2NhdGlvbhItCgVNZWRpYRgJIAEoCzIX'
    'Lmdvb2dsZS5wcm90b2J1Zi5TdHJ1Y3RSBU1lZGlhEisKBFRhZ3MYCiABKAsyFy5nb29nbGUucH'
    'JvdG9idWYuU3RydWN0UgRUYWdz');

@$core.Deprecated('Use protoActivityDescriptor instead')
const ProtoActivity$json = {
  '1': 'ProtoActivity',
  '2': [
    {'1': 'ActivityID', '3': 1, '4': 1, '5': 5, '10': 'ActivityID'},
    {'1': 'OrganiserID', '3': 2, '4': 1, '5': 5, '10': 'OrganiserID'},
    {'1': 'Name', '3': 3, '4': 1, '5': 9, '10': 'Name'},
    {'1': 'Description', '3': 4, '4': 1, '5': 9, '10': 'Description'},
    {'1': 'RegisterCode', '3': 5, '4': 1, '5': 9, '10': 'RegisterCode'},
    {'1': 'NoParticipants', '3': 6, '4': 1, '5': 5, '10': 'NoParticipants'},
    {'1': 'NoVolunteers', '3': 7, '4': 1, '5': 5, '10': 'NoVolunteers'},
    {'1': 'DateInfo', '3': 8, '4': 1, '5': 11, '6': '.google.protobuf.Struct', '10': 'DateInfo'},
    {'1': 'Location', '3': 9, '4': 1, '5': 11, '6': '.google.protobuf.Struct', '10': 'Location'},
    {'1': 'Media', '3': 10, '4': 1, '5': 11, '6': '.google.protobuf.Struct', '10': 'Media'},
    {'1': 'Tags', '3': 11, '4': 1, '5': 11, '6': '.google.protobuf.Struct', '10': 'Tags'},
  ],
};

/// Descriptor for `ProtoActivity`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List protoActivityDescriptor = $convert.base64Decode(
    'Cg1Qcm90b0FjdGl2aXR5Eh4KCkFjdGl2aXR5SUQYASABKAVSCkFjdGl2aXR5SUQSIAoLT3JnYW'
    '5pc2VySUQYAiABKAVSC09yZ2FuaXNlcklEEhIKBE5hbWUYAyABKAlSBE5hbWUSIAoLRGVzY3Jp'
    'cHRpb24YBCABKAlSC0Rlc2NyaXB0aW9uEiIKDFJlZ2lzdGVyQ29kZRgFIAEoCVIMUmVnaXN0ZX'
    'JDb2RlEiYKDk5vUGFydGljaXBhbnRzGAYgASgFUg5Ob1BhcnRpY2lwYW50cxIiCgxOb1ZvbHVu'
    'dGVlcnMYByABKAVSDE5vVm9sdW50ZWVycxIzCghEYXRlSW5mbxgIIAEoCzIXLmdvb2dsZS5wcm'
    '90b2J1Zi5TdHJ1Y3RSCERhdGVJbmZvEjMKCExvY2F0aW9uGAkgASgLMhcuZ29vZ2xlLnByb3Rv'
    'YnVmLlN0cnVjdFIITG9jYXRpb24SLQoFTWVkaWEYCiABKAsyFy5nb29nbGUucHJvdG9idWYuU3'
    'RydWN0UgVNZWRpYRIrCgRUYWdzGAsgASgLMhcuZ29vZ2xlLnByb3RvYnVmLlN0cnVjdFIEVGFn'
    'cw==');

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
    {'1': 'ActivityID', '3': 1, '4': 1, '5': 5, '10': 'ActivityID'},
  ],
};

/// Descriptor for `OneActivity`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List oneActivityDescriptor = $convert.base64Decode(
    'CgtPbmVBY3Rpdml0eRIeCgpBY3Rpdml0eUlEGAEgASgFUgpBY3Rpdml0eUlE');

@$core.Deprecated('Use updateOneActivityDescriptor instead')
const UpdateOneActivity$json = {
  '1': 'UpdateOneActivity',
  '2': [
    {'1': 'ActivityID', '3': 1, '4': 1, '5': 5, '10': 'ActivityID'},
    {'1': 'OrganiserID', '3': 2, '4': 1, '5': 5, '10': 'OrganiserID'},
    {'1': 'Name', '3': 3, '4': 1, '5': 9, '9': 0, '10': 'Name', '17': true},
    {'1': 'Description', '3': 4, '4': 1, '5': 9, '9': 1, '10': 'Description', '17': true},
    {'1': 'RegisterCode', '3': 5, '4': 1, '5': 9, '9': 2, '10': 'RegisterCode', '17': true},
    {'1': 'NoParticipants', '3': 6, '4': 1, '5': 5, '9': 3, '10': 'NoParticipants', '17': true},
    {'1': 'NoVolunteers', '3': 7, '4': 1, '5': 5, '9': 4, '10': 'NoVolunteers', '17': true},
    {'1': 'DateInfo', '3': 8, '4': 1, '5': 11, '6': '.google.protobuf.Struct', '9': 5, '10': 'DateInfo', '17': true},
    {'1': 'Location', '3': 9, '4': 1, '5': 11, '6': '.google.protobuf.Struct', '9': 6, '10': 'Location', '17': true},
    {'1': 'Media', '3': 10, '4': 1, '5': 11, '6': '.google.protobuf.Struct', '9': 7, '10': 'Media', '17': true},
    {'1': 'Tags', '3': 11, '4': 1, '5': 11, '6': '.google.protobuf.Struct', '9': 8, '10': 'Tags', '17': true},
  ],
  '8': [
    {'1': '_Name'},
    {'1': '_Description'},
    {'1': '_RegisterCode'},
    {'1': '_NoParticipants'},
    {'1': '_NoVolunteers'},
    {'1': '_DateInfo'},
    {'1': '_Location'},
    {'1': '_Media'},
    {'1': '_Tags'},
  ],
};

/// Descriptor for `UpdateOneActivity`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateOneActivityDescriptor = $convert.base64Decode(
    'ChFVcGRhdGVPbmVBY3Rpdml0eRIeCgpBY3Rpdml0eUlEGAEgASgFUgpBY3Rpdml0eUlEEiAKC0'
    '9yZ2FuaXNlcklEGAIgASgFUgtPcmdhbmlzZXJJRBIXCgROYW1lGAMgASgJSABSBE5hbWWIAQES'
    'JQoLRGVzY3JpcHRpb24YBCABKAlIAVILRGVzY3JpcHRpb26IAQESJwoMUmVnaXN0ZXJDb2RlGA'
    'UgASgJSAJSDFJlZ2lzdGVyQ29kZYgBARIrCg5Ob1BhcnRpY2lwYW50cxgGIAEoBUgDUg5Ob1Bh'
    'cnRpY2lwYW50c4gBARInCgxOb1ZvbHVudGVlcnMYByABKAVIBFIMTm9Wb2x1bnRlZXJziAEBEj'
    'gKCERhdGVJbmZvGAggASgLMhcuZ29vZ2xlLnByb3RvYnVmLlN0cnVjdEgFUghEYXRlSW5mb4gB'
    'ARI4CghMb2NhdGlvbhgJIAEoCzIXLmdvb2dsZS5wcm90b2J1Zi5TdHJ1Y3RIBlIITG9jYXRpb2'
    '6IAQESMgoFTWVkaWEYCiABKAsyFy5nb29nbGUucHJvdG9idWYuU3RydWN0SAdSBU1lZGlhiAEB'
    'EjAKBFRhZ3MYCyABKAsyFy5nb29nbGUucHJvdG9idWYuU3RydWN0SAhSBFRhZ3OIAQFCBwoFX0'
    '5hbWVCDgoMX0Rlc2NyaXB0aW9uQg8KDV9SZWdpc3RlckNvZGVCEQoPX05vUGFydGljaXBhbnRz'
    'Qg8KDV9Ob1ZvbHVudGVlcnNCCwoJX0RhdGVJbmZvQgsKCV9Mb2NhdGlvbkIICgZfTWVkaWFCBw'
    'oFX1RhZ3M=');

@$core.Deprecated('Use attendOneActivityDescriptor instead')
const AttendOneActivity$json = {
  '1': 'AttendOneActivity',
  '2': [
    {'1': 'UserID', '3': 1, '4': 1, '5': 5, '10': 'UserID'},
    {'1': 'ActivityID', '3': 2, '4': 1, '5': 5, '10': 'ActivityID'},
    {'1': 'Datetime', '3': 3, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'Datetime'},
    {'1': 'Status', '3': 4, '4': 1, '5': 5, '10': 'Status'},
    {'1': 'Rating', '3': 5, '4': 1, '5': 5, '10': 'Rating'},
  ],
};

/// Descriptor for `AttendOneActivity`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List attendOneActivityDescriptor = $convert.base64Decode(
    'ChFBdHRlbmRPbmVBY3Rpdml0eRIWCgZVc2VySUQYASABKAVSBlVzZXJJRBIeCgpBY3Rpdml0eU'
    'lEGAIgASgFUgpBY3Rpdml0eUlEEjYKCERhdGV0aW1lGAMgASgLMhouZ29vZ2xlLnByb3RvYnVm'
    'LlRpbWVzdGFtcFIIRGF0ZXRpbWUSFgoGU3RhdHVzGAQgASgFUgZTdGF0dXMSFgoGUmF0aW5nGA'
    'UgASgFUgZSYXRpbmc=');

@$core.Deprecated('Use userActivityDescriptor instead')
const UserActivity$json = {
  '1': 'UserActivity',
  '2': [
    {'1': 'UserActivityID', '3': 1, '4': 1, '5': 5, '10': 'UserActivityID'},
    {'1': 'UserID', '3': 2, '4': 1, '5': 5, '10': 'UserID'},
    {'1': 'ActivityID', '3': 3, '4': 1, '5': 5, '10': 'ActivityID'},
    {'1': 'Datetime', '3': 4, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'Datetime'},
    {'1': 'Status', '3': 5, '4': 1, '5': 5, '10': 'Status'},
    {'1': 'Rating', '3': 6, '4': 1, '5': 5, '10': 'Rating'},
  ],
};

/// Descriptor for `UserActivity`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List userActivityDescriptor = $convert.base64Decode(
    'CgxVc2VyQWN0aXZpdHkSJgoOVXNlckFjdGl2aXR5SUQYASABKAVSDlVzZXJBY3Rpdml0eUlEEh'
    'YKBlVzZXJJRBgCIAEoBVIGVXNlcklEEh4KCkFjdGl2aXR5SUQYAyABKAVSCkFjdGl2aXR5SUQS'
    'NgoIRGF0ZXRpbWUYBCABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUghEYXRldGltZR'
    'IWCgZTdGF0dXMYBSABKAVSBlN0YXR1cxIWCgZSYXRpbmcYBiABKAVSBlJhdGluZw==');

