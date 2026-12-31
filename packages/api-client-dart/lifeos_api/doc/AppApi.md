# lifeos_api.api.AppApi

## Load the API package
```dart
import 'package:lifeos_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**appGetHello**](AppApi.md#appgethello) | **GET** /api/v1 | 


# **appGetHello**
> appGetHello()



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getAppApi();

try {
    api.appGetHello();
} catch on DioException (e) {
    print('Exception when calling AppApi->appGetHello: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

