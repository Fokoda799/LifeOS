// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transactions_spending200_response_items_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TransactionsSpending200ResponseItemsInner
    extends TransactionsSpending200ResponseItemsInner {
  @override
  final String? categoryId;
  @override
  final String currency;
  @override
  final String total;

  factory _$TransactionsSpending200ResponseItemsInner(
          [void Function(TransactionsSpending200ResponseItemsInnerBuilder)?
              updates]) =>
      (TransactionsSpending200ResponseItemsInnerBuilder()..update(updates))
          ._build();

  _$TransactionsSpending200ResponseItemsInner._(
      {this.categoryId, required this.currency, required this.total})
      : super._();
  @override
  TransactionsSpending200ResponseItemsInner rebuild(
          void Function(TransactionsSpending200ResponseItemsInnerBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TransactionsSpending200ResponseItemsInnerBuilder toBuilder() =>
      TransactionsSpending200ResponseItemsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TransactionsSpending200ResponseItemsInner &&
        categoryId == other.categoryId &&
        currency == other.currency &&
        total == other.total;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, categoryId.hashCode);
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, total.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'TransactionsSpending200ResponseItemsInner')
          ..add('categoryId', categoryId)
          ..add('currency', currency)
          ..add('total', total))
        .toString();
  }
}

class TransactionsSpending200ResponseItemsInnerBuilder
    implements
        Builder<TransactionsSpending200ResponseItemsInner,
            TransactionsSpending200ResponseItemsInnerBuilder> {
  _$TransactionsSpending200ResponseItemsInner? _$v;

  String? _categoryId;
  String? get categoryId => _$this._categoryId;
  set categoryId(String? categoryId) => _$this._categoryId = categoryId;

  String? _currency;
  String? get currency => _$this._currency;
  set currency(String? currency) => _$this._currency = currency;

  String? _total;
  String? get total => _$this._total;
  set total(String? total) => _$this._total = total;

  TransactionsSpending200ResponseItemsInnerBuilder() {
    TransactionsSpending200ResponseItemsInner._defaults(this);
  }

  TransactionsSpending200ResponseItemsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _categoryId = $v.categoryId;
      _currency = $v.currency;
      _total = $v.total;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TransactionsSpending200ResponseItemsInner other) {
    _$v = other as _$TransactionsSpending200ResponseItemsInner;
  }

  @override
  void update(
      void Function(TransactionsSpending200ResponseItemsInnerBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  TransactionsSpending200ResponseItemsInner build() => _build();

  _$TransactionsSpending200ResponseItemsInner _build() {
    final _$result = _$v ??
        _$TransactionsSpending200ResponseItemsInner._(
          categoryId: categoryId,
          currency: BuiltValueNullFieldError.checkNotNull(currency,
              r'TransactionsSpending200ResponseItemsInner', 'currency'),
          total: BuiltValueNullFieldError.checkNotNull(
              total, r'TransactionsSpending200ResponseItemsInner', 'total'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
