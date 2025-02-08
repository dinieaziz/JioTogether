# jiotogether_backend.api.UserRewardControllerApi

## Load the API package
```dart
import 'package:jiotogether_backend/api.dart';
```

All URIs are relative to */api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**userRewardCollectPatch**](UserRewardControllerApi.md#userrewardcollectpatch) | **PATCH** /user-reward/collect | Claim user reward
[**userRewardDelete**](UserRewardControllerApi.md#userrewarddelete) | **DELETE** /user-reward | Delete user reward
[**userRewardRedeemPost**](UserRewardControllerApi.md#userrewardredeempost) | **POST** /user-reward/redeem | Redeem user reward
[**userRewardSearchPost**](UserRewardControllerApi.md#userrewardsearchpost) | **POST** /user-reward/search | Search user reward


# **userRewardCollectPatch**
> userRewardCollectPatch(body, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass)

Claim user reward

Update existing user reward to set their status to 'CLAIMED'

### Example
```dart
import 'package:jiotogether_backend/api.dart';

final api = JiotogetherBackend().getUserRewardControllerApi();
final RewardSingleUserRewardRequest body = ; // RewardSingleUserRewardRequest | User reward to update
final String jtAccessToken = jtAccessToken_example; // String | Access Token
final String jtUserId = jtUserId_example; // String | User Object ID
final String jtUserRoles = jtUserRoles_example; // String | ADMIN, USER
final String jtAgencyId = jtAgencyId_example; // String | Agency Object ID (unimplemented)
final String jtTokenBypass = jtTokenBypass_example; // String | Set to true to bypass access token verification

try {
    api.userRewardCollectPatch(body, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass);
} catch on DioException (e) {
    print('Exception when calling UserRewardControllerApi->userRewardCollectPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **body** | [**RewardSingleUserRewardRequest**](RewardSingleUserRewardRequest.md)| User reward to update | 
 **jtAccessToken** | **String**| Access Token | [optional] 
 **jtUserId** | **String**| User Object ID | [optional] 
 **jtUserRoles** | **String**| ADMIN, USER | [optional] [default to 'ADMIN']
 **jtAgencyId** | **String**| Agency Object ID (unimplemented) | [optional] 
 **jtTokenBypass** | **String**| Set to true to bypass access token verification | [optional] [default to 'true']

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userRewardDelete**
> userRewardDelete(objectId, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass)

Delete user reward

Delete user reward from the database

### Example
```dart
import 'package:jiotogether_backend/api.dart';

final api = JiotogetherBackend().getUserRewardControllerApi();
final String objectId = objectId_example; // String | objectId
final String jtAccessToken = jtAccessToken_example; // String | Access Token
final String jtUserId = jtUserId_example; // String | User Object ID
final String jtUserRoles = jtUserRoles_example; // String | ADMIN, USER
final String jtAgencyId = jtAgencyId_example; // String | Agency Object ID (unimplemented)
final String jtTokenBypass = jtTokenBypass_example; // String | Set to true to bypass access token verification

try {
    api.userRewardDelete(objectId, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass);
} catch on DioException (e) {
    print('Exception when calling UserRewardControllerApi->userRewardDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **objectId** | **String**| objectId | [optional] 
 **jtAccessToken** | **String**| Access Token | [optional] 
 **jtUserId** | **String**| User Object ID | [optional] 
 **jtUserRoles** | **String**| ADMIN, USER | [optional] [default to 'ADMIN']
 **jtAgencyId** | **String**| Agency Object ID (unimplemented) | [optional] 
 **jtTokenBypass** | **String**| Set to true to bypass access token verification | [optional] [default to 'true']

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userRewardRedeemPost**
> RewardRedeemRewardResponse userRewardRedeemPost(userReward, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass)

Redeem user reward

Validate points, deduct or add from user's account, and store user reward mapping In current use case, user can earn points through rating and participating in activities User can deduct points through redeeming rewards, in such case will need to send in rewardId

### Example
```dart
import 'package:jiotogether_backend/api.dart';

final api = JiotogetherBackend().getUserRewardControllerApi();
final RewardRedeemRewardRequest userReward = ; // RewardRedeemRewardRequest | User reward request
final String jtAccessToken = jtAccessToken_example; // String | Access Token
final String jtUserId = jtUserId_example; // String | User Object ID
final String jtUserRoles = jtUserRoles_example; // String | ADMIN, USER
final String jtAgencyId = jtAgencyId_example; // String | Agency Object ID (unimplemented)
final String jtTokenBypass = jtTokenBypass_example; // String | Set to true to bypass access token verification

try {
    final response = api.userRewardRedeemPost(userReward, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UserRewardControllerApi->userRewardRedeemPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **userReward** | [**RewardRedeemRewardRequest**](RewardRedeemRewardRequest.md)| User reward request | 
 **jtAccessToken** | **String**| Access Token | [optional] 
 **jtUserId** | **String**| User Object ID | [optional] 
 **jtUserRoles** | **String**| ADMIN, USER | [optional] [default to 'ADMIN']
 **jtAgencyId** | **String**| Agency Object ID (unimplemented) | [optional] 
 **jtTokenBypass** | **String**| Set to true to bypass access token verification | [optional] [default to 'true']

### Return type

[**RewardRedeemRewardResponse**](RewardRedeemRewardResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userRewardSearchPost**
> BuiltList<RewardUserRewardQueryResponse> userRewardSearchPost(query, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass)

Search user reward

Search user rewards based on dynamic filtering

### Example
```dart
import 'package:jiotogether_backend/api.dart';

final api = JiotogetherBackend().getUserRewardControllerApi();
final RewardUserRewardQueryRequest query = ; // RewardUserRewardQueryRequest | Query parameters
final String jtAccessToken = jtAccessToken_example; // String | Access Token
final String jtUserId = jtUserId_example; // String | User Object ID
final String jtUserRoles = jtUserRoles_example; // String | ADMIN, USER
final String jtAgencyId = jtAgencyId_example; // String | Agency Object ID (unimplemented)
final String jtTokenBypass = jtTokenBypass_example; // String | Set to true to bypass access token verification

try {
    final response = api.userRewardSearchPost(query, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UserRewardControllerApi->userRewardSearchPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **query** | [**RewardUserRewardQueryRequest**](RewardUserRewardQueryRequest.md)| Query parameters | 
 **jtAccessToken** | **String**| Access Token | [optional] 
 **jtUserId** | **String**| User Object ID | [optional] 
 **jtUserRoles** | **String**| ADMIN, USER | [optional] [default to 'ADMIN']
 **jtAgencyId** | **String**| Agency Object ID (unimplemented) | [optional] 
 **jtTokenBypass** | **String**| Set to true to bypass access token verification | [optional] [default to 'true']

### Return type

[**BuiltList&lt;RewardUserRewardQueryResponse&gt;**](RewardUserRewardQueryResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

