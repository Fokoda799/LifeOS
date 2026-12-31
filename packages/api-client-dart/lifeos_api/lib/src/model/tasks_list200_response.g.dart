// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tasks_list200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TasksList200Response extends TasksList200Response {
  @override
  final BuiltList<TasksList200ResponseTasksInner> tasks;
  @override
  final bool truncated;

  factory _$TasksList200Response(
          [void Function(TasksList200ResponseBuilder)? updates]) =>
      (TasksList200ResponseBuilder()..update(updates))._build();

  _$TasksList200Response._({required this.tasks, required this.truncated})
      : super._();
  @override
  TasksList200Response rebuild(
          void Function(TasksList200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TasksList200ResponseBuilder toBuilder() =>
      TasksList200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TasksList200Response &&
        tasks == other.tasks &&
        truncated == other.truncated;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, tasks.hashCode);
    _$hash = $jc(_$hash, truncated.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TasksList200Response')
          ..add('tasks', tasks)
          ..add('truncated', truncated))
        .toString();
  }
}

class TasksList200ResponseBuilder
    implements Builder<TasksList200Response, TasksList200ResponseBuilder> {
  _$TasksList200Response? _$v;

  ListBuilder<TasksList200ResponseTasksInner>? _tasks;
  ListBuilder<TasksList200ResponseTasksInner> get tasks =>
      _$this._tasks ??= ListBuilder<TasksList200ResponseTasksInner>();
  set tasks(ListBuilder<TasksList200ResponseTasksInner>? tasks) =>
      _$this._tasks = tasks;

  bool? _truncated;
  bool? get truncated => _$this._truncated;
  set truncated(bool? truncated) => _$this._truncated = truncated;

  TasksList200ResponseBuilder() {
    TasksList200Response._defaults(this);
  }

  TasksList200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _tasks = $v.tasks.toBuilder();
      _truncated = $v.truncated;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TasksList200Response other) {
    _$v = other as _$TasksList200Response;
  }

  @override
  void update(void Function(TasksList200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TasksList200Response build() => _build();

  _$TasksList200Response _build() {
    _$TasksList200Response _$result;
    try {
      _$result = _$v ??
          _$TasksList200Response._(
            tasks: tasks.build(),
            truncated: BuiltValueNullFieldError.checkNotNull(
                truncated, r'TasksList200Response', 'truncated'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'tasks';
        tasks.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'TasksList200Response', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
