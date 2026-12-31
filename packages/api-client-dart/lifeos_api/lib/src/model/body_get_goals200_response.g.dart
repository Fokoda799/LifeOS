// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_get_goals200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BodyGetGoals200Response extends BodyGetGoals200Response {
  @override
  final int? workoutsPerWeek;
  @override
  final int? footballPerWeek;
  @override
  final num? targetWeightKg;

  factory _$BodyGetGoals200Response(
          [void Function(BodyGetGoals200ResponseBuilder)? updates]) =>
      (BodyGetGoals200ResponseBuilder()..update(updates))._build();

  _$BodyGetGoals200Response._(
      {this.workoutsPerWeek, this.footballPerWeek, this.targetWeightKg})
      : super._();
  @override
  BodyGetGoals200Response rebuild(
          void Function(BodyGetGoals200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BodyGetGoals200ResponseBuilder toBuilder() =>
      BodyGetGoals200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BodyGetGoals200Response &&
        workoutsPerWeek == other.workoutsPerWeek &&
        footballPerWeek == other.footballPerWeek &&
        targetWeightKg == other.targetWeightKg;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, workoutsPerWeek.hashCode);
    _$hash = $jc(_$hash, footballPerWeek.hashCode);
    _$hash = $jc(_$hash, targetWeightKg.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BodyGetGoals200Response')
          ..add('workoutsPerWeek', workoutsPerWeek)
          ..add('footballPerWeek', footballPerWeek)
          ..add('targetWeightKg', targetWeightKg))
        .toString();
  }
}

class BodyGetGoals200ResponseBuilder
    implements
        Builder<BodyGetGoals200Response, BodyGetGoals200ResponseBuilder> {
  _$BodyGetGoals200Response? _$v;

  int? _workoutsPerWeek;
  int? get workoutsPerWeek => _$this._workoutsPerWeek;
  set workoutsPerWeek(int? workoutsPerWeek) =>
      _$this._workoutsPerWeek = workoutsPerWeek;

  int? _footballPerWeek;
  int? get footballPerWeek => _$this._footballPerWeek;
  set footballPerWeek(int? footballPerWeek) =>
      _$this._footballPerWeek = footballPerWeek;

  num? _targetWeightKg;
  num? get targetWeightKg => _$this._targetWeightKg;
  set targetWeightKg(num? targetWeightKg) =>
      _$this._targetWeightKg = targetWeightKg;

  BodyGetGoals200ResponseBuilder() {
    BodyGetGoals200Response._defaults(this);
  }

  BodyGetGoals200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _workoutsPerWeek = $v.workoutsPerWeek;
      _footballPerWeek = $v.footballPerWeek;
      _targetWeightKg = $v.targetWeightKg;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BodyGetGoals200Response other) {
    _$v = other as _$BodyGetGoals200Response;
  }

  @override
  void update(void Function(BodyGetGoals200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BodyGetGoals200Response build() => _build();

  _$BodyGetGoals200Response _build() {
    final _$result = _$v ??
        _$BodyGetGoals200Response._(
          workoutsPerWeek: workoutsPerWeek,
          footballPerWeek: footballPerWeek,
          targetWeightKg: targetWeightKg,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
