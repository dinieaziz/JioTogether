# openapi.api.UserActivityControllerApi

## Load the API package
```dart
import 'package:openapi/api.dart';
```

All URIs are relative to */api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**userActivityCancelDelete**](UserActivityControllerApi.md#useractivitycanceldelete) | **DELETE** /user-activity/cancel | Delete user activity
[**userActivityPut**](UserActivityControllerApi.md#useractivityput) | **PUT** /user-activity | Update a user activity
[**userActivitySearchPost**](UserActivityControllerApi.md#useractivitysearchpost) | **POST** /user-activity/search | Get a user activity/activities
[**userActivitySignUpPost**](UserActivityControllerApi.md#useractivitysignuppost) | **POST** /user-activity/sign-up | Create a user activity


# **userActivityCancelDelete**
> ModelsUserActivity userActivityCancelDelete(objectId)

Delete user activity

Delete user activity

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getUserActivityControllerApi();
final String objectId = objectId_example; // String | objectId

try {
    final response = api.userActivityCancelDelete(objectId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UserActivityControllerApi->userActivityCancelDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **objectId** | **String**| objectId | [optional] 

### Return type

[**ModelsUserActivity**](ModelsUserActivity.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userActivityPut**
> ActivityUpdateUserActivityResponse userActivityPut(userActivity)

Update a user activity

Update a user activity for fields that are required

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getUserActivityControllerApi();
final ActivityUpdateUserActivityRequest userActivity = ; // ActivityUpdateUserActivityRequest | User activity data to update

try {
    final response = api.userActivityPut(userActivity);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UserActivityControllerApi->userActivityPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **userActivity** | [**ActivityUpdateUserActivityRequest**](ActivityUpdateUserActivityRequest.md)| User activity data to update | 

### Return type

[**ActivityUpdateUserActivityResponse**](ActivityUpdateUserActivityResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userActivitySearchPost**
> ActivityQueryUserActivityResponse userActivitySearchPost(query)

Get a user activity/activities

Find user activities and filter dynamically To get all user activities, send an empty JSON object {} To filter dynamically, either send an objectId or filterParams accordingly

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getUserActivityControllerApi();
final ActivityQueryUserActivityRequest query = ; // ActivityQueryUserActivityRequest | Query parameters

try {
    final response = api.userActivitySearchPost(query);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UserActivityControllerApi->userActivitySearchPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **query** | [**ActivityQueryUserActivityRequest**](ActivityQueryUserActivityRequest.md)| Query parameters | 

### Return type

[**ActivityQueryUserActivityResponse**](ActivityQueryUserActivityResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userActivitySignUpPost**
> ActivityCreateUserActivityResponse userActivitySignUpPost(activity)

Create a user activity

Sign up a user to an activity based on the option they selected Status accepted are: 1 - RSVPed, 2 - Volunteer, 3 - Registered Only activities that are posted can be signed up

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getUserActivityControllerApi();
final ModelsUserActivity activity = ; // ModelsUserActivity | User activity to upload

try {
    final response = api.userActivitySignUpPost(activity);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UserActivityControllerApi->userActivitySignUpPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **activity** | [**ModelsUserActivity**](ModelsUserActivity.md)| User activity to upload | 

### Return type

[**ActivityCreateUserActivityResponse**](ActivityCreateUserActivityResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

