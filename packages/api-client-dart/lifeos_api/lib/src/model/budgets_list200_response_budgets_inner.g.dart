// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'budgets_list200_response_budgets_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BudgetsList200ResponseBudgetsInner
    extends BudgetsList200ResponseBudgetsInner {
  @override
  final String id;
  @override
  final String? categoryId;
  @override
  final String currency;
  @override
  final String amount;
  @override
  final String spent;
  @override
  final String remaining;
  @override
  final String startsOn;

  factory _$BudgetsList200ResponseBudgetsInner(
          [void Function(BudgetsList200ResponseBudgetsInnerBuilder)?
              updates]) =>
      (BudgetsList200ResponseBudgetsInnerBuilder()..update(updates))._build();

  _$BudgetsList200ResponseBudgetsInner._(
      {required this.id,
      this.categoryId,
      required this.currency,
      required this.amount,
      required this.spent,
      required this.remaining,
      required this.startsOn})
      : super._();
  @override
  BudgetsList200ResponseBudgetsInner rebuild(
          void Function(BudgetsList200ResponseBudgetsInnerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BudgetsList200ResponseBudgetsInnerBuilder toBuilder() =>
      BudgetsList200ResponseBudgetsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BudgetsList200ResponseBudgetsInner &&
        id == other.id &&
        categoryId == other.categoryId &&
        currency == other.currency &&
        amount == other.amount &&
        spent == other.spent &&
        remaining == other.remaining &&
        startsOn == other.startsOn;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, categoryId.hashCode);
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jc(_$hash, spent.hashCode);
    _$hash = $jc(_$hash, remaining.hashCode);
    _$hash = $jc(_$hash, startsOn.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BudgetsList200ResponseBudgetsInner')
          ..add('id', id)
          ..add('categoryId', categoryId)
          ..add('currency', currency)
          ..add('amount', amount)
          ..add('spent', spent)
          ..add('remaining', remaining)
          ..add('startsOn', startsOn))
        .toString();
  }
}

class BudgetsList200ResponseBudgetsInnerBuilder
    implements
        Builder<BudgetsList200ResponseBudgetsInner,
            BudgetsList200ResponseBudgetsInnerBuilder> {
  _$BudgetsList200ResponseBudgetsInner? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _categoryId;
  String? get categoryId => _$this._categoryId;
  set categoryId(String? categoryId) => _$this._categoryId = categoryId;

  String? _currency;
  String? get currency => _$this._currency;
  set currency(String? currency) => _$this._currency = currency;

  String? _amount;
  String? get amount => _$this._amount;
  set amount(String? amount) => _$this._amount = amount;

  String? _spent;
  String? get spent => _$this._spent;
  set spent(String? spent) => _$this._spent = spent;

  String? _remaining;
  String? get remaining => _$this._remaining;
  set remaining(String? remaining) => _$this._remaining = remaining;

  String? _startsOn;
  String? get startsOn => _$this._startsOn;
  set startsOn(String? startsOn) => _$this._startsOn = startsOn;

  BudgetsList200ResponseBudgetsInnerBuilder() {
    BudgetsList200ResponseBudgetsInner._defaults(this);
  }

  BudgetsList200ResponseBudgetsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _categoryId = $v.categoryId;
      _currency = $v.currency;
      _amount = $v.amount;
      _spent = $v.spent;
      _remaining = $v.remaining;
      _startsOn = $v.startsOn;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BudgetsList200ResponseBudgetsInner other) {
    _$v = other as _$BudgetsList200ResponseBudgetsInner;
  }

  @override
  void update(
      void Function(BudgetsList200ResponseBudgetsInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BudgetsList200ResponseBudgetsInner build() => _build();

  _$BudgetsList200ResponseBudgetsInner _build() {
    final _$result = _$v ??
        _$BudgetsList200ResponseBudgetsInner._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'BudgetsList200ResponseBudgetsInner', 'id'),
          categoryId: categoryId,
          currency: BuiltValueNullFieldError.checkNotNull(
              currency, r'BudgetsList200ResponseBudgetsInner', 'currency'),
          amount: BuiltValueNullFieldError.checkNotNull(
              amount, r'BudgetsList200ResponseBudgetsInner', 'amount'),
          spent: BuiltValueNullFieldError.checkNotNull(
              spent, r'BudgetsList200ResponseBudgetsInner', 'spent'),
          remaining: BuiltValueNullFieldError.checkNotNull(
              remaining, r'BudgetsList200ResponseBudgetsInner', 'remaining'),
          startsOn: BuiltValueNullFieldError.checkNotNull(
              startsOn, r'BudgetsList200ResponseBudgetsInner', 'startsOn'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
