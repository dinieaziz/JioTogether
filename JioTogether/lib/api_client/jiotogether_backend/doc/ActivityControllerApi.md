# openapi.api.ActivityControllerApi

## Load the API package
```dart
import 'package:openapi/api.dart';
```

All URIs are relative to */api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**activityEditPut**](ActivityControllerApi.md#activityeditput) | **PUT** /activity/edit | Update an activity
[**activityRemoveDelete**](ActivityControllerApi.md#activityremovedelete) | **DELETE** /activity/remove | Delete an activity
[**activitySearchPost**](ActivityControllerApi.md#activitysearchpost) | **POST** /activity/search | Search for 1 or more activity
[**activityUploadPost**](ActivityControllerApi.md#activityuploadpost) | **POST** /activity/upload | Create an activity


# **activityEditPut**
> ActivityUpdateActivityResponse activityEditPut(activity)

Update an activity

Update an activity for fields that are required

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getActivityControllerApi();
final ActivityUpdateActivityRequest activity = ; // ActivityUpdateActivityRequest | Activity data to update

try {
    final response = api.activityEditPut(activity);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ActivityControllerApi->activityEditPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **activity** | [**ActivityUpdateActivityRequest**](ActivityUpdateActivityRequest.md)| Activity data to update | 

### Return type

[**ActivityUpdateActivityResponse**](ActivityUpdateActivityResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **activityRemoveDelete**
> ModelsActivity activityRemoveDelete(objectId)

Delete an activity

Delete an activity

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getActivityControllerApi();
final String objectId = objectId_example; // String | objectId

try {
    final response = api.activityRemoveDelete(objectId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ActivityControllerApi->activityRemoveDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **objectId** | **String**| objectId | [optional] 

### Return type

[**ModelsActivity**](ModelsActivity.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **activitySearchPost**
> ActivityQueryActivityResponse activitySearchPost(query)

Search for 1 or more activity

Find activities and filter dynamically To get all activities, send an empty JSON object {} To filter dynamically, either send an objectId or filterParams accordingly

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getActivityControllerApi();
final ActivityQueryActivityRequest query = ; // ActivityQueryActivityRequest | Query parameters

try {
    final response = api.activitySearchPost(query);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ActivityControllerApi->activitySearchPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **query** | [**ActivityQueryActivityRequest**](ActivityQueryActivityRequest.md)| Query parameters | 

### Return type

[**ActivityQueryActivityResponse**](ActivityQueryActivityResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **activityUploadPost**
> ActivityCreateActivityResponse activityUploadPost(activity)

Create an activity

Post an activity Currently only verified organisations are able to post activities

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getActivityControllerApi();
final ModelsActivity activity = ; // ModelsActivity | Activity to upload

try {
    final response = api.activityUploadPost(activity);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ActivityControllerApi->activityUploadPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **activity** | [**ModelsActivity**](ModelsActivity.md)| Activity to upload | 

### Return type

[**ActivityCreateActivityResponse**](ActivityCreateActivityResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

