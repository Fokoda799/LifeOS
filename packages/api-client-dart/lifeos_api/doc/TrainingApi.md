# lifeos_api.api.TrainingApi

## Load the API package
```dart
import 'package:lifeos_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**bodyGetGoals**](TrainingApi.md#bodygetgoals) | **GET** /api/v1/training/goals | 
[**bodyList**](TrainingApi.md#bodylist) | **GET** /api/v1/training/body | 
[**bodyRemove**](TrainingApi.md#bodyremove) | **DELETE** /api/v1/training/body/{id} | 
[**bodySave**](TrainingApi.md#bodysave) | **POST** /api/v1/training/body | 
[**bodySaveGoals**](TrainingApi.md#bodysavegoals) | **PUT** /api/v1/training/goals | 
[**exercisesAddFromCatalog**](TrainingApi.md#exercisesaddfromcatalog) | **POST** /api/v1/training/exercises/catalog | 
[**exercisesCreate**](TrainingApi.md#exercisescreate) | **POST** /api/v1/training/exercises | 
[**exercisesList**](TrainingApi.md#exerciseslist) | **GET** /api/v1/training/exercises | 
[**exercisesUpdate**](TrainingApi.md#exercisesupdate) | **PATCH** /api/v1/training/exercises/{id} | 
[**footballCreate**](TrainingApi.md#footballcreate) | **POST** /api/v1/training/football | 
[**footballList**](TrainingApi.md#footballlist) | **GET** /api/v1/training/football | 
[**footballRemove**](TrainingApi.md#footballremove) | **DELETE** /api/v1/training/football/{id} | 
[**footballUpdate**](TrainingApi.md#footballupdate) | **PATCH** /api/v1/training/football/{id} | 
[**progressGet**](TrainingApi.md#progressget) | **GET** /api/v1/training/progress | 
[**sessionsActive**](TrainingApi.md#sessionsactive) | **GET** /api/v1/training/sessions/active | 
[**sessionsAddExercise**](TrainingApi.md#sessionsaddexercise) | **POST** /api/v1/training/sessions/{id}/exercises | 
[**sessionsAddSet**](TrainingApi.md#sessionsaddset) | **POST** /api/v1/training/sessions/{id}/exercises/{exerciseId}/sets | 
[**sessionsGet**](TrainingApi.md#sessionsget) | **GET** /api/v1/training/sessions/{id} | 
[**sessionsList**](TrainingApi.md#sessionslist) | **GET** /api/v1/training/sessions | 
[**sessionsRemove**](TrainingApi.md#sessionsremove) | **DELETE** /api/v1/training/sessions/{id} | 
[**sessionsRemoveExercise**](TrainingApi.md#sessionsremoveexercise) | **DELETE** /api/v1/training/sessions/{id}/exercises/{exerciseId} | 
[**sessionsRemoveSet**](TrainingApi.md#sessionsremoveset) | **DELETE** /api/v1/training/sessions/{id}/sets/{setId} | 
[**sessionsStart**](TrainingApi.md#sessionsstart) | **POST** /api/v1/training/sessions | 
[**sessionsUpdate**](TrainingApi.md#sessionsupdate) | **PATCH** /api/v1/training/sessions/{id} | 
[**sessionsUpdateSet**](TrainingApi.md#sessionsupdateset) | **PATCH** /api/v1/training/sessions/{id}/sets/{setId} | 
[**templatesCreate**](TrainingApi.md#templatescreate) | **POST** /api/v1/training/templates | 
[**templatesList**](TrainingApi.md#templateslist) | **GET** /api/v1/training/templates | 
[**templatesRemove**](TrainingApi.md#templatesremove) | **DELETE** /api/v1/training/templates/{id} | 
[**templatesUpdate**](TrainingApi.md#templatesupdate) | **PATCH** /api/v1/training/templates/{id} | 


# **bodyGetGoals**
> BodyGetGoals200Response bodyGetGoals()



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTrainingApi();

try {
    final response = api.bodyGetGoals();
    print(response);
} catch on DioException (e) {
    print('Exception when calling TrainingApi->bodyGetGoals: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**BodyGetGoals200Response**](BodyGetGoals200Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **bodyList**
> BodyList200Response bodyList()



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTrainingApi();

try {
    final response = api.bodyList();
    print(response);
} catch on DioException (e) {
    print('Exception when calling TrainingApi->bodyList: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**BodyList200Response**](BodyList200Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **bodyRemove**
> bodyRemove(id)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTrainingApi();
final String id = id_example; // String | 

try {
    api.bodyRemove(id);
} catch on DioException (e) {
    print('Exception when calling TrainingApi->bodyRemove: $e\n');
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

# **bodySave**
> BodyList200ResponseEntriesInner bodySave(bodySaveRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTrainingApi();
final BodySaveRequest bodySaveRequest = ; // BodySaveRequest | 

try {
    final response = api.bodySave(bodySaveRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling TrainingApi->bodySave: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bodySaveRequest** | [**BodySaveRequest**](BodySaveRequest.md)|  | 

### Return type

[**BodyList200ResponseEntriesInner**](BodyList200ResponseEntriesInner.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **bodySaveGoals**
> BodyGetGoals200Response bodySaveGoals(bodyGetGoals200Response)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTrainingApi();
final BodyGetGoals200Response bodyGetGoals200Response = ; // BodyGetGoals200Response | 

try {
    final response = api.bodySaveGoals(bodyGetGoals200Response);
    print(response);
} catch on DioException (e) {
    print('Exception when calling TrainingApi->bodySaveGoals: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bodyGetGoals200Response** | [**BodyGetGoals200Response**](BodyGetGoals200Response.md)|  | 

### Return type

[**BodyGetGoals200Response**](BodyGetGoals200Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **exercisesAddFromCatalog**
> ExercisesList200Response exercisesAddFromCatalog(exercisesAddFromCatalogRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTrainingApi();
final ExercisesAddFromCatalogRequest exercisesAddFromCatalogRequest = ; // ExercisesAddFromCatalogRequest | 

try {
    final response = api.exercisesAddFromCatalog(exercisesAddFromCatalogRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling TrainingApi->exercisesAddFromCatalog: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **exercisesAddFromCatalogRequest** | [**ExercisesAddFromCatalogRequest**](ExercisesAddFromCatalogRequest.md)|  | 

### Return type

[**ExercisesList200Response**](ExercisesList200Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **exercisesCreate**
> ExercisesList200ResponseExercisesInner exercisesCreate(exercisesCreateRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTrainingApi();
final ExercisesCreateRequest exercisesCreateRequest = ; // ExercisesCreateRequest | 

try {
    final response = api.exercisesCreate(exercisesCreateRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling TrainingApi->exercisesCreate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **exercisesCreateRequest** | [**ExercisesCreateRequest**](ExercisesCreateRequest.md)|  | 

### Return type

[**ExercisesList200ResponseExercisesInner**](ExercisesList200ResponseExercisesInner.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **exercisesList**
> ExercisesList200Response exercisesList()



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTrainingApi();

try {
    final response = api.exercisesList();
    print(response);
} catch on DioException (e) {
    print('Exception when calling TrainingApi->exercisesList: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**ExercisesList200Response**](ExercisesList200Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **exercisesUpdate**
> ExercisesList200ResponseExercisesInner exercisesUpdate(id, exercisesUpdateRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTrainingApi();
final String id = id_example; // String | 
final ExercisesUpdateRequest exercisesUpdateRequest = ; // ExercisesUpdateRequest | 

try {
    final response = api.exercisesUpdate(id, exercisesUpdateRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling TrainingApi->exercisesUpdate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **exercisesUpdateRequest** | [**ExercisesUpdateRequest**](ExercisesUpdateRequest.md)|  | 

### Return type

[**ExercisesList200ResponseExercisesInner**](ExercisesList200ResponseExercisesInner.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **footballCreate**
> FootballList200ResponseEntriesInner footballCreate(footballCreateRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTrainingApi();
final FootballCreateRequest footballCreateRequest = ; // FootballCreateRequest | 

try {
    final response = api.footballCreate(footballCreateRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling TrainingApi->footballCreate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **footballCreateRequest** | [**FootballCreateRequest**](FootballCreateRequest.md)|  | 

### Return type

[**FootballList200ResponseEntriesInner**](FootballList200ResponseEntriesInner.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **footballList**
> FootballList200Response footballList()



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTrainingApi();

try {
    final response = api.footballList();
    print(response);
} catch on DioException (e) {
    print('Exception when calling TrainingApi->footballList: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**FootballList200Response**](FootballList200Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **footballRemove**
> footballRemove(id)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTrainingApi();
final String id = id_example; // String | 

try {
    api.footballRemove(id);
} catch on DioException (e) {
    print('Exception when calling TrainingApi->footballRemove: $e\n');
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

# **footballUpdate**
> FootballList200ResponseEntriesInner footballUpdate(id, footballUpdateRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTrainingApi();
final String id = id_example; // String | 
final FootballUpdateRequest footballUpdateRequest = ; // FootballUpdateRequest | 

try {
    final response = api.footballUpdate(id, footballUpdateRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling TrainingApi->footballUpdate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **footballUpdateRequest** | [**FootballUpdateRequest**](FootballUpdateRequest.md)|  | 

### Return type

[**FootballList200ResponseEntriesInner**](FootballList200ResponseEntriesInner.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **progressGet**
> ProgressGet200Response progressGet()



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTrainingApi();

try {
    final response = api.progressGet();
    print(response);
} catch on DioException (e) {
    print('Exception when calling TrainingApi->progressGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**ProgressGet200Response**](ProgressGet200Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sessionsActive**
> sessionsActive()



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTrainingApi();

try {
    api.sessionsActive();
} catch on DioException (e) {
    print('Exception when calling TrainingApi->sessionsActive: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

void (empty response body)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sessionsAddExercise**
> SessionsStart201Response sessionsAddExercise(id, sessionsAddExerciseRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTrainingApi();
final String id = id_example; // String | 
final SessionsAddExerciseRequest sessionsAddExerciseRequest = ; // SessionsAddExerciseRequest | 

try {
    final response = api.sessionsAddExercise(id, sessionsAddExerciseRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling TrainingApi->sessionsAddExercise: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **sessionsAddExerciseRequest** | [**SessionsAddExerciseRequest**](SessionsAddExerciseRequest.md)|  | 

### Return type

[**SessionsStart201Response**](SessionsStart201Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sessionsAddSet**
> SessionsStart201Response sessionsAddSet(id, exerciseId, sessionsAddSetRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTrainingApi();
final String id = id_example; // String | 
final String exerciseId = exerciseId_example; // String | 
final SessionsAddSetRequest sessionsAddSetRequest = ; // SessionsAddSetRequest | 

try {
    final response = api.sessionsAddSet(id, exerciseId, sessionsAddSetRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling TrainingApi->sessionsAddSet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **exerciseId** | **String**|  | 
 **sessionsAddSetRequest** | [**SessionsAddSetRequest**](SessionsAddSetRequest.md)|  | 

### Return type

[**SessionsStart201Response**](SessionsStart201Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sessionsGet**
> SessionsStart201Response sessionsGet(id)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTrainingApi();
final String id = id_example; // String | 

try {
    final response = api.sessionsGet(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling TrainingApi->sessionsGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**SessionsStart201Response**](SessionsStart201Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sessionsList**
> SessionsList200Response sessionsList()



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTrainingApi();

try {
    final response = api.sessionsList();
    print(response);
} catch on DioException (e) {
    print('Exception when calling TrainingApi->sessionsList: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**SessionsList200Response**](SessionsList200Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sessionsRemove**
> sessionsRemove(id)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTrainingApi();
final String id = id_example; // String | 

try {
    api.sessionsRemove(id);
} catch on DioException (e) {
    print('Exception when calling TrainingApi->sessionsRemove: $e\n');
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

# **sessionsRemoveExercise**
> SessionsStart201Response sessionsRemoveExercise(id, exerciseId)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTrainingApi();
final String id = id_example; // String | 
final String exerciseId = exerciseId_example; // String | 

try {
    final response = api.sessionsRemoveExercise(id, exerciseId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling TrainingApi->sessionsRemoveExercise: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **exerciseId** | **String**|  | 

### Return type

[**SessionsStart201Response**](SessionsStart201Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sessionsRemoveSet**
> SessionsStart201Response sessionsRemoveSet(id, setId)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTrainingApi();
final String id = id_example; // String | 
final String setId = setId_example; // String | 

try {
    final response = api.sessionsRemoveSet(id, setId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling TrainingApi->sessionsRemoveSet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **setId** | **String**|  | 

### Return type

[**SessionsStart201Response**](SessionsStart201Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sessionsStart**
> SessionsStart201Response sessionsStart(sessionsStartRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTrainingApi();
final SessionsStartRequest sessionsStartRequest = ; // SessionsStartRequest | 

try {
    final response = api.sessionsStart(sessionsStartRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling TrainingApi->sessionsStart: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **sessionsStartRequest** | [**SessionsStartRequest**](SessionsStartRequest.md)|  | 

### Return type

[**SessionsStart201Response**](SessionsStart201Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sessionsUpdate**
> SessionsStart201Response sessionsUpdate(id, sessionsUpdateRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTrainingApi();
final String id = id_example; // String | 
final SessionsUpdateRequest sessionsUpdateRequest = ; // SessionsUpdateRequest | 

try {
    final response = api.sessionsUpdate(id, sessionsUpdateRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling TrainingApi->sessionsUpdate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **sessionsUpdateRequest** | [**SessionsUpdateRequest**](SessionsUpdateRequest.md)|  | 

### Return type

[**SessionsStart201Response**](SessionsStart201Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sessionsUpdateSet**
> SessionsStart201Response sessionsUpdateSet(id, setId, sessionsAddSetRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTrainingApi();
final String id = id_example; // String | 
final String setId = setId_example; // String | 
final SessionsAddSetRequest sessionsAddSetRequest = ; // SessionsAddSetRequest | 

try {
    final response = api.sessionsUpdateSet(id, setId, sessionsAddSetRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling TrainingApi->sessionsUpdateSet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **setId** | **String**|  | 
 **sessionsAddSetRequest** | [**SessionsAddSetRequest**](SessionsAddSetRequest.md)|  | 

### Return type

[**SessionsStart201Response**](SessionsStart201Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **templatesCreate**
> TemplatesList200ResponseTemplatesInner templatesCreate(templatesCreateRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTrainingApi();
final TemplatesCreateRequest templatesCreateRequest = ; // TemplatesCreateRequest | 

try {
    final response = api.templatesCreate(templatesCreateRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling TrainingApi->templatesCreate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **templatesCreateRequest** | [**TemplatesCreateRequest**](TemplatesCreateRequest.md)|  | 

### Return type

[**TemplatesList200ResponseTemplatesInner**](TemplatesList200ResponseTemplatesInner.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **templatesList**
> TemplatesList200Response templatesList()



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTrainingApi();

try {
    final response = api.templatesList();
    print(response);
} catch on DioException (e) {
    print('Exception when calling TrainingApi->templatesList: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**TemplatesList200Response**](TemplatesList200Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **templatesRemove**
> templatesRemove(id)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTrainingApi();
final String id = id_example; // String | 

try {
    api.templatesRemove(id);
} catch on DioException (e) {
    print('Exception when calling TrainingApi->templatesRemove: $e\n');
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

# **templatesUpdate**
> TemplatesList200ResponseTemplatesInner templatesUpdate(id, templatesUpdateRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getTrainingApi();
final String id = id_example; // String | 
final TemplatesUpdateRequest templatesUpdateRequest = ; // TemplatesUpdateRequest | 

try {
    final response = api.templatesUpdate(id, templatesUpdateRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling TrainingApi->templatesUpdate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **templatesUpdateRequest** | [**TemplatesUpdateRequest**](TemplatesUpdateRequest.md)|  | 

### Return type

[**TemplatesList200ResponseTemplatesInner**](TemplatesList200ResponseTemplatesInner.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

