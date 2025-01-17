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
> userRewardCollectPatch(jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass, body, jtAccessToken)

Claim user reward

Update existing user reward to set their status to 'CLAIMED'

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getUserRewardControllerApi();
final String jtUserId = jtUserId_example; // String | User Object ID
final String jtUserRoles = jtUserRoles_example; // String | ADMIN, USER
final String jtAgencyId = jtAgencyId_example; // String | Agency Object ID (unimplemented)
final String jtTokenBypass = jtTokenBypass_example; // String | Set to true to bypass access token verification
final RewardSingleUserRewardRequest body = ; // RewardSingleUserRewardRequest | User reward to update
final String jtAccessToken = jtAccessToken_example; // String | Access Token

try {
    api.userRewardCollectPatch(jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass, body, jtAccessToken);
} catch on DioException (e) {
    print('Exception when calling UserRewardControllerApi->userRewardCollectPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **jtUserId** | **String**| User Object ID | 
 **jtUserRoles** | **String**| ADMIN, USER | [default to 'ADMIN']
 **jtAgencyId** | **String**| Agency Object ID (unimplemented) | 
 **jtTokenBypass** | **String**| Set to true to bypass access token verification | [default to 'true']
 **body** | [**RewardSingleUserRewardRequest**](RewardSingleUserRewardRequest.md)| User reward to update | 
 **jtAccessToken** | **String**| Access Token | [optional] 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userRewardDelete**
> userRewardDelete(jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass, objectId, jtAccessToken)

Delete user reward

Delete user reward from the database

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getUserRewardControllerApi();
final String jtUserId = jtUserId_example; // String | User Object ID
final String jtUserRoles = jtUserRoles_example; // String | ADMIN, USER
final String jtAgencyId = jtAgencyId_example; // String | Agency Object ID (unimplemented)
final String jtTokenBypass = jtTokenBypass_example; // String | Set to true to bypass access token verification
final String objectId = objectId_example; // String | objectId
final String jtAccessToken = jtAccessToken_example; // String | Access Token

try {
    api.userRewardDelete(jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass, objectId, jtAccessToken);
} catch on DioException (e) {
    print('Exception when calling UserRewardControllerApi->userRewardDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **jtUserId** | **String**| User Object ID | 
 **jtUserRoles** | **String**| ADMIN, USER | [default to 'ADMIN']
 **jtAgencyId** | **String**| Agency Object ID (unimplemented) | 
 **jtTokenBypass** | **String**| Set to true to bypass access token verification | [default to 'true']
 **objectId** | **String**| objectId | [optional] 
 **jtAccessToken** | **String**| Access Token | [optional] 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userRewardRedeemPost**
> ModelsUserReward userRewardRedeemPost(jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass, userReward, jtAccessToken)

Redeem user reward

Validate points, deduct or add from user's account, and store user reward mapping In current use case, user can earn points through rating and participating in activities User can deduct points through redeeming rewards, in such case will need to send in rewardId

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getUserRewardControllerApi();
final String jtUserId = jtUserId_example; // String | User Object ID
final String jtUserRoles = jtUserRoles_example; // String | ADMIN, USER
final String jtAgencyId = jtAgencyId_example; // String | Agency Object ID (unimplemented)
final String jtTokenBypass = jtTokenBypass_example; // String | Set to true to bypass access token verification
final RewardRedeemRewardRequest userReward = ; // RewardRedeemRewardRequest | User reward request
final String jtAccessToken = jtAccessToken_example; // String | Access Token

try {
    final response = api.userRewardRedeemPost(jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass, userReward, jtAccessToken);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UserRewardControllerApi->userRewardRedeemPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **jtUserId** | **String**| User Object ID | 
 **jtUserRoles** | **String**| ADMIN, USER | [default to 'ADMIN']
 **jtAgencyId** | **String**| Agency Object ID (unimplemented) | 
 **jtTokenBypass** | **String**| Set to true to bypass access token verification | [default to 'true']
 **userReward** | [**RewardRedeemRewardRequest**](RewardRedeemRewardRequest.md)| User reward request | 
 **jtAccessToken** | **String**| Access Token | [optional] 

### Return type

[**ModelsUserReward**](ModelsUserReward.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userRewardSearchPost**
> BuiltList<ModelsUserReward> userRewardSearchPost(jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass, query, jtAccessToken)

Search user reward

Search user rewards based on dynamic filtering

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getUserRewardControllerApi();
final String jtUserId = jtUserId_example; // String | User Object ID
final String jtUserRoles = jtUserRoles_example; // String | ADMIN, USER
final String jtAgencyId = jtAgencyId_example; // String | Agency Object ID (unimplemented)
final String jtTokenBypass = jtTokenBypass_example; // String | Set to true to bypass access token verification
final RewardUserRewardQueryRequest query = ; // RewardUserRewardQueryRequest | Query parameters
final String jtAccessToken = jtAccessToken_example; // String | Access Token

try {
    final response = api.userRewardSearchPost(jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass, query, jtAccessToken);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UserRewardControllerApi->userRewardSearchPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **jtUserId** | **String**| User Object ID | 
 **jtUserRoles** | **String**| ADMIN, USER | [default to 'ADMIN']
 **jtAgencyId** | **String**| Agency Object ID (unimplemented) | 
 **jtTokenBypass** | **String**| Set to true to bypass access token verification | [default to 'true']
 **query** | [**RewardUserRewardQueryRequest**](RewardUserRewardQueryRequest.md)| Query parameters | 
 **jtAccessToken** | **String**| Access Token | [optional] 

### Return type

[**BuiltList&lt;ModelsUserReward&gt;**](ModelsUserReward.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

