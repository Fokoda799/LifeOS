# lifeos_api.api.MoneyApi

## Load the API package
```dart
import 'package:lifeos_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**accountsCreate**](MoneyApi.md#accountscreate) | **POST** /api/v1/money/accounts | 
[**accountsGet**](MoneyApi.md#accountsget) | **GET** /api/v1/money/accounts/{id} | 
[**accountsList**](MoneyApi.md#accountslist) | **GET** /api/v1/money/accounts | 
[**accountsRemove**](MoneyApi.md#accountsremove) | **DELETE** /api/v1/money/accounts/{id} | 
[**accountsUpdate**](MoneyApi.md#accountsupdate) | **PATCH** /api/v1/money/accounts/{id} | 
[**backupExport**](MoneyApi.md#backupexport) | **GET** /api/v1/money/backup | 
[**backupRestore**](MoneyApi.md#backuprestore) | **POST** /api/v1/money/backup/restore | 
[**budgetsHistory**](MoneyApi.md#budgetshistory) | **GET** /api/v1/money/budgets/history | 
[**budgetsList**](MoneyApi.md#budgetslist) | **GET** /api/v1/money/budgets | 
[**budgetsRemove**](MoneyApi.md#budgetsremove) | **DELETE** /api/v1/money/budgets/{id} | 
[**budgetsSet**](MoneyApi.md#budgetsset) | **PUT** /api/v1/money/budgets | 
[**categoriesCreate**](MoneyApi.md#categoriescreate) | **POST** /api/v1/money/categories | 
[**categoriesList**](MoneyApi.md#categorieslist) | **GET** /api/v1/money/categories | 
[**categoriesRemove**](MoneyApi.md#categoriesremove) | **DELETE** /api/v1/money/categories/{id} | 
[**categoriesUpdate**](MoneyApi.md#categoriesupdate) | **PATCH** /api/v1/money/categories/{id} | 
[**goalsAddContribution**](MoneyApi.md#goalsaddcontribution) | **POST** /api/v1/money/goals/{id}/contributions | 
[**goalsContributions**](MoneyApi.md#goalscontributions) | **GET** /api/v1/money/goals/{id}/contributions | 
[**goalsCreate**](MoneyApi.md#goalscreate) | **POST** /api/v1/money/goals | 
[**goalsGet**](MoneyApi.md#goalsget) | **GET** /api/v1/money/goals/{id} | 
[**goalsList**](MoneyApi.md#goalslist) | **GET** /api/v1/money/goals | 
[**goalsRemove**](MoneyApi.md#goalsremove) | **DELETE** /api/v1/money/goals/{id} | 
[**goalsRemoveContribution**](MoneyApi.md#goalsremovecontribution) | **DELETE** /api/v1/money/goals/{id}/contributions/{contributionId} | 
[**goalsUpdate**](MoneyApi.md#goalsupdate) | **PATCH** /api/v1/money/goals/{id} | 
[**ratesList**](MoneyApi.md#rateslist) | **GET** /api/v1/money/rates | 
[**ratesRemove**](MoneyApi.md#ratesremove) | **DELETE** /api/v1/money/rates/{currency} | 
[**ratesSet**](MoneyApi.md#ratesset) | **PUT** /api/v1/money/rates/{currency} | 
[**recurringCreate**](MoneyApi.md#recurringcreate) | **POST** /api/v1/money/recurring | 
[**recurringList**](MoneyApi.md#recurringlist) | **GET** /api/v1/money/recurring | 
[**recurringRemove**](MoneyApi.md#recurringremove) | **DELETE** /api/v1/money/recurring/{id} | 
[**recurringRun**](MoneyApi.md#recurringrun) | **POST** /api/v1/money/recurring/run | 
[**recurringUpdate**](MoneyApi.md#recurringupdate) | **PATCH** /api/v1/money/recurring/{id} | 
[**reportsCategories**](MoneyApi.md#reportscategories) | **GET** /api/v1/money/reports/categories | 
[**reportsMonthly**](MoneyApi.md#reportsmonthly) | **GET** /api/v1/money/reports/monthly | 
[**transactionsCreate**](MoneyApi.md#transactionscreate) | **POST** /api/v1/money/transactions | 
[**transactionsGet**](MoneyApi.md#transactionsget) | **GET** /api/v1/money/transactions/{id} | 
[**transactionsList**](MoneyApi.md#transactionslist) | **GET** /api/v1/money/transactions | 
[**transactionsRemove**](MoneyApi.md#transactionsremove) | **DELETE** /api/v1/money/transactions/{id} | 
[**transactionsSpending**](MoneyApi.md#transactionsspending) | **GET** /api/v1/money/transactions/spending | 
[**transactionsSummary**](MoneyApi.md#transactionssummary) | **GET** /api/v1/money/transactions/summary | 
[**transactionsUpdate**](MoneyApi.md#transactionsupdate) | **PATCH** /api/v1/money/transactions/{id} | 


# **accountsCreate**
> AccountsList200ResponseAccountsInner accountsCreate(accountsCreateRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final AccountsCreateRequest accountsCreateRequest = ; // AccountsCreateRequest | 

try {
    final response = api.accountsCreate(accountsCreateRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->accountsCreate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **accountsCreateRequest** | [**AccountsCreateRequest**](AccountsCreateRequest.md)|  | 

### Return type

[**AccountsList200ResponseAccountsInner**](AccountsList200ResponseAccountsInner.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountsGet**
> AccountsList200ResponseAccountsInner accountsGet(id)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final String id = id_example; // String | 

try {
    final response = api.accountsGet(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->accountsGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**AccountsList200ResponseAccountsInner**](AccountsList200ResponseAccountsInner.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountsList**
> AccountsList200Response accountsList(includeArchived)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final String includeArchived = includeArchived_example; // String | 

try {
    final response = api.accountsList(includeArchived);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->accountsList: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **includeArchived** | **String**|  | [optional] 

### Return type

[**AccountsList200Response**](AccountsList200Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountsRemove**
> accountsRemove(id)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final String id = id_example; // String | 

try {
    api.accountsRemove(id);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->accountsRemove: $e\n');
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

# **accountsUpdate**
> AccountsList200ResponseAccountsInner accountsUpdate(id, accountsUpdateRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final String id = id_example; // String | 
final AccountsUpdateRequest accountsUpdateRequest = ; // AccountsUpdateRequest | 

try {
    final response = api.accountsUpdate(id, accountsUpdateRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->accountsUpdate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **accountsUpdateRequest** | [**AccountsUpdateRequest**](AccountsUpdateRequest.md)|  | 

### Return type

[**AccountsList200ResponseAccountsInner**](AccountsList200ResponseAccountsInner.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **backupExport**
> BackupExport200Response backupExport()



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();

try {
    final response = api.backupExport();
    print(response);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->backupExport: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**BackupExport200Response**](BackupExport200Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **backupRestore**
> BackupRestore200Response backupRestore(backupRestoreRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final BackupRestoreRequest backupRestoreRequest = ; // BackupRestoreRequest | 

try {
    final response = api.backupRestore(backupRestoreRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->backupRestore: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **backupRestoreRequest** | [**BackupRestoreRequest**](BackupRestoreRequest.md)|  | 

### Return type

[**BackupRestore200Response**](BackupRestore200Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **budgetsHistory**
> BudgetsHistory200Response budgetsHistory(month, months)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final JsonObject month = ; // JsonObject | Last month to include, YYYY-MM
final JsonObject months = ; // JsonObject | 1 to 12, default 6

try {
    final response = api.budgetsHistory(month, months);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->budgetsHistory: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **month** | [**JsonObject**](.md)| Last month to include, YYYY-MM | 
 **months** | [**JsonObject**](.md)| 1 to 12, default 6 | [optional] 

### Return type

[**BudgetsHistory200Response**](BudgetsHistory200Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **budgetsList**
> BudgetsList200Response budgetsList(month)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final JsonObject month = ; // JsonObject | YYYY-MM

try {
    final response = api.budgetsList(month);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->budgetsList: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **month** | [**JsonObject**](.md)| YYYY-MM | 

### Return type

[**BudgetsList200Response**](BudgetsList200Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **budgetsRemove**
> budgetsRemove(id, from)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final String id = id_example; // String | 
final JsonObject from = ; // JsonObject | First month without the budget, YYYY-MM

try {
    api.budgetsRemove(id, from);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->budgetsRemove: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **from** | [**JsonObject**](.md)| First month without the budget, YYYY-MM | 

### Return type

void (empty response body)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **budgetsSet**
> BudgetsList200ResponseBudgetsInner budgetsSet(budgetsSetRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final BudgetsSetRequest budgetsSetRequest = ; // BudgetsSetRequest | 

try {
    final response = api.budgetsSet(budgetsSetRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->budgetsSet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **budgetsSetRequest** | [**BudgetsSetRequest**](BudgetsSetRequest.md)|  | 

### Return type

[**BudgetsList200ResponseBudgetsInner**](BudgetsList200ResponseBudgetsInner.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **categoriesCreate**
> CategoriesList200ResponseCategoriesInner categoriesCreate(categoriesCreateRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final CategoriesCreateRequest categoriesCreateRequest = ; // CategoriesCreateRequest | 

try {
    final response = api.categoriesCreate(categoriesCreateRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->categoriesCreate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **categoriesCreateRequest** | [**CategoriesCreateRequest**](CategoriesCreateRequest.md)|  | 

### Return type

[**CategoriesList200ResponseCategoriesInner**](CategoriesList200ResponseCategoriesInner.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **categoriesList**
> CategoriesList200Response categoriesList(includeArchived)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final String includeArchived = includeArchived_example; // String | 

try {
    final response = api.categoriesList(includeArchived);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->categoriesList: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **includeArchived** | **String**|  | [optional] 

### Return type

[**CategoriesList200Response**](CategoriesList200Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **categoriesRemove**
> categoriesRemove(id)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final String id = id_example; // String | 

try {
    api.categoriesRemove(id);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->categoriesRemove: $e\n');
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

# **categoriesUpdate**
> CategoriesList200ResponseCategoriesInner categoriesUpdate(id, categoriesUpdateRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final String id = id_example; // String | 
final CategoriesUpdateRequest categoriesUpdateRequest = ; // CategoriesUpdateRequest | 

try {
    final response = api.categoriesUpdate(id, categoriesUpdateRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->categoriesUpdate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **categoriesUpdateRequest** | [**CategoriesUpdateRequest**](CategoriesUpdateRequest.md)|  | 

### Return type

[**CategoriesList200ResponseCategoriesInner**](CategoriesList200ResponseCategoriesInner.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **goalsAddContribution**
> GoalsContributions200ResponseContributionsInner goalsAddContribution(id, goalsAddContributionRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final String id = id_example; // String | 
final GoalsAddContributionRequest goalsAddContributionRequest = ; // GoalsAddContributionRequest | 

try {
    final response = api.goalsAddContribution(id, goalsAddContributionRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->goalsAddContribution: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **goalsAddContributionRequest** | [**GoalsAddContributionRequest**](GoalsAddContributionRequest.md)|  | 

### Return type

[**GoalsContributions200ResponseContributionsInner**](GoalsContributions200ResponseContributionsInner.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **goalsContributions**
> GoalsContributions200Response goalsContributions(id)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final String id = id_example; // String | 

try {
    final response = api.goalsContributions(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->goalsContributions: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**GoalsContributions200Response**](GoalsContributions200Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **goalsCreate**
> GoalsList200ResponseGoalsInner goalsCreate(goalsCreateRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final GoalsCreateRequest goalsCreateRequest = ; // GoalsCreateRequest | 

try {
    final response = api.goalsCreate(goalsCreateRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->goalsCreate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **goalsCreateRequest** | [**GoalsCreateRequest**](GoalsCreateRequest.md)|  | 

### Return type

[**GoalsList200ResponseGoalsInner**](GoalsList200ResponseGoalsInner.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **goalsGet**
> GoalsList200ResponseGoalsInner goalsGet(id)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final String id = id_example; // String | 

try {
    final response = api.goalsGet(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->goalsGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**GoalsList200ResponseGoalsInner**](GoalsList200ResponseGoalsInner.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **goalsList**
> GoalsList200Response goalsList(includeArchived)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final String includeArchived = includeArchived_example; // String | 

try {
    final response = api.goalsList(includeArchived);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->goalsList: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **includeArchived** | **String**|  | [optional] 

### Return type

[**GoalsList200Response**](GoalsList200Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **goalsRemove**
> goalsRemove(id)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final String id = id_example; // String | 

try {
    api.goalsRemove(id);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->goalsRemove: $e\n');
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

# **goalsRemoveContribution**
> goalsRemoveContribution(id, contributionId)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final String id = id_example; // String | 
final String contributionId = contributionId_example; // String | 

try {
    api.goalsRemoveContribution(id, contributionId);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->goalsRemoveContribution: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **contributionId** | **String**|  | 

### Return type

void (empty response body)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **goalsUpdate**
> GoalsList200ResponseGoalsInner goalsUpdate(id, goalsUpdateRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final String id = id_example; // String | 
final GoalsUpdateRequest goalsUpdateRequest = ; // GoalsUpdateRequest | 

try {
    final response = api.goalsUpdate(id, goalsUpdateRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->goalsUpdate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **goalsUpdateRequest** | [**GoalsUpdateRequest**](GoalsUpdateRequest.md)|  | 

### Return type

[**GoalsList200ResponseGoalsInner**](GoalsList200ResponseGoalsInner.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **ratesList**
> RatesList200Response ratesList()



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();

try {
    final response = api.ratesList();
    print(response);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->ratesList: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**RatesList200Response**](RatesList200Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **ratesRemove**
> ratesRemove(currency)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final String currency = currency_example; // String | 

try {
    api.ratesRemove(currency);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->ratesRemove: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **currency** | **String**|  | 

### Return type

void (empty response body)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **ratesSet**
> RatesList200ResponseRatesInner ratesSet(currency, ratesSetRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final String currency = currency_example; // String | 
final RatesSetRequest ratesSetRequest = ; // RatesSetRequest | 

try {
    final response = api.ratesSet(currency, ratesSetRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->ratesSet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **currency** | **String**|  | 
 **ratesSetRequest** | [**RatesSetRequest**](RatesSetRequest.md)|  | 

### Return type

[**RatesList200ResponseRatesInner**](RatesList200ResponseRatesInner.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **recurringCreate**
> RecurringList200ResponseRecurringInner recurringCreate(recurringCreateRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final RecurringCreateRequest recurringCreateRequest = ; // RecurringCreateRequest | 

try {
    final response = api.recurringCreate(recurringCreateRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->recurringCreate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **recurringCreateRequest** | [**RecurringCreateRequest**](RecurringCreateRequest.md)|  | 

### Return type

[**RecurringList200ResponseRecurringInner**](RecurringList200ResponseRecurringInner.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **recurringList**
> RecurringList200Response recurringList()



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();

try {
    final response = api.recurringList();
    print(response);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->recurringList: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**RecurringList200Response**](RecurringList200Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **recurringRemove**
> recurringRemove(id)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final String id = id_example; // String | 

try {
    api.recurringRemove(id);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->recurringRemove: $e\n');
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

# **recurringRun**
> RecurringRun200Response recurringRun()



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();

try {
    final response = api.recurringRun();
    print(response);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->recurringRun: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**RecurringRun200Response**](RecurringRun200Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **recurringUpdate**
> RecurringList200ResponseRecurringInner recurringUpdate(id, recurringUpdateRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final String id = id_example; // String | 
final RecurringUpdateRequest recurringUpdateRequest = ; // RecurringUpdateRequest | 

try {
    final response = api.recurringUpdate(id, recurringUpdateRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->recurringUpdate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **recurringUpdateRequest** | [**RecurringUpdateRequest**](RecurringUpdateRequest.md)|  | 

### Return type

[**RecurringList200ResponseRecurringInner**](RecurringList200ResponseRecurringInner.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **reportsCategories**
> TransactionsSpending200Response reportsCategories(to, from, type)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final JsonObject to = ; // JsonObject | YYYY-MM-DD
final JsonObject from = ; // JsonObject | YYYY-MM-DD
final String type = type_example; // String | 

try {
    final response = api.reportsCategories(to, from, type);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->reportsCategories: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **to** | [**JsonObject**](.md)| YYYY-MM-DD | [optional] 
 **from** | [**JsonObject**](.md)| YYYY-MM-DD | [optional] 
 **type** | **String**|  | [optional] 

### Return type

[**TransactionsSpending200Response**](TransactionsSpending200Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **reportsMonthly**
> ReportsMonthly200Response reportsMonthly(months, to)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final JsonObject months = ; // JsonObject | 1 to 24, default 12
final JsonObject to = ; // JsonObject | YYYY-MM, default this month

try {
    final response = api.reportsMonthly(months, to);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->reportsMonthly: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **months** | [**JsonObject**](.md)| 1 to 24, default 12 | [optional] 
 **to** | [**JsonObject**](.md)| YYYY-MM, default this month | [optional] 

### Return type

[**ReportsMonthly200Response**](ReportsMonthly200Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **transactionsCreate**
> TransactionsList200ResponseTransactionsInner transactionsCreate(transactionsCreateRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final TransactionsCreateRequest transactionsCreateRequest = ; // TransactionsCreateRequest | 

try {
    final response = api.transactionsCreate(transactionsCreateRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->transactionsCreate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **transactionsCreateRequest** | [**TransactionsCreateRequest**](TransactionsCreateRequest.md)|  | 

### Return type

[**TransactionsList200ResponseTransactionsInner**](TransactionsList200ResponseTransactionsInner.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **transactionsGet**
> TransactionsList200ResponseTransactionsInner transactionsGet(id)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final String id = id_example; // String | 

try {
    final response = api.transactionsGet(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->transactionsGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**TransactionsList200ResponseTransactionsInner**](TransactionsList200ResponseTransactionsInner.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **transactionsList**
> TransactionsList200Response transactionsList(cursor, limit, to, from, type, categoryId, accountId)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final JsonObject cursor = ; // JsonObject | nextCursor of the previous page
final JsonObject limit = ; // JsonObject | 1 to 100, default 50
final JsonObject to = ; // JsonObject | YYYY-MM-DD
final JsonObject from = ; // JsonObject | YYYY-MM-DD
final String type = type_example; // String | 
final JsonObject categoryId = ; // JsonObject | 
final JsonObject accountId = ; // JsonObject | 

try {
    final response = api.transactionsList(cursor, limit, to, from, type, categoryId, accountId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->transactionsList: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **cursor** | [**JsonObject**](.md)| nextCursor of the previous page | [optional] 
 **limit** | [**JsonObject**](.md)| 1 to 100, default 50 | [optional] 
 **to** | [**JsonObject**](.md)| YYYY-MM-DD | [optional] 
 **from** | [**JsonObject**](.md)| YYYY-MM-DD | [optional] 
 **type** | **String**|  | [optional] 
 **categoryId** | [**JsonObject**](.md)|  | [optional] 
 **accountId** | [**JsonObject**](.md)|  | [optional] 

### Return type

[**TransactionsList200Response**](TransactionsList200Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **transactionsRemove**
> transactionsRemove(id)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final String id = id_example; // String | 

try {
    api.transactionsRemove(id);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->transactionsRemove: $e\n');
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

# **transactionsSpending**
> TransactionsSpending200Response transactionsSpending(q, to, from, categoryId, accountId)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final JsonObject q = ; // JsonObject | Search the note
final JsonObject to = ; // JsonObject | YYYY-MM-DD
final JsonObject from = ; // JsonObject | YYYY-MM-DD
final JsonObject categoryId = ; // JsonObject | 
final JsonObject accountId = ; // JsonObject | 

try {
    final response = api.transactionsSpending(q, to, from, categoryId, accountId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->transactionsSpending: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **q** | [**JsonObject**](.md)| Search the note | [optional] 
 **to** | [**JsonObject**](.md)| YYYY-MM-DD | [optional] 
 **from** | [**JsonObject**](.md)| YYYY-MM-DD | [optional] 
 **categoryId** | [**JsonObject**](.md)|  | [optional] 
 **accountId** | [**JsonObject**](.md)|  | [optional] 

### Return type

[**TransactionsSpending200Response**](TransactionsSpending200Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **transactionsSummary**
> TransactionsSummary200Response transactionsSummary(q, to, from, type, categoryId, accountId)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final JsonObject q = ; // JsonObject | Search the note
final JsonObject to = ; // JsonObject | YYYY-MM-DD
final JsonObject from = ; // JsonObject | YYYY-MM-DD
final String type = type_example; // String | 
final JsonObject categoryId = ; // JsonObject | 
final JsonObject accountId = ; // JsonObject | 

try {
    final response = api.transactionsSummary(q, to, from, type, categoryId, accountId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->transactionsSummary: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **q** | [**JsonObject**](.md)| Search the note | [optional] 
 **to** | [**JsonObject**](.md)| YYYY-MM-DD | [optional] 
 **from** | [**JsonObject**](.md)| YYYY-MM-DD | [optional] 
 **type** | **String**|  | [optional] 
 **categoryId** | [**JsonObject**](.md)|  | [optional] 
 **accountId** | [**JsonObject**](.md)|  | [optional] 

### Return type

[**TransactionsSummary200Response**](TransactionsSummary200Response.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **transactionsUpdate**
> TransactionsList200ResponseTransactionsInner transactionsUpdate(id, transactionsUpdateRequest)



### Example
```dart
import 'package:lifeos_api/api.dart';

final api = LifeosApi().getMoneyApi();
final String id = id_example; // String | 
final TransactionsUpdateRequest transactionsUpdateRequest = ; // TransactionsUpdateRequest | 

try {
    final response = api.transactionsUpdate(id, transactionsUpdateRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MoneyApi->transactionsUpdate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **transactionsUpdateRequest** | [**TransactionsUpdateRequest**](TransactionsUpdateRequest.md)|  | 

### Return type

[**TransactionsList200ResponseTransactionsInner**](TransactionsList200ResponseTransactionsInner.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

