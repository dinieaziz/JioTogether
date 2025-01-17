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
> ModelsUserActivity userActivityCancelDelete(jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass, objectId, jtAccessToken)

Delete user activity

Delete user activity

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getUserActivityControllerApi();
final String jtUserId = jtUserId_example; // String | User Object ID
final String jtUserRoles = jtUserRoles_example; // String | ADMIN, USER
final String jtAgencyId = jtAgencyId_example; // String | Agency Object ID (unimplemented)
final String jtTokenBypass = jtTokenBypass_example; // String | Set to true to bypass access token verification
final String objectId = objectId_example; // String | objectId
final String jtAccessToken = jtAccessToken_example; // String | Access Token

try {
    final response = api.userActivityCancelDelete(jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass, objectId, jtAccessToken);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UserActivityControllerApi->userActivityCancelDelete: $e\n');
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

[**ModelsUserActivity**](ModelsUserActivity.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userActivityPut**
> ActivityUpdateUserActivityResponse userActivityPut(jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass, userActivity, jtAccessToken)

Update a user activity

Update a user activity for fields that are required

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getUserActivityControllerApi();
final String jtUserId = jtUserId_example; // String | User Object ID
final String jtUserRoles = jtUserRoles_example; // String | ADMIN, USER
final String jtAgencyId = jtAgencyId_example; // String | Agency Object ID (unimplemented)
final String jtTokenBypass = jtTokenBypass_example; // String | Set to true to bypass access token verification
final ActivityUpdateUserActivityRequest userActivity = ; // ActivityUpdateUserActivityRequest | User activity data to update
final String jtAccessToken = jtAccessToken_example; // String | Access Token

try {
    final response = api.userActivityPut(jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass, userActivity, jtAccessToken);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UserActivityControllerApi->userActivityPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **jtUserId** | **String**| User Object ID | 
 **jtUserRoles** | **String**| ADMIN, USER | [default to 'ADMIN']
 **jtAgencyId** | **String**| Agency Object ID (unimplemented) | 
 **jtTokenBypass** | **String**| Set to true to bypass access token verification | [default to 'true']
 **userActivity** | [**ActivityUpdateUserActivityRequest**](ActivityUpdateUserActivityRequest.md)| User activity data to update | 
 **jtAccessToken** | **String**| Access Token | [optional] 

### Return type

[**ActivityUpdateUserActivityResponse**](ActivityUpdateUserActivityResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userActivitySearchPost**
> ActivityQueryUserActivityResponse userActivitySearchPost(jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass, query, jtAccessToken)

Get a user activity/activities

Find user activities and filter dynamically To get all user activities, send an empty JSON object {} To filter dynamically, either send an objectId or filterParams accordingly

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getUserActivityControllerApi();
final String jtUserId = jtUserId_example; // String | User Object ID
final String jtUserRoles = jtUserRoles_example; // String | ADMIN, USER
final String jtAgencyId = jtAgencyId_example; // String | Agency Object ID (unimplemented)
final String jtTokenBypass = jtTokenBypass_example; // String | Set to true to bypass access token verification
final ActivityQueryUserActivityRequest query = ; // ActivityQueryUserActivityRequest | Query parameters
final String jtAccessToken = jtAccessToken_example; // String | Access Token

try {
    final response = api.userActivitySearchPost(jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass, query, jtAccessToken);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UserActivityControllerApi->userActivitySearchPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **jtUserId** | **String**| User Object ID | 
 **jtUserRoles** | **String**| ADMIN, USER | [default to 'ADMIN']
 **jtAgencyId** | **String**| Agency Object ID (unimplemented) | 
 **jtTokenBypass** | **String**| Set to true to bypass access token verification | [default to 'true']
 **query** | [**ActivityQueryUserActivityRequest**](ActivityQueryUserActivityRequest.md)| Query parameters | 
 **jtAccessToken** | **String**| Access Token | [optional] 

### Return type

[**ActivityQueryUserActivityResponse**](ActivityQueryUserActivityResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userActivitySignUpPost**
> ActivityCreateUserActivityResponse userActivitySignUpPost(jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass, activity, jtAccessToken)

Create a user activity

Sign up a user to an activity based on the option they selected Status accepted are: 1 - RSVPed, 2 - Volunteer, 3 - Registered Only activities that are posted can be signed up

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getUserActivityControllerApi();
final String jtUserId = jtUserId_example; // String | User Object ID
final String jtUserRoles = jtUserRoles_example; // String | ADMIN, USER
final String jtAgencyId = jtAgencyId_example; // String | Agency Object ID (unimplemented)
final String jtTokenBypass = jtTokenBypass_example; // String | Set to true to bypass access token verification
final ModelsUserActivity activity = ; // ModelsUserActivity | User activity to upload
final String jtAccessToken = jtAccessToken_example; // String | Access Token

try {
    final response = api.userActivitySignUpPost(jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass, activity, jtAccessToken);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UserActivityControllerApi->userActivitySignUpPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **jtUserId** | **String**| User Object ID | 
 **jtUserRoles** | **String**| ADMIN, USER | [default to 'ADMIN']
 **jtAgencyId** | **String**| Agency Object ID (unimplemented) | 
 **jtTokenBypass** | **String**| Set to true to bypass access token verification | [default to 'true']
 **activity** | [**ModelsUserActivity**](ModelsUserActivity.md)| User activity to upload | 
 **jtAccessToken** | **String**| Access Token | [optional] 

### Return type

[**ActivityCreateUserActivityResponse**](ActivityCreateUserActivityResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

