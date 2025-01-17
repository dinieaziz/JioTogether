# openapi.api.UserRewardControllerApi

## Load the API package
```dart
import 'package:openapi/api.dart';
```

All URIs are relative to */api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**userRewardCollectPatch**](UserRewardControllerApi.md#userrewardcollectpatch) | **PATCH** /user-reward/collect | Claim user reward
[**userRewardDelete**](UserRewardControllerApi.md#userrewarddelete) | **DELETE** /user-reward | Delete user reward
[**userRewardRedeemPost**](UserRewardControllerApi.md#userrewardredeempost) | **POST** /user-reward/redeem | Redeem user reward
[**userRewardSearchPost**](UserRewardControllerApi.md#userrewardsearchpost) | **POST** /user-reward/search | Search user reward


# **userRewardCollectPatch**
> userRewardCollectPatch(body)

Claim user reward

Update existing user reward to set their status to 'CLAIMED'

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getUserRewardControllerApi();
final RewardSingleUserRewardRequest body = ; // RewardSingleUserRewardRequest | User reward to update

try {
    api.userRewardCollectPatch(body);
} catch on DioException (e) {
    print('Exception when calling UserRewardControllerApi->userRewardCollectPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **body** | [**RewardSingleUserRewardRequest**](RewardSingleUserRewardRequest.md)| User reward to update | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userRewardDelete**
> userRewardDelete(objectId)

Delete user reward

Delete user reward from the database

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getUserRewardControllerApi();
final String objectId = objectId_example; // String | objectId

try {
    api.userRewardDelete(objectId);
} catch on DioException (e) {
    print('Exception when calling UserRewardControllerApi->userRewardDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **objectId** | **String**| objectId | [optional] 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userRewardRedeemPost**
> ModelsUserReward userRewardRedeemPost(userReward)

Redeem user reward

Validate points, deduct or add from user's account, and store user reward mapping In current use case, user can earn points through rating and participating in activities User can deduct points through redeeming rewards, in such case will need to send in rewardId

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getUserRewardControllerApi();
final RewardRedeemRewardRequest userReward = ; // RewardRedeemRewardRequest | User reward request

try {
    final response = api.userRewardRedeemPost(userReward);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UserRewardControllerApi->userRewardRedeemPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **userReward** | [**RewardRedeemRewardRequest**](RewardRedeemRewardRequest.md)| User reward request | 

### Return type

[**ModelsUserReward**](ModelsUserReward.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userRewardSearchPost**
> BuiltList<ModelsUserReward> userRewardSearchPost(query)

Search user reward

Search user rewards based on dynamic filtering

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getUserRewardControllerApi();
final RewardUserRewardQueryRequest query = ; // RewardUserRewardQueryRequest | Query parameters

try {
    final response = api.userRewardSearchPost(query);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UserRewardControllerApi->userRewardSearchPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **query** | [**RewardUserRewardQueryRequest**](RewardUserRewardQueryRequest.md)| Query parameters | 

### Return type

[**BuiltList&lt;ModelsUserReward&gt;**](ModelsUserReward.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

