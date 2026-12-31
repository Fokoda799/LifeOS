// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tasks_create_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const TasksCreateRequestRecurrenceEnum
    _$tasksCreateRequestRecurrenceEnum_daily =
    const TasksCreateRequestRecurrenceEnum._('daily');
const TasksCreateRequestRecurrenceEnum
    _$tasksCreateRequestRecurrenceEnum_weekdays =
    const TasksCreateRequestRecurrenceEnum._('weekdays');
const TasksCreateRequestRecurrenceEnum
    _$tasksCreateRequestRecurrenceEnum_weekly =
    const TasksCreateRequestRecurrenceEnum._('weekly');
const TasksCreateRequestRecurrenceEnum
    _$tasksCreateRequestRecurrenceEnum_monthly =
    const TasksCreateRequestRecurrenceEnum._('monthly');

TasksCreateRequestRecurrenceEnum _$tasksCreateRequestRecurrenceEnumValueOf(
    String name) {
  switch (name) {
    case 'daily':
      return _$tasksCreateRequestRecurrenceEnum_daily;
    case 'weekdays':
      return _$tasksCreateRequestRecurrenceEnum_weekdays;
    case 'weekly':
      return _$tasksCreateRequestRecurrenceEnum_weekly;
    case 'monthly':
      return _$tasksCreateRequestRecurrenceEnum_monthly;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<TasksCreateRequestRecurrenceEnum>
    _$tasksCreateRequestRecurrenceEnumValues = BuiltSet<
        TasksCreateRequestRecurrenceEnum>(const <TasksCreateRequestRecurrenceEnum>[
  _$tasksCreateRequestRecurrenceEnum_daily,
  _$tasksCreateRequestRecurrenceEnum_weekdays,
  _$tasksCreateRequestRecurrenceEnum_weekly,
  _$tasksCreateRequestRecurrenceEnum_monthly,
]);

Serializer<TasksCreateRequestRecurrenceEnum>
    _$tasksCreateRequestRecurrenceEnumSerializer =
    _$TasksCreateRequestRecurrenceEnumSerializer();

class _$TasksCreateRequestRecurrenceEnumSerializer
    implements PrimitiveSerializer<TasksCreateRequestRecurrenceEnum> {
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
  final Iterable<Type> types = const <Type>[TasksCreateRequestRecurrenceEnum];
  @override
  final String wireName = 'TasksCreateRequestRecurrenceEnum';

  @override
  Object serialize(
          Serializers serializers, TasksCreateRequestRecurrenceEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  TasksCreateRequestRecurrenceEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      TasksCreateRequestRecurrenceEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$TasksCreateRequest extends TasksCreateRequest {
  @override
  final String title;
  @override
  final String? notes;
  @override
  final String? projectId;
  @override
  final Date? dueDate;
  @override
  final num? priority;
  @override
  final TasksCreateRequestRecurrenceEnum? recurrence;
  @override
  final BuiltList<String>? labelIds;
  @override
  final String? parentId;

  factory _$TasksCreateRequest(
          [void Function(TasksCreateRequestBuilder)? updates]) =>
      (TasksCreateRequestBuilder()..update(updates))._build();

  _$TasksCreateRequest._(
      {required this.title,
      this.notes,
      this.projectId,
      this.dueDate,
      this.priority,
      this.recurrence,
      this.labelIds,
      this.parentId})
      : super._();
  @override
  TasksCreateRequest rebuild(
          void Function(TasksCreateRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TasksCreateRequestBuilder toBuilder() =>
      TasksCreateRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TasksCreateRequest &&
        title == other.title &&
        notes == other.notes &&
        projectId == other.projectId &&
        dueDate == other.dueDate &&
        priority == other.priority &&
        recurrence == other.recurrence &&
        labelIds == other.labelIds &&
        parentId == other.parentId;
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
    _$hash = $jc(_$hash, parentId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TasksCreateRequest')
          ..add('title', title)
          ..add('notes', notes)
          ..add('projectId', projectId)
          ..add('dueDate', dueDate)
          ..add('priority', priority)
          ..add('recurrence', recurrence)
          ..add('labelIds', labelIds)
          ..add('parentId', parentId))
        .toString();
  }
}

class TasksCreateRequestBuilder
    implements Builder<TasksCreateRequest, TasksCreateRequestBuilder> {
  _$TasksCreateRequest? _$v;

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

  TasksCreateRequestRecurrenceEnum? _recurrence;
  TasksCreateRequestRecurrenceEnum? get recurrence => _$this._recurrence;
  set recurrence(TasksCreateRequestRecurrenceEnum? recurrence) =>
      _$this._recurrence = recurrence;

  ListBuilder<String>? _labelIds;
  ListBuilder<String> get labelIds =>
      _$this._labelIds ??= ListBuilder<String>();
  set labelIds(ListBuilder<String>? labelIds) => _$this._labelIds = labelIds;

  String? _parentId;
  String? get parentId => _$this._parentId;
  set parentId(String? parentId) => _$this._parentId = parentId;

  TasksCreateRequestBuilder() {
    TasksCreateRequest._defaults(this);
  }

  TasksCreateRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _title = $v.title;
      _notes = $v.notes;
      _projectId = $v.projectId;
      _dueDate = $v.dueDate;
      _priority = $v.priority;
      _recurrence = $v.recurrence;
      _labelIds = $v.labelIds?.toBuilder();
      _parentId = $v.parentId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TasksCreateRequest other) {
    _$v = other as _$TasksCreateRequest;
  }

  @override
  void update(void Function(TasksCreateRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TasksCreateRequest build() => _build();

  _$TasksCreateRequest _build() {
    _$TasksCreateRequest _$result;
    try {
      _$result = _$v ??
          _$TasksCreateRequest._(
            title: BuiltValueNullFieldError.checkNotNull(
                title, r'TasksCreateRequest', 'title'),
            notes: notes,
            projectId: projectId,
            dueDate: dueDate,
            priority: priority,
            recurrence: recurrence,
            labelIds: _labelIds?.build(),
            parentId: parentId,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'labelIds';
        _labelIds?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'TasksCreateRequest', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
