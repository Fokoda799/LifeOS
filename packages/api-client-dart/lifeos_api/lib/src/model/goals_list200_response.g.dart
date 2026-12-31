// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goals_list200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GoalsList200Response extends GoalsList200Response {
  @override
  final BuiltList<GoalsList200ResponseGoalsInner> goals;

  factory _$GoalsList200Response(
          [void Function(GoalsList200ResponseBuilder)? updates]) =>
      (GoalsList200ResponseBuilder()..update(updates))._build();

  _$GoalsList200Response._({required this.goals}) : super._();
  @override
  GoalsList200Response rebuild(
          void Function(GoalsList200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GoalsList200ResponseBuilder toBuilder() =>
      GoalsList200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GoalsList200Response && goals == other.goals;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, goals.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GoalsList200Response')
          ..add('goals', goals))
        .toString();
  }
}

class GoalsList200ResponseBuilder
    implements Builder<GoalsList200Response, GoalsList200ResponseBuilder> {
  _$GoalsList200Response? _$v;

  ListBuilder<GoalsList200ResponseGoalsInner>? _goals;
  ListBuilder<GoalsList200ResponseGoalsInner> get goals =>
      _$this._goals ??= ListBuilder<GoalsList200ResponseGoalsInner>();
  set goals(ListBuilder<GoalsList200ResponseGoalsInner>? goals) =>
      _$this._goals = goals;

  GoalsList200ResponseBuilder() {
    GoalsList200Response._defaults(this);
  }

  GoalsList200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _goals = $v.goals.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GoalsList200Response other) {
    _$v = other as _$GoalsList200Response;
  }

  @override
  void update(void Function(GoalsList200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GoalsList200Response build() => _build();

  _$GoalsList200Response _build() {
    _$GoalsList200Response _$result;
    try {
      _$result = _$v ??
          _$GoalsList200Response._(
            goals: goals.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'goals';
        goals.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GoalsList200Response', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
