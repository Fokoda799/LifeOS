// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'accounts_create_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AccountsCreateRequestTypeEnum _$accountsCreateRequestTypeEnum_cash =
    const AccountsCreateRequestTypeEnum._('cash');
const AccountsCreateRequestTypeEnum _$accountsCreateRequestTypeEnum_bank =
    const AccountsCreateRequestTypeEnum._('bank');
const AccountsCreateRequestTypeEnum _$accountsCreateRequestTypeEnum_savings =
    const AccountsCreateRequestTypeEnum._('savings');
const AccountsCreateRequestTypeEnum _$accountsCreateRequestTypeEnum_creditCard =
    const AccountsCreateRequestTypeEnum._('creditCard');
const AccountsCreateRequestTypeEnum _$accountsCreateRequestTypeEnum_eWallet =
    const AccountsCreateRequestTypeEnum._('eWallet');

AccountsCreateRequestTypeEnum _$accountsCreateRequestTypeEnumValueOf(
    String name) {
  switch (name) {
    case 'cash':
      return _$accountsCreateRequestTypeEnum_cash;
    case 'bank':
      return _$accountsCreateRequestTypeEnum_bank;
    case 'savings':
      return _$accountsCreateRequestTypeEnum_savings;
    case 'creditCard':
      return _$accountsCreateRequestTypeEnum_creditCard;
    case 'eWallet':
      return _$accountsCreateRequestTypeEnum_eWallet;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AccountsCreateRequestTypeEnum>
    _$accountsCreateRequestTypeEnumValues = BuiltSet<
        AccountsCreateRequestTypeEnum>(const <AccountsCreateRequestTypeEnum>[
  _$accountsCreateRequestTypeEnum_cash,
  _$accountsCreateRequestTypeEnum_bank,
  _$accountsCreateRequestTypeEnum_savings,
  _$accountsCreateRequestTypeEnum_creditCard,
  _$accountsCreateRequestTypeEnum_eWallet,
]);

Serializer<AccountsCreateRequestTypeEnum>
    _$accountsCreateRequestTypeEnumSerializer =
    _$AccountsCreateRequestTypeEnumSerializer();

class _$AccountsCreateRequestTypeEnumSerializer
    implements PrimitiveSerializer<AccountsCreateRequestTypeEnum> {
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
  final Iterable<Type> types = const <Type>[AccountsCreateRequestTypeEnum];
  @override
  final String wireName = 'AccountsCreateRequestTypeEnum';

  @override
  Object serialize(
          Serializers serializers, AccountsCreateRequestTypeEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  AccountsCreateRequestTypeEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      AccountsCreateRequestTypeEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$AccountsCreateRequest extends AccountsCreateRequest {
  @override
  final String name;
  @override
  final AccountsCreateRequestTypeEnum type;
  @override
  final String? currency;
  @override
  final String? openingBalance;

  factory _$AccountsCreateRequest(
          [void Function(AccountsCreateRequestBuilder)? updates]) =>
      (AccountsCreateRequestBuilder()..update(updates))._build();

  _$AccountsCreateRequest._(
      {required this.name,
      required this.type,
      this.currency,
      this.openingBalance})
      : super._();
  @override
  AccountsCreateRequest rebuild(
          void Function(AccountsCreateRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AccountsCreateRequestBuilder toBuilder() =>
      AccountsCreateRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AccountsCreateRequest &&
        name == other.name &&
        type == other.type &&
        currency == other.currency &&
        openingBalance == other.openingBalance;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, openingBalance.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AccountsCreateRequest')
          ..add('name', name)
          ..add('type', type)
          ..add('currency', currency)
          ..add('openingBalance', openingBalance))
        .toString();
  }
}

class AccountsCreateRequestBuilder
    implements Builder<AccountsCreateRequest, AccountsCreateRequestBuilder> {
  _$AccountsCreateRequest? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  AccountsCreateRequestTypeEnum? _type;
  AccountsCreateRequestTypeEnum? get type => _$this._type;
  set type(AccountsCreateRequestTypeEnum? type) => _$this._type = type;

  String? _currency;
  String? get currency => _$this._currency;
  set currency(String? currency) => _$this._currency = currency;

  String? _openingBalance;
  String? get openingBalance => _$this._openingBalance;
  set openingBalance(String? openingBalance) =>
      _$this._openingBalance = openingBalance;

  AccountsCreateRequestBuilder() {
    AccountsCreateRequest._defaults(this);
  }

  AccountsCreateRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _type = $v.type;
      _currency = $v.currency;
      _openingBalance = $v.openingBalance;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AccountsCreateRequest other) {
    _$v = other as _$AccountsCreateRequest;
  }

  @override
  void update(void Function(AccountsCreateRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AccountsCreateRequest build() => _build();

  _$AccountsCreateRequest _build() {
    final _$result = _$v ??
        _$AccountsCreateRequest._(
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'AccountsCreateRequest', 'name'),
          type: BuiltValueNullFieldError.checkNotNull(
              type, r'AccountsCreateRequest', 'type'),
          currency: currency,
          openingBalance: openingBalance,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
