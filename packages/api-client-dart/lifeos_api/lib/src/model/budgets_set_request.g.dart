// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'budgets_set_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BudgetsSetRequest extends BudgetsSetRequest {
  @override
  final String? categoryId;
  @override
  final String currency;
  @override
  final String amount;
  @override
  final String from;

  factory _$BudgetsSetRequest(
          [void Function(BudgetsSetRequestBuilder)? updates]) =>
      (BudgetsSetRequestBuilder()..update(updates))._build();

  _$BudgetsSetRequest._(
      {this.categoryId,
      required this.currency,
      required this.amount,
      required this.from})
      : super._();
  @override
  BudgetsSetRequest rebuild(void Function(BudgetsSetRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BudgetsSetRequestBuilder toBuilder() =>
      BudgetsSetRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BudgetsSetRequest &&
        categoryId == other.categoryId &&
        currency == other.currency &&
        amount == other.amount &&
        from == other.from;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, categoryId.hashCode);
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jc(_$hash, from.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BudgetsSetRequest')
          ..add('categoryId', categoryId)
          ..add('currency', currency)
          ..add('amount', amount)
          ..add('from', from))
        .toString();
  }
}

class BudgetsSetRequestBuilder
    implements Builder<BudgetsSetRequest, BudgetsSetRequestBuilder> {
  _$BudgetsSetRequest? _$v;

  String? _categoryId;
  String? get categoryId => _$this._categoryId;
  set categoryId(String? categoryId) => _$this._categoryId = categoryId;

  String? _currency;
  String? get currency => _$this._currency;
  set currency(String? currency) => _$this._currency = currency;

  String? _amount;
  String? get amount => _$this._amount;
  set amount(String? amount) => _$this._amount = amount;

  String? _from;
  String? get from => _$this._from;
  set from(String? from) => _$this._from = from;

  BudgetsSetRequestBuilder() {
    BudgetsSetRequest._defaults(this);
  }

  BudgetsSetRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _categoryId = $v.categoryId;
      _currency = $v.currency;
      _amount = $v.amount;
      _from = $v.from;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BudgetsSetRequest other) {
    _$v = other as _$BudgetsSetRequest;
  }

  @override
  void update(void Function(BudgetsSetRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BudgetsSetRequest build() => _build();

  _$BudgetsSetRequest _build() {
    final _$result = _$v ??
        _$BudgetsSetRequest._(
          categoryId: categoryId,
          currency: BuiltValueNullFieldError.checkNotNull(
              currency, r'BudgetsSetRequest', 'currency'),
          amount: BuiltValueNullFieldError.checkNotNull(
              amount, r'BudgetsSetRequest', 'amount'),
          from: BuiltValueNullFieldError.checkNotNull(
              from, r'BudgetsSetRequest', 'from'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
