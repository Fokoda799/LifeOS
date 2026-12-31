// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'serializers.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializers _$serializers = (Serializers().toBuilder()
      ..add(AccountsCreateRequest.serializer)
      ..add(AccountsCreateRequestTypeEnum.serializer)
      ..add(AccountsList200Response.serializer)
      ..add(AccountsList200ResponseAccountsInner.serializer)
      ..add(AccountsList200ResponseAccountsInnerTypeEnum.serializer)
      ..add(AccountsUpdateRequest.serializer)
      ..add(AccountsUpdateRequestTypeEnum.serializer)
      ..add(AuthLogin200Response.serializer)
      ..add(AuthLogin200ResponseUser.serializer)
      ..add(AuthLogin200ResponseUserLocaleEnum.serializer)
      ..add(AuthLogin400Response.serializer)
      ..add(AuthLogin400ResponseErrorsInner.serializer)
      ..add(AuthLoginRequest.serializer)
      ..add(AuthPasswordResetRequest.serializer)
      ..add(AuthRefreshRequest.serializer)
      ..add(AuthRegisterCompleteRequest.serializer)
      ..add(AuthRegisterCompleteRequestLocaleEnum.serializer)
      ..add(AuthRegisterStart202Response.serializer)
      ..add(AuthRegisterStartRequest.serializer)
      ..add(AuthRegisterStartRequestLocaleEnum.serializer)
      ..add(AuthRegisterVerify200Response.serializer)
      ..add(AuthRegisterVerifyRequest.serializer)
      ..add(BackupExport200Response.serializer)
      ..add(BackupExport200ResponseAppEnum.serializer)
      ..add(BackupExport200ResponseToolEnum.serializer)
      ..add(BackupRestore200Response.serializer)
      ..add(BackupRestore200ResponseModeEnum.serializer)
      ..add(BackupRestore200ResponseSectionsValue.serializer)
      ..add(BackupRestoreRequest.serializer)
      ..add(BackupRestoreRequestBackup.serializer)
      ..add(BackupRestoreRequestBackupAppEnum.serializer)
      ..add(BackupRestoreRequestBackupToolEnum.serializer)
      ..add(BackupRestoreRequestModeEnum.serializer)
      ..add(BodyGetGoals200Response.serializer)
      ..add(BodyList200Response.serializer)
      ..add(BodyList200ResponseEntriesInner.serializer)
      ..add(BodySaveRequest.serializer)
      ..add(BudgetsHistory200Response.serializer)
      ..add(BudgetsHistory200ResponseMonthsInner.serializer)
      ..add(BudgetsList200Response.serializer)
      ..add(BudgetsList200ResponseBudgetsInner.serializer)
      ..add(BudgetsSetRequest.serializer)
      ..add(CategoriesCreateRequest.serializer)
      ..add(CategoriesCreateRequestColorEnum.serializer)
      ..add(CategoriesCreateRequestKindEnum.serializer)
      ..add(CategoriesList200Response.serializer)
      ..add(CategoriesList200ResponseCategoriesInner.serializer)
      ..add(CategoriesList200ResponseCategoriesInnerColorEnum.serializer)
      ..add(CategoriesList200ResponseCategoriesInnerKindEnum.serializer)
      ..add(CategoriesUpdateRequest.serializer)
      ..add(CategoriesUpdateRequestColorEnum.serializer)
      ..add(ExercisesAddFromCatalogRequest.serializer)
      ..add(ExercisesAddFromCatalogRequestItemsInner.serializer)
      ..add(ExercisesAddFromCatalogRequestItemsInnerSlugEnum.serializer)
      ..add(ExercisesCreateRequest.serializer)
      ..add(ExercisesCreateRequestEquipmentEnum.serializer)
      ..add(ExercisesCreateRequestKindEnum.serializer)
      ..add(ExercisesCreateRequestMuscleGroupEnum.serializer)
      ..add(ExercisesList200Response.serializer)
      ..add(ExercisesList200ResponseExercisesInner.serializer)
      ..add(ExercisesList200ResponseExercisesInnerEquipmentEnum.serializer)
      ..add(ExercisesList200ResponseExercisesInnerKindEnum.serializer)
      ..add(ExercisesList200ResponseExercisesInnerMuscleGroupEnum.serializer)
      ..add(ExercisesUpdateRequest.serializer)
      ..add(ExercisesUpdateRequestEquipmentEnum.serializer)
      ..add(ExercisesUpdateRequestKindEnum.serializer)
      ..add(ExercisesUpdateRequestMuscleGroupEnum.serializer)
      ..add(FeedbackCreate201Response.serializer)
      ..add(FeedbackCreateRequest.serializer)
      ..add(FeedbackCreateRequestCategoryEnum.serializer)
      ..add(FootballCreateRequest.serializer)
      ..add(FootballCreateRequestKindEnum.serializer)
      ..add(FootballList200Response.serializer)
      ..add(FootballList200ResponseEntriesInner.serializer)
      ..add(FootballList200ResponseEntriesInnerKindEnum.serializer)
      ..add(FootballUpdateRequest.serializer)
      ..add(FootballUpdateRequestKindEnum.serializer)
      ..add(GoalsAddContributionRequest.serializer)
      ..add(GoalsAddContributionRequestKindEnum.serializer)
      ..add(GoalsContributions200Response.serializer)
      ..add(GoalsContributions200ResponseContributionsInner.serializer)
      ..add(GoalsContributions200ResponseContributionsInnerKindEnum.serializer)
      ..add(GoalsCreateRequest.serializer)
      ..add(GoalsCreateRequestColorEnum.serializer)
      ..add(GoalsList200Response.serializer)
      ..add(GoalsList200ResponseGoalsInner.serializer)
      ..add(GoalsList200ResponseGoalsInnerColorEnum.serializer)
      ..add(GoalsUpdateRequest.serializer)
      ..add(GoalsUpdateRequestColorEnum.serializer)
      ..add(HabitsCheckinRequest.serializer)
      ..add(HabitsCreateRequest.serializer)
      ..add(HabitsCreateRequestColorEnum.serializer)
      ..add(HabitsList200Response.serializer)
      ..add(HabitsList200ResponseHabitsInner.serializer)
      ..add(HabitsList200ResponseHabitsInnerColorEnum.serializer)
      ..add(HabitsUpdateRequest.serializer)
      ..add(HabitsUpdateRequestColorEnum.serializer)
      ..add(LabelsCreateRequest.serializer)
      ..add(LabelsCreateRequestColorEnum.serializer)
      ..add(LabelsList200Response.serializer)
      ..add(LabelsList200ResponseLabelsInner.serializer)
      ..add(LabelsList200ResponseLabelsInnerColorEnum.serializer)
      ..add(LabelsUpdateRequest.serializer)
      ..add(LabelsUpdateRequestColorEnum.serializer)
      ..add(ProgressGet200Response.serializer)
      ..add(ProgressGet200ResponseExercisesInner.serializer)
      ..add(ProgressGet200ResponseExercisesInnerKindEnum.serializer)
      ..add(ProgressGet200ResponseExercisesInnerPointsInner.serializer)
      ..add(ProgressGet200ResponseExercisesInnerRecordsInner.serializer)
      ..add(ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum.serializer)
      ..add(ProjectsCreateRequest.serializer)
      ..add(ProjectsCreateRequestColorEnum.serializer)
      ..add(ProjectsList200Response.serializer)
      ..add(ProjectsList200ResponseProjectsInner.serializer)
      ..add(ProjectsList200ResponseProjectsInnerColorEnum.serializer)
      ..add(ProjectsUpdateRequest.serializer)
      ..add(ProjectsUpdateRequestColorEnum.serializer)
      ..add(RatesList200Response.serializer)
      ..add(RatesList200ResponseRatesInner.serializer)
      ..add(RatesSetRequest.serializer)
      ..add(RecurringCreateRequest.serializer)
      ..add(RecurringCreateRequestOneOf.serializer)
      ..add(RecurringCreateRequestOneOf1.serializer)
      ..add(RecurringCreateRequestOneOf1FrequencyEnum.serializer)
      ..add(RecurringCreateRequestOneOf1TypeEnum.serializer)
      ..add(RecurringCreateRequestOneOfFrequencyEnum.serializer)
      ..add(RecurringCreateRequestOneOfTypeEnum.serializer)
      ..add(RecurringList200Response.serializer)
      ..add(RecurringList200ResponseRecurringInner.serializer)
      ..add(RecurringList200ResponseRecurringInnerFrequencyEnum.serializer)
      ..add(RecurringList200ResponseRecurringInnerTypeEnum.serializer)
      ..add(RecurringRun200Response.serializer)
      ..add(RecurringUpdateRequest.serializer)
      ..add(ReportsMonthly200Response.serializer)
      ..add(ReportsMonthly200ResponseMonthsInner.serializer)
      ..add(SessionsAddExerciseRequest.serializer)
      ..add(SessionsAddSetRequest.serializer)
      ..add(SessionsList200Response.serializer)
      ..add(SessionsList200ResponseSessionsInner.serializer)
      ..add(SessionsStart201Response.serializer)
      ..add(SessionsStart201ResponseExercisesInner.serializer)
      ..add(SessionsStart201ResponseExercisesInnerSetsInner.serializer)
      ..add(SessionsStartRequest.serializer)
      ..add(SessionsUpdateRequest.serializer)
      ..add(TaskSettingsGet200Response.serializer)
      ..add(TasksCreateRequest.serializer)
      ..add(TasksCreateRequestRecurrenceEnum.serializer)
      ..add(TasksList200Response.serializer)
      ..add(TasksList200ResponseTasksInner.serializer)
      ..add(TasksList200ResponseTasksInnerRecurrenceEnum.serializer)
      ..add(TasksList200ResponseTasksInnerStatusEnum.serializer)
      ..add(TasksList200ResponseTasksInnerSubtasks.serializer)
      ..add(TasksUpdateRequest.serializer)
      ..add(TasksUpdateRequestRecurrenceEnum.serializer)
      ..add(TasksUpdateRequestStatusEnum.serializer)
      ..add(TemplatesCreateRequest.serializer)
      ..add(TemplatesCreateRequestItemsInner.serializer)
      ..add(TemplatesList200Response.serializer)
      ..add(TemplatesList200ResponseTemplatesInner.serializer)
      ..add(TemplatesList200ResponseTemplatesInnerItemsInner.serializer)
      ..add(TemplatesUpdateRequest.serializer)
      ..add(TransactionsCreateRequest.serializer)
      ..add(TransactionsCreateRequestOneOf.serializer)
      ..add(TransactionsCreateRequestOneOf1.serializer)
      ..add(TransactionsCreateRequestOneOf1TypeEnum.serializer)
      ..add(TransactionsCreateRequestOneOfTypeEnum.serializer)
      ..add(TransactionsList200Response.serializer)
      ..add(TransactionsList200ResponseTransactionsInner.serializer)
      ..add(TransactionsList200ResponseTransactionsInnerTypeEnum.serializer)
      ..add(TransactionsSpending200Response.serializer)
      ..add(TransactionsSpending200ResponseItemsInner.serializer)
      ..add(TransactionsSummary200Response.serializer)
      ..add(TransactionsSummary200ResponseTotalsInner.serializer)
      ..add(TransactionsUpdateRequest.serializer)
      ..add(UserToolsList200Response.serializer)
      ..add(UserToolsList200ResponseToolsInner.serializer)
      ..add(UserToolsList200ResponseToolsInnerToolIdEnum.serializer)
      ..add(UsersDeleteMeRequest.serializer)
      ..add(UsersExportMe200Response.serializer)
      ..add(UsersExportMe200ResponseFormatVersionEnum.serializer)
      ..add(UsersExportMe200ResponseUser.serializer)
      ..add(UsersUpdateMeRequest.serializer)
      ..add(UsersUpdateMeRequestLocaleEnum.serializer)
      ..add(UsersUpdateMeRequestThemEnum.serializer)
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(AccountsList200ResponseAccountsInner)]),
          () => ListBuilder<AccountsList200ResponseAccountsInner>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(AuthLogin400ResponseErrorsInner)]),
          () => ListBuilder<AuthLogin400ResponseErrorsInner>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(BodyList200ResponseEntriesInner)]),
          () => ListBuilder<BodyList200ResponseEntriesInner>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(BudgetsHistory200ResponseMonthsInner)]),
          () => ListBuilder<BudgetsHistory200ResponseMonthsInner>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(BudgetsList200ResponseBudgetsInner)]),
          () => ListBuilder<BudgetsList200ResponseBudgetsInner>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(CategoriesList200ResponseCategoriesInner)]),
          () => ListBuilder<CategoriesList200ResponseCategoriesInner>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(ExercisesAddFromCatalogRequestItemsInner)]),
          () => ListBuilder<ExercisesAddFromCatalogRequestItemsInner>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(ExercisesList200ResponseExercisesInner)]),
          () => ListBuilder<ExercisesList200ResponseExercisesInner>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(FootballList200ResponseEntriesInner)]),
          () => ListBuilder<FootballList200ResponseEntriesInner>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GoalsContributions200ResponseContributionsInner)
          ]),
          () => ListBuilder<GoalsContributions200ResponseContributionsInner>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GoalsList200ResponseGoalsInner)]),
          () => ListBuilder<GoalsList200ResponseGoalsInner>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(HabitsList200ResponseHabitsInner)]),
          () => ListBuilder<HabitsList200ResponseHabitsInner>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(LabelsList200ResponseLabelsInner)]),
          () => ListBuilder<LabelsList200ResponseLabelsInner>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(ProgressGet200ResponseExercisesInner)]),
          () => ListBuilder<ProgressGet200ResponseExercisesInner>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(ProgressGet200ResponseExercisesInnerPointsInner)
          ]),
          () => ListBuilder<ProgressGet200ResponseExercisesInnerPointsInner>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(ProgressGet200ResponseExercisesInnerRecordsInner)
          ]),
          () => ListBuilder<ProgressGet200ResponseExercisesInnerRecordsInner>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(ProjectsList200ResponseProjectsInner)]),
          () => ListBuilder<ProjectsList200ResponseProjectsInner>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(RatesList200ResponseRatesInner)]),
          () => ListBuilder<RatesList200ResponseRatesInner>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(String)]),
          () => ListBuilder<String>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(RecurringList200ResponseRecurringInner)]),
          () => ListBuilder<RecurringList200ResponseRecurringInner>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(ReportsMonthly200ResponseMonthsInner)]),
          () => ListBuilder<ReportsMonthly200ResponseMonthsInner>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(SessionsList200ResponseSessionsInner)]),
          () => ListBuilder<SessionsList200ResponseSessionsInner>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(SessionsStart201ResponseExercisesInner)]),
          () => ListBuilder<SessionsStart201ResponseExercisesInner>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(SessionsStart201ResponseExercisesInnerSetsInner)
          ]),
          () => ListBuilder<SessionsStart201ResponseExercisesInnerSetsInner>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(String)]),
          () => ListBuilder<String>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(String)]),
          () => ListBuilder<String>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(String)]),
          () => ListBuilder<String>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(String)]),
          () => ListBuilder<String>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(TasksList200ResponseTasksInner)]),
          () => ListBuilder<TasksList200ResponseTasksInner>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(TemplatesCreateRequestItemsInner)]),
          () => ListBuilder<TemplatesCreateRequestItemsInner>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(TemplatesCreateRequestItemsInner)]),
          () => ListBuilder<TemplatesCreateRequestItemsInner>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(TemplatesList200ResponseTemplatesInner)]),
          () => ListBuilder<TemplatesList200ResponseTemplatesInner>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(TemplatesList200ResponseTemplatesInnerItemsInner)
          ]),
          () => ListBuilder<TemplatesList200ResponseTemplatesInnerItemsInner>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(TransactionsList200ResponseTransactionsInner)
          ]),
          () => ListBuilder<TransactionsList200ResponseTransactionsInner>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(TransactionsSpending200ResponseItemsInner)
          ]),
          () => ListBuilder<TransactionsSpending200ResponseItemsInner>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(TransactionsSummary200ResponseTotalsInner)
          ]),
          () => ListBuilder<TransactionsSummary200ResponseTotalsInner>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(UserToolsList200ResponseToolsInner)]),
          () => ListBuilder<UserToolsList200ResponseToolsInner>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(int)]),
          () => ListBuilder<int>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(int)]),
          () => ListBuilder<int>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(int)]),
          () => ListBuilder<int>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Date)]),
          () => ListBuilder<Date>())
      ..addBuilderFactory(
          const FullType(BuiltMap, const [
            const FullType(String),
            const FullType(BackupRestore200ResponseSectionsValue)
          ]),
          () => MapBuilder<String, BackupRestore200ResponseSectionsValue>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(String)]),
          () => ListBuilder<String>())
      ..addBuilderFactory(
          const FullType(BuiltMap, const [
            const FullType(String),
            const FullType(
                BuiltList, const [const FullType.nullable(JsonObject)])
          ]),
          () => MapBuilder<String, BuiltList<JsonObject?>>())
      ..addBuilderFactory(
          const FullType(BuiltMap, const [
            const FullType(String),
            const FullType(
                BuiltList, const [const FullType.nullable(JsonObject)])
          ]),
          () => MapBuilder<String, BuiltList<JsonObject?>>())
      ..addBuilderFactory(
          const FullType(BuiltMap, const [
            const FullType(String),
            const FullType.nullable(JsonObject)
          ]),
          () => MapBuilder<String, JsonObject?>()))
    .build();

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
