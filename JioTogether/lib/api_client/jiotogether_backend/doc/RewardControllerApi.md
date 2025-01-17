# openapi.api.RewardControllerApi

## Load the API package
```dart
import 'package:openapi/api.dart';
```

All URIs are relative to */api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**rewardDelete**](RewardControllerApi.md#rewarddelete) | **DELETE** /reward | Delete reward
[**rewardPost**](RewardControllerApi.md#rewardpost) | **POST** /reward | Add reward
[**rewardPut**](RewardControllerApi.md#rewardput) | **PUT** /reward | Update reward
[**rewardSearchPost**](RewardControllerApi.md#rewardsearchpost) | **POST** /reward/search | Get reward/rewards


# **rewardDelete**
> ModelsReward rewardDelete(jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass, objectid, jtAccessToken)

Delete reward

Delete reward from the database

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getRewardControllerApi();
final String jtUserId = jtUserId_example; // String | User Object ID
final String jtUserRoles = jtUserRoles_example; // String | ADMIN, USER
final String jtAgencyId = jtAgencyId_example; // String | Agency Object ID (unimplemented)
final String jtTokenBypass = jtTokenBypass_example; // String | Set to true to bypass access token verification
final String objectid = objectid_example; // String | objectid
final String jtAccessToken = jtAccessToken_example; // String | Access Token

try {
    final response = api.rewardDelete(jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass, objectid, jtAccessToken);
    print(response);
} catch on DioException (e) {
    print('Exception when calling RewardControllerApi->rewardDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **jtUserId** | **String**| User Object ID | 
 **jtUserRoles** | **String**| ADMIN, USER | [default to 'ADMIN']
 **jtAgencyId** | **String**| Agency Object ID (unimplemented) | 
 **jtTokenBypass** | **String**| Set to true to bypass access token verification | [default to 'true']
 **objectid** | **String**| objectid | [optional] 
 **jtAccessToken** | **String**| Access Token | [optional] 

### Return type

[**ModelsReward**](ModelsReward.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **rewardPost**
> ModelsReward rewardPost(jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass, reward, jtAccessToken)

Add reward

Add reward to the database

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getRewardControllerApi();
final String jtUserId = jtUserId_example; // String | User Object ID
final String jtUserRoles = jtUserRoles_example; // String | ADMIN, USER
final String jtAgencyId = jtAgencyId_example; // String | Agency Object ID (unimplemented)
final String jtTokenBypass = jtTokenBypass_example; // String | Set to true to bypass access token verification
final ModelsReward reward = ; // ModelsReward | Reward to upload
final String jtAccessToken = jtAccessToken_example; // String | Access Token

try {
    final response = api.rewardPost(jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass, reward, jtAccessToken);
    print(response);
} catch on DioException (e) {
    print('Exception when calling RewardControllerApi->rewardPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **jtUserId** | **String**| User Object ID | 
 **jtUserRoles** | **String**| ADMIN, USER | [default to 'ADMIN']
 **jtAgencyId** | **String**| Agency Object ID (unimplemented) | 
 **jtTokenBypass** | **String**| Set to true to bypass access token verification | [default to 'true']
 **reward** | [**ModelsReward**](ModelsReward.md)| Reward to upload | 
 **jtAccessToken** | **String**| Access Token | [optional] 

### Return type

[**ModelsReward**](ModelsReward.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **rewardPut**
> RewardUpdateRewardResponse rewardPut(jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass, reward, jtAccessToken)

Update reward

Update reward in the database

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getRewardControllerApi();
final String jtUserId = jtUserId_example; // String | User Object ID
final String jtUserRoles = jtUserRoles_example; // String | ADMIN, USER
final String jtAgencyId = jtAgencyId_example; // String | Agency Object ID (unimplemented)
final String jtTokenBypass = jtTokenBypass_example; // String | Set to true to bypass access token verification
final RewardUpdateRewardRequest reward = ; // RewardUpdateRewardRequest | Reward data to update
final String jtAccessToken = jtAccessToken_example; // String | Access Token

try {
    final response = api.rewardPut(jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass, reward, jtAccessToken);
    print(response);
} catch on DioException (e) {
    print('Exception when calling RewardControllerApi->rewardPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **jtUserId** | **String**| User Object ID | 
 **jtUserRoles** | **String**| ADMIN, USER | [default to 'ADMIN']
 **jtAgencyId** | **String**| Agency Object ID (unimplemented) | 
 **jtTokenBypass** | **String**| Set to true to bypass access token verification | [default to 'true']
 **reward** | [**RewardUpdateRewardRequest**](RewardUpdateRewardRequest.md)| Reward data to update | 
 **jtAccessToken** | **String**| Access Token | [optional] 

### Return type

[**RewardUpdateRewardResponse**](RewardUpdateRewardResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **rewardSearchPost**
> RewardRewardQueryResponse rewardSearchPost(jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass, query, jtAccessToken)

Get reward/rewards

Get rewards based on dynamic filtering

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getRewardControllerApi();
final String jtUserId = jtUserId_example; // String | User Object ID
final String jtUserRoles = jtUserRoles_example; // String | ADMIN, USER
final String jtAgencyId = jtAgencyId_example; // String | Agency Object ID (unimplemented)
final String jtTokenBypass = jtTokenBypass_example; // String | Set to true to bypass access token verification
final RewardRewardQueryRequest query = ; // RewardRewardQueryRequest | Query parameters
final String jtAccessToken = jtAccessToken_example; // String | Access Token

try {
    final response = api.rewardSearchPost(jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass, query, jtAccessToken);
    print(response);
} catch on DioException (e) {
    print('Exception when calling RewardControllerApi->rewardSearchPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **jtUserId** | **String**| User Object ID | 
 **jtUserRoles** | **String**| ADMIN, USER | [default to 'ADMIN']
 **jtAgencyId** | **String**| Agency Object ID (unimplemented) | 
 **jtTokenBypass** | **String**| Set to true to bypass access token verification | [default to 'true']
 **query** | [**RewardRewardQueryRequest**](RewardRewardQueryRequest.md)| Query parameters | 
 **jtAccessToken** | **String**| Access Token | [optional] 

### Return type

[**RewardRewardQueryResponse**](RewardRewardQueryResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

