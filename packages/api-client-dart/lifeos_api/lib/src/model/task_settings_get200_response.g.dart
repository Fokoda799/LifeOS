// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_settings_get200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TaskSettingsGet200Response extends TaskSettingsGet200Response {
  @override
  final bool emailReminders;

  factory _$TaskSettingsGet200Response(
          [void Function(TaskSettingsGet200ResponseBuilder)? updates]) =>
      (TaskSettingsGet200ResponseBuilder()..update(updates))._build();

  _$TaskSettingsGet200Response._({required this.emailReminders}) : super._();
  @override
  TaskSettingsGet200Response rebuild(
          void Function(TaskSettingsGet200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TaskSettingsGet200ResponseBuilder toBuilder() =>
      TaskSettingsGet200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TaskSettingsGet200Response &&
        emailReminders == other.emailReminders;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, emailReminders.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TaskSettingsGet200Response')
          ..add('emailReminders', emailReminders))
        .toString();
  }
}

class TaskSettingsGet200ResponseBuilder
    implements
        Builder<TaskSettingsGet200Response, TaskSettingsGet200ResponseBuilder> {
  _$TaskSettingsGet200Response? _$v;

  bool? _emailReminders;
  bool? get emailReminders => _$this._emailReminders;
  set emailReminders(bool? emailReminders) =>
      _$this._emailReminders = emailReminders;

  TaskSettingsGet200ResponseBuilder() {
    TaskSettingsGet200Response._defaults(this);
  }

  TaskSettingsGet200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _emailReminders = $v.emailReminders;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TaskSettingsGet200Response other) {
    _$v = other as _$TaskSettingsGet200Response;
  }

  @override
  void update(void Function(TaskSettingsGet200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TaskSettingsGet200Response build() => _build();

  _$TaskSettingsGet200Response _build() {
    final _$result = _$v ??
        _$TaskSettingsGet200Response._(
          emailReminders: BuiltValueNullFieldError.checkNotNull(
              emailReminders, r'TaskSettingsGet200Response', 'emailReminders'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
