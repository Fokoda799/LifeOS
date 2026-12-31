// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transactions_create_request_one_of.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const TransactionsCreateRequestOneOfTypeEnum
    _$transactionsCreateRequestOneOfTypeEnum_income =
    const TransactionsCreateRequestOneOfTypeEnum._('income');
const TransactionsCreateRequestOneOfTypeEnum
    _$transactionsCreateRequestOneOfTypeEnum_expense =
    const TransactionsCreateRequestOneOfTypeEnum._('expense');

TransactionsCreateRequestOneOfTypeEnum
    _$transactionsCreateRequestOneOfTypeEnumValueOf(String name) {
  switch (name) {
    case 'income':
      return _$transactionsCreateRequestOneOfTypeEnum_income;
    case 'expense':
      return _$transactionsCreateRequestOneOfTypeEnum_expense;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<TransactionsCreateRequestOneOfTypeEnum>
    _$transactionsCreateRequestOneOfTypeEnumValues = BuiltSet<
        TransactionsCreateRequestOneOfTypeEnum>(const <TransactionsCreateRequestOneOfTypeEnum>[
  _$transactionsCreateRequestOneOfTypeEnum_income,
  _$transactionsCreateRequestOneOfTypeEnum_expense,
]);

Serializer<TransactionsCreateRequestOneOfTypeEnum>
    _$transactionsCreateRequestOneOfTypeEnumSerializer =
    _$TransactionsCreateRequestOneOfTypeEnumSerializer();

class _$TransactionsCreateRequestOneOfTypeEnumSerializer
    implements PrimitiveSerializer<TransactionsCreateRequestOneOfTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'income': 'income',
    'expense': 'expense',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'income': 'income',
    'expense': 'expense',
  };

  @override
  final Iterable<Type> types = const <Type>[
    TransactionsCreateRequestOneOfTypeEnum
  ];
  @override
  final String wireName = 'TransactionsCreateRequestOneOfTypeEnum';

  @override
  Object serialize(Serializers serializers,
          TransactionsCreateRequestOneOfTypeEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  TransactionsCreateRequestOneOfTypeEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      TransactionsCreateRequestOneOfTypeEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$TransactionsCreateRequestOneOf extends TransactionsCreateRequestOneOf {
  @override
  final TransactionsCreateRequestOneOfTypeEnum type;
  @override
  final String amount;
  @override
  final String accountId;
  @override
  final String categoryId;
  @override
  final Date date;
  @override
  final String? note;

  factory _$TransactionsCreateRequestOneOf(
          [void Function(TransactionsCreateRequestOneOfBuilder)? updates]) =>
      (TransactionsCreateRequestOneOfBuilder()..update(updates))._build();

  _$TransactionsCreateRequestOneOf._(
      {required this.type,
      required this.amount,
      required this.accountId,
      required this.categoryId,
      required this.date,
      this.note})
      : super._();
  @override
  TransactionsCreateRequestOneOf rebuild(
          void Function(TransactionsCreateRequestOneOfBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TransactionsCreateRequestOneOfBuilder toBuilder() =>
      TransactionsCreateRequestOneOfBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TransactionsCreateRequestOneOf &&
        type == other.type &&
        amount == other.amount &&
        accountId == other.accountId &&
        categoryId == other.categoryId &&
        date == other.date &&
        note == other.note;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jc(_$hash, accountId.hashCode);
    _$hash = $jc(_$hash, categoryId.hashCode);
    _$hash = $jc(_$hash, date.hashCode);
    _$hash = $jc(_$hash, note.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TransactionsCreateRequestOneOf')
          ..add('type', type)
          ..add('amount', amount)
          ..add('accountId', accountId)
          ..add('categoryId', categoryId)
          ..add('date', date)
          ..add('note', note))
        .toString();
  }
}

class TransactionsCreateRequestOneOfBuilder
    implements
        Builder<TransactionsCreateRequestOneOf,
            TransactionsCreateRequestOneOfBuilder> {
  _$TransactionsCreateRequestOneOf? _$v;

  TransactionsCreateRequestOneOfTypeEnum? _type;
  TransactionsCreateRequestOneOfTypeEnum? get type => _$this._type;
  set type(TransactionsCreateRequestOneOfTypeEnum? type) => _$this._type = type;

  String? _amount;
  String? get amount => _$this._amount;
  set amount(String? amount) => _$this._amount = amount;

  String? _accountId;
  String? get accountId => _$this._accountId;
  set accountId(String? accountId) => _$this._accountId = accountId;

  String? _categoryId;
  String? get categoryId => _$this._categoryId;
  set categoryId(String? categoryId) => _$this._categoryId = categoryId;

  Date? _date;
  Date? get date => _$this._date;
  set date(Date? date) => _$this._date = date;

  String? _note;
  String? get note => _$this._note;
  set note(String? note) => _$this._note = note;

  TransactionsCreateRequestOneOfBuilder() {
    TransactionsCreateRequestOneOf._defaults(this);
  }

  TransactionsCreateRequestOneOfBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _type = $v.type;
      _amount = $v.amount;
      _accountId = $v.accountId;
      _categoryId = $v.categoryId;
      _date = $v.date;
      _note = $v.note;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TransactionsCreateRequestOneOf other) {
    _$v = other as _$TransactionsCreateRequestOneOf;
  }

  @override
  void update(void Function(TransactionsCreateRequestOneOfBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TransactionsCreateRequestOneOf build() => _build();

  _$TransactionsCreateRequestOneOf _build() {
    final _$result = _$v ??
        _$TransactionsCreateRequestOneOf._(
          type: BuiltValueNullFieldError.checkNotNull(
              type, r'TransactionsCreateRequestOneOf', 'type'),
          amount: BuiltValueNullFieldError.checkNotNull(
              amount, r'TransactionsCreateRequestOneOf', 'amount'),
          accountId: BuiltValueNullFieldError.checkNotNull(
              accountId, r'TransactionsCreateRequestOneOf', 'accountId'),
          categoryId: BuiltValueNullFieldError.checkNotNull(
              categoryId, r'TransactionsCreateRequestOneOf', 'categoryId'),
          date: BuiltValueNullFieldError.checkNotNull(
              date, r'TransactionsCreateRequestOneOf', 'date'),
          note: note,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
