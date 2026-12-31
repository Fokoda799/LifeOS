// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transactions_list200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TransactionsList200Response extends TransactionsList200Response {
  @override
  final BuiltList<TransactionsList200ResponseTransactionsInner> transactions;
  @override
  final String? nextCursor;

  factory _$TransactionsList200Response(
          [void Function(TransactionsList200ResponseBuilder)? updates]) =>
      (TransactionsList200ResponseBuilder()..update(updates))._build();

  _$TransactionsList200Response._({required this.transactions, this.nextCursor})
      : super._();
  @override
  TransactionsList200Response rebuild(
          void Function(TransactionsList200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TransactionsList200ResponseBuilder toBuilder() =>
      TransactionsList200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TransactionsList200Response &&
        transactions == other.transactions &&
        nextCursor == other.nextCursor;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, transactions.hashCode);
    _$hash = $jc(_$hash, nextCursor.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TransactionsList200Response')
          ..add('transactions', transactions)
          ..add('nextCursor', nextCursor))
        .toString();
  }
}

class TransactionsList200ResponseBuilder
    implements
        Builder<TransactionsList200Response,
            TransactionsList200ResponseBuilder> {
  _$TransactionsList200Response? _$v;

  ListBuilder<TransactionsList200ResponseTransactionsInner>? _transactions;
  ListBuilder<TransactionsList200ResponseTransactionsInner> get transactions =>
      _$this._transactions ??=
          ListBuilder<TransactionsList200ResponseTransactionsInner>();
  set transactions(
          ListBuilder<TransactionsList200ResponseTransactionsInner>?
              transactions) =>
      _$this._transactions = transactions;

  String? _nextCursor;
  String? get nextCursor => _$this._nextCursor;
  set nextCursor(String? nextCursor) => _$this._nextCursor = nextCursor;

  TransactionsList200ResponseBuilder() {
    TransactionsList200Response._defaults(this);
  }

  TransactionsList200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _transactions = $v.transactions.toBuilder();
      _nextCursor = $v.nextCursor;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TransactionsList200Response other) {
    _$v = other as _$TransactionsList200Response;
  }

  @override
  void update(void Function(TransactionsList200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TransactionsList200Response build() => _build();

  _$TransactionsList200Response _build() {
    _$TransactionsList200Response _$result;
    try {
      _$result = _$v ??
          _$TransactionsList200Response._(
            transactions: transactions.build(),
            nextCursor: nextCursor,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'transactions';
        transactions.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'TransactionsList200Response', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
