# lifeos_api.api.AuthApi

## Load the API package
```dart
import 'package:lifeos_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**authLogin**](AuthApi.md#authlogin) | **POST** /api/v1/auth/login | Sign in with email and password
[**authLogout**](AuthApi.md#authlogout) | **POST** /api/v1/auth/logout | Revoke the refresh token and clear cookies
[**authMe**](AuthApi.md#authme) | **GET** /api/v1/auth/me | Get the signed-in user
[**authPasswordForgot**](AuthApi.md#authpasswordforgot) | **POST** /api/v1/auth/password/forgot | Email a password reset code (always answers 202)
[**authPasswordReset**](AuthApi.md#authpasswordreset) | **POST** /api/v1/auth/password/reset | Set a new password and sign out every session
[**authPasswordVerify**](AuthApi.md#authpasswordverify) | **POST** /api/v1/auth/password/verify | Check the reset code, get a 15-minute reset token
[**authRefresh**](AuthApi.md#authrefresh) | **POST** /api/v1/auth/refresh | Rotate the refresh token and get a new access token
[**authRegisterComplete**](AuthApi.md#authregistercomplete) | **POST** /api/v1/auth/register/complete | 
[**authRegisterStart**](AuthApi.md#authregisterstart) | **POST** /api/v1/auth/register/start | Step 1: email a verification code (always answers 202)
[**authRegisterVerify**](AuthApi.md#authregisterverify) | **POST** /api/v1/auth/register/verify | Step 2: check the code, get a 15-minute registration token


# **authLogin**
> AuthLogin200Response authLogin(authLoginRequest, xClient)

Sign in with email and password

### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getAuthApi();
final AuthLoginRequest authLoginRequest = ; // AuthLoginRequest | 
final String xClient = xClient_example; // String | Send 'mobile' to receive tokens in the response body instead of cookies

try {
    final response = api.authLogin(authLoginRequest, xClient);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuthApi->authLogin: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **authLoginRequest** | [**AuthLoginRequest**](AuthLoginRequest.md)|  | 
 **xClient** | **String**| Send 'mobile' to receive tokens in the response body instead of cookies | [optional] 

### Return type

[**AuthLogin200Response**](AuthLogin200Response.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **authLogout**
> authLogout(authRefreshRequest)

Revoke the refresh token and clear cookies

### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getAuthApi();
final AuthRefreshRequest authRefreshRequest = ; // AuthRefreshRequest | 

try {
    api.authLogout(authRefreshRequest);
} catch on DioException (e) {
    print('Exception when calling AuthApi->authLogout: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **authRefreshRequest** | [**AuthRefreshRequest**](AuthRefreshRequest.md)|  | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **authMe**
> AuthLogin200ResponseUser authMe()

Get the signed-in user

### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getAuthApi();

try {
    final response = api.authMe();
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuthApi->authMe: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**AuthLogin200ResponseUser**](AuthLogin200ResponseUser.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **authPasswordForgot**
> AuthRegisterStart202Response authPasswordForgot(authRegisterStartRequest)

Email a password reset code (always answers 202)

### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getAuthApi();
final AuthRegisterStartRequest authRegisterStartRequest = ; // AuthRegisterStartRequest | 

try {
    final response = api.authPasswordForgot(authRegisterStartRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuthApi->authPasswordForgot: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **authRegisterStartRequest** | [**AuthRegisterStartRequest**](AuthRegisterStartRequest.md)|  | 

### Return type

[**AuthRegisterStart202Response**](AuthRegisterStart202Response.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **authPasswordReset**
> authPasswordReset(authPasswordResetRequest)

Set a new password and sign out every session

### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getAuthApi();
final AuthPasswordResetRequest authPasswordResetRequest = ; // AuthPasswordResetRequest | 

try {
    api.authPasswordReset(authPasswordResetRequest);
} catch on DioException (e) {
    print('Exception when calling AuthApi->authPasswordReset: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **authPasswordResetRequest** | [**AuthPasswordResetRequest**](AuthPasswordResetRequest.md)|  | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **authPasswordVerify**
> AuthRegisterVerify200Response authPasswordVerify(authRegisterVerifyRequest)

Check the reset code, get a 15-minute reset token

### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getAuthApi();
final AuthRegisterVerifyRequest authRegisterVerifyRequest = ; // AuthRegisterVerifyRequest | 

try {
    final response = api.authPasswordVerify(authRegisterVerifyRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuthApi->authPasswordVerify: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **authRegisterVerifyRequest** | [**AuthRegisterVerifyRequest**](AuthRegisterVerifyRequest.md)|  | 

### Return type

[**AuthRegisterVerify200Response**](AuthRegisterVerify200Response.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **authRefresh**
> AuthLogin200Response authRefresh(authRefreshRequest, xClient)

Rotate the refresh token and get a new access token

### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getAuthApi();
final AuthRefreshRequest authRefreshRequest = ; // AuthRefreshRequest | 
final String xClient = xClient_example; // String | Send 'mobile' to receive tokens in the response body instead of cookies

try {
    final response = api.authRefresh(authRefreshRequest, xClient);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuthApi->authRefresh: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **authRefreshRequest** | [**AuthRefreshRequest**](AuthRefreshRequest.md)|  | 
 **xClient** | **String**| Send 'mobile' to receive tokens in the response body instead of cookies | [optional] 

### Return type

[**AuthLogin200Response**](AuthLogin200Response.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **authRegisterComplete**
> AuthLogin200Response authRegisterComplete(authRegisterCompleteRequest, xClient)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getAuthApi();
final AuthRegisterCompleteRequest authRegisterCompleteRequest = ; // AuthRegisterCompleteRequest | 
final String xClient = xClient_example; // String | Send 'mobile' to receive tokens in the response body instead of cookies

try {
    final response = api.authRegisterComplete(authRegisterCompleteRequest, xClient);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuthApi->authRegisterComplete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **authRegisterCompleteRequest** | [**AuthRegisterCompleteRequest**](AuthRegisterCompleteRequest.md)|  | 
 **xClient** | **String**| Send 'mobile' to receive tokens in the response body instead of cookies | [optional] 

### Return type

[**AuthLogin200Response**](AuthLogin200Response.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **authRegisterStart**
> AuthRegisterStart202Response authRegisterStart(authRegisterStartRequest)

Step 1: email a verification code (always answers 202)

### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getAuthApi();
final AuthRegisterStartRequest authRegisterStartRequest = ; // AuthRegisterStartRequest | 

try {
    final response = api.authRegisterStart(authRegisterStartRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuthApi->authRegisterStart: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **authRegisterStartRequest** | [**AuthRegisterStartRequest**](AuthRegisterStartRequest.md)|  | 

### Return type

[**AuthRegisterStart202Response**](AuthRegisterStart202Response.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **authRegisterVerify**
> AuthRegisterVerify200Response authRegisterVerify(authRegisterVerifyRequest)

Step 2: check the code, get a 15-minute registration token

### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getAuthApi();
final AuthRegisterVerifyRequest authRegisterVerifyRequest = ; // AuthRegisterVerifyRequest | 

try {
    final response = api.authRegisterVerify(authRegisterVerifyRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuthApi->authRegisterVerify: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **authRegisterVerifyRequest** | [**AuthRegisterVerifyRequest**](AuthRegisterVerifyRequest.md)|  | 

### Return type

[**AuthRegisterVerify200Response**](AuthRegisterVerify200Response.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

