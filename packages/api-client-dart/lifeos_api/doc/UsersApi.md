# lifeos_api.api.UsersApi

## Load the API package
```dart
import 'package:lifeos_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**userToolsAdd**](UsersApi.md#usertoolsadd) | **PUT** /api/v1/users/me/tools/{toolId} | 
[**userToolsCancelDataDeletion**](UsersApi.md#usertoolscanceldatadeletion) | **DELETE** /api/v1/users/me/tools/{toolId}/data-deletion | 
[**userToolsList**](UsersApi.md#usertoolslist) | **GET** /api/v1/users/me/tools | 
[**userToolsRemove**](UsersApi.md#usertoolsremove) | **DELETE** /api/v1/users/me/tools/{toolId} | 
[**userToolsRequestDataDeletion**](UsersApi.md#usertoolsrequestdatadeletion) | **POST** /api/v1/users/me/tools/{toolId}/data-deletion | 
[**usersDeleteMe**](UsersApi.md#usersdeleteme) | **DELETE** /api/v1/users/me | Permanently delete the account and all of its data
[**usersExportMe**](UsersApi.md#usersexportme) | **GET** /api/v1/users/me/export | Download everything stored about the signed-in user as JSON
[**usersUpdateMe**](UsersApi.md#usersupdateme) | **PATCH** /api/v1/users/me | Update the signed-in user&#39;s profile and preferences


# **userToolsAdd**
> UserToolsList200ResponseToolsInner userToolsAdd(toolId)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getUsersApi();
final String toolId = toolId_example; // String | 

try {
    final response = api.userToolsAdd(toolId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UsersApi->userToolsAdd: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **toolId** | **String**|  | 

### Return type

[**UserToolsList200ResponseToolsInner**](UserToolsList200ResponseToolsInner.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userToolsCancelDataDeletion**
> userToolsCancelDataDeletion(toolId)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getUsersApi();
final String toolId = toolId_example; // String | 

try {
    api.userToolsCancelDataDeletion(toolId);
} catch on DioException (e) {
    print('Exception when calling UsersApi->userToolsCancelDataDeletion: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **toolId** | **String**|  | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userToolsList**
> UserToolsList200Response userToolsList(includeRemoved)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getUsersApi();
final String includeRemoved = includeRemoved_example; // String | 

try {
    final response = api.userToolsList(includeRemoved);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UsersApi->userToolsList: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **includeRemoved** | **String**|  | [optional] 

### Return type

[**UserToolsList200Response**](UserToolsList200Response.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userToolsRemove**
> userToolsRemove(toolId)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getUsersApi();
final String toolId = toolId_example; // String | 

try {
    api.userToolsRemove(toolId);
} catch on DioException (e) {
    print('Exception when calling UsersApi->userToolsRemove: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **toolId** | **String**|  | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userToolsRequestDataDeletion**
> UserToolsList200ResponseToolsInner userToolsRequestDataDeletion(toolId)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getUsersApi();
final String toolId = toolId_example; // String | 

try {
    final response = api.userToolsRequestDataDeletion(toolId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UsersApi->userToolsRequestDataDeletion: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **toolId** | **String**|  | 

### Return type

[**UserToolsList200ResponseToolsInner**](UserToolsList200ResponseToolsInner.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **usersDeleteMe**
> usersDeleteMe(usersDeleteMeRequest)

Permanently delete the account and all of its data

### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getUsersApi();
final UsersDeleteMeRequest usersDeleteMeRequest = ; // UsersDeleteMeRequest | 

try {
    api.usersDeleteMe(usersDeleteMeRequest);
} catch on DioException (e) {
    print('Exception when calling UsersApi->usersDeleteMe: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **usersDeleteMeRequest** | [**UsersDeleteMeRequest**](UsersDeleteMeRequest.md)|  | 

### Return type

void (empty response body)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **usersExportMe**
> UsersExportMe200Response usersExportMe()

Download everything stored about the signed-in user as JSON

### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getUsersApi();

try {
    final response = api.usersExportMe();
    print(response);
} catch on DioException (e) {
    print('Exception when calling UsersApi->usersExportMe: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**UsersExportMe200Response**](UsersExportMe200Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **usersUpdateMe**
> AuthLogin200ResponseUser usersUpdateMe(usersUpdateMeRequest)

Update the signed-in user's profile and preferences

### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getUsersApi();
final UsersUpdateMeRequest usersUpdateMeRequest = ; // UsersUpdateMeRequest | 

try {
    final response = api.usersUpdateMe(usersUpdateMeRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UsersApi->usersUpdateMe: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **usersUpdateMeRequest** | [**UsersUpdateMeRequest**](UsersUpdateMeRequest.md)|  | 

### Return type

[**AuthLogin200ResponseUser**](AuthLogin200ResponseUser.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

