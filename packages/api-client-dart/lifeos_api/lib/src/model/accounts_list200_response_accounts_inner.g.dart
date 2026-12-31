// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'accounts_list200_response_accounts_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AccountsList200ResponseAccountsInnerTypeEnum
    _$accountsList200ResponseAccountsInnerTypeEnum_cash =
    const AccountsList200ResponseAccountsInnerTypeEnum._('cash');
const AccountsList200ResponseAccountsInnerTypeEnum
    _$accountsList200ResponseAccountsInnerTypeEnum_bank =
    const AccountsList200ResponseAccountsInnerTypeEnum._('bank');
const AccountsList200ResponseAccountsInnerTypeEnum
    _$accountsList200ResponseAccountsInnerTypeEnum_savings =
    const AccountsList200ResponseAccountsInnerTypeEnum._('savings');
const AccountsList200ResponseAccountsInnerTypeEnum
    _$accountsList200ResponseAccountsInnerTypeEnum_creditCard =
    const AccountsList200ResponseAccountsInnerTypeEnum._('creditCard');
const AccountsList200ResponseAccountsInnerTypeEnum
    _$accountsList200ResponseAccountsInnerTypeEnum_eWallet =
    const AccountsList200ResponseAccountsInnerTypeEnum._('eWallet');

AccountsList200ResponseAccountsInnerTypeEnum
    _$accountsList200ResponseAccountsInnerTypeEnumValueOf(String name) {
  switch (name) {
    case 'cash':
      return _$accountsList200ResponseAccountsInnerTypeEnum_cash;
    case 'bank':
      return _$accountsList200ResponseAccountsInnerTypeEnum_bank;
    case 'savings':
      return _$accountsList200ResponseAccountsInnerTypeEnum_savings;
    case 'creditCard':
      return _$accountsList200ResponseAccountsInnerTypeEnum_creditCard;
    case 'eWallet':
      return _$accountsList200ResponseAccountsInnerTypeEnum_eWallet;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AccountsList200ResponseAccountsInnerTypeEnum>
    _$accountsList200ResponseAccountsInnerTypeEnumValues = BuiltSet<
        AccountsList200ResponseAccountsInnerTypeEnum>(const <AccountsList200ResponseAccountsInnerTypeEnum>[
  _$accountsList200ResponseAccountsInnerTypeEnum_cash,
  _$accountsList200ResponseAccountsInnerTypeEnum_bank,
  _$accountsList200ResponseAccountsInnerTypeEnum_savings,
  _$accountsList200ResponseAccountsInnerTypeEnum_creditCard,
  _$accountsList200ResponseAccountsInnerTypeEnum_eWallet,
]);

Serializer<AccountsList200ResponseAccountsInnerTypeEnum>
    _$accountsList200ResponseAccountsInnerTypeEnumSerializer =
    _$AccountsList200ResponseAccountsInnerTypeEnumSerializer();

class _$AccountsList200ResponseAccountsInnerTypeEnumSerializer
    implements
        PrimitiveSerializer<AccountsList200ResponseAccountsInnerTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'cash': 'cash',
    'bank': 'bank',
    'savings': 'savings',
    'creditCard': 'credit_card',
    'eWallet': 'e_wallet',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'cash': 'cash',
    'bank': 'bank',
    'savings': 'savings',
    'credit_card': 'creditCard',
    'e_wallet': 'eWallet',
  };

  @override
  final Iterable<Type> types = const <Type>[
    AccountsList200ResponseAccountsInnerTypeEnum
  ];
  @override
  final String wireName = 'AccountsList200ResponseAccountsInnerTypeEnum';

  @override
  Object serialize(Serializers serializers,
          AccountsList200ResponseAccountsInnerTypeEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  AccountsList200ResponseAccountsInnerTypeEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      AccountsList200ResponseAccountsInnerTypeEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$AccountsList200ResponseAccountsInner
    extends AccountsList200ResponseAccountsInner {
  @override
  final String id;
  @override
  final String name;
  @override
  final AccountsList200ResponseAccountsInnerTypeEnum type;
  @override
  final String currency;
  @override
  final String openingBalance;
  @override
  final String balance;
  @override
  final DateTime? archivedAt;
  @override
  final DateTime createdAt;

  factory _$AccountsList200ResponseAccountsInner(
          [void Function(AccountsList200ResponseAccountsInnerBuilder)?
              updates]) =>
      (AccountsList200ResponseAccountsInnerBuilder()..update(updates))._build();

  _$AccountsList200ResponseAccountsInner._(
      {required this.id,
      required this.name,
      required this.type,
      required this.currency,
      required this.openingBalance,
      required this.balance,
      this.archivedAt,
      required this.createdAt})
      : super._();
  @override
  AccountsList200ResponseAccountsInner rebuild(
          void Function(AccountsList200ResponseAccountsInnerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AccountsList200ResponseAccountsInnerBuilder toBuilder() =>
      AccountsList200ResponseAccountsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AccountsList200ResponseAccountsInner &&
        id == other.id &&
        name == other.name &&
        type == other.type &&
        currency == other.currency &&
        openingBalance == other.openingBalance &&
        balance == other.balance &&
        archivedAt == other.archivedAt &&
        createdAt == other.createdAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, openingBalance.hashCode);
    _$hash = $jc(_$hash, balance.hashCode);
    _$hash = $jc(_$hash, archivedAt.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AccountsList200ResponseAccountsInner')
          ..add('id', id)
          ..add('name', name)
          ..add('type', type)
          ..add('currency', currency)
          ..add('openingBalance', openingBalance)
          ..add('balance', balance)
          ..add('archivedAt', archivedAt)
          ..add('createdAt', createdAt))
        .toString();
  }
}

class AccountsList200ResponseAccountsInnerBuilder
    implements
        Builder<AccountsList200ResponseAccountsInner,
            AccountsList200ResponseAccountsInnerBuilder> {
  _$AccountsList200ResponseAccountsInner? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  AccountsList200ResponseAccountsInnerTypeEnum? _type;
  AccountsList200ResponseAccountsInnerTypeEnum? get type => _$this._type;
  set type(AccountsList200ResponseAccountsInnerTypeEnum? type) =>
      _$this._type = type;

  String? _currency;
  String? get currency => _$this._currency;
  set currency(String? currency) => _$this._currency = currency;

  String? _openingBalance;
  String? get openingBalance => _$this._openingBalance;
  set openingBalance(String? openingBalance) =>
      _$this._openingBalance = openingBalance;

  String? _balance;
  String? get balance => _$this._balance;
  set balance(String? balance) => _$this._balance = balance;

  DateTime? _archivedAt;
  DateTime? get archivedAt => _$this._archivedAt;
  set archivedAt(DateTime? archivedAt) => _$this._archivedAt = archivedAt;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  AccountsList200ResponseAccountsInnerBuilder() {
    AccountsList200ResponseAccountsInner._defaults(this);
  }

  AccountsList200ResponseAccountsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _type = $v.type;
      _currency = $v.currency;
      _openingBalance = $v.openingBalance;
      _balance = $v.balance;
      _archivedAt = $v.archivedAt;
      _createdAt = $v.createdAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AccountsList200ResponseAccountsInner other) {
    _$v = other as _$AccountsList200ResponseAccountsInner;
  }

  @override
  void update(
      void Function(AccountsList200ResponseAccountsInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AccountsList200ResponseAccountsInner build() => _build();

  _$AccountsList200ResponseAccountsInner _build() {
    final _$result = _$v ??
        _$AccountsList200ResponseAccountsInner._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'AccountsList200ResponseAccountsInner', 'id'),
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'AccountsList200ResponseAccountsInner', 'name'),
          type: BuiltValueNullFieldError.checkNotNull(
              type, r'AccountsList200ResponseAccountsInner', 'type'),
          currency: BuiltValueNullFieldError.checkNotNull(
              currency, r'AccountsList200ResponseAccountsInner', 'currency'),
          openingBalance: BuiltValueNullFieldError.checkNotNull(openingBalance,
              r'AccountsList200ResponseAccountsInner', 'openingBalance'),
          balance: BuiltValueNullFieldError.checkNotNull(
              balance, r'AccountsList200ResponseAccountsInner', 'balance'),
          archivedAt: archivedAt,
          createdAt: BuiltValueNullFieldError.checkNotNull(
              createdAt, r'AccountsList200ResponseAccountsInner', 'createdAt'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
