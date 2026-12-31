# lifeos_api.api.FeedbackApi

## Load the API package
```dart
import 'package:lifeos_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**feedbackCreate**](FeedbackApi.md#feedbackcreate) | **POST** /api/v1/feedback | Send feedback about the app (beta)


# **feedbackCreate**
> FeedbackCreate201Response feedbackCreate(feedbackCreateRequest)

Send feedback about the app (beta)

### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getFeedbackApi();
final FeedbackCreateRequest feedbackCreateRequest = ; // FeedbackCreateRequest | 

try {
    final response = api.feedbackCreate(feedbackCreateRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling FeedbackApi->feedbackCreate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **feedbackCreateRequest** | [**FeedbackCreateRequest**](FeedbackCreateRequest.md)|  | 

### Return type

[**FeedbackCreate201Response**](FeedbackCreate201Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

