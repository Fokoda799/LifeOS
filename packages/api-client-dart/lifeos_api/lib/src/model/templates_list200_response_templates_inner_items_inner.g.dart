// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'templates_list200_response_templates_inner_items_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TemplatesList200ResponseTemplatesInnerItemsInner
    extends TemplatesList200ResponseTemplatesInnerItemsInner {
  @override
  final String id;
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

  factory _$TemplatesList200ResponseTemplatesInnerItemsInner(
          [void Function(
                  TemplatesList200ResponseTemplatesInnerItemsInnerBuilder)?
              updates]) =>
      (TemplatesList200ResponseTemplatesInnerItemsInnerBuilder()
            ..update(updates))
          ._build();

  _$TemplatesList200ResponseTemplatesInnerItemsInner._(
      {required this.id,
      required this.exerciseId,
      required this.sets,
      this.reps,
      this.weightKg,
      this.durationSeconds})
      : super._();
  @override
  TemplatesList200ResponseTemplatesInnerItemsInner rebuild(
          void Function(TemplatesList200ResponseTemplatesInnerItemsInnerBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TemplatesList200ResponseTemplatesInnerItemsInnerBuilder toBuilder() =>
      TemplatesList200ResponseTemplatesInnerItemsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TemplatesList200ResponseTemplatesInnerItemsInner &&
        id == other.id &&
        exerciseId == other.exerciseId &&
        sets == other.sets &&
        reps == other.reps &&
        weightKg == other.weightKg &&
        durationSeconds == other.durationSeconds;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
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
    return (newBuiltValueToStringHelper(
            r'TemplatesList200ResponseTemplatesInnerItemsInner')
          ..add('id', id)
          ..add('exerciseId', exerciseId)
          ..add('sets', sets)
          ..add('reps', reps)
          ..add('weightKg', weightKg)
          ..add('durationSeconds', durationSeconds))
        .toString();
  }
}

class TemplatesList200ResponseTemplatesInnerItemsInnerBuilder
    implements
        Builder<TemplatesList200ResponseTemplatesInnerItemsInner,
            TemplatesList200ResponseTemplatesInnerItemsInnerBuilder> {
  _$TemplatesList200ResponseTemplatesInnerItemsInner? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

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

  TemplatesList200ResponseTemplatesInnerItemsInnerBuilder() {
    TemplatesList200ResponseTemplatesInnerItemsInner._defaults(this);
  }

  TemplatesList200ResponseTemplatesInnerItemsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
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
  void replace(TemplatesList200ResponseTemplatesInnerItemsInner other) {
    _$v = other as _$TemplatesList200ResponseTemplatesInnerItemsInner;
  }

  @override
  void update(
      void Function(TemplatesList200ResponseTemplatesInnerItemsInnerBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  TemplatesList200ResponseTemplatesInnerItemsInner build() => _build();

  _$TemplatesList200ResponseTemplatesInnerItemsInner _build() {
    final _$result = _$v ??
        _$TemplatesList200ResponseTemplatesInnerItemsInner._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'TemplatesList200ResponseTemplatesInnerItemsInner', 'id'),
          exerciseId: BuiltValueNullFieldError.checkNotNull(
              exerciseId,
              r'TemplatesList200ResponseTemplatesInnerItemsInner',
              'exerciseId'),
          sets: BuiltValueNullFieldError.checkNotNull(sets,
              r'TemplatesList200ResponseTemplatesInnerItemsInner', 'sets'),
          reps: reps,
          weightKg: weightKg,
          durationSeconds: durationSeconds,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
