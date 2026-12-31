// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rates_list200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RatesList200Response extends RatesList200Response {
  @override
  final String base_;
  @override
  final BuiltList<RatesList200ResponseRatesInner> rates;
  @override
  final BuiltList<String> used;

  factory _$RatesList200Response(
          [void Function(RatesList200ResponseBuilder)? updates]) =>
      (RatesList200ResponseBuilder()..update(updates))._build();

  _$RatesList200Response._(
      {required this.base_, required this.rates, required this.used})
      : super._();
  @override
  RatesList200Response rebuild(
          void Function(RatesList200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RatesList200ResponseBuilder toBuilder() =>
      RatesList200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RatesList200Response &&
        base_ == other.base_ &&
        rates == other.rates &&
        used == other.used;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, base_.hashCode);
    _$hash = $jc(_$hash, rates.hashCode);
    _$hash = $jc(_$hash, used.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RatesList200Response')
          ..add('base_', base_)
          ..add('rates', rates)
          ..add('used', used))
        .toString();
  }
}

class RatesList200ResponseBuilder
    implements Builder<RatesList200Response, RatesList200ResponseBuilder> {
  _$RatesList200Response? _$v;

  String? _base_;
  String? get base_ => _$this._base_;
  set base_(String? base_) => _$this._base_ = base_;

  ListBuilder<RatesList200ResponseRatesInner>? _rates;
  ListBuilder<RatesList200ResponseRatesInner> get rates =>
      _$this._rates ??= ListBuilder<RatesList200ResponseRatesInner>();
  set rates(ListBuilder<RatesList200ResponseRatesInner>? rates) =>
      _$this._rates = rates;

  ListBuilder<String>? _used;
  ListBuilder<String> get used => _$this._used ??= ListBuilder<String>();
  set used(ListBuilder<String>? used) => _$this._used = used;

  RatesList200ResponseBuilder() {
    RatesList200Response._defaults(this);
  }

  RatesList200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _base_ = $v.base_;
      _rates = $v.rates.toBuilder();
      _used = $v.used.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RatesList200Response other) {
    _$v = other as _$RatesList200Response;
  }

  @override
  void update(void Function(RatesList200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RatesList200Response build() => _build();

  _$RatesList200Response _build() {
    _$RatesList200Response _$result;
    try {
      _$result = _$v ??
          _$RatesList200Response._(
            base_: BuiltValueNullFieldError.checkNotNull(
                base_, r'RatesList200Response', 'base_'),
            rates: rates.build(),
            used: used.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'rates';
        rates.build();
        _$failedField = 'used';
        used.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'RatesList200Response', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
