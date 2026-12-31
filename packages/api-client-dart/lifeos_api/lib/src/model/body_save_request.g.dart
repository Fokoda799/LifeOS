// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_save_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BodySaveRequest extends BodySaveRequest {
  @override
  final Date date;
  @override
  final num weightKg;
  @override
  final num? bodyFatPct;
  @override
  final num? waistCm;

  factory _$BodySaveRequest([void Function(BodySaveRequestBuilder)? updates]) =>
      (BodySaveRequestBuilder()..update(updates))._build();

  _$BodySaveRequest._(
      {required this.date,
      required this.weightKg,
      this.bodyFatPct,
      this.waistCm})
      : super._();
  @override
  BodySaveRequest rebuild(void Function(BodySaveRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BodySaveRequestBuilder toBuilder() => BodySaveRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BodySaveRequest &&
        date == other.date &&
        weightKg == other.weightKg &&
        bodyFatPct == other.bodyFatPct &&
        waistCm == other.waistCm;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, date.hashCode);
    _$hash = $jc(_$hash, weightKg.hashCode);
    _$hash = $jc(_$hash, bodyFatPct.hashCode);
    _$hash = $jc(_$hash, waistCm.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BodySaveRequest')
          ..add('date', date)
          ..add('weightKg', weightKg)
          ..add('bodyFatPct', bodyFatPct)
          ..add('waistCm', waistCm))
        .toString();
  }
}

class BodySaveRequestBuilder
    implements Builder<BodySaveRequest, BodySaveRequestBuilder> {
  _$BodySaveRequest? _$v;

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

  BodySaveRequestBuilder() {
    BodySaveRequest._defaults(this);
  }

  BodySaveRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _date = $v.date;
      _weightKg = $v.weightKg;
      _bodyFatPct = $v.bodyFatPct;
      _waistCm = $v.waistCm;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BodySaveRequest other) {
    _$v = other as _$BodySaveRequest;
  }

  @override
  void update(void Function(BodySaveRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BodySaveRequest build() => _build();

  _$BodySaveRequest _build() {
    final _$result = _$v ??
        _$BodySaveRequest._(
          date: BuiltValueNullFieldError.checkNotNull(
              date, r'BodySaveRequest', 'date'),
          weightKg: BuiltValueNullFieldError.checkNotNull(
              weightKg, r'BodySaveRequest', 'weightKg'),
          bodyFatPct: bodyFatPct,
          waistCm: waistCm,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
