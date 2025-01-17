# openapi.api.UserControllerApi

## Load the API package
```dart
import 'package:openapi/api.dart';
```

All URIs are relative to */api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**loginPost**](UserControllerApi.md#loginpost) | **POST** /login | User login
[**userPost**](UserControllerApi.md#userpost) | **POST** /user | Create a new user
[**userSearchGet**](UserControllerApi.md#usersearchget) | **GET** /user/search | Find a user


# **loginPost**
> BuiltMap<String, String> loginPost(loginRequest)

User login

Authenticates a user and returns a JWE token upon successful login.

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getUserControllerApi();
final UserLoginRequest loginRequest = ; // UserLoginRequest | Login request payload

try {
    final response = api.loginPost(loginRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UserControllerApi->loginPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **loginRequest** | [**UserLoginRequest**](UserLoginRequest.md)| Login request payload | 

### Return type

**BuiltMap&lt;String, String&gt;**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userPost**
> BuiltMap<String, String> userPost(jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass, user, jtAccessToken)

Create a new user

Creates a new user

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getUserControllerApi();
final String jtUserId = jtUserId_example; // String | User Object ID
final String jtUserRoles = jtUserRoles_example; // String | ADMIN, USER
final String jtAgencyId = jtAgencyId_example; // String | Agency Object ID (unimplemented)
final String jtTokenBypass = jtTokenBypass_example; // String | Set to true to bypass access token verification
final UserCreateUserRequest user = ; // UserCreateUserRequest | User object
final String jtAccessToken = jtAccessToken_example; // String | Access Token

try {
    final response = api.userPost(jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass, user, jtAccessToken);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UserControllerApi->userPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **jtUserId** | **String**| User Object ID | 
 **jtUserRoles** | **String**| ADMIN, USER | [default to 'ADMIN']
 **jtAgencyId** | **String**| Agency Object ID (unimplemented) | 
 **jtTokenBypass** | **String**| Set to true to bypass access token verification | [default to 'true']
 **user** | [**UserCreateUserRequest**](UserCreateUserRequest.md)| User object | 
 **jtAccessToken** | **String**| Access Token | [optional] 

### Return type

**BuiltMap&lt;String, String&gt;**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userSearchGet**
> BuiltMap<String, String> userSearchGet(jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass, id, qrHash, jtAccessToken)

Find a user

Search for a user based on userId and QR

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getUserControllerApi();
final String jtUserId = jtUserId_example; // String | User Object ID
final String jtUserRoles = jtUserRoles_example; // String | ADMIN, USER
final String jtAgencyId = jtAgencyId_example; // String | Agency Object ID (unimplemented)
final String jtTokenBypass = jtTokenBypass_example; // String | Set to true to bypass access token verification
final String id = id_example; // String | User id
final String qrHash = qrHash_example; // String | QR hash
final String jtAccessToken = jtAccessToken_example; // String | Access Token

try {
    final response = api.userSearchGet(jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass, id, qrHash, jtAccessToken);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UserControllerApi->userSearchGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **jtUserId** | **String**| User Object ID | 
 **jtUserRoles** | **String**| ADMIN, USER | [default to 'ADMIN']
 **jtAgencyId** | **String**| Agency Object ID (unimplemented) | 
 **jtTokenBypass** | **String**| Set to true to bypass access token verification | [default to 'true']
 **id** | **String**| User id | [optional] 
 **qrHash** | **String**| QR hash | [optional] 
 **jtAccessToken** | **String**| Access Token | [optional] 

### Return type

**BuiltMap&lt;String, String&gt;**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

