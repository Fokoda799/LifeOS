//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_import

import 'package:one_of_serializer/any_of_serializer.dart';
import 'package:one_of_serializer/one_of_serializer.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:built_value/standard_json_plugin.dart';
import 'package:built_value/iso_8601_date_time_serializer.dart';
import 'package:lifeos_api/src/date_serializer.dart';
import 'package:lifeos_api/src/model/date.dart';

import 'package:lifeos_api/src/model/accounts_create_request.dart';
import 'package:lifeos_api/src/model/accounts_list200_response.dart';
import 'package:lifeos_api/src/model/accounts_list200_response_accounts_inner.dart';
import 'package:lifeos_api/src/model/accounts_update_request.dart';
import 'package:lifeos_api/src/model/auth_login200_response.dart';
import 'package:lifeos_api/src/model/auth_login200_response_user.dart';
import 'package:lifeos_api/src/model/auth_login400_response.dart';
import 'package:lifeos_api/src/model/auth_login400_response_errors_inner.dart';
import 'package:lifeos_api/src/model/auth_login_request.dart';
import 'package:lifeos_api/src/model/auth_password_reset_request.dart';
import 'package:lifeos_api/src/model/auth_refresh_request.dart';
import 'package:lifeos_api/src/model/auth_register_complete_request.dart';
import 'package:lifeos_api/src/model/auth_register_start202_response.dart';
import 'package:lifeos_api/src/model/auth_register_start_request.dart';
import 'package:lifeos_api/src/model/auth_register_verify200_response.dart';
import 'package:lifeos_api/src/model/auth_register_verify_request.dart';
import 'package:lifeos_api/src/model/backup_export200_response.dart';
import 'package:lifeos_api/src/model/backup_restore200_response.dart';
import 'package:lifeos_api/src/model/backup_restore200_response_sections_value.dart';
import 'package:lifeos_api/src/model/backup_restore_request.dart';
import 'package:lifeos_api/src/model/backup_restore_request_backup.dart';
import 'package:lifeos_api/src/model/body_get_goals200_response.dart';
import 'package:lifeos_api/src/model/body_list200_response.dart';
import 'package:lifeos_api/src/model/body_list200_response_entries_inner.dart';
import 'package:lifeos_api/src/model/body_save_request.dart';
import 'package:lifeos_api/src/model/budgets_history200_response.dart';
import 'package:lifeos_api/src/model/budgets_history200_response_months_inner.dart';
import 'package:lifeos_api/src/model/budgets_list200_response.dart';
import 'package:lifeos_api/src/model/budgets_list200_response_budgets_inner.dart';
import 'package:lifeos_api/src/model/budgets_set_request.dart';
import 'package:lifeos_api/src/model/categories_create_request.dart';
import 'package:lifeos_api/src/model/categories_list200_response.dart';
import 'package:lifeos_api/src/model/categories_list200_response_categories_inner.dart';
import 'package:lifeos_api/src/model/categories_update_request.dart';
import 'package:lifeos_api/src/model/exercises_add_from_catalog_request.dart';
import 'package:lifeos_api/src/model/exercises_add_from_catalog_request_items_inner.dart';
import 'package:lifeos_api/src/model/exercises_create_request.dart';
import 'package:lifeos_api/src/model/exercises_list200_response.dart';
import 'package:lifeos_api/src/model/exercises_list200_response_exercises_inner.dart';
import 'package:lifeos_api/src/model/exercises_update_request.dart';
import 'package:lifeos_api/src/model/feedback_create201_response.dart';
import 'package:lifeos_api/src/model/feedback_create_request.dart';
import 'package:lifeos_api/src/model/football_create_request.dart';
import 'package:lifeos_api/src/model/football_list200_response.dart';
import 'package:lifeos_api/src/model/football_list200_response_entries_inner.dart';
import 'package:lifeos_api/src/model/football_update_request.dart';
import 'package:lifeos_api/src/model/goals_add_contribution_request.dart';
import 'package:lifeos_api/src/model/goals_contributions200_response.dart';
import 'package:lifeos_api/src/model/goals_contributions200_response_contributions_inner.dart';
import 'package:lifeos_api/src/model/goals_create_request.dart';
import 'package:lifeos_api/src/model/goals_list200_response.dart';
import 'package:lifeos_api/src/model/goals_list200_response_goals_inner.dart';
import 'package:lifeos_api/src/model/goals_update_request.dart';
import 'package:lifeos_api/src/model/habits_checkin_request.dart';
import 'package:lifeos_api/src/model/habits_create_request.dart';
import 'package:lifeos_api/src/model/habits_list200_response.dart';
import 'package:lifeos_api/src/model/habits_list200_response_habits_inner.dart';
import 'package:lifeos_api/src/model/habits_update_request.dart';
import 'package:lifeos_api/src/model/labels_create_request.dart';
import 'package:lifeos_api/src/model/labels_list200_response.dart';
import 'package:lifeos_api/src/model/labels_list200_response_labels_inner.dart';
import 'package:lifeos_api/src/model/labels_update_request.dart';
import 'package:lifeos_api/src/model/progress_get200_response.dart';
import 'package:lifeos_api/src/model/progress_get200_response_exercises_inner.dart';
import 'package:lifeos_api/src/model/progress_get200_response_exercises_inner_points_inner.dart';
import 'package:lifeos_api/src/model/progress_get200_response_exercises_inner_records_inner.dart';
import 'package:lifeos_api/src/model/projects_create_request.dart';
import 'package:lifeos_api/src/model/projects_list200_response.dart';
import 'package:lifeos_api/src/model/projects_list200_response_projects_inner.dart';
import 'package:lifeos_api/src/model/projects_update_request.dart';
import 'package:lifeos_api/src/model/rates_list200_response.dart';
import 'package:lifeos_api/src/model/rates_list200_response_rates_inner.dart';
import 'package:lifeos_api/src/model/rates_set_request.dart';
import 'package:lifeos_api/src/model/recurring_create_request.dart';
import 'package:lifeos_api/src/model/recurring_create_request_one_of.dart';
import 'package:lifeos_api/src/model/recurring_create_request_one_of1.dart';
import 'package:lifeos_api/src/model/recurring_list200_response.dart';
import 'package:lifeos_api/src/model/recurring_list200_response_recurring_inner.dart';
import 'package:lifeos_api/src/model/recurring_run200_response.dart';
import 'package:lifeos_api/src/model/recurring_update_request.dart';
import 'package:lifeos_api/src/model/reports_monthly200_response.dart';
import 'package:lifeos_api/src/model/reports_monthly200_response_months_inner.dart';
import 'package:lifeos_api/src/model/sessions_add_exercise_request.dart';
import 'package:lifeos_api/src/model/sessions_add_set_request.dart';
import 'package:lifeos_api/src/model/sessions_list200_response.dart';
import 'package:lifeos_api/src/model/sessions_list200_response_sessions_inner.dart';
import 'package:lifeos_api/src/model/sessions_start201_response.dart';
import 'package:lifeos_api/src/model/sessions_start201_response_exercises_inner.dart';
import 'package:lifeos_api/src/model/sessions_start201_response_exercises_inner_sets_inner.dart';
import 'package:lifeos_api/src/model/sessions_start_request.dart';
import 'package:lifeos_api/src/model/sessions_update_request.dart';
import 'package:lifeos_api/src/model/task_settings_get200_response.dart';
import 'package:lifeos_api/src/model/tasks_create_request.dart';
import 'package:lifeos_api/src/model/tasks_list200_response.dart';
import 'package:lifeos_api/src/model/tasks_list200_response_tasks_inner.dart';
import 'package:lifeos_api/src/model/tasks_list200_response_tasks_inner_subtasks.dart';
import 'package:lifeos_api/src/model/tasks_update_request.dart';
import 'package:lifeos_api/src/model/templates_create_request.dart';
import 'package:lifeos_api/src/model/templates_create_request_items_inner.dart';
import 'package:lifeos_api/src/model/templates_list200_response.dart';
import 'package:lifeos_api/src/model/templates_list200_response_templates_inner.dart';
import 'package:lifeos_api/src/model/templates_list200_response_templates_inner_items_inner.dart';
import 'package:lifeos_api/src/model/templates_update_request.dart';
import 'package:lifeos_api/src/model/transactions_create_request.dart';
import 'package:lifeos_api/src/model/transactions_create_request_one_of.dart';
import 'package:lifeos_api/src/model/transactions_create_request_one_of1.dart';
import 'package:lifeos_api/src/model/transactions_list200_response.dart';
import 'package:lifeos_api/src/model/transactions_list200_response_transactions_inner.dart';
import 'package:lifeos_api/src/model/transactions_spending200_response.dart';
import 'package:lifeos_api/src/model/transactions_spending200_response_items_inner.dart';
import 'package:lifeos_api/src/model/transactions_summary200_response.dart';
import 'package:lifeos_api/src/model/transactions_summary200_response_totals_inner.dart';
import 'package:lifeos_api/src/model/transactions_update_request.dart';
import 'package:lifeos_api/src/model/user_tools_list200_response.dart';
import 'package:lifeos_api/src/model/user_tools_list200_response_tools_inner.dart';
import 'package:lifeos_api/src/model/users_delete_me_request.dart';
import 'package:lifeos_api/src/model/users_export_me200_response.dart';
import 'package:lifeos_api/src/model/users_export_me200_response_user.dart';
import 'package:lifeos_api/src/model/users_update_me_request.dart';

part 'serializers.g.dart';

@SerializersFor([
  AccountsCreateRequest,
  AccountsList200Response,
  AccountsList200ResponseAccountsInner,
  AccountsUpdateRequest,
  AuthLogin200Response,
  AuthLogin200ResponseUser,
  AuthLogin400Response,
  AuthLogin400ResponseErrorsInner,
  AuthLoginRequest,
  AuthPasswordResetRequest,
  AuthRefreshRequest,
  AuthRegisterCompleteRequest,
  AuthRegisterStart202Response,
  AuthRegisterStartRequest,
  AuthRegisterVerify200Response,
  AuthRegisterVerifyRequest,
  BackupExport200Response,
  BackupRestore200Response,
  BackupRestore200ResponseSectionsValue,
  BackupRestoreRequest,
  BackupRestoreRequestBackup,
  BodyGetGoals200Response,
  BodyList200Response,
  BodyList200ResponseEntriesInner,
  BodySaveRequest,
  BudgetsHistory200Response,
  BudgetsHistory200ResponseMonthsInner,
  BudgetsList200Response,
  BudgetsList200ResponseBudgetsInner,
  BudgetsSetRequest,
  CategoriesCreateRequest,
  CategoriesList200Response,
  CategoriesList200ResponseCategoriesInner,
  CategoriesUpdateRequest,
  ExercisesAddFromCatalogRequest,
  ExercisesAddFromCatalogRequestItemsInner,
  ExercisesCreateRequest,
  ExercisesList200Response,
  ExercisesList200ResponseExercisesInner,
  ExercisesUpdateRequest,
  FeedbackCreate201Response,
  FeedbackCreateRequest,
  FootballCreateRequest,
  FootballList200Response,
  FootballList200ResponseEntriesInner,
  FootballUpdateRequest,
  GoalsAddContributionRequest,
  GoalsContributions200Response,
  GoalsContributions200ResponseContributionsInner,
  GoalsCreateRequest,
  GoalsList200Response,
  GoalsList200ResponseGoalsInner,
  GoalsUpdateRequest,
  HabitsCheckinRequest,
  HabitsCreateRequest,
  HabitsList200Response,
  HabitsList200ResponseHabitsInner,
  HabitsUpdateRequest,
  LabelsCreateRequest,
  LabelsList200Response,
  LabelsList200ResponseLabelsInner,
  LabelsUpdateRequest,
  ProgressGet200Response,
  ProgressGet200ResponseExercisesInner,
  ProgressGet200ResponseExercisesInnerPointsInner,
  ProgressGet200ResponseExercisesInnerRecordsInner,
  ProjectsCreateRequest,
  ProjectsList200Response,
  ProjectsList200ResponseProjectsInner,
  ProjectsUpdateRequest,
  RatesList200Response,
  RatesList200ResponseRatesInner,
  RatesSetRequest,
  RecurringCreateRequest,
  RecurringCreateRequestOneOf,
  RecurringCreateRequestOneOf1,
  RecurringList200Response,
  RecurringList200ResponseRecurringInner,
  RecurringRun200Response,
  RecurringUpdateRequest,
  ReportsMonthly200Response,
  ReportsMonthly200ResponseMonthsInner,
  SessionsAddExerciseRequest,
  SessionsAddSetRequest,
  SessionsList200Response,
  SessionsList200ResponseSessionsInner,
  SessionsStart201Response,
  SessionsStart201ResponseExercisesInner,
  SessionsStart201ResponseExercisesInnerSetsInner,
  SessionsStartRequest,
  SessionsUpdateRequest,
  TaskSettingsGet200Response,
  TasksCreateRequest,
  TasksList200Response,
  TasksList200ResponseTasksInner,
  TasksList200ResponseTasksInnerSubtasks,
  TasksUpdateRequest,
  TemplatesCreateRequest,
  TemplatesCreateRequestItemsInner,
  TemplatesList200Response,
  TemplatesList200ResponseTemplatesInner,
  TemplatesList200ResponseTemplatesInnerItemsInner,
  TemplatesUpdateRequest,
  TransactionsCreateRequest,
  TransactionsCreateRequestOneOf,
  TransactionsCreateRequestOneOf1,
  TransactionsList200Response,
  TransactionsList200ResponseTransactionsInner,
  TransactionsSpending200Response,
  TransactionsSpending200ResponseItemsInner,
  TransactionsSummary200Response,
  TransactionsSummary200ResponseTotalsInner,
  TransactionsUpdateRequest,
  UserToolsList200Response,
  UserToolsList200ResponseToolsInner,
  UsersDeleteMeRequest,
  UsersExportMe200Response,
  UsersExportMe200ResponseUser,
  UsersUpdateMeRequest,
])
Serializers serializers = (_$serializers.toBuilder()
      ..add(const OneOfSerializer())
      ..add(const AnyOfSerializer())
      ..add(const DateSerializer())
      ..add(Iso8601DateTimeSerializer()))
    .build();

Serializers standardSerializers =
    (serializers.toBuilder()..addPlugin(StandardJsonPlugin())).build();
