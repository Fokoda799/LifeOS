// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rates_set_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RatesSetRequest extends RatesSetRequest {
  @override
  final String rate;

  factory _$RatesSetRequest([void Function(RatesSetRequestBuilder)? updates]) =>
      (RatesSetRequestBuilder()..update(updates))._build();

  _$RatesSetRequest._({required this.rate}) : super._();
  @override
  RatesSetRequest rebuild(void Function(RatesSetRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RatesSetRequestBuilder toBuilder() => RatesSetRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RatesSetRequest && rate == other.rate;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, rate.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RatesSetRequest')..add('rate', rate))
        .toString();
  }
}

class RatesSetRequestBuilder
    implements Builder<RatesSetRequest, RatesSetRequestBuilder> {
  _$RatesSetRequest? _$v;

  String? _rate;
  String? get rate => _$this._rate;
  set rate(String? rate) => _$this._rate = rate;

  RatesSetRequestBuilder() {
    RatesSetRequest._defaults(this);
  }

  RatesSetRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _rate = $v.rate;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RatesSetRequest other) {
    _$v = other as _$RatesSetRequest;
  }

  @override
  void update(void Function(RatesSetRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RatesSetRequest build() => _build();

  _$RatesSetRequest _build() {
    final _$result = _$v ??
        _$RatesSetRequest._(
          rate: BuiltValueNullFieldError.checkNotNull(
              rate, r'RatesSetRequest', 'rate'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
