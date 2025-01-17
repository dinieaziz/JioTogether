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
> ModelsReward rewardDelete(objectid)

Delete reward

Delete reward from the database

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getRewardControllerApi();
final String objectid = objectid_example; // String | objectid

try {
    final response = api.rewardDelete(objectid);
    print(response);
} catch on DioException (e) {
    print('Exception when calling RewardControllerApi->rewardDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **objectid** | **String**| objectid | [optional] 

### Return type

[**ModelsReward**](ModelsReward.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **rewardPost**
> ModelsReward rewardPost(reward)

Add reward

Add reward to the database

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getRewardControllerApi();
final ModelsReward reward = ; // ModelsReward | Reward to upload

try {
    final response = api.rewardPost(reward);
    print(response);
} catch on DioException (e) {
    print('Exception when calling RewardControllerApi->rewardPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **reward** | [**ModelsReward**](ModelsReward.md)| Reward to upload | 

### Return type

[**ModelsReward**](ModelsReward.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **rewardPut**
> RewardUpdateRewardResponse rewardPut(reward)

Update reward

Update reward in the database

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getRewardControllerApi();
final RewardUpdateRewardRequest reward = ; // RewardUpdateRewardRequest | Reward data to update

try {
    final response = api.rewardPut(reward);
    print(response);
} catch on DioException (e) {
    print('Exception when calling RewardControllerApi->rewardPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **reward** | [**RewardUpdateRewardRequest**](RewardUpdateRewardRequest.md)| Reward data to update | 

### Return type

[**RewardUpdateRewardResponse**](RewardUpdateRewardResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **rewardSearchPost**
> RewardRewardQueryResponse rewardSearchPost(query)

Get reward/rewards

Get rewards based on dynamic filtering

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getRewardControllerApi();
final RewardRewardQueryRequest query = ; // RewardRewardQueryRequest | Query parameters

try {
    final response = api.rewardSearchPost(query);
    print(response);
} catch on DioException (e) {
    print('Exception when calling RewardControllerApi->rewardSearchPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **query** | [**RewardRewardQueryRequest**](RewardRewardQueryRequest.md)| Query parameters | 

### Return type

[**RewardRewardQueryResponse**](RewardRewardQueryResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

