// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tasks_update_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const TasksUpdateRequestRecurrenceEnum
    _$tasksUpdateRequestRecurrenceEnum_daily =
    const TasksUpdateRequestRecurrenceEnum._('daily');
const TasksUpdateRequestRecurrenceEnum
    _$tasksUpdateRequestRecurrenceEnum_weekdays =
    const TasksUpdateRequestRecurrenceEnum._('weekdays');
const TasksUpdateRequestRecurrenceEnum
    _$tasksUpdateRequestRecurrenceEnum_weekly =
    const TasksUpdateRequestRecurrenceEnum._('weekly');
const TasksUpdateRequestRecurrenceEnum
    _$tasksUpdateRequestRecurrenceEnum_monthly =
    const TasksUpdateRequestRecurrenceEnum._('monthly');

TasksUpdateRequestRecurrenceEnum _$tasksUpdateRequestRecurrenceEnumValueOf(
    String name) {
  switch (name) {
    case 'daily':
      return _$tasksUpdateRequestRecurrenceEnum_daily;
    case 'weekdays':
      return _$tasksUpdateRequestRecurrenceEnum_weekdays;
    case 'weekly':
      return _$tasksUpdateRequestRecurrenceEnum_weekly;
    case 'monthly':
      return _$tasksUpdateRequestRecurrenceEnum_monthly;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<TasksUpdateRequestRecurrenceEnum>
    _$tasksUpdateRequestRecurrenceEnumValues = BuiltSet<
        TasksUpdateRequestRecurrenceEnum>(const <TasksUpdateRequestRecurrenceEnum>[
  _$tasksUpdateRequestRecurrenceEnum_daily,
  _$tasksUpdateRequestRecurrenceEnum_weekdays,
  _$tasksUpdateRequestRecurrenceEnum_weekly,
  _$tasksUpdateRequestRecurrenceEnum_monthly,
]);

const TasksUpdateRequestStatusEnum _$tasksUpdateRequestStatusEnum_todo =
    const TasksUpdateRequestStatusEnum._('todo');
const TasksUpdateRequestStatusEnum _$tasksUpdateRequestStatusEnum_doing =
    const TasksUpdateRequestStatusEnum._('doing');
const TasksUpdateRequestStatusEnum _$tasksUpdateRequestStatusEnum_done =
    const TasksUpdateRequestStatusEnum._('done');

TasksUpdateRequestStatusEnum _$tasksUpdateRequestStatusEnumValueOf(
    String name) {
  switch (name) {
    case 'todo':
      return _$tasksUpdateRequestStatusEnum_todo;
    case 'doing':
      return _$tasksUpdateRequestStatusEnum_doing;
    case 'done':
      return _$tasksUpdateRequestStatusEnum_done;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<TasksUpdateRequestStatusEnum>
    _$tasksUpdateRequestStatusEnumValues =
    BuiltSet<TasksUpdateRequestStatusEnum>(const <TasksUpdateRequestStatusEnum>[
  _$tasksUpdateRequestStatusEnum_todo,
  _$tasksUpdateRequestStatusEnum_doing,
  _$tasksUpdateRequestStatusEnum_done,
]);

Serializer<TasksUpdateRequestRecurrenceEnum>
    _$tasksUpdateRequestRecurrenceEnumSerializer =
    _$TasksUpdateRequestRecurrenceEnumSerializer();
Serializer<TasksUpdateRequestStatusEnum>
    _$tasksUpdateRequestStatusEnumSerializer =
    _$TasksUpdateRequestStatusEnumSerializer();

class _$TasksUpdateRequestRecurrenceEnumSerializer
    implements PrimitiveSerializer<TasksUpdateRequestRecurrenceEnum> {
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
  final Iterable<Type> types = const <Type>[TasksUpdateRequestRecurrenceEnum];
  @override
  final String wireName = 'TasksUpdateRequestRecurrenceEnum';

  @override
  Object serialize(
          Serializers serializers, TasksUpdateRequestRecurrenceEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  TasksUpdateRequestRecurrenceEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      TasksUpdateRequestRecurrenceEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$TasksUpdateRequestStatusEnumSerializer
    implements PrimitiveSerializer<TasksUpdateRequestStatusEnum> {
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
  final Iterable<Type> types = const <Type>[TasksUpdateRequestStatusEnum];
  @override
  final String wireName = 'TasksUpdateRequestStatusEnum';

  @override
  Object serialize(Serializers serializers, TasksUpdateRequestStatusEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  TasksUpdateRequestStatusEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      TasksUpdateRequestStatusEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$TasksUpdateRequest extends TasksUpdateRequest {
  @override
  final String? title;
  @override
  final String? notes;
  @override
  final String? projectId;
  @override
  final Date? dueDate;
  @override
  final num? priority;
  @override
  final TasksUpdateRequestRecurrenceEnum? recurrence;
  @override
  final BuiltList<String>? labelIds;
  @override
  final bool? completed;
  @override
  final TasksUpdateRequestStatusEnum? status;

  factory _$TasksUpdateRequest(
          [void Function(TasksUpdateRequestBuilder)? updates]) =>
      (TasksUpdateRequestBuilder()..update(updates))._build();

  _$TasksUpdateRequest._(
      {this.title,
      this.notes,
      this.projectId,
      this.dueDate,
      this.priority,
      this.recurrence,
      this.labelIds,
      this.completed,
      this.status})
      : super._();
  @override
  TasksUpdateRequest rebuild(
          void Function(TasksUpdateRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TasksUpdateRequestBuilder toBuilder() =>
      TasksUpdateRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TasksUpdateRequest &&
        title == other.title &&
        notes == other.notes &&
        projectId == other.projectId &&
        dueDate == other.dueDate &&
        priority == other.priority &&
        recurrence == other.recurrence &&
        labelIds == other.labelIds &&
        completed == other.completed &&
        status == other.status;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, notes.hashCode);
    _$hash = $jc(_$hash, projectId.hashCode);
    _$hash = $jc(_$hash, dueDate.hashCode);
    _$hash = $jc(_$hash, priority.hashCode);
    _$hash = $jc(_$hash, recurrence.hashCode);
    _$hash = $jc(_$hash, labelIds.hashCode);
    _$hash = $jc(_$hash, completed.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TasksUpdateRequest')
          ..add('title', title)
          ..add('notes', notes)
          ..add('projectId', projectId)
          ..add('dueDate', dueDate)
          ..add('priority', priority)
          ..add('recurrence', recurrence)
          ..add('labelIds', labelIds)
          ..add('completed', completed)
          ..add('status', status))
        .toString();
  }
}

class TasksUpdateRequestBuilder
    implements Builder<TasksUpdateRequest, TasksUpdateRequestBuilder> {
  _$TasksUpdateRequest? _$v;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _notes;
  String? get notes => _$this._notes;
  set notes(String? notes) => _$this._notes = notes;

  String? _projectId;
  String? get projectId => _$this._projectId;
  set projectId(String? projectId) => _$this._projectId = projectId;

  Date? _dueDate;
  Date? get dueDate => _$this._dueDate;
  set dueDate(Date? dueDate) => _$this._dueDate = dueDate;

  num? _priority;
  num? get priority => _$this._priority;
  set priority(num? priority) => _$this._priority = priority;

  TasksUpdateRequestRecurrenceEnum? _recurrence;
  TasksUpdateRequestRecurrenceEnum? get recurrence => _$this._recurrence;
  set recurrence(TasksUpdateRequestRecurrenceEnum? recurrence) =>
      _$this._recurrence = recurrence;

  ListBuilder<String>? _labelIds;
  ListBuilder<String> get labelIds =>
      _$this._labelIds ??= ListBuilder<String>();
  set labelIds(ListBuilder<String>? labelIds) => _$this._labelIds = labelIds;

  bool? _completed;
  bool? get completed => _$this._completed;
  set completed(bool? completed) => _$this._completed = completed;

  TasksUpdateRequestStatusEnum? _status;
  TasksUpdateRequestStatusEnum? get status => _$this._status;
  set status(TasksUpdateRequestStatusEnum? status) => _$this._status = status;

  TasksUpdateRequestBuilder() {
    TasksUpdateRequest._defaults(this);
  }

  TasksUpdateRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _title = $v.title;
      _notes = $v.notes;
      _projectId = $v.projectId;
      _dueDate = $v.dueDate;
      _priority = $v.priority;
      _recurrence = $v.recurrence;
      _labelIds = $v.labelIds?.toBuilder();
      _completed = $v.completed;
      _status = $v.status;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TasksUpdateRequest other) {
    _$v = other as _$TasksUpdateRequest;
  }

  @override
  void update(void Function(TasksUpdateRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TasksUpdateRequest build() => _build();

  _$TasksUpdateRequest _build() {
    _$TasksUpdateRequest _$result;
    try {
      _$result = _$v ??
          _$TasksUpdateRequest._(
            title: title,
            notes: notes,
            projectId: projectId,
            dueDate: dueDate,
            priority: priority,
            recurrence: recurrence,
            labelIds: _labelIds?.build(),
            completed: completed,
            status: status,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'labelIds';
        _labelIds?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'TasksUpdateRequest', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
