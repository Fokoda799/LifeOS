// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habits_list200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$HabitsList200Response extends HabitsList200Response {
  @override
  final BuiltList<HabitsList200ResponseHabitsInner> habits;

  factory _$HabitsList200Response(
          [void Function(HabitsList200ResponseBuilder)? updates]) =>
      (HabitsList200ResponseBuilder()..update(updates))._build();

  _$HabitsList200Response._({required this.habits}) : super._();
  @override
  HabitsList200Response rebuild(
          void Function(HabitsList200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  HabitsList200ResponseBuilder toBuilder() =>
      HabitsList200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is HabitsList200Response && habits == other.habits;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, habits.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'HabitsList200Response')
          ..add('habits', habits))
        .toString();
  }
}

class HabitsList200ResponseBuilder
    implements Builder<HabitsList200Response, HabitsList200ResponseBuilder> {
  _$HabitsList200Response? _$v;

  ListBuilder<HabitsList200ResponseHabitsInner>? _habits;
  ListBuilder<HabitsList200ResponseHabitsInner> get habits =>
      _$this._habits ??= ListBuilder<HabitsList200ResponseHabitsInner>();
  set habits(ListBuilder<HabitsList200ResponseHabitsInner>? habits) =>
      _$this._habits = habits;

  HabitsList200ResponseBuilder() {
    HabitsList200Response._defaults(this);
  }

  HabitsList200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _habits = $v.habits.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(HabitsList200Response other) {
    _$v = other as _$HabitsList200Response;
  }

  @override
  void update(void Function(HabitsList200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  HabitsList200Response build() => _build();

  _$HabitsList200Response _build() {
    _$HabitsList200Response _$result;
    try {
      _$result = _$v ??
          _$HabitsList200Response._(
            habits: habits.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'habits';
        habits.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'HabitsList200Response', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
