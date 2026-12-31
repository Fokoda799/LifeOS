// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_list200_response_entries_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BodyList200ResponseEntriesInner
    extends BodyList200ResponseEntriesInner {
  @override
  final String id;
  @override
  final Date date;
  @override
  final num weightKg;
  @override
  final num? bodyFatPct;
  @override
  final num? waistCm;
  @override
  final DateTime createdAt;

  factory _$BodyList200ResponseEntriesInner(
          [void Function(BodyList200ResponseEntriesInnerBuilder)? updates]) =>
      (BodyList200ResponseEntriesInnerBuilder()..update(updates))._build();

  _$BodyList200ResponseEntriesInner._(
      {required this.id,
      required this.date,
      required this.weightKg,
      this.bodyFatPct,
      this.waistCm,
      required this.createdAt})
      : super._();
  @override
  BodyList200ResponseEntriesInner rebuild(
          void Function(BodyList200ResponseEntriesInnerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BodyList200ResponseEntriesInnerBuilder toBuilder() =>
      BodyList200ResponseEntriesInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BodyList200ResponseEntriesInner &&
        id == other.id &&
        date == other.date &&
        weightKg == other.weightKg &&
        bodyFatPct == other.bodyFatPct &&
        waistCm == other.waistCm &&
        createdAt == other.createdAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, date.hashCode);
    _$hash = $jc(_$hash, weightKg.hashCode);
    _$hash = $jc(_$hash, bodyFatPct.hashCode);
    _$hash = $jc(_$hash, waistCm.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BodyList200ResponseEntriesInner')
          ..add('id', id)
          ..add('date', date)
          ..add('weightKg', weightKg)
          ..add('bodyFatPct', bodyFatPct)
          ..add('waistCm', waistCm)
          ..add('createdAt', createdAt))
        .toString();
  }
}

class BodyList200ResponseEntriesInnerBuilder
    implements
        Builder<BodyList200ResponseEntriesInner,
            BodyList200ResponseEntriesInnerBuilder> {
  _$BodyList200ResponseEntriesInner? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  Date? _date;
  Date? get date => _$this._date;
  set date(Date? date) => _$this._date = date;

  num? _weightKg;
  num? get weightKg => _$this._weightKg;
  set weightKg(num? weightKg) => _$this._weightKg = weightKg;

  num? _bodyFatPct;
  num? get bodyFatPct => _$this._bodyFatPct;
  set bodyFatPct(num? bodyFatPct) => _$this._bodyFatPct = bodyFatPct;

  num? _waistCm;
  num? get waistCm => _$this._waistCm;
  set waistCm(num? waistCm) => _$this._waistCm = waistCm;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  BodyList200ResponseEntriesInnerBuilder() {
    BodyList200ResponseEntriesInner._defaults(this);
  }

  BodyList200ResponseEntriesInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _date = $v.date;
      _weightKg = $v.weightKg;
      _bodyFatPct = $v.bodyFatPct;
      _waistCm = $v.waistCm;
      _createdAt = $v.createdAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BodyList200ResponseEntriesInner other) {
    _$v = other as _$BodyList200ResponseEntriesInner;
  }

  @override
  void update(void Function(BodyList200ResponseEntriesInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BodyList200ResponseEntriesInner build() => _build();

  _$BodyList200ResponseEntriesInner _build() {
    final _$result = _$v ??
        _$BodyList200ResponseEntriesInner._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'BodyList200ResponseEntriesInner', 'id'),
          date: BuiltValueNullFieldError.checkNotNull(
              date, r'BodyList200ResponseEntriesInner', 'date'),
          weightKg: BuiltValueNullFieldError.checkNotNull(
              weightKg, r'BodyList200ResponseEntriesInner', 'weightKg'),
          bodyFatPct: bodyFatPct,
          waistCm: waistCm,
          createdAt: BuiltValueNullFieldError.checkNotNull(
              createdAt, r'BodyList200ResponseEntriesInner', 'createdAt'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
