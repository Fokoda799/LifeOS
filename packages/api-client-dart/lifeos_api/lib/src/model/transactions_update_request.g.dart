// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transactions_update_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TransactionsUpdateRequest extends TransactionsUpdateRequest {
  @override
  final String? amount;
  @override
  final String? accountId;
  @override
  final String? toAccountId;
  @override
  final String? categoryId;
  @override
  final Date? date;
  @override
  final String? note;

  factory _$TransactionsUpdateRequest(
          [void Function(TransactionsUpdateRequestBuilder)? updates]) =>
      (TransactionsUpdateRequestBuilder()..update(updates))._build();

  _$TransactionsUpdateRequest._(
      {this.amount,
      this.accountId,
      this.toAccountId,
      this.categoryId,
      this.date,
      this.note})
      : super._();
  @override
  TransactionsUpdateRequest rebuild(
          void Function(TransactionsUpdateRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TransactionsUpdateRequestBuilder toBuilder() =>
      TransactionsUpdateRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TransactionsUpdateRequest &&
        amount == other.amount &&
        accountId == other.accountId &&
        toAccountId == other.toAccountId &&
        categoryId == other.categoryId &&
        date == other.date &&
        note == other.note;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jc(_$hash, accountId.hashCode);
    _$hash = $jc(_$hash, toAccountId.hashCode);
    _$hash = $jc(_$hash, categoryId.hashCode);
    _$hash = $jc(_$hash, date.hashCode);
    _$hash = $jc(_$hash, note.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TransactionsUpdateRequest')
          ..add('amount', amount)
          ..add('accountId', accountId)
          ..add('toAccountId', toAccountId)
          ..add('categoryId', categoryId)
          ..add('date', date)
          ..add('note', note))
        .toString();
  }
}

class TransactionsUpdateRequestBuilder
    implements
        Builder<TransactionsUpdateRequest, TransactionsUpdateRequestBuilder> {
  _$TransactionsUpdateRequest? _$v;

  String? _amount;
  String? get amount => _$this._amount;
  set amount(String? amount) => _$this._amount = amount;

  String? _accountId;
  String? get accountId => _$this._accountId;
  set accountId(String? accountId) => _$this._accountId = accountId;

  String? _toAccountId;
  String? get toAccountId => _$this._toAccountId;
  set toAccountId(String? toAccountId) => _$this._toAccountId = toAccountId;

  String? _categoryId;
  String? get categoryId => _$this._categoryId;
  set categoryId(String? categoryId) => _$this._categoryId = categoryId;

  Date? _date;
  Date? get date => _$this._date;
  set date(Date? date) => _$this._date = date;

  String? _note;
  String? get note => _$this._note;
  set note(String? note) => _$this._note = note;

  TransactionsUpdateRequestBuilder() {
    TransactionsUpdateRequest._defaults(this);
  }

  TransactionsUpdateRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _amount = $v.amount;
      _accountId = $v.accountId;
      _toAccountId = $v.toAccountId;
      _categoryId = $v.categoryId;
      _date = $v.date;
      _note = $v.note;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TransactionsUpdateRequest other) {
    _$v = other as _$TransactionsUpdateRequest;
  }

  @override
  void update(void Function(TransactionsUpdateRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TransactionsUpdateRequest build() => _build();

  _$TransactionsUpdateRequest _build() {
    final _$result = _$v ??
        _$TransactionsUpdateRequest._(
          amount: amount,
          accountId: accountId,
          toAccountId: toAccountId,
          categoryId: categoryId,
          date: date,
          note: note,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
