# jiotogether_backend.api.UserControllerApi

## Load the API package
```dart
import 'package:jiotogether_backend/api.dart';
```

All URIs are relative to */api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getQr**](UserControllerApi.md#getqr) | **GET** /user/qr/{qrFile} | Get QR code
[**loginPost**](UserControllerApi.md#loginpost) | **POST** /login | User login
[**userPost**](UserControllerApi.md#userpost) | **POST** /user | Create a new user
[**userSearchGet**](UserControllerApi.md#usersearchget) | **GET** /user/search | Find a user


# **getQr**
> Uint8List getQr(qrFile, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass)

Get QR code

Get QR code buffer from query

### Example
```dart
import 'package:jiotogether_backend/api.dart';

final api = JiotogetherBackend().getUserControllerApi();
final String qrFile = qrFile_example; // String | QR File
final String jtAccessToken = jtAccessToken_example; // String | Access Token
final String jtUserId = jtUserId_example; // String | User Object ID
final String jtUserRoles = jtUserRoles_example; // String | ADMIN, USER
final String jtAgencyId = jtAgencyId_example; // String | Agency Object ID (unimplemented)
final String jtTokenBypass = jtTokenBypass_example; // String | Set to true to bypass access token verification

try {
    final response = api.getQr(qrFile, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UserControllerApi->getQr: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **qrFile** | **String**| QR File | 
 **jtAccessToken** | **String**| Access Token | [optional] 
 **jtUserId** | **String**| User Object ID | [optional] 
 **jtUserRoles** | **String**| ADMIN, USER | [optional] [default to 'ADMIN']
 **jtAgencyId** | **String**| Agency Object ID (unimplemented) | [optional] 
 **jtTokenBypass** | **String**| Set to true to bypass access token verification | [optional] [default to 'true']

### Return type

[**Uint8List**](Uint8List.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: image/png

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **loginPost**
> BuiltMap<String, String> loginPost(loginRequest)

User login

Authenticates a user and returns a JWE token upon successful login.

### Example
```dart
import 'package:jiotogether_backend/api.dart';

final api = JiotogetherBackend().getUserControllerApi();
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
> UserCreateUserResponse userPost(user, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass)

Create a new user

Creates a new user

### Example
```dart
import 'package:jiotogether_backend/api.dart';

final api = JiotogetherBackend().getUserControllerApi();
final ModelsUser user = ; // ModelsUser | User object
final String jtAccessToken = jtAccessToken_example; // String | Access Token
final String jtUserId = jtUserId_example; // String | User Object ID
final String jtUserRoles = jtUserRoles_example; // String | ADMIN, USER
final String jtAgencyId = jtAgencyId_example; // String | Agency Object ID (unimplemented)
final String jtTokenBypass = jtTokenBypass_example; // String | Set to true to bypass access token verification

try {
    final response = api.userPost(user, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UserControllerApi->userPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **user** | [**ModelsUser**](ModelsUser.md)| User object | 
 **jtAccessToken** | **String**| Access Token | [optional] 
 **jtUserId** | **String**| User Object ID | [optional] 
 **jtUserRoles** | **String**| ADMIN, USER | [optional] [default to 'ADMIN']
 **jtAgencyId** | **String**| Agency Object ID (unimplemented) | [optional] 
 **jtTokenBypass** | **String**| Set to true to bypass access token verification | [optional] [default to 'true']

### Return type

[**UserCreateUserResponse**](UserCreateUserResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userSearchGet**
> ModelsUser userSearchGet(id, qrHash, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass)

Find a user

Search for a user based on userId and QR

### Example
```dart
import 'package:jiotogether_backend/api.dart';

final api = JiotogetherBackend().getUserControllerApi();
final String id = id_example; // String | User id
final String qrHash = qrHash_example; // String | QR hash
final String jtAccessToken = jtAccessToken_example; // String | Access Token
final String jtUserId = jtUserId_example; // String | User Object ID
final String jtUserRoles = jtUserRoles_example; // String | ADMIN, USER
final String jtAgencyId = jtAgencyId_example; // String | Agency Object ID (unimplemented)
final String jtTokenBypass = jtTokenBypass_example; // String | Set to true to bypass access token verification

try {
    final response = api.userSearchGet(id, qrHash, jtAccessToken, jtUserId, jtUserRoles, jtAgencyId, jtTokenBypass);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UserControllerApi->userSearchGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| User id | [optional] 
 **qrHash** | **String**| QR hash | [optional] 
 **jtAccessToken** | **String**| Access Token | [optional] 
 **jtUserId** | **String**| User Object ID | [optional] 
 **jtUserRoles** | **String**| ADMIN, USER | [optional] [default to 'ADMIN']
 **jtAgencyId** | **String**| Agency Object ID (unimplemented) | [optional] 
 **jtTokenBypass** | **String**| Set to true to bypass access token verification | [optional] [default to 'true']

### Return type

[**ModelsUser**](ModelsUser.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

