# jiotogether_backend.api.ActivityControllerApi

## Load the API package
```dart
import 'package:jiotogether_backend/api.dart';
```

All URIs are relative to */api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**activityEditPut**](ActivityControllerApi.md#activityeditput) | **PUT** /activity/edit | Update an activity
[**activityRemoveDelete**](ActivityControllerApi.md#activityremovedelete) | **DELETE** /activity/remove | Delete an activity
[**activitySearchPost**](ActivityControllerApi.md#activitysearchpost) | **POST** /activity/search | Search for 1 or more activity
[**activityUploadPost**](ActivityControllerApi.md#activityuploadpost) | **POST** /activity/upload | Create an activity


# **activityEditPut**
> ActivityUpdateActivityResponse activityEditPut(activity, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass)

Update an activity

Update an activity for fields that are required

### Example
```dart
import 'package:jiotogether_backend/api.dart';

final api = JiotogetherBackend().getActivityControllerApi();
final ActivityUpdateActivityRequest activity = ; // ActivityUpdateActivityRequest | Activity data to update
final String jtAccessToken = jtAccessToken_example; // String | Access Token
final String jtUserId = jtUserId_example; // String | User Object ID
final String jtUserRoles = jtUserRoles_example; // String | ADMIN, USER
final String jtAgencyId = jtAgencyId_example; // String | Agency Object ID (unimplemented)
final String jtTokenBypass = jtTokenBypass_example; // String | Set to true to bypass access token verification

try {
    final response = api.activityEditPut(activity, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ActivityControllerApi->activityEditPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **activity** | [**ActivityUpdateActivityRequest**](ActivityUpdateActivityRequest.md)| Activity data to update | 
 **jtAccessToken** | **String**| Access Token | [optional] 
 **jtUserId** | **String**| User Object ID | [optional] 
 **jtUserRoles** | **String**| ADMIN, USER | [optional] [default to 'ADMIN']
 **jtAgencyId** | **String**| Agency Object ID (unimplemented) | [optional] 
 **jtTokenBypass** | **String**| Set to true to bypass access token verification | [optional] [default to 'true']

### Return type

[**ActivityUpdateActivityResponse**](ActivityUpdateActivityResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **activityRemoveDelete**
> ModelsActivity activityRemoveDelete(objectId, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass)

Delete an activity

Delete an activity

### Example
```dart
import 'package:jiotogether_backend/api.dart';

final api = JiotogetherBackend().getActivityControllerApi();
final String objectId = objectId_example; // String | objectId
final String jtAccessToken = jtAccessToken_example; // String | Access Token
final String jtUserId = jtUserId_example; // String | User Object ID
final String jtUserRoles = jtUserRoles_example; // String | ADMIN, USER
final String jtAgencyId = jtAgencyId_example; // String | Agency Object ID (unimplemented)
final String jtTokenBypass = jtTokenBypass_example; // String | Set to true to bypass access token verification

try {
    final response = api.activityRemoveDelete(objectId, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ActivityControllerApi->activityRemoveDelete: $e\n');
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

[**ModelsActivity**](ModelsActivity.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **activitySearchPost**
> ActivityQueryActivityResponse activitySearchPost(query, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass)

Search for 1 or more activity

Find activities and filter dynamically To get all activities, send an empty JSON object {} To filter dynamically, either send an objectId or filterParams accordingly

### Example
```dart
import 'package:jiotogether_backend/api.dart';

final api = JiotogetherBackend().getActivityControllerApi();
final ActivityQueryActivityRequest query = ; // ActivityQueryActivityRequest | Query parameters
final String jtAccessToken = jtAccessToken_example; // String | Access Token
final String jtUserId = jtUserId_example; // String | User Object ID
final String jtUserRoles = jtUserRoles_example; // String | ADMIN, USER
final String jtAgencyId = jtAgencyId_example; // String | Agency Object ID (unimplemented)
final String jtTokenBypass = jtTokenBypass_example; // String | Set to true to bypass access token verification

try {
    final response = api.activitySearchPost(query, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ActivityControllerApi->activitySearchPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **query** | [**ActivityQueryActivityRequest**](ActivityQueryActivityRequest.md)| Query parameters | 
 **jtAccessToken** | **String**| Access Token | [optional] 
 **jtUserId** | **String**| User Object ID | [optional] 
 **jtUserRoles** | **String**| ADMIN, USER | [optional] [default to 'ADMIN']
 **jtAgencyId** | **String**| Agency Object ID (unimplemented) | [optional] 
 **jtTokenBypass** | **String**| Set to true to bypass access token verification | [optional] [default to 'true']

### Return type

[**ActivityQueryActivityResponse**](ActivityQueryActivityResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **activityUploadPost**
> ActivityCreateActivityResponse activityUploadPost(activity, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass)

Create an activity

Post an activity Currently only verified organisations are able to post activities

### Example
```dart
import 'package:jiotogether_backend/api.dart';

final api = JiotogetherBackend().getActivityControllerApi();
final ModelsActivity activity = ; // ModelsActivity | Activity to upload
final String jtAccessToken = jtAccessToken_example; // String | Access Token
final String jtUserId = jtUserId_example; // String | User Object ID
final String jtUserRoles = jtUserRoles_example; // String | ADMIN, USER
final String jtAgencyId = jtAgencyId_example; // String | Agency Object ID (unimplemented)
final String jtTokenBypass = jtTokenBypass_example; // String | Set to true to bypass access token verification

try {
    final response = api.activityUploadPost(activity, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ActivityControllerApi->activityUploadPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **activity** | [**ModelsActivity**](ModelsActivity.md)| Activity to upload | 
 **jtAccessToken** | **String**| Access Token | [optional] 
 **jtUserId** | **String**| User Object ID | [optional] 
 **jtUserRoles** | **String**| ADMIN, USER | [optional] [default to 'ADMIN']
 **jtAgencyId** | **String**| Agency Object ID (unimplemented) | [optional] 
 **jtTokenBypass** | **String**| Set to true to bypass access token verification | [optional] [default to 'true']

### Return type

[**ActivityCreateActivityResponse**](ActivityCreateActivityResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

