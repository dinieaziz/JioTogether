//
//  Generated code. Do not modify.
//  source: reward/user_reward.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use redeemRequestDescriptor instead')
const RedeemRequest$json = {
  '1': 'RedeemRequest',
  '2': [
    {'1': 'userid', '3': 1, '4': 1, '5': 9, '10': 'userid'},
    {'1': 'rewardid', '3': 2, '4': 1, '5': 9, '10': 'rewardid'},
    {'1': 'points', '3': 3, '4': 1, '5': 9, '10': 'points'},
    {'1': 'status', '3': 4, '4': 1, '5': 9, '10': 'status'},
    {'1': 'remarks', '3': 5, '4': 1, '5': 9, '10': 'remarks'},
  ],
};

/// Descriptor for `RedeemRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List redeemRequestDescriptor = $convert.base64Decode(
    'Cg1SZWRlZW1SZXF1ZXN0EhYKBnVzZXJpZBgBIAEoCVIGdXNlcmlkEhoKCHJld2FyZGlkGAIgAS'
    'gJUghyZXdhcmRpZBIWCgZwb2ludHMYAyABKAlSBnBvaW50cxIWCgZzdGF0dXMYBCABKAlSBnN0'
    'YXR1cxIYCgdyZW1hcmtzGAUgASgJUgdyZW1hcmtz');

@$core.Deprecated('Use redeemRespondDescriptor instead')
const RedeemRespond$json = {
  '1': 'RedeemRespond',
  '2': [
    {'1': 'success', '3': 1, '4': 1, '5': 8, '10': 'success'},
    {'1': 'message', '3': 2, '4': 1, '5': 9, '10': 'message'},
  ],
};

/// Descriptor for `RedeemRespond`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List redeemRespondDescriptor = $convert.base64Decode(
    'Cg1SZWRlZW1SZXNwb25kEhgKB3N1Y2Nlc3MYASABKAhSB3N1Y2Nlc3MSGAoHbWVzc2FnZRgCIA'
    'EoCVIHbWVzc2FnZQ==');

@$core.Deprecated('Use userRewardsRequestDescriptor instead')
const UserRewardsRequest$json = {
  '1': 'UserRewardsRequest',
  '2': [
    {'1': 'userid', '3': 1, '4': 1, '5': 9, '10': 'userid'},
  ],
};

/// Descriptor for `UserRewardsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List userRewardsRequestDescriptor = $convert.base64Decode(
    'ChJVc2VyUmV3YXJkc1JlcXVlc3QSFgoGdXNlcmlkGAEgASgJUgZ1c2VyaWQ=');

@$core.Deprecated('Use protoUserRewardDescriptor instead')
const ProtoUserReward$json = {
  '1': 'ProtoUserReward',
  '2': [
    {'1': '_id', '3': 1, '4': 1, '5': 9, '10': 'Id'},
    {'1': 'userid', '3': 2, '4': 1, '5': 9, '10': 'userid'},
    {'1': 'rewardid', '3': 3, '4': 1, '5': 9, '10': 'rewardid'},
    {'1': 'datetime', '3': 4, '4': 1, '5': 9, '10': 'datetime'},
    {'1': 'points', '3': 5, '4': 1, '5': 9, '10': 'points'},
    {'1': 'status', '3': 6, '4': 1, '5': 9, '10': 'status'},
    {'1': 'remarks', '3': 7, '4': 1, '5': 9, '10': 'remarks'},
  ],
};

/// Descriptor for `ProtoUserReward`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List protoUserRewardDescriptor = $convert.base64Decode(
    'Cg9Qcm90b1VzZXJSZXdhcmQSDwoDX2lkGAEgASgJUgJJZBIWCgZ1c2VyaWQYAiABKAlSBnVzZX'
    'JpZBIaCghyZXdhcmRpZBgDIAEoCVIIcmV3YXJkaWQSGgoIZGF0ZXRpbWUYBCABKAlSCGRhdGV0'
    'aW1lEhYKBnBvaW50cxgFIAEoCVIGcG9pbnRzEhYKBnN0YXR1cxgGIAEoCVIGc3RhdHVzEhgKB3'
    'JlbWFya3MYByABKAlSB3JlbWFya3M=');

@$core.Deprecated('Use userRewardsDescriptor instead')
const UserRewards$json = {
  '1': 'UserRewards',
  '2': [
    {'1': 'rewards', '3': 1, '4': 3, '5': 11, '6': '.userReward.ProtoUserReward', '10': 'rewards'},
  ],
};

/// Descriptor for `UserRewards`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List userRewardsDescriptor = $convert.base64Decode(
    'CgtVc2VyUmV3YXJkcxI1CgdyZXdhcmRzGAEgAygLMhsudXNlclJld2FyZC5Qcm90b1VzZXJSZX'
    'dhcmRSB3Jld2FyZHM=');

@$core.Deprecated('Use collectRewardRequestDescriptor instead')
const CollectRewardRequest$json = {
  '1': 'CollectRewardRequest',
  '2': [
    {'1': 'userrewardid', '3': 1, '4': 1, '5': 9, '10': 'userrewardid'},
  ],
};

/// Descriptor for `CollectRewardRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List collectRewardRequestDescriptor = $convert.base64Decode(
    'ChRDb2xsZWN0UmV3YXJkUmVxdWVzdBIiCgx1c2VycmV3YXJkaWQYASABKAlSDHVzZXJyZXdhcm'
    'RpZA==');

