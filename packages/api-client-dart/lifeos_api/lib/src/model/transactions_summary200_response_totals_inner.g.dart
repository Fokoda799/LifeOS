// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transactions_summary200_response_totals_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TransactionsSummary200ResponseTotalsInner
    extends TransactionsSummary200ResponseTotalsInner {
  @override
  final String currency;
  @override
  final String income;
  @override
  final String expense;
  @override
  final String net;

  factory _$TransactionsSummary200ResponseTotalsInner(
          [void Function(TransactionsSummary200ResponseTotalsInnerBuilder)?
              updates]) =>
      (TransactionsSummary200ResponseTotalsInnerBuilder()..update(updates))
          ._build();

  _$TransactionsSummary200ResponseTotalsInner._(
      {required this.currency,
      required this.income,
      required this.expense,
      required this.net})
      : super._();
  @override
  TransactionsSummary200ResponseTotalsInner rebuild(
          void Function(TransactionsSummary200ResponseTotalsInnerBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TransactionsSummary200ResponseTotalsInnerBuilder toBuilder() =>
      TransactionsSummary200ResponseTotalsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TransactionsSummary200ResponseTotalsInner &&
        currency == other.currency &&
        income == other.income &&
        expense == other.expense &&
        net == other.net;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, income.hashCode);
    _$hash = $jc(_$hash, expense.hashCode);
    _$hash = $jc(_$hash, net.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'TransactionsSummary200ResponseTotalsInner')
          ..add('currency', currency)
          ..add('income', income)
          ..add('expense', expense)
          ..add('net', net))
        .toString();
  }
}

class TransactionsSummary200ResponseTotalsInnerBuilder
    implements
        Builder<TransactionsSummary200ResponseTotalsInner,
            TransactionsSummary200ResponseTotalsInnerBuilder> {
  _$TransactionsSummary200ResponseTotalsInner? _$v;

  String? _currency;
  String? get currency => _$this._currency;
  set currency(String? currency) => _$this._currency = currency;

  String? _income;
  String? get income => _$this._income;
  set income(String? income) => _$this._income = income;

  String? _expense;
  String? get expense => _$this._expense;
  set expense(String? expense) => _$this._expense = expense;

  String? _net;
  String? get net => _$this._net;
  set net(String? net) => _$this._net = net;

  TransactionsSummary200ResponseTotalsInnerBuilder() {
    TransactionsSummary200ResponseTotalsInner._defaults(this);
  }

  TransactionsSummary200ResponseTotalsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _currency = $v.currency;
      _income = $v.income;
      _expense = $v.expense;
      _net = $v.net;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TransactionsSummary200ResponseTotalsInner other) {
    _$v = other as _$TransactionsSummary200ResponseTotalsInner;
  }

  @override
  void update(
      void Function(TransactionsSummary200ResponseTotalsInnerBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  TransactionsSummary200ResponseTotalsInner build() => _build();

  _$TransactionsSummary200ResponseTotalsInner _build() {
    final _$result = _$v ??
        _$TransactionsSummary200ResponseTotalsInner._(
          currency: BuiltValueNullFieldError.checkNotNull(currency,
              r'TransactionsSummary200ResponseTotalsInner', 'currency'),
          income: BuiltValueNullFieldError.checkNotNull(
              income, r'TransactionsSummary200ResponseTotalsInner', 'income'),
          expense: BuiltValueNullFieldError.checkNotNull(
              expense, r'TransactionsSummary200ResponseTotalsInner', 'expense'),
          net: BuiltValueNullFieldError.checkNotNull(
              net, r'TransactionsSummary200ResponseTotalsInner', 'net'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
