import 'package:test/test.dart';
import 'package:lifeos_api/lifeos_api.dart';


/// tests for MoneyApi
void main() {
  final instance = LifeosApi().getMoneyApi();

  group(MoneyApi, () {
    //Future<AccountsList200ResponseAccountsInner> accountsCreate(AccountsCreateRequest accountsCreateRequest) async
    test('test accountsCreate', () async {
      // TODO
    });

    //Future<AccountsList200ResponseAccountsInner> accountsGet(String id) async
    test('test accountsGet', () async {
      // TODO
    });

    //Future<AccountsList200Response> accountsList({ String includeArchived }) async
    test('test accountsList', () async {
      // TODO
    });

    //Future accountsRemove(String id) async
    test('test accountsRemove', () async {
      // TODO
    });

    //Future<AccountsList200ResponseAccountsInner> accountsUpdate(String id, AccountsUpdateRequest accountsUpdateRequest) async
    test('test accountsUpdate', () async {
      // TODO
    });

    //Future<BackupExport200Response> backupExport() async
    test('test backupExport', () async {
      // TODO
    });

    //Future<BackupRestore200Response> backupRestore(BackupRestoreRequest backupRestoreRequest) async
    test('test backupRestore', () async {
      // TODO
    });

    //Future<BudgetsHistory200Response> budgetsHistory(JsonObject month, { JsonObject months }) async
    test('test budgetsHistory', () async {
      // TODO
    });

    //Future<BudgetsList200Response> budgetsList(JsonObject month) async
    test('test budgetsList', () async {
      // TODO
    });

    //Future budgetsRemove(String id, JsonObject from) async
    test('test budgetsRemove', () async {
      // TODO
    });

    //Future<BudgetsList200ResponseBudgetsInner> budgetsSet(BudgetsSetRequest budgetsSetRequest) async
    test('test budgetsSet', () async {
      // TODO
    });

    //Future<CategoriesList200ResponseCategoriesInner> categoriesCreate(CategoriesCreateRequest categoriesCreateRequest) async
    test('test categoriesCreate', () async {
      // TODO
    });

    //Future<CategoriesList200Response> categoriesList({ String includeArchived }) async
    test('test categoriesList', () async {
      // TODO
    });

    //Future categoriesRemove(String id) async
    test('test categoriesRemove', () async {
      // TODO
    });

    //Future<CategoriesList200ResponseCategoriesInner> categoriesUpdate(String id, CategoriesUpdateRequest categoriesUpdateRequest) async
    test('test categoriesUpdate', () async {
      // TODO
    });

    //Future<GoalsContributions200ResponseContributionsInner> goalsAddContribution(String id, GoalsAddContributionRequest goalsAddContributionRequest) async
    test('test goalsAddContribution', () async {
      // TODO
    });

    //Future<GoalsContributions200Response> goalsContributions(String id) async
    test('test goalsContributions', () async {
      // TODO
    });

    //Future<GoalsList200ResponseGoalsInner> goalsCreate(GoalsCreateRequest goalsCreateRequest) async
    test('test goalsCreate', () async {
      // TODO
    });

    //Future<GoalsList200ResponseGoalsInner> goalsGet(String id) async
    test('test goalsGet', () async {
      // TODO
    });

    //Future<GoalsList200Response> goalsList({ String includeArchived }) async
    test('test goalsList', () async {
      // TODO
    });

    //Future goalsRemove(String id) async
    test('test goalsRemove', () async {
      // TODO
    });

    //Future goalsRemoveContribution(String id, String contributionId) async
    test('test goalsRemoveContribution', () async {
      // TODO
    });

    //Future<GoalsList200ResponseGoalsInner> goalsUpdate(String id, GoalsUpdateRequest goalsUpdateRequest) async
    test('test goalsUpdate', () async {
      // TODO
    });

    //Future<RatesList200Response> ratesList() async
    test('test ratesList', () async {
      // TODO
    });

    //Future ratesRemove(String currency) async
    test('test ratesRemove', () async {
      // TODO
    });

    //Future<RatesList200ResponseRatesInner> ratesSet(String currency, RatesSetRequest ratesSetRequest) async
    test('test ratesSet', () async {
      // TODO
    });

    //Future<RecurringList200ResponseRecurringInner> recurringCreate(RecurringCreateRequest recurringCreateRequest) async
    test('test recurringCreate', () async {
      // TODO
    });

    //Future<RecurringList200Response> recurringList() async
    test('test recurringList', () async {
      // TODO
    });

    //Future recurringRemove(String id) async
    test('test recurringRemove', () async {
      // TODO
    });

    //Future<RecurringRun200Response> recurringRun() async
    test('test recurringRun', () async {
      // TODO
    });

    //Future<RecurringList200ResponseRecurringInner> recurringUpdate(String id, RecurringUpdateRequest recurringUpdateRequest) async
    test('test recurringUpdate', () async {
      // TODO
    });

    //Future<TransactionsSpending200Response> reportsCategories({ JsonObject to, JsonObject from, String type }) async
    test('test reportsCategories', () async {
      // TODO
    });

    //Future<ReportsMonthly200Response> reportsMonthly({ JsonObject months, JsonObject to }) async
    test('test reportsMonthly', () async {
      // TODO
    });

    //Future<TransactionsList200ResponseTransactionsInner> transactionsCreate(TransactionsCreateRequest transactionsCreateRequest) async
    test('test transactionsCreate', () async {
      // TODO
    });

    //Future<TransactionsList200ResponseTransactionsInner> transactionsGet(String id) async
    test('test transactionsGet', () async {
      // TODO
    });

    //Future<TransactionsList200Response> transactionsList({ JsonObject cursor, JsonObject limit, JsonObject to, JsonObject from, String type, JsonObject categoryId, JsonObject accountId }) async
    test('test transactionsList', () async {
      // TODO
    });

    //Future transactionsRemove(String id) async
    test('test transactionsRemove', () async {
      // TODO
    });

    //Future<TransactionsSpending200Response> transactionsSpending({ JsonObject q, JsonObject to, JsonObject from, JsonObject categoryId, JsonObject accountId }) async
    test('test transactionsSpending', () async {
      // TODO
    });

    //Future<TransactionsSummary200Response> transactionsSummary({ JsonObject q, JsonObject to, JsonObject from, String type, JsonObject categoryId, JsonObject accountId }) async
    test('test transactionsSummary', () async {
      // TODO
    });

    //Future<TransactionsList200ResponseTransactionsInner> transactionsUpdate(String id, TransactionsUpdateRequest transactionsUpdateRequest) async
    test('test transactionsUpdate', () async {
      // TODO
    });

  });
}
