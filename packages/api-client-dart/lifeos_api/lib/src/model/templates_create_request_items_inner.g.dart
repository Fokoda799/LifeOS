// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'templates_create_request_items_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TemplatesCreateRequestItemsInner
    extends TemplatesCreateRequestItemsInner {
  @override
  final String exerciseId;
  @override
  final int sets;
  @override
  final int? reps;
  @override
  final num? weightKg;
  @override
  final int? durationSeconds;

  factory _$TemplatesCreateRequestItemsInner(
          [void Function(TemplatesCreateRequestItemsInnerBuilder)? updates]) =>
      (TemplatesCreateRequestItemsInnerBuilder()..update(updates))._build();

  _$TemplatesCreateRequestItemsInner._(
      {required this.exerciseId,
      required this.sets,
      this.reps,
      this.weightKg,
      this.durationSeconds})
      : super._();
  @override
  TemplatesCreateRequestItemsInner rebuild(
          void Function(TemplatesCreateRequestItemsInnerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TemplatesCreateRequestItemsInnerBuilder toBuilder() =>
      TemplatesCreateRequestItemsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TemplatesCreateRequestItemsInner &&
        exerciseId == other.exerciseId &&
        sets == other.sets &&
        reps == other.reps &&
        weightKg == other.weightKg &&
        durationSeconds == other.durationSeconds;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, exerciseId.hashCode);
    _$hash = $jc(_$hash, sets.hashCode);
    _$hash = $jc(_$hash, reps.hashCode);
    _$hash = $jc(_$hash, weightKg.hashCode);
    _$hash = $jc(_$hash, durationSeconds.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TemplatesCreateRequestItemsInner')
          ..add('exerciseId', exerciseId)
          ..add('sets', sets)
          ..add('reps', reps)
          ..add('weightKg', weightKg)
          ..add('durationSeconds', durationSeconds))
        .toString();
  }
}

class TemplatesCreateRequestItemsInnerBuilder
    implements
        Builder<TemplatesCreateRequestItemsInner,
            TemplatesCreateRequestItemsInnerBuilder> {
  _$TemplatesCreateRequestItemsInner? _$v;

  String? _exerciseId;
  String? get exerciseId => _$this._exerciseId;
  set exerciseId(String? exerciseId) => _$this._exerciseId = exerciseId;

  int? _sets;
  int? get sets => _$this._sets;
  set sets(int? sets) => _$this._sets = sets;

  int? _reps;
  int? get reps => _$this._reps;
  set reps(int? reps) => _$this._reps = reps;

  num? _weightKg;
  num? get weightKg => _$this._weightKg;
  set weightKg(num? weightKg) => _$this._weightKg = weightKg;

  int? _durationSeconds;
  int? get durationSeconds => _$this._durationSeconds;
  set durationSeconds(int? durationSeconds) =>
      _$this._durationSeconds = durationSeconds;

  TemplatesCreateRequestItemsInnerBuilder() {
    TemplatesCreateRequestItemsInner._defaults(this);
  }

  TemplatesCreateRequestItemsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _exerciseId = $v.exerciseId;
      _sets = $v.sets;
      _reps = $v.reps;
      _weightKg = $v.weightKg;
      _durationSeconds = $v.durationSeconds;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TemplatesCreateRequestItemsInner other) {
    _$v = other as _$TemplatesCreateRequestItemsInner;
  }

  @override
  void update(void Function(TemplatesCreateRequestItemsInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TemplatesCreateRequestItemsInner build() => _build();

  _$TemplatesCreateRequestItemsInner _build() {
    final _$result = _$v ??
        _$TemplatesCreateRequestItemsInner._(
          exerciseId: BuiltValueNullFieldError.checkNotNull(
              exerciseId, r'TemplatesCreateRequestItemsInner', 'exerciseId'),
          sets: BuiltValueNullFieldError.checkNotNull(
              sets, r'TemplatesCreateRequestItemsInner', 'sets'),
          reps: reps,
          weightKg: weightKg,
          durationSeconds: durationSeconds,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
