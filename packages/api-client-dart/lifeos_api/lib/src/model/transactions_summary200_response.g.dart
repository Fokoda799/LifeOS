// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transactions_summary200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TransactionsSummary200Response extends TransactionsSummary200Response {
  @override
  final BuiltList<TransactionsSummary200ResponseTotalsInner> totals;

  factory _$TransactionsSummary200Response(
          [void Function(TransactionsSummary200ResponseBuilder)? updates]) =>
      (TransactionsSummary200ResponseBuilder()..update(updates))._build();

  _$TransactionsSummary200Response._({required this.totals}) : super._();
  @override
  TransactionsSummary200Response rebuild(
          void Function(TransactionsSummary200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TransactionsSummary200ResponseBuilder toBuilder() =>
      TransactionsSummary200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TransactionsSummary200Response && totals == other.totals;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, totals.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TransactionsSummary200Response')
          ..add('totals', totals))
        .toString();
  }
}

class TransactionsSummary200ResponseBuilder
    implements
        Builder<TransactionsSummary200Response,
            TransactionsSummary200ResponseBuilder> {
  _$TransactionsSummary200Response? _$v;

  ListBuilder<TransactionsSummary200ResponseTotalsInner>? _totals;
  ListBuilder<TransactionsSummary200ResponseTotalsInner> get totals =>
      _$this._totals ??=
          ListBuilder<TransactionsSummary200ResponseTotalsInner>();
  set totals(ListBuilder<TransactionsSummary200ResponseTotalsInner>? totals) =>
      _$this._totals = totals;

  TransactionsSummary200ResponseBuilder() {
    TransactionsSummary200Response._defaults(this);
  }

  TransactionsSummary200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _totals = $v.totals.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TransactionsSummary200Response other) {
    _$v = other as _$TransactionsSummary200Response;
  }

  @override
  void update(void Function(TransactionsSummary200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TransactionsSummary200Response build() => _build();

  _$TransactionsSummary200Response _build() {
    _$TransactionsSummary200Response _$result;
    try {
      _$result = _$v ??
          _$TransactionsSummary200Response._(
            totals: totals.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'totals';
        totals.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'TransactionsSummary200Response', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
