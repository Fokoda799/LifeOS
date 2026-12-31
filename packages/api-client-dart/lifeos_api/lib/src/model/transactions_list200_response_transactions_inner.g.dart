// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transactions_list200_response_transactions_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const TransactionsList200ResponseTransactionsInnerTypeEnum
    _$transactionsList200ResponseTransactionsInnerTypeEnum_income =
    const TransactionsList200ResponseTransactionsInnerTypeEnum._('income');
const TransactionsList200ResponseTransactionsInnerTypeEnum
    _$transactionsList200ResponseTransactionsInnerTypeEnum_expense =
    const TransactionsList200ResponseTransactionsInnerTypeEnum._('expense');
const TransactionsList200ResponseTransactionsInnerTypeEnum
    _$transactionsList200ResponseTransactionsInnerTypeEnum_transfer =
    const TransactionsList200ResponseTransactionsInnerTypeEnum._('transfer');

TransactionsList200ResponseTransactionsInnerTypeEnum
    _$transactionsList200ResponseTransactionsInnerTypeEnumValueOf(String name) {
  switch (name) {
    case 'income':
      return _$transactionsList200ResponseTransactionsInnerTypeEnum_income;
    case 'expense':
      return _$transactionsList200ResponseTransactionsInnerTypeEnum_expense;
    case 'transfer':
      return _$transactionsList200ResponseTransactionsInnerTypeEnum_transfer;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<TransactionsList200ResponseTransactionsInnerTypeEnum>
    _$transactionsList200ResponseTransactionsInnerTypeEnumValues = BuiltSet<
        TransactionsList200ResponseTransactionsInnerTypeEnum>(const <TransactionsList200ResponseTransactionsInnerTypeEnum>[
  _$transactionsList200ResponseTransactionsInnerTypeEnum_income,
  _$transactionsList200ResponseTransactionsInnerTypeEnum_expense,
  _$transactionsList200ResponseTransactionsInnerTypeEnum_transfer,
]);

Serializer<TransactionsList200ResponseTransactionsInnerTypeEnum>
    _$transactionsList200ResponseTransactionsInnerTypeEnumSerializer =
    _$TransactionsList200ResponseTransactionsInnerTypeEnumSerializer();

class _$TransactionsList200ResponseTransactionsInnerTypeEnumSerializer
    implements
        PrimitiveSerializer<
            TransactionsList200ResponseTransactionsInnerTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'income': 'income',
    'expense': 'expense',
    'transfer': 'transfer',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'income': 'income',
    'expense': 'expense',
    'transfer': 'transfer',
  };

  @override
  final Iterable<Type> types = const <Type>[
    TransactionsList200ResponseTransactionsInnerTypeEnum
  ];
  @override
  final String wireName =
      'TransactionsList200ResponseTransactionsInnerTypeEnum';

  @override
  Object serialize(Serializers serializers,
          TransactionsList200ResponseTransactionsInnerTypeEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  TransactionsList200ResponseTransactionsInnerTypeEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      TransactionsList200ResponseTransactionsInnerTypeEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$TransactionsList200ResponseTransactionsInner
    extends TransactionsList200ResponseTransactionsInner {
  @override
  final String id;
  @override
  final TransactionsList200ResponseTransactionsInnerTypeEnum type;
  @override
  final String amount;
  @override
  final String currency;
  @override
  final String accountId;
  @override
  final String? toAccountId;
  @override
  final String? categoryId;
  @override
  final Date date;
  @override
  final String? note;
  @override
  final DateTime createdAt;

  factory _$TransactionsList200ResponseTransactionsInner(
          [void Function(TransactionsList200ResponseTransactionsInnerBuilder)?
              updates]) =>
      (TransactionsList200ResponseTransactionsInnerBuilder()..update(updates))
          ._build();

  _$TransactionsList200ResponseTransactionsInner._(
      {required this.id,
      required this.type,
      required this.amount,
      required this.currency,
      required this.accountId,
      this.toAccountId,
      this.categoryId,
      required this.date,
      this.note,
      required this.createdAt})
      : super._();
  @override
  TransactionsList200ResponseTransactionsInner rebuild(
          void Function(TransactionsList200ResponseTransactionsInnerBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TransactionsList200ResponseTransactionsInnerBuilder toBuilder() =>
      TransactionsList200ResponseTransactionsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TransactionsList200ResponseTransactionsInner &&
        id == other.id &&
        type == other.type &&
        amount == other.amount &&
        currency == other.currency &&
        accountId == other.accountId &&
        toAccountId == other.toAccountId &&
        categoryId == other.categoryId &&
        date == other.date &&
        note == other.note &&
        createdAt == other.createdAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, accountId.hashCode);
    _$hash = $jc(_$hash, toAccountId.hashCode);
    _$hash = $jc(_$hash, categoryId.hashCode);
    _$hash = $jc(_$hash, date.hashCode);
    _$hash = $jc(_$hash, note.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'TransactionsList200ResponseTransactionsInner')
          ..add('id', id)
          ..add('type', type)
          ..add('amount', amount)
          ..add('currency', currency)
          ..add('accountId', accountId)
          ..add('toAccountId', toAccountId)
          ..add('categoryId', categoryId)
          ..add('date', date)
          ..add('note', note)
          ..add('createdAt', createdAt))
        .toString();
  }
}

class TransactionsList200ResponseTransactionsInnerBuilder
    implements
        Builder<TransactionsList200ResponseTransactionsInner,
            TransactionsList200ResponseTransactionsInnerBuilder> {
  _$TransactionsList200ResponseTransactionsInner? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  TransactionsList200ResponseTransactionsInnerTypeEnum? _type;
  TransactionsList200ResponseTransactionsInnerTypeEnum? get type =>
      _$this._type;
  set type(TransactionsList200ResponseTransactionsInnerTypeEnum? type) =>
      _$this._type = type;

  String? _amount;
  String? get amount => _$this._amount;
  set amount(String? amount) => _$this._amount = amount;

  String? _currency;
  String? get currency => _$this._currency;
  set currency(String? currency) => _$this._currency = currency;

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

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  TransactionsList200ResponseTransactionsInnerBuilder() {
    TransactionsList200ResponseTransactionsInner._defaults(this);
  }

  TransactionsList200ResponseTransactionsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _type = $v.type;
      _amount = $v.amount;
      _currency = $v.currency;
      _accountId = $v.accountId;
      _toAccountId = $v.toAccountId;
      _categoryId = $v.categoryId;
      _date = $v.date;
      _note = $v.note;
      _createdAt = $v.createdAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TransactionsList200ResponseTransactionsInner other) {
    _$v = other as _$TransactionsList200ResponseTransactionsInner;
  }

  @override
  void update(
      void Function(TransactionsList200ResponseTransactionsInnerBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  TransactionsList200ResponseTransactionsInner build() => _build();

  _$TransactionsList200ResponseTransactionsInner _build() {
    final _$result = _$v ??
        _$TransactionsList200ResponseTransactionsInner._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'TransactionsList200ResponseTransactionsInner', 'id'),
          type: BuiltValueNullFieldError.checkNotNull(
              type, r'TransactionsList200ResponseTransactionsInner', 'type'),
          amount: BuiltValueNullFieldError.checkNotNull(amount,
              r'TransactionsList200ResponseTransactionsInner', 'amount'),
          currency: BuiltValueNullFieldError.checkNotNull(currency,
              r'TransactionsList200ResponseTransactionsInner', 'currency'),
          accountId: BuiltValueNullFieldError.checkNotNull(accountId,
              r'TransactionsList200ResponseTransactionsInner', 'accountId'),
          toAccountId: toAccountId,
          categoryId: categoryId,
          date: BuiltValueNullFieldError.checkNotNull(
              date, r'TransactionsList200ResponseTransactionsInner', 'date'),
          note: note,
          createdAt: BuiltValueNullFieldError.checkNotNull(createdAt,
              r'TransactionsList200ResponseTransactionsInner', 'createdAt'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
