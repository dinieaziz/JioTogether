//
//  Generated code. Do not modify.
//  source: reward.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use rewardDescriptor instead')
const Reward$json = {
  '1': 'Reward',
  '2': [
    {'1': 'Name', '3': 1, '4': 1, '5': 9, '10': 'Name'},
    {'1': 'Description', '3': 2, '4': 1, '5': 9, '10': 'Description'},
    {'1': 'Quantity', '3': 3, '4': 1, '5': 5, '10': 'Quantity'},
    {'1': 'AvailableQty', '3': 4, '4': 1, '5': 5, '10': 'AvailableQty'},
    {'1': 'Points', '3': 5, '4': 1, '5': 5, '10': 'Points'},
  ],
};

/// Descriptor for `Reward`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rewardDescriptor = $convert.base64Decode(
    'CgZSZXdhcmQSEgoETmFtZRgBIAEoCVIETmFtZRIgCgtEZXNjcmlwdGlvbhgCIAEoCVILRGVzY3'
    'JpcHRpb24SGgoIUXVhbnRpdHkYAyABKAVSCFF1YW50aXR5EiIKDEF2YWlsYWJsZVF0eRgEIAEo'
    'BVIMQXZhaWxhYmxlUXR5EhYKBlBvaW50cxgFIAEoBVIGUG9pbnRz');

@$core.Deprecated('Use protoRewardDescriptor instead')
const ProtoReward$json = {
  '1': 'ProtoReward',
  '2': [
    {'1': 'RewardID', '3': 1, '4': 1, '5': 5, '10': 'RewardID'},
    {'1': 'Name', '3': 2, '4': 1, '5': 9, '10': 'Name'},
    {'1': 'Description', '3': 3, '4': 1, '5': 9, '10': 'Description'},
    {'1': 'Quantity', '3': 4, '4': 1, '5': 5, '10': 'Quantity'},
    {'1': 'AvailableQty', '3': 5, '4': 1, '5': 5, '10': 'AvailableQty'},
    {'1': 'Points', '3': 6, '4': 1, '5': 5, '10': 'Points'},
  ],
};

/// Descriptor for `ProtoReward`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List protoRewardDescriptor = $convert.base64Decode(
    'CgtQcm90b1Jld2FyZBIaCghSZXdhcmRJRBgBIAEoBVIIUmV3YXJkSUQSEgoETmFtZRgCIAEoCV'
    'IETmFtZRIgCgtEZXNjcmlwdGlvbhgDIAEoCVILRGVzY3JpcHRpb24SGgoIUXVhbnRpdHkYBCAB'
    'KAVSCFF1YW50aXR5EiIKDEF2YWlsYWJsZVF0eRgFIAEoBVIMQXZhaWxhYmxlUXR5EhYKBlBvaW'
    '50cxgGIAEoBVIGUG9pbnRz');

@$core.Deprecated('Use rewardsDescriptor instead')
const Rewards$json = {
  '1': 'Rewards',
  '2': [
    {'1': 'rewards', '3': 1, '4': 3, '5': 11, '6': '.reward.ProtoReward', '10': 'rewards'},
  ],
};

/// Descriptor for `Rewards`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rewardsDescriptor = $convert.base64Decode(
    'CgdSZXdhcmRzEi0KB3Jld2FyZHMYASADKAsyEy5yZXdhcmQuUHJvdG9SZXdhcmRSB3Jld2FyZH'
    'M=');

@$core.Deprecated('Use oneRewardDescriptor instead')
const OneReward$json = {
  '1': 'OneReward',
  '2': [
    {'1': 'RewardID', '3': 1, '4': 1, '5': 5, '10': 'RewardID'},
  ],
};

/// Descriptor for `OneReward`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List oneRewardDescriptor = $convert.base64Decode(
    'CglPbmVSZXdhcmQSGgoIUmV3YXJkSUQYASABKAVSCFJld2FyZElE');

@$core.Deprecated('Use updateOneRewardDescriptor instead')
const UpdateOneReward$json = {
  '1': 'UpdateOneReward',
  '2': [
    {'1': 'RewardID', '3': 1, '4': 1, '5': 5, '10': 'RewardID'},
    {'1': 'Name', '3': 2, '4': 1, '5': 9, '9': 0, '10': 'Name', '17': true},
    {'1': 'Description', '3': 3, '4': 1, '5': 9, '9': 1, '10': 'Description', '17': true},
    {'1': 'Quantity', '3': 4, '4': 1, '5': 5, '9': 2, '10': 'Quantity', '17': true},
    {'1': 'AvailableQty', '3': 5, '4': 1, '5': 5, '9': 3, '10': 'AvailableQty', '17': true},
    {'1': 'Points', '3': 6, '4': 1, '5': 5, '9': 4, '10': 'Points', '17': true},
  ],
  '8': [
    {'1': '_Name'},
    {'1': '_Description'},
    {'1': '_Quantity'},
    {'1': '_AvailableQty'},
    {'1': '_Points'},
  ],
};

/// Descriptor for `UpdateOneReward`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateOneRewardDescriptor = $convert.base64Decode(
    'Cg9VcGRhdGVPbmVSZXdhcmQSGgoIUmV3YXJkSUQYASABKAVSCFJld2FyZElEEhcKBE5hbWUYAi'
    'ABKAlIAFIETmFtZYgBARIlCgtEZXNjcmlwdGlvbhgDIAEoCUgBUgtEZXNjcmlwdGlvbogBARIf'
    'CghRdWFudGl0eRgEIAEoBUgCUghRdWFudGl0eYgBARInCgxBdmFpbGFibGVRdHkYBSABKAVIA1'
    'IMQXZhaWxhYmxlUXR5iAEBEhsKBlBvaW50cxgGIAEoBUgEUgZQb2ludHOIAQFCBwoFX05hbWVC'
    'DgoMX0Rlc2NyaXB0aW9uQgsKCV9RdWFudGl0eUIPCg1fQXZhaWxhYmxlUXR5QgkKB19Qb2ludH'
    'M=');

@$core.Deprecated('Use redeemOneRewardDescriptor instead')
const RedeemOneReward$json = {
  '1': 'RedeemOneReward',
  '2': [
    {'1': 'UserID', '3': 1, '4': 1, '5': 5, '10': 'UserID'},
    {'1': 'RewardID', '3': 2, '4': 1, '5': 5, '10': 'RewardID'},
    {'1': 'Datetime', '3': 3, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'Datetime'},
    {'1': 'Points', '3': 4, '4': 1, '5': 5, '10': 'Points'},
    {'1': 'Remarks', '3': 5, '4': 1, '5': 9, '10': 'Remarks'},
  ],
};

/// Descriptor for `RedeemOneReward`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List redeemOneRewardDescriptor = $convert.base64Decode(
    'Cg9SZWRlZW1PbmVSZXdhcmQSFgoGVXNlcklEGAEgASgFUgZVc2VySUQSGgoIUmV3YXJkSUQYAi'
    'ABKAVSCFJld2FyZElEEjYKCERhdGV0aW1lGAMgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVz'
    'dGFtcFIIRGF0ZXRpbWUSFgoGUG9pbnRzGAQgASgFUgZQb2ludHMSGAoHUmVtYXJrcxgFIAEoCV'
    'IHUmVtYXJrcw==');

@$core.Deprecated('Use userRewardDescriptor instead')
const UserReward$json = {
  '1': 'UserReward',
  '2': [
    {'1': 'UserRewardID', '3': 1, '4': 1, '5': 5, '10': 'UserRewardID'},
    {'1': 'UserID', '3': 2, '4': 1, '5': 5, '10': 'UserID'},
    {'1': 'RewardID', '3': 3, '4': 1, '5': 5, '10': 'RewardID'},
    {'1': 'Datetime', '3': 4, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'Datetime'},
    {'1': 'Points', '3': 5, '4': 1, '5': 5, '10': 'Points'},
    {'1': 'Remarks', '3': 6, '4': 1, '5': 9, '10': 'Remarks'},
  ],
};

/// Descriptor for `UserReward`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List userRewardDescriptor = $convert.base64Decode(
    'CgpVc2VyUmV3YXJkEiIKDFVzZXJSZXdhcmRJRBgBIAEoBVIMVXNlclJld2FyZElEEhYKBlVzZX'
    'JJRBgCIAEoBVIGVXNlcklEEhoKCFJld2FyZElEGAMgASgFUghSZXdhcmRJRBI2CghEYXRldGlt'
    'ZRgEIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSCERhdGV0aW1lEhYKBlBvaW50cx'
    'gFIAEoBVIGUG9pbnRzEhgKB1JlbWFya3MYBiABKAlSB1JlbWFya3M=');

