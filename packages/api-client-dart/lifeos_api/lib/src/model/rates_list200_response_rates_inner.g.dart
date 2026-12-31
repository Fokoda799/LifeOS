// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rates_list200_response_rates_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RatesList200ResponseRatesInner extends RatesList200ResponseRatesInner {
  @override
  final String currency;
  @override
  final String rate;
  @override
  final DateTime updatedAt;

  factory _$RatesList200ResponseRatesInner(
          [void Function(RatesList200ResponseRatesInnerBuilder)? updates]) =>
      (RatesList200ResponseRatesInnerBuilder()..update(updates))._build();

  _$RatesList200ResponseRatesInner._(
      {required this.currency, required this.rate, required this.updatedAt})
      : super._();
  @override
  RatesList200ResponseRatesInner rebuild(
          void Function(RatesList200ResponseRatesInnerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RatesList200ResponseRatesInnerBuilder toBuilder() =>
      RatesList200ResponseRatesInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RatesList200ResponseRatesInner &&
        currency == other.currency &&
        rate == other.rate &&
        updatedAt == other.updatedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, rate.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RatesList200ResponseRatesInner')
          ..add('currency', currency)
          ..add('rate', rate)
          ..add('updatedAt', updatedAt))
        .toString();
  }
}

class RatesList200ResponseRatesInnerBuilder
    implements
        Builder<RatesList200ResponseRatesInner,
            RatesList200ResponseRatesInnerBuilder> {
  _$RatesList200ResponseRatesInner? _$v;

  String? _currency;
  String? get currency => _$this._currency;
  set currency(String? currency) => _$this._currency = currency;

  String? _rate;
  String? get rate => _$this._rate;
  set rate(String? rate) => _$this._rate = rate;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  RatesList200ResponseRatesInnerBuilder() {
    RatesList200ResponseRatesInner._defaults(this);
  }

  RatesList200ResponseRatesInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _currency = $v.currency;
      _rate = $v.rate;
      _updatedAt = $v.updatedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RatesList200ResponseRatesInner other) {
    _$v = other as _$RatesList200ResponseRatesInner;
  }

  @override
  void update(void Function(RatesList200ResponseRatesInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RatesList200ResponseRatesInner build() => _build();

  _$RatesList200ResponseRatesInner _build() {
    final _$result = _$v ??
        _$RatesList200ResponseRatesInner._(
          currency: BuiltValueNullFieldError.checkNotNull(
              currency, r'RatesList200ResponseRatesInner', 'currency'),
          rate: BuiltValueNullFieldError.checkNotNull(
              rate, r'RatesList200ResponseRatesInner', 'rate'),
          updatedAt: BuiltValueNullFieldError.checkNotNull(
              updatedAt, r'RatesList200ResponseRatesInner', 'updatedAt'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
