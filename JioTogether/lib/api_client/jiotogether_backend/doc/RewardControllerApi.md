# jiotogether_backend.api.RewardControllerApi

## Load the API package
```dart
import 'package:jiotogether_backend/api.dart';
```

All URIs are relative to */api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**rewardDelete**](RewardControllerApi.md#rewarddelete) | **DELETE** /reward | Delete reward
[**rewardPost**](RewardControllerApi.md#rewardpost) | **POST** /reward | Add reward
[**rewardPut**](RewardControllerApi.md#rewardput) | **PUT** /reward | Update reward
[**rewardSearchPost**](RewardControllerApi.md#rewardsearchpost) | **POST** /reward/search | Get reward/rewards


# **rewardDelete**
> ModelsReward rewardDelete(objectid, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass)

Delete reward

Delete reward from the database

### Example
```dart
import 'package:jiotogether_backend/api.dart';

final api = JiotogetherBackend().getRewardControllerApi();
final String objectid = objectid_example; // String | objectid
final String jtAccessToken = jtAccessToken_example; // String | Access Token
final String jtUserId = jtUserId_example; // String | User Object ID
final String jtUserRoles = jtUserRoles_example; // String | ADMIN, USER
final String jtAgencyId = jtAgencyId_example; // String | Agency Object ID (unimplemented)
final String jtTokenBypass = jtTokenBypass_example; // String | Set to true to bypass access token verification

try {
    final response = api.rewardDelete(objectid, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass);
    print(response);
} catch on DioException (e) {
    print('Exception when calling RewardControllerApi->rewardDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **objectid** | **String**| objectid | [optional] 
 **jtAccessToken** | **String**| Access Token | [optional] 
 **jtUserId** | **String**| User Object ID | [optional] 
 **jtUserRoles** | **String**| ADMIN, USER | [optional] [default to 'ADMIN']
 **jtAgencyId** | **String**| Agency Object ID (unimplemented) | [optional] 
 **jtTokenBypass** | **String**| Set to true to bypass access token verification | [optional] [default to 'true']

### Return type

[**ModelsReward**](ModelsReward.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **rewardPost**
> ModelsReward rewardPost(reward, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass)

Add reward

Add reward to the database

### Example
```dart
import 'package:jiotogether_backend/api.dart';

final api = JiotogetherBackend().getRewardControllerApi();
final ModelsReward reward = ; // ModelsReward | Reward to upload
final String jtAccessToken = jtAccessToken_example; // String | Access Token
final String jtUserId = jtUserId_example; // String | User Object ID
final String jtUserRoles = jtUserRoles_example; // String | ADMIN, USER
final String jtAgencyId = jtAgencyId_example; // String | Agency Object ID (unimplemented)
final String jtTokenBypass = jtTokenBypass_example; // String | Set to true to bypass access token verification

try {
    final response = api.rewardPost(reward, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass);
    print(response);
} catch on DioException (e) {
    print('Exception when calling RewardControllerApi->rewardPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **reward** | [**ModelsReward**](ModelsReward.md)| Reward to upload | 
 **jtAccessToken** | **String**| Access Token | [optional] 
 **jtUserId** | **String**| User Object ID | [optional] 
 **jtUserRoles** | **String**| ADMIN, USER | [optional] [default to 'ADMIN']
 **jtAgencyId** | **String**| Agency Object ID (unimplemented) | [optional] 
 **jtTokenBypass** | **String**| Set to true to bypass access token verification | [optional] [default to 'true']

### Return type

[**ModelsReward**](ModelsReward.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **rewardPut**
> RewardUpdateRewardResponse rewardPut(reward, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass)

Update reward

Update reward in the database

### Example
```dart
import 'package:jiotogether_backend/api.dart';

final api = JiotogetherBackend().getRewardControllerApi();
final RewardUpdateRewardRequest reward = ; // RewardUpdateRewardRequest | Reward data to update
final String jtAccessToken = jtAccessToken_example; // String | Access Token
final String jtUserId = jtUserId_example; // String | User Object ID
final String jtUserRoles = jtUserRoles_example; // String | ADMIN, USER
final String jtAgencyId = jtAgencyId_example; // String | Agency Object ID (unimplemented)
final String jtTokenBypass = jtTokenBypass_example; // String | Set to true to bypass access token verification

try {
    final response = api.rewardPut(reward, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass);
    print(response);
} catch on DioException (e) {
    print('Exception when calling RewardControllerApi->rewardPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **reward** | [**RewardUpdateRewardRequest**](RewardUpdateRewardRequest.md)| Reward data to update | 
 **jtAccessToken** | **String**| Access Token | [optional] 
 **jtUserId** | **String**| User Object ID | [optional] 
 **jtUserRoles** | **String**| ADMIN, USER | [optional] [default to 'ADMIN']
 **jtAgencyId** | **String**| Agency Object ID (unimplemented) | [optional] 
 **jtTokenBypass** | **String**| Set to true to bypass access token verification | [optional] [default to 'true']

### Return type

[**RewardUpdateRewardResponse**](RewardUpdateRewardResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **rewardSearchPost**
> RewardRewardQueryResponse rewardSearchPost(query, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass)

Get reward/rewards

Get rewards based on dynamic filtering

### Example
```dart
import 'package:jiotogether_backend/api.dart';

final api = JiotogetherBackend().getRewardControllerApi();
final RewardRewardQueryRequest query = ; // RewardRewardQueryRequest | Query parameters
final String jtAccessToken = jtAccessToken_example; // String | Access Token
final String jtUserId = jtUserId_example; // String | User Object ID
final String jtUserRoles = jtUserRoles_example; // String | ADMIN, USER
final String jtAgencyId = jtAgencyId_example; // String | Agency Object ID (unimplemented)
final String jtTokenBypass = jtTokenBypass_example; // String | Set to true to bypass access token verification

try {
    final response = api.rewardSearchPost(query, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass);
    print(response);
} catch on DioException (e) {
    print('Exception when calling RewardControllerApi->rewardSearchPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **query** | [**RewardRewardQueryRequest**](RewardRewardQueryRequest.md)| Query parameters | 
 **jtAccessToken** | **String**| Access Token | [optional] 
 **jtUserId** | **String**| User Object ID | [optional] 
 **jtUserRoles** | **String**| ADMIN, USER | [optional] [default to 'ADMIN']
 **jtAgencyId** | **String**| Agency Object ID (unimplemented) | [optional] 
 **jtTokenBypass** | **String**| Set to true to bypass access token verification | [optional] [default to 'true']

### Return type

[**RewardRewardQueryResponse**](RewardRewardQueryResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

