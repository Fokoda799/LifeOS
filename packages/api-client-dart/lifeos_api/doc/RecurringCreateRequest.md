# lifeos_api.model.RecurringCreateRequest

## Load the model package
```dart
import 'package:lifeos_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**type** | **String** |  | 
**amount** | **String** |  | 
**accountId** | **String** | Source account | 
**categoryId** | **String** |  | 
**frequency** | **String** |  | 
**interval** | **int** |  | [optional] [default to 1]
**startsOn** | [**Date**](Date.md) |  | 
**endsOn** | [**Date**](Date.md) |  | [optional] 
**note** | **String** |  | [optional] 
**toAccountId** | **String** | Destination account, in the same currency | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


