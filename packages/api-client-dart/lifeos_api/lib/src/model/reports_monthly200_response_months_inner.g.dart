// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reports_monthly200_response_months_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReportsMonthly200ResponseMonthsInner
    extends ReportsMonthly200ResponseMonthsInner {
  @override
  final String month;
  @override
  final String currency;
  @override
  final String income;
  @override
  final String expense;
  @override
  final String net;

  factory _$ReportsMonthly200ResponseMonthsInner(
          [void Function(ReportsMonthly200ResponseMonthsInnerBuilder)?
              updates]) =>
      (ReportsMonthly200ResponseMonthsInnerBuilder()..update(updates))._build();

  _$ReportsMonthly200ResponseMonthsInner._(
      {required this.month,
      required this.currency,
      required this.income,
      required this.expense,
      required this.net})
      : super._();
  @override
  ReportsMonthly200ResponseMonthsInner rebuild(
          void Function(ReportsMonthly200ResponseMonthsInnerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ReportsMonthly200ResponseMonthsInnerBuilder toBuilder() =>
      ReportsMonthly200ResponseMonthsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReportsMonthly200ResponseMonthsInner &&
        month == other.month &&
        currency == other.currency &&
        income == other.income &&
        expense == other.expense &&
        net == other.net;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, month.hashCode);
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, income.hashCode);
    _$hash = $jc(_$hash, expense.hashCode);
    _$hash = $jc(_$hash, net.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReportsMonthly200ResponseMonthsInner')
          ..add('month', month)
          ..add('currency', currency)
          ..add('income', income)
          ..add('expense', expense)
          ..add('net', net))
        .toString();
  }
}

class ReportsMonthly200ResponseMonthsInnerBuilder
    implements
        Builder<ReportsMonthly200ResponseMonthsInner,
            ReportsMonthly200ResponseMonthsInnerBuilder> {
  _$ReportsMonthly200ResponseMonthsInner? _$v;

  String? _month;
  String? get month => _$this._month;
  set month(String? month) => _$this._month = month;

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

  ReportsMonthly200ResponseMonthsInnerBuilder() {
    ReportsMonthly200ResponseMonthsInner._defaults(this);
  }

  ReportsMonthly200ResponseMonthsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _month = $v.month;
      _currency = $v.currency;
      _income = $v.income;
      _expense = $v.expense;
      _net = $v.net;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReportsMonthly200ResponseMonthsInner other) {
    _$v = other as _$ReportsMonthly200ResponseMonthsInner;
  }

  @override
  void update(
      void Function(ReportsMonthly200ResponseMonthsInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReportsMonthly200ResponseMonthsInner build() => _build();

  _$ReportsMonthly200ResponseMonthsInner _build() {
    final _$result = _$v ??
        _$ReportsMonthly200ResponseMonthsInner._(
          month: BuiltValueNullFieldError.checkNotNull(
              month, r'ReportsMonthly200ResponseMonthsInner', 'month'),
          currency: BuiltValueNullFieldError.checkNotNull(
              currency, r'ReportsMonthly200ResponseMonthsInner', 'currency'),
          income: BuiltValueNullFieldError.checkNotNull(
              income, r'ReportsMonthly200ResponseMonthsInner', 'income'),
          expense: BuiltValueNullFieldError.checkNotNull(
              expense, r'ReportsMonthly200ResponseMonthsInner', 'expense'),
          net: BuiltValueNullFieldError.checkNotNull(
              net, r'ReportsMonthly200ResponseMonthsInner', 'net'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
