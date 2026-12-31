# lifeos_api.api.TasksApi

## Load the API package
```dart
import 'package:lifeos_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**habitsCheckin**](TasksApi.md#habitscheckin) | **POST** /api/v1/tasks/habits/{id}/checkins | 
[**habitsCreate**](TasksApi.md#habitscreate) | **POST** /api/v1/tasks/habits | 
[**habitsList**](TasksApi.md#habitslist) | **GET** /api/v1/tasks/habits | 
[**habitsRemove**](TasksApi.md#habitsremove) | **DELETE** /api/v1/tasks/habits/{id} | 
[**habitsUpdate**](TasksApi.md#habitsupdate) | **PATCH** /api/v1/tasks/habits/{id} | 
[**labelsCreate**](TasksApi.md#labelscreate) | **POST** /api/v1/tasks/labels | 
[**labelsList**](TasksApi.md#labelslist) | **GET** /api/v1/tasks/labels | 
[**labelsRemove**](TasksApi.md#labelsremove) | **DELETE** /api/v1/tasks/labels/{id} | 
[**labelsUpdate**](TasksApi.md#labelsupdate) | **PATCH** /api/v1/tasks/labels/{id} | 
[**projectsCreate**](TasksApi.md#projectscreate) | **POST** /api/v1/tasks/projects | 
[**projectsList**](TasksApi.md#projectslist) | **GET** /api/v1/tasks/projects | 
[**projectsRemove**](TasksApi.md#projectsremove) | **DELETE** /api/v1/tasks/projects/{id} | 
[**projectsUpdate**](TasksApi.md#projectsupdate) | **PATCH** /api/v1/tasks/projects/{id} | 
[**taskSettingsGet**](TasksApi.md#tasksettingsget) | **GET** /api/v1/tasks/settings | 
[**taskSettingsUpdate**](TasksApi.md#tasksettingsupdate) | **PUT** /api/v1/tasks/settings | 
[**tasksCreate**](TasksApi.md#taskscreate) | **POST** /api/v1/tasks/items | 
[**tasksList**](TasksApi.md#taskslist) | **GET** /api/v1/tasks/items | 
[**tasksRemove**](TasksApi.md#tasksremove) | **DELETE** /api/v1/tasks/items/{id} | 
[**tasksSubtasks**](TasksApi.md#taskssubtasks) | **GET** /api/v1/tasks/items/{id}/subtasks | 
[**tasksUpdate**](TasksApi.md#tasksupdate) | **PATCH** /api/v1/tasks/items/{id} | 


# **habitsCheckin**
> habitsCheckin(id, habitsCheckinRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTasksApi();
final String id = id_example; // String | 
final HabitsCheckinRequest habitsCheckinRequest = ; // HabitsCheckinRequest | 

try {
    api.habitsCheckin(id, habitsCheckinRequest);
} catch on DioException (e) {
    print('Exception when calling TasksApi->habitsCheckin: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **habitsCheckinRequest** | [**HabitsCheckinRequest**](HabitsCheckinRequest.md)|  | 

### Return type

void (empty response body)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **habitsCreate**
> HabitsList200ResponseHabitsInner habitsCreate(habitsCreateRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTasksApi();
final HabitsCreateRequest habitsCreateRequest = ; // HabitsCreateRequest | 

try {
    final response = api.habitsCreate(habitsCreateRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling TasksApi->habitsCreate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **habitsCreateRequest** | [**HabitsCreateRequest**](HabitsCreateRequest.md)|  | 

### Return type

[**HabitsList200ResponseHabitsInner**](HabitsList200ResponseHabitsInner.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **habitsList**
> HabitsList200Response habitsList()



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTasksApi();

try {
    final response = api.habitsList();
    print(response);
} catch on DioException (e) {
    print('Exception when calling TasksApi->habitsList: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**HabitsList200Response**](HabitsList200Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **habitsRemove**
> habitsRemove(id)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTasksApi();
final String id = id_example; // String | 

try {
    api.habitsRemove(id);
} catch on DioException (e) {
    print('Exception when calling TasksApi->habitsRemove: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

void (empty response body)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **habitsUpdate**
> HabitsList200ResponseHabitsInner habitsUpdate(id, habitsUpdateRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTasksApi();
final String id = id_example; // String | 
final HabitsUpdateRequest habitsUpdateRequest = ; // HabitsUpdateRequest | 

try {
    final response = api.habitsUpdate(id, habitsUpdateRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling TasksApi->habitsUpdate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **habitsUpdateRequest** | [**HabitsUpdateRequest**](HabitsUpdateRequest.md)|  | 

### Return type

[**HabitsList200ResponseHabitsInner**](HabitsList200ResponseHabitsInner.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **labelsCreate**
> LabelsList200ResponseLabelsInner labelsCreate(labelsCreateRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTasksApi();
final LabelsCreateRequest labelsCreateRequest = ; // LabelsCreateRequest | 

try {
    final response = api.labelsCreate(labelsCreateRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling TasksApi->labelsCreate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **labelsCreateRequest** | [**LabelsCreateRequest**](LabelsCreateRequest.md)|  | 

### Return type

[**LabelsList200ResponseLabelsInner**](LabelsList200ResponseLabelsInner.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **labelsList**
> LabelsList200Response labelsList()



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTasksApi();

try {
    final response = api.labelsList();
    print(response);
} catch on DioException (e) {
    print('Exception when calling TasksApi->labelsList: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**LabelsList200Response**](LabelsList200Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **labelsRemove**
> labelsRemove(id)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTasksApi();
final String id = id_example; // String | 

try {
    api.labelsRemove(id);
} catch on DioException (e) {
    print('Exception when calling TasksApi->labelsRemove: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

void (empty response body)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **labelsUpdate**
> LabelsList200ResponseLabelsInner labelsUpdate(id, labelsUpdateRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTasksApi();
final String id = id_example; // String | 
final LabelsUpdateRequest labelsUpdateRequest = ; // LabelsUpdateRequest | 

try {
    final response = api.labelsUpdate(id, labelsUpdateRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling TasksApi->labelsUpdate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **labelsUpdateRequest** | [**LabelsUpdateRequest**](LabelsUpdateRequest.md)|  | 

### Return type

[**LabelsList200ResponseLabelsInner**](LabelsList200ResponseLabelsInner.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **projectsCreate**
> ProjectsList200ResponseProjectsInner projectsCreate(projectsCreateRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTasksApi();
final ProjectsCreateRequest projectsCreateRequest = ; // ProjectsCreateRequest | 

try {
    final response = api.projectsCreate(projectsCreateRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling TasksApi->projectsCreate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **projectsCreateRequest** | [**ProjectsCreateRequest**](ProjectsCreateRequest.md)|  | 

### Return type

[**ProjectsList200ResponseProjectsInner**](ProjectsList200ResponseProjectsInner.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **projectsList**
> ProjectsList200Response projectsList()



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTasksApi();

try {
    final response = api.projectsList();
    print(response);
} catch on DioException (e) {
    print('Exception when calling TasksApi->projectsList: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**ProjectsList200Response**](ProjectsList200Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **projectsRemove**
> projectsRemove(id)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTasksApi();
final String id = id_example; // String | 

try {
    api.projectsRemove(id);
} catch on DioException (e) {
    print('Exception when calling TasksApi->projectsRemove: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

void (empty response body)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **projectsUpdate**
> ProjectsList200ResponseProjectsInner projectsUpdate(id, projectsUpdateRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTasksApi();
final String id = id_example; // String | 
final ProjectsUpdateRequest projectsUpdateRequest = ; // ProjectsUpdateRequest | 

try {
    final response = api.projectsUpdate(id, projectsUpdateRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling TasksApi->projectsUpdate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **projectsUpdateRequest** | [**ProjectsUpdateRequest**](ProjectsUpdateRequest.md)|  | 

### Return type

[**ProjectsList200ResponseProjectsInner**](ProjectsList200ResponseProjectsInner.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **taskSettingsGet**
> TaskSettingsGet200Response taskSettingsGet()



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTasksApi();

try {
    final response = api.taskSettingsGet();
    print(response);
} catch on DioException (e) {
    print('Exception when calling TasksApi->taskSettingsGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**TaskSettingsGet200Response**](TaskSettingsGet200Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **taskSettingsUpdate**
> TaskSettingsGet200Response taskSettingsUpdate(taskSettingsGet200Response)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTasksApi();
final TaskSettingsGet200Response taskSettingsGet200Response = ; // TaskSettingsGet200Response | 

try {
    final response = api.taskSettingsUpdate(taskSettingsGet200Response);
    print(response);
} catch on DioException (e) {
    print('Exception when calling TasksApi->taskSettingsUpdate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **taskSettingsGet200Response** | [**TaskSettingsGet200Response**](TaskSettingsGet200Response.md)|  | 

### Return type

[**TaskSettingsGet200Response**](TaskSettingsGet200Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tasksCreate**
> TasksList200ResponseTasksInner tasksCreate(tasksCreateRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTasksApi();
final TasksCreateRequest tasksCreateRequest = ; // TasksCreateRequest | 

try {
    final response = api.tasksCreate(tasksCreateRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling TasksApi->tasksCreate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **tasksCreateRequest** | [**TasksCreateRequest**](TasksCreateRequest.md)|  | 

### Return type

[**TasksList200ResponseTasksInner**](TasksList200ResponseTasksInner.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tasksList**
> TasksList200Response tasksList(status, labelId, projectId)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTasksApi();
final String status = status_example; // String | 
final JsonObject labelId = ; // JsonObject | 
final JsonObject projectId = ; // JsonObject | 

try {
    final response = api.tasksList(status, labelId, projectId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling TasksApi->tasksList: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | **String**|  | [optional] 
 **labelId** | [**JsonObject**](.md)|  | [optional] 
 **projectId** | [**JsonObject**](.md)|  | [optional] 

### Return type

[**TasksList200Response**](TasksList200Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tasksRemove**
> tasksRemove(id)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTasksApi();
final String id = id_example; // String | 

try {
    api.tasksRemove(id);
} catch on DioException (e) {
    print('Exception when calling TasksApi->tasksRemove: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

void (empty response body)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tasksSubtasks**
> TasksList200Response tasksSubtasks(id)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTasksApi();
final String id = id_example; // String | 

try {
    final response = api.tasksSubtasks(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling TasksApi->tasksSubtasks: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**TasksList200Response**](TasksList200Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tasksUpdate**
> TasksList200ResponseTasksInner tasksUpdate(id, tasksUpdateRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTasksApi();
final String id = id_example; // String | 
final TasksUpdateRequest tasksUpdateRequest = ; // TasksUpdateRequest | 

try {
    final response = api.tasksUpdate(id, tasksUpdateRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling TasksApi->tasksUpdate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **tasksUpdateRequest** | [**TasksUpdateRequest**](TasksUpdateRequest.md)|  | 

### Return type

[**TasksList200ResponseTasksInner**](TasksList200ResponseTasksInner.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

