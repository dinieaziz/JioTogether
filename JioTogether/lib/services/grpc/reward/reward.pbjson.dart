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
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'description', '3': 2, '4': 1, '5': 9, '10': 'description'},
    {'1': 'quantity', '3': 3, '4': 1, '5': 5, '10': 'quantity'},
    {'1': 'availableQuantity', '3': 4, '4': 1, '5': 5, '10': 'availableQuantity'},
    {'1': 'points', '3': 5, '4': 1, '5': 9, '10': 'points'},
  ],
};

/// Descriptor for `Reward`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rewardDescriptor = $convert.base64Decode(
    'CgZSZXdhcmQSEgoEbmFtZRgBIAEoCVIEbmFtZRIgCgtkZXNjcmlwdGlvbhgCIAEoCVILZGVzY3'
    'JpcHRpb24SGgoIcXVhbnRpdHkYAyABKAVSCHF1YW50aXR5EiwKEWF2YWlsYWJsZVF1YW50aXR5'
    'GAQgASgFUhFhdmFpbGFibGVRdWFudGl0eRIWCgZwb2ludHMYBSABKAlSBnBvaW50cw==');

@$core.Deprecated('Use protoRewardDescriptor instead')
const ProtoReward$json = {
  '1': 'ProtoReward',
  '2': [
    {'1': '_id', '3': 1, '4': 1, '5': 9, '10': 'Id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'description', '3': 3, '4': 1, '5': 9, '10': 'description'},
    {'1': 'quantity', '3': 4, '4': 1, '5': 5, '10': 'quantity'},
    {'1': 'availableQuantity', '3': 5, '4': 1, '5': 5, '10': 'availableQuantity'},
    {'1': 'points', '3': 6, '4': 1, '5': 9, '10': 'points'},
  ],
};

/// Descriptor for `ProtoReward`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List protoRewardDescriptor = $convert.base64Decode(
    'CgtQcm90b1Jld2FyZBIPCgNfaWQYASABKAlSAklkEhIKBG5hbWUYAiABKAlSBG5hbWUSIAoLZG'
    'VzY3JpcHRpb24YAyABKAlSC2Rlc2NyaXB0aW9uEhoKCHF1YW50aXR5GAQgASgFUghxdWFudGl0'
    'eRIsChFhdmFpbGFibGVRdWFudGl0eRgFIAEoBVIRYXZhaWxhYmxlUXVhbnRpdHkSFgoGcG9pbn'
    'RzGAYgASgJUgZwb2ludHM=');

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
    {'1': '_id', '3': 1, '4': 1, '5': 9, '10': 'Id'},
  ],
};

/// Descriptor for `OneReward`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List oneRewardDescriptor = $convert.base64Decode(
    'CglPbmVSZXdhcmQSDwoDX2lkGAEgASgJUgJJZA==');

@$core.Deprecated('Use updateOneRewardDescriptor instead')
const UpdateOneReward$json = {
  '1': 'UpdateOneReward',
  '2': [
    {'1': '_id', '3': 1, '4': 1, '5': 9, '10': 'Id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '9': 0, '10': 'name', '17': true},
    {'1': 'description', '3': 3, '4': 1, '5': 9, '9': 1, '10': 'description', '17': true},
    {'1': 'quantity', '3': 4, '4': 1, '5': 5, '9': 2, '10': 'quantity', '17': true},
    {'1': 'availableQuantity', '3': 5, '4': 1, '5': 5, '9': 3, '10': 'availableQuantity', '17': true},
    {'1': 'points', '3': 6, '4': 1, '5': 9, '9': 4, '10': 'points', '17': true},
  ],
  '8': [
    {'1': '_name'},
    {'1': '_description'},
    {'1': '_quantity'},
    {'1': '_availableQuantity'},
    {'1': '_points'},
  ],
};

/// Descriptor for `UpdateOneReward`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateOneRewardDescriptor = $convert.base64Decode(
    'Cg9VcGRhdGVPbmVSZXdhcmQSDwoDX2lkGAEgASgJUgJJZBIXCgRuYW1lGAIgASgJSABSBG5hbW'
    'WIAQESJQoLZGVzY3JpcHRpb24YAyABKAlIAVILZGVzY3JpcHRpb26IAQESHwoIcXVhbnRpdHkY'
    'BCABKAVIAlIIcXVhbnRpdHmIAQESMQoRYXZhaWxhYmxlUXVhbnRpdHkYBSABKAVIA1IRYXZhaW'
    'xhYmxlUXVhbnRpdHmIAQESGwoGcG9pbnRzGAYgASgJSARSBnBvaW50c4gBAUIHCgVfbmFtZUIO'
    'CgxfZGVzY3JpcHRpb25CCwoJX3F1YW50aXR5QhQKEl9hdmFpbGFibGVRdWFudGl0eUIJCgdfcG'
    '9pbnRz');

