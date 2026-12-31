// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tasks_list200_response_tasks_inner_subtasks.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TasksList200ResponseTasksInnerSubtasks
    extends TasksList200ResponseTasksInnerSubtasks {
  @override
  final int total;
  @override
  final int done;

  factory _$TasksList200ResponseTasksInnerSubtasks(
          [void Function(TasksList200ResponseTasksInnerSubtasksBuilder)?
              updates]) =>
      (TasksList200ResponseTasksInnerSubtasksBuilder()..update(updates))
          ._build();

  _$TasksList200ResponseTasksInnerSubtasks._(
      {required this.total, required this.done})
      : super._();
  @override
  TasksList200ResponseTasksInnerSubtasks rebuild(
          void Function(TasksList200ResponseTasksInnerSubtasksBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TasksList200ResponseTasksInnerSubtasksBuilder toBuilder() =>
      TasksList200ResponseTasksInnerSubtasksBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TasksList200ResponseTasksInnerSubtasks &&
        total == other.total &&
        done == other.done;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, total.hashCode);
    _$hash = $jc(_$hash, done.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'TasksList200ResponseTasksInnerSubtasks')
          ..add('total', total)
          ..add('done', done))
        .toString();
  }
}

class TasksList200ResponseTasksInnerSubtasksBuilder
    implements
        Builder<TasksList200ResponseTasksInnerSubtasks,
            TasksList200ResponseTasksInnerSubtasksBuilder> {
  _$TasksList200ResponseTasksInnerSubtasks? _$v;

  int? _total;
  int? get total => _$this._total;
  set total(int? total) => _$this._total = total;

  int? _done;
  int? get done => _$this._done;
  set done(int? done) => _$this._done = done;

  TasksList200ResponseTasksInnerSubtasksBuilder() {
    TasksList200ResponseTasksInnerSubtasks._defaults(this);
  }

  TasksList200ResponseTasksInnerSubtasksBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _total = $v.total;
      _done = $v.done;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TasksList200ResponseTasksInnerSubtasks other) {
    _$v = other as _$TasksList200ResponseTasksInnerSubtasks;
  }

  @override
  void update(
      void Function(TasksList200ResponseTasksInnerSubtasksBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TasksList200ResponseTasksInnerSubtasks build() => _build();

  _$TasksList200ResponseTasksInnerSubtasks _build() {
    final _$result = _$v ??
        _$TasksList200ResponseTasksInnerSubtasks._(
          total: BuiltValueNullFieldError.checkNotNull(
              total, r'TasksList200ResponseTasksInnerSubtasks', 'total'),
          done: BuiltValueNullFieldError.checkNotNull(
              done, r'TasksList200ResponseTasksInnerSubtasks', 'done'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
