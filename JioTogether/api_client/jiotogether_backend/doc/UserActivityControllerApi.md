# jiotogether_backend.api.UserActivityControllerApi

## Load the API package
```dart
import 'package:jiotogether_backend/api.dart';
```

All URIs are relative to */api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**userActivityCancelDelete**](UserActivityControllerApi.md#useractivitycanceldelete) | **DELETE** /user-activity/cancel | Delete user activity
[**userActivityPut**](UserActivityControllerApi.md#useractivityput) | **PUT** /user-activity | Update a user activity
[**userActivitySearchPost**](UserActivityControllerApi.md#useractivitysearchpost) | **POST** /user-activity/search | Get a user activity/activities
[**userActivitySignUpPost**](UserActivityControllerApi.md#useractivitysignuppost) | **POST** /user-activity/sign-up | Create a user activity


# **userActivityCancelDelete**
> ModelsUserActivity userActivityCancelDelete(objectId, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass)

Delete user activity

Delete user activity

### Example
```dart
import 'package:jiotogether_backend/api.dart';

final api = JiotogetherBackend().getUserActivityControllerApi();
final String objectId = objectId_example; // String | objectId
final String jtAccessToken = jtAccessToken_example; // String | Access Token
final String jtUserId = jtUserId_example; // String | User Object ID
final String jtUserRoles = jtUserRoles_example; // String | ADMIN, USER
final String jtAgencyId = jtAgencyId_example; // String | Agency Object ID (unimplemented)
final String jtTokenBypass = jtTokenBypass_example; // String | Set to true to bypass access token verification

try {
    final response = api.userActivityCancelDelete(objectId, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UserActivityControllerApi->userActivityCancelDelete: $e\n');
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

[**ModelsUserActivity**](ModelsUserActivity.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userActivityPut**
> ActivityUpdateUserActivityResponse userActivityPut(userActivity, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass)

Update a user activity

Update a user activity for fields that are required

### Example
```dart
import 'package:jiotogether_backend/api.dart';

final api = JiotogetherBackend().getUserActivityControllerApi();
final ActivityUpdateUserActivityRequest userActivity = ; // ActivityUpdateUserActivityRequest | User activity data to update
final String jtAccessToken = jtAccessToken_example; // String | Access Token
final String jtUserId = jtUserId_example; // String | User Object ID
final String jtUserRoles = jtUserRoles_example; // String | ADMIN, USER
final String jtAgencyId = jtAgencyId_example; // String | Agency Object ID (unimplemented)
final String jtTokenBypass = jtTokenBypass_example; // String | Set to true to bypass access token verification

try {
    final response = api.userActivityPut(userActivity, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UserActivityControllerApi->userActivityPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **userActivity** | [**ActivityUpdateUserActivityRequest**](ActivityUpdateUserActivityRequest.md)| User activity data to update | 
 **jtAccessToken** | **String**| Access Token | [optional] 
 **jtUserId** | **String**| User Object ID | [optional] 
 **jtUserRoles** | **String**| ADMIN, USER | [optional] [default to 'ADMIN']
 **jtAgencyId** | **String**| Agency Object ID (unimplemented) | [optional] 
 **jtTokenBypass** | **String**| Set to true to bypass access token verification | [optional] [default to 'true']

### Return type

[**ActivityUpdateUserActivityResponse**](ActivityUpdateUserActivityResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userActivitySearchPost**
> ActivityQueryUserActivityResponse userActivitySearchPost(query, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass)

Get a user activity/activities

Find user activities and filter dynamically To get all user activities, send an empty JSON object {} To filter dynamically, either send an objectId or filterParams accordingly

### Example
```dart
import 'package:jiotogether_backend/api.dart';

final api = JiotogetherBackend().getUserActivityControllerApi();
final ActivityQueryUserActivityRequest query = ; // ActivityQueryUserActivityRequest | Query parameters
final String jtAccessToken = jtAccessToken_example; // String | Access Token
final String jtUserId = jtUserId_example; // String | User Object ID
final String jtUserRoles = jtUserRoles_example; // String | ADMIN, USER
final String jtAgencyId = jtAgencyId_example; // String | Agency Object ID (unimplemented)
final String jtTokenBypass = jtTokenBypass_example; // String | Set to true to bypass access token verification

try {
    final response = api.userActivitySearchPost(query, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UserActivityControllerApi->userActivitySearchPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **query** | [**ActivityQueryUserActivityRequest**](ActivityQueryUserActivityRequest.md)| Query parameters | 
 **jtAccessToken** | **String**| Access Token | [optional] 
 **jtUserId** | **String**| User Object ID | [optional] 
 **jtUserRoles** | **String**| ADMIN, USER | [optional] [default to 'ADMIN']
 **jtAgencyId** | **String**| Agency Object ID (unimplemented) | [optional] 
 **jtTokenBypass** | **String**| Set to true to bypass access token verification | [optional] [default to 'true']

### Return type

[**ActivityQueryUserActivityResponse**](ActivityQueryUserActivityResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userActivitySignUpPost**
> ActivityCreateUserActivityResponse userActivitySignUpPost(activity, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass)

Create a user activity

Sign up a user to an activity based on the option they selected Status accepted are: 1 - RSVPed, 2 - Volunteer, 3 - Registered Only activities that are posted can be signed up

### Example
```dart
import 'package:jiotogether_backend/api.dart';

final api = JiotogetherBackend().getUserActivityControllerApi();
final ModelsUserActivity activity = ; // ModelsUserActivity | User activity to upload
final String jtAccessToken = jtAccessToken_example; // String | Access Token
final String jtUserId = jtUserId_example; // String | User Object ID
final String jtUserRoles = jtUserRoles_example; // String | ADMIN, USER
final String jtAgencyId = jtAgencyId_example; // String | Agency Object ID (unimplemented)
final String jtTokenBypass = jtTokenBypass_example; // String | Set to true to bypass access token verification

try {
    final response = api.userActivitySignUpPost(activity, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UserActivityControllerApi->userActivitySignUpPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **activity** | [**ModelsUserActivity**](ModelsUserActivity.md)| User activity to upload | 
 **jtAccessToken** | **String**| Access Token | [optional] 
 **jtUserId** | **String**| User Object ID | [optional] 
 **jtUserRoles** | **String**| ADMIN, USER | [optional] [default to 'ADMIN']
 **jtAgencyId** | **String**| Agency Object ID (unimplemented) | [optional] 
 **jtTokenBypass** | **String**| Set to true to bypass access token verification | [optional] [default to 'true']

### Return type

[**ActivityCreateUserActivityResponse**](ActivityCreateUserActivityResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

