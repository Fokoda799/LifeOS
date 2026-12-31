// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transactions_create_request_one_of1.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const TransactionsCreateRequestOneOf1TypeEnum
    _$transactionsCreateRequestOneOf1TypeEnum_transfer =
    const TransactionsCreateRequestOneOf1TypeEnum._('transfer');

TransactionsCreateRequestOneOf1TypeEnum
    _$transactionsCreateRequestOneOf1TypeEnumValueOf(String name) {
  switch (name) {
    case 'transfer':
      return _$transactionsCreateRequestOneOf1TypeEnum_transfer;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<TransactionsCreateRequestOneOf1TypeEnum>
    _$transactionsCreateRequestOneOf1TypeEnumValues = BuiltSet<
        TransactionsCreateRequestOneOf1TypeEnum>(const <TransactionsCreateRequestOneOf1TypeEnum>[
  _$transactionsCreateRequestOneOf1TypeEnum_transfer,
]);

Serializer<TransactionsCreateRequestOneOf1TypeEnum>
    _$transactionsCreateRequestOneOf1TypeEnumSerializer =
    _$TransactionsCreateRequestOneOf1TypeEnumSerializer();

class _$TransactionsCreateRequestOneOf1TypeEnumSerializer
    implements PrimitiveSerializer<TransactionsCreateRequestOneOf1TypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'transfer': 'transfer',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'transfer': 'transfer',
  };

  @override
  final Iterable<Type> types = const <Type>[
    TransactionsCreateRequestOneOf1TypeEnum
  ];
  @override
  final String wireName = 'TransactionsCreateRequestOneOf1TypeEnum';

  @override
  Object serialize(Serializers serializers,
          TransactionsCreateRequestOneOf1TypeEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  TransactionsCreateRequestOneOf1TypeEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      TransactionsCreateRequestOneOf1TypeEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$TransactionsCreateRequestOneOf1
    extends TransactionsCreateRequestOneOf1 {
  @override
  final TransactionsCreateRequestOneOf1TypeEnum type;
  @override
  final String amount;
  @override
  final String accountId;
  @override
  final String toAccountId;
  @override
  final Date date;
  @override
  final String? note;

  factory _$TransactionsCreateRequestOneOf1(
          [void Function(TransactionsCreateRequestOneOf1Builder)? updates]) =>
      (TransactionsCreateRequestOneOf1Builder()..update(updates))._build();

  _$TransactionsCreateRequestOneOf1._(
      {required this.type,
      required this.amount,
      required this.accountId,
      required this.toAccountId,
      required this.date,
      this.note})
      : super._();
  @override
  TransactionsCreateRequestOneOf1 rebuild(
          void Function(TransactionsCreateRequestOneOf1Builder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TransactionsCreateRequestOneOf1Builder toBuilder() =>
      TransactionsCreateRequestOneOf1Builder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TransactionsCreateRequestOneOf1 &&
        type == other.type &&
        amount == other.amount &&
        accountId == other.accountId &&
        toAccountId == other.toAccountId &&
        date == other.date &&
        note == other.note;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jc(_$hash, accountId.hashCode);
    _$hash = $jc(_$hash, toAccountId.hashCode);
    _$hash = $jc(_$hash, date.hashCode);
    _$hash = $jc(_$hash, note.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TransactionsCreateRequestOneOf1')
          ..add('type', type)
          ..add('amount', amount)
          ..add('accountId', accountId)
          ..add('toAccountId', toAccountId)
          ..add('date', date)
          ..add('note', note))
        .toString();
  }
}

class TransactionsCreateRequestOneOf1Builder
    implements
        Builder<TransactionsCreateRequestOneOf1,
            TransactionsCreateRequestOneOf1Builder> {
  _$TransactionsCreateRequestOneOf1? _$v;

  TransactionsCreateRequestOneOf1TypeEnum? _type;
  TransactionsCreateRequestOneOf1TypeEnum? get type => _$this._type;
  set type(TransactionsCreateRequestOneOf1TypeEnum? type) =>
      _$this._type = type;

  String? _amount;
  String? get amount => _$this._amount;
  set amount(String? amount) => _$this._amount = amount;

  String? _accountId;
  String? get accountId => _$this._accountId;
  set accountId(String? accountId) => _$this._accountId = accountId;

  String? _toAccountId;
  String? get toAccountId => _$this._toAccountId;
  set toAccountId(String? toAccountId) => _$this._toAccountId = toAccountId;

  Date? _date;
  Date? get date => _$this._date;
  set date(Date? date) => _$this._date = date;

  String? _note;
  String? get note => _$this._note;
  set note(String? note) => _$this._note = note;

  TransactionsCreateRequestOneOf1Builder() {
    TransactionsCreateRequestOneOf1._defaults(this);
  }

  TransactionsCreateRequestOneOf1Builder get _$this {
    final $v = _$v;
    if ($v != null) {
      _type = $v.type;
      _amount = $v.amount;
      _accountId = $v.accountId;
      _toAccountId = $v.toAccountId;
      _date = $v.date;
      _note = $v.note;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TransactionsCreateRequestOneOf1 other) {
    _$v = other as _$TransactionsCreateRequestOneOf1;
  }

  @override
  void update(void Function(TransactionsCreateRequestOneOf1Builder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TransactionsCreateRequestOneOf1 build() => _build();

  _$TransactionsCreateRequestOneOf1 _build() {
    final _$result = _$v ??
        _$TransactionsCreateRequestOneOf1._(
          type: BuiltValueNullFieldError.checkNotNull(
              type, r'TransactionsCreateRequestOneOf1', 'type'),
          amount: BuiltValueNullFieldError.checkNotNull(
              amount, r'TransactionsCreateRequestOneOf1', 'amount'),
          accountId: BuiltValueNullFieldError.checkNotNull(
              accountId, r'TransactionsCreateRequestOneOf1', 'accountId'),
          toAccountId: BuiltValueNullFieldError.checkNotNull(
              toAccountId, r'TransactionsCreateRequestOneOf1', 'toAccountId'),
          date: BuiltValueNullFieldError.checkNotNull(
              date, r'TransactionsCreateRequestOneOf1', 'date'),
          note: note,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
