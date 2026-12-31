// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'budgets_history200_response_months_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BudgetsHistory200ResponseMonthsInner
    extends BudgetsHistory200ResponseMonthsInner {
  @override
  final String month;
  @override
  final String currency;
  @override
  final String limit;
  @override
  final String spent;
  @override
  final String leftover;

  factory _$BudgetsHistory200ResponseMonthsInner(
          [void Function(BudgetsHistory200ResponseMonthsInnerBuilder)?
              updates]) =>
      (BudgetsHistory200ResponseMonthsInnerBuilder()..update(updates))._build();

  _$BudgetsHistory200ResponseMonthsInner._(
      {required this.month,
      required this.currency,
      required this.limit,
      required this.spent,
      required this.leftover})
      : super._();
  @override
  BudgetsHistory200ResponseMonthsInner rebuild(
          void Function(BudgetsHistory200ResponseMonthsInnerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BudgetsHistory200ResponseMonthsInnerBuilder toBuilder() =>
      BudgetsHistory200ResponseMonthsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BudgetsHistory200ResponseMonthsInner &&
        month == other.month &&
        currency == other.currency &&
        limit == other.limit &&
        spent == other.spent &&
        leftover == other.leftover;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, month.hashCode);
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, limit.hashCode);
    _$hash = $jc(_$hash, spent.hashCode);
    _$hash = $jc(_$hash, leftover.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BudgetsHistory200ResponseMonthsInner')
          ..add('month', month)
          ..add('currency', currency)
          ..add('limit', limit)
          ..add('spent', spent)
          ..add('leftover', leftover))
        .toString();
  }
}

class BudgetsHistory200ResponseMonthsInnerBuilder
    implements
        Builder<BudgetsHistory200ResponseMonthsInner,
            BudgetsHistory200ResponseMonthsInnerBuilder> {
  _$BudgetsHistory200ResponseMonthsInner? _$v;

  String? _month;
  String? get month => _$this._month;
  set month(String? month) => _$this._month = month;

  String? _currency;
  String? get currency => _$this._currency;
  set currency(String? currency) => _$this._currency = currency;

  String? _limit;
  String? get limit => _$this._limit;
  set limit(String? limit) => _$this._limit = limit;

  String? _spent;
  String? get spent => _$this._spent;
  set spent(String? spent) => _$this._spent = spent;

  String? _leftover;
  String? get leftover => _$this._leftover;
  set leftover(String? leftover) => _$this._leftover = leftover;

  BudgetsHistory200ResponseMonthsInnerBuilder() {
    BudgetsHistory200ResponseMonthsInner._defaults(this);
  }

  BudgetsHistory200ResponseMonthsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _month = $v.month;
      _currency = $v.currency;
      _limit = $v.limit;
      _spent = $v.spent;
      _leftover = $v.leftover;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BudgetsHistory200ResponseMonthsInner other) {
    _$v = other as _$BudgetsHistory200ResponseMonthsInner;
  }

  @override
  void update(
      void Function(BudgetsHistory200ResponseMonthsInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BudgetsHistory200ResponseMonthsInner build() => _build();

  _$BudgetsHistory200ResponseMonthsInner _build() {
    final _$result = _$v ??
        _$BudgetsHistory200ResponseMonthsInner._(
          month: BuiltValueNullFieldError.checkNotNull(
              month, r'BudgetsHistory200ResponseMonthsInner', 'month'),
          currency: BuiltValueNullFieldError.checkNotNull(
              currency, r'BudgetsHistory200ResponseMonthsInner', 'currency'),
          limit: BuiltValueNullFieldError.checkNotNull(
              limit, r'BudgetsHistory200ResponseMonthsInner', 'limit'),
          spent: BuiltValueNullFieldError.checkNotNull(
              spent, r'BudgetsHistory200ResponseMonthsInner', 'spent'),
          leftover: BuiltValueNullFieldError.checkNotNull(
              leftover, r'BudgetsHistory200ResponseMonthsInner', 'leftover'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
