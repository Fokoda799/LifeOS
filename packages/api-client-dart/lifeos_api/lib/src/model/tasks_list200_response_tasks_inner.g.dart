// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tasks_list200_response_tasks_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const TasksList200ResponseTasksInnerStatusEnum
    _$tasksList200ResponseTasksInnerStatusEnum_todo =
    const TasksList200ResponseTasksInnerStatusEnum._('todo');
const TasksList200ResponseTasksInnerStatusEnum
    _$tasksList200ResponseTasksInnerStatusEnum_doing =
    const TasksList200ResponseTasksInnerStatusEnum._('doing');
const TasksList200ResponseTasksInnerStatusEnum
    _$tasksList200ResponseTasksInnerStatusEnum_done =
    const TasksList200ResponseTasksInnerStatusEnum._('done');

TasksList200ResponseTasksInnerStatusEnum
    _$tasksList200ResponseTasksInnerStatusEnumValueOf(String name) {
  switch (name) {
    case 'todo':
      return _$tasksList200ResponseTasksInnerStatusEnum_todo;
    case 'doing':
      return _$tasksList200ResponseTasksInnerStatusEnum_doing;
    case 'done':
      return _$tasksList200ResponseTasksInnerStatusEnum_done;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<TasksList200ResponseTasksInnerStatusEnum>
    _$tasksList200ResponseTasksInnerStatusEnumValues = BuiltSet<
        TasksList200ResponseTasksInnerStatusEnum>(const <TasksList200ResponseTasksInnerStatusEnum>[
  _$tasksList200ResponseTasksInnerStatusEnum_todo,
  _$tasksList200ResponseTasksInnerStatusEnum_doing,
  _$tasksList200ResponseTasksInnerStatusEnum_done,
]);

const TasksList200ResponseTasksInnerRecurrenceEnum
    _$tasksList200ResponseTasksInnerRecurrenceEnum_daily =
    const TasksList200ResponseTasksInnerRecurrenceEnum._('daily');
const TasksList200ResponseTasksInnerRecurrenceEnum
    _$tasksList200ResponseTasksInnerRecurrenceEnum_weekdays =
    const TasksList200ResponseTasksInnerRecurrenceEnum._('weekdays');
const TasksList200ResponseTasksInnerRecurrenceEnum
    _$tasksList200ResponseTasksInnerRecurrenceEnum_weekly =
    const TasksList200ResponseTasksInnerRecurrenceEnum._('weekly');
const TasksList200ResponseTasksInnerRecurrenceEnum
    _$tasksList200ResponseTasksInnerRecurrenceEnum_monthly =
    const TasksList200ResponseTasksInnerRecurrenceEnum._('monthly');

TasksList200ResponseTasksInnerRecurrenceEnum
    _$tasksList200ResponseTasksInnerRecurrenceEnumValueOf(String name) {
  switch (name) {
    case 'daily':
      return _$tasksList200ResponseTasksInnerRecurrenceEnum_daily;
    case 'weekdays':
      return _$tasksList200ResponseTasksInnerRecurrenceEnum_weekdays;
    case 'weekly':
      return _$tasksList200ResponseTasksInnerRecurrenceEnum_weekly;
    case 'monthly':
      return _$tasksList200ResponseTasksInnerRecurrenceEnum_monthly;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<TasksList200ResponseTasksInnerRecurrenceEnum>
    _$tasksList200ResponseTasksInnerRecurrenceEnumValues = BuiltSet<
        TasksList200ResponseTasksInnerRecurrenceEnum>(const <TasksList200ResponseTasksInnerRecurrenceEnum>[
  _$tasksList200ResponseTasksInnerRecurrenceEnum_daily,
  _$tasksList200ResponseTasksInnerRecurrenceEnum_weekdays,
  _$tasksList200ResponseTasksInnerRecurrenceEnum_weekly,
  _$tasksList200ResponseTasksInnerRecurrenceEnum_monthly,
]);

Serializer<TasksList200ResponseTasksInnerStatusEnum>
    _$tasksList200ResponseTasksInnerStatusEnumSerializer =
    _$TasksList200ResponseTasksInnerStatusEnumSerializer();
Serializer<TasksList200ResponseTasksInnerRecurrenceEnum>
    _$tasksList200ResponseTasksInnerRecurrenceEnumSerializer =
    _$TasksList200ResponseTasksInnerRecurrenceEnumSerializer();

class _$TasksList200ResponseTasksInnerStatusEnumSerializer
    implements PrimitiveSerializer<TasksList200ResponseTasksInnerStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'todo': 'todo',
    'doing': 'doing',
    'done': 'done',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'todo': 'todo',
    'doing': 'doing',
    'done': 'done',
  };

  @override
  final Iterable<Type> types = const <Type>[
    TasksList200ResponseTasksInnerStatusEnum
  ];
  @override
  final String wireName = 'TasksList200ResponseTasksInnerStatusEnum';

  @override
  Object serialize(Serializers serializers,
          TasksList200ResponseTasksInnerStatusEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  TasksList200ResponseTasksInnerStatusEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      TasksList200ResponseTasksInnerStatusEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$TasksList200ResponseTasksInnerRecurrenceEnumSerializer
    implements
        PrimitiveSerializer<TasksList200ResponseTasksInnerRecurrenceEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'daily': 'daily',
    'weekdays': 'weekdays',
    'weekly': 'weekly',
    'monthly': 'monthly',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'daily': 'daily',
    'weekdays': 'weekdays',
    'weekly': 'weekly',
    'monthly': 'monthly',
  };

  @override
  final Iterable<Type> types = const <Type>[
    TasksList200ResponseTasksInnerRecurrenceEnum
  ];
  @override
  final String wireName = 'TasksList200ResponseTasksInnerRecurrenceEnum';

  @override
  Object serialize(Serializers serializers,
          TasksList200ResponseTasksInnerRecurrenceEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  TasksList200ResponseTasksInnerRecurrenceEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      TasksList200ResponseTasksInnerRecurrenceEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$TasksList200ResponseTasksInner extends TasksList200ResponseTasksInner {
  @override
  final String id;
  @override
  final String? projectId;
  @override
  final String title;
  @override
  final String? notes;
  @override
  final Date? dueDate;
  @override
  final DateTime? completedAt;
  @override
  final TasksList200ResponseTasksInnerStatusEnum status;
  @override
  final TasksList200ResponseTasksInnerRecurrenceEnum? recurrence;
  @override
  final num priority;
  @override
  final BuiltList<String> labelIds;
  @override
  final String? parentId;
  @override
  final TasksList200ResponseTasksInnerSubtasks subtasks;
  @override
  final DateTime createdAt;

  factory _$TasksList200ResponseTasksInner(
          [void Function(TasksList200ResponseTasksInnerBuilder)? updates]) =>
      (TasksList200ResponseTasksInnerBuilder()..update(updates))._build();

  _$TasksList200ResponseTasksInner._(
      {required this.id,
      this.projectId,
      required this.title,
      this.notes,
      this.dueDate,
      this.completedAt,
      required this.status,
      this.recurrence,
      required this.priority,
      required this.labelIds,
      this.parentId,
      required this.subtasks,
      required this.createdAt})
      : super._();
  @override
  TasksList200ResponseTasksInner rebuild(
          void Function(TasksList200ResponseTasksInnerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TasksList200ResponseTasksInnerBuilder toBuilder() =>
      TasksList200ResponseTasksInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TasksList200ResponseTasksInner &&
        id == other.id &&
        projectId == other.projectId &&
        title == other.title &&
        notes == other.notes &&
        dueDate == other.dueDate &&
        completedAt == other.completedAt &&
        status == other.status &&
        recurrence == other.recurrence &&
        priority == other.priority &&
        labelIds == other.labelIds &&
        parentId == other.parentId &&
        subtasks == other.subtasks &&
        createdAt == other.createdAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, projectId.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, notes.hashCode);
    _$hash = $jc(_$hash, dueDate.hashCode);
    _$hash = $jc(_$hash, completedAt.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, recurrence.hashCode);
    _$hash = $jc(_$hash, priority.hashCode);
    _$hash = $jc(_$hash, labelIds.hashCode);
    _$hash = $jc(_$hash, parentId.hashCode);
    _$hash = $jc(_$hash, subtasks.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TasksList200ResponseTasksInner')
          ..add('id', id)
          ..add('projectId', projectId)
          ..add('title', title)
          ..add('notes', notes)
          ..add('dueDate', dueDate)
          ..add('completedAt', completedAt)
          ..add('status', status)
          ..add('recurrence', recurrence)
          ..add('priority', priority)
          ..add('labelIds', labelIds)
          ..add('parentId', parentId)
          ..add('subtasks', subtasks)
          ..add('createdAt', createdAt))
        .toString();
  }
}

class TasksList200ResponseTasksInnerBuilder
    implements
        Builder<TasksList200ResponseTasksInner,
            TasksList200ResponseTasksInnerBuilder> {
  _$TasksList200ResponseTasksInner? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _projectId;
  String? get projectId => _$this._projectId;
  set projectId(String? projectId) => _$this._projectId = projectId;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _notes;
  String? get notes => _$this._notes;
  set notes(String? notes) => _$this._notes = notes;

  Date? _dueDate;
  Date? get dueDate => _$this._dueDate;
  set dueDate(Date? dueDate) => _$this._dueDate = dueDate;

  DateTime? _completedAt;
  DateTime? get completedAt => _$this._completedAt;
  set completedAt(DateTime? completedAt) => _$this._completedAt = completedAt;

  TasksList200ResponseTasksInnerStatusEnum? _status;
  TasksList200ResponseTasksInnerStatusEnum? get status => _$this._status;
  set status(TasksList200ResponseTasksInnerStatusEnum? status) =>
      _$this._status = status;

  TasksList200ResponseTasksInnerRecurrenceEnum? _recurrence;
  TasksList200ResponseTasksInnerRecurrenceEnum? get recurrence =>
      _$this._recurrence;
  set recurrence(TasksList200ResponseTasksInnerRecurrenceEnum? recurrence) =>
      _$this._recurrence = recurrence;

  num? _priority;
  num? get priority => _$this._priority;
  set priority(num? priority) => _$this._priority = priority;

  ListBuilder<String>? _labelIds;
  ListBuilder<String> get labelIds =>
      _$this._labelIds ??= ListBuilder<String>();
  set labelIds(ListBuilder<String>? labelIds) => _$this._labelIds = labelIds;

  String? _parentId;
  String? get parentId => _$this._parentId;
  set parentId(String? parentId) => _$this._parentId = parentId;

  TasksList200ResponseTasksInnerSubtasksBuilder? _subtasks;
  TasksList200ResponseTasksInnerSubtasksBuilder get subtasks =>
      _$this._subtasks ??= TasksList200ResponseTasksInnerSubtasksBuilder();
  set subtasks(TasksList200ResponseTasksInnerSubtasksBuilder? subtasks) =>
      _$this._subtasks = subtasks;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  TasksList200ResponseTasksInnerBuilder() {
    TasksList200ResponseTasksInner._defaults(this);
  }

  TasksList200ResponseTasksInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _projectId = $v.projectId;
      _title = $v.title;
      _notes = $v.notes;
      _dueDate = $v.dueDate;
      _completedAt = $v.completedAt;
      _status = $v.status;
      _recurrence = $v.recurrence;
      _priority = $v.priority;
      _labelIds = $v.labelIds.toBuilder();
      _parentId = $v.parentId;
      _subtasks = $v.subtasks.toBuilder();
      _createdAt = $v.createdAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TasksList200ResponseTasksInner other) {
    _$v = other as _$TasksList200ResponseTasksInner;
  }

  @override
  void update(void Function(TasksList200ResponseTasksInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TasksList200ResponseTasksInner build() => _build();

  _$TasksList200ResponseTasksInner _build() {
    _$TasksList200ResponseTasksInner _$result;
    try {
      _$result = _$v ??
          _$TasksList200ResponseTasksInner._(
            id: BuiltValueNullFieldError.checkNotNull(
                id, r'TasksList200ResponseTasksInner', 'id'),
            projectId: projectId,
            title: BuiltValueNullFieldError.checkNotNull(
                title, r'TasksList200ResponseTasksInner', 'title'),
            notes: notes,
            dueDate: dueDate,
            completedAt: completedAt,
            status: BuiltValueNullFieldError.checkNotNull(
                status, r'TasksList200ResponseTasksInner', 'status'),
            recurrence: recurrence,
            priority: BuiltValueNullFieldError.checkNotNull(
                priority, r'TasksList200ResponseTasksInner', 'priority'),
            labelIds: labelIds.build(),
            parentId: parentId,
            subtasks: subtasks.build(),
            createdAt: BuiltValueNullFieldError.checkNotNull(
                createdAt, r'TasksList200ResponseTasksInner', 'createdAt'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'labelIds';
        labelIds.build();

        _$failedField = 'subtasks';
        subtasks.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'TasksList200ResponseTasksInner', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
