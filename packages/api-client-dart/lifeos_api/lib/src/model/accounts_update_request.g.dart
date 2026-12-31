// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'accounts_update_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AccountsUpdateRequestTypeEnum _$accountsUpdateRequestTypeEnum_cash =
    const AccountsUpdateRequestTypeEnum._('cash');
const AccountsUpdateRequestTypeEnum _$accountsUpdateRequestTypeEnum_bank =
    const AccountsUpdateRequestTypeEnum._('bank');
const AccountsUpdateRequestTypeEnum _$accountsUpdateRequestTypeEnum_savings =
    const AccountsUpdateRequestTypeEnum._('savings');
const AccountsUpdateRequestTypeEnum _$accountsUpdateRequestTypeEnum_creditCard =
    const AccountsUpdateRequestTypeEnum._('creditCard');
const AccountsUpdateRequestTypeEnum _$accountsUpdateRequestTypeEnum_eWallet =
    const AccountsUpdateRequestTypeEnum._('eWallet');

AccountsUpdateRequestTypeEnum _$accountsUpdateRequestTypeEnumValueOf(
    String name) {
  switch (name) {
    case 'cash':
      return _$accountsUpdateRequestTypeEnum_cash;
    case 'bank':
      return _$accountsUpdateRequestTypeEnum_bank;
    case 'savings':
      return _$accountsUpdateRequestTypeEnum_savings;
    case 'creditCard':
      return _$accountsUpdateRequestTypeEnum_creditCard;
    case 'eWallet':
      return _$accountsUpdateRequestTypeEnum_eWallet;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AccountsUpdateRequestTypeEnum>
    _$accountsUpdateRequestTypeEnumValues = BuiltSet<
        AccountsUpdateRequestTypeEnum>(const <AccountsUpdateRequestTypeEnum>[
  _$accountsUpdateRequestTypeEnum_cash,
  _$accountsUpdateRequestTypeEnum_bank,
  _$accountsUpdateRequestTypeEnum_savings,
  _$accountsUpdateRequestTypeEnum_creditCard,
  _$accountsUpdateRequestTypeEnum_eWallet,
]);

Serializer<AccountsUpdateRequestTypeEnum>
    _$accountsUpdateRequestTypeEnumSerializer =
    _$AccountsUpdateRequestTypeEnumSerializer();

class _$AccountsUpdateRequestTypeEnumSerializer
    implements PrimitiveSerializer<AccountsUpdateRequestTypeEnum> {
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
  final Iterable<Type> types = const <Type>[AccountsUpdateRequestTypeEnum];
  @override
  final String wireName = 'AccountsUpdateRequestTypeEnum';

  @override
  Object serialize(
          Serializers serializers, AccountsUpdateRequestTypeEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  AccountsUpdateRequestTypeEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      AccountsUpdateRequestTypeEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$AccountsUpdateRequest extends AccountsUpdateRequest {
  @override
  final String? name;
  @override
  final AccountsUpdateRequestTypeEnum? type;
  @override
  final String? openingBalance;
  @override
  final bool? archived;

  factory _$AccountsUpdateRequest(
          [void Function(AccountsUpdateRequestBuilder)? updates]) =>
      (AccountsUpdateRequestBuilder()..update(updates))._build();

  _$AccountsUpdateRequest._(
      {this.name, this.type, this.openingBalance, this.archived})
      : super._();
  @override
  AccountsUpdateRequest rebuild(
          void Function(AccountsUpdateRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AccountsUpdateRequestBuilder toBuilder() =>
      AccountsUpdateRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AccountsUpdateRequest &&
        name == other.name &&
        type == other.type &&
        openingBalance == other.openingBalance &&
        archived == other.archived;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, openingBalance.hashCode);
    _$hash = $jc(_$hash, archived.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AccountsUpdateRequest')
          ..add('name', name)
          ..add('type', type)
          ..add('openingBalance', openingBalance)
          ..add('archived', archived))
        .toString();
  }
}

class AccountsUpdateRequestBuilder
    implements Builder<AccountsUpdateRequest, AccountsUpdateRequestBuilder> {
  _$AccountsUpdateRequest? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  AccountsUpdateRequestTypeEnum? _type;
  AccountsUpdateRequestTypeEnum? get type => _$this._type;
  set type(AccountsUpdateRequestTypeEnum? type) => _$this._type = type;

  String? _openingBalance;
  String? get openingBalance => _$this._openingBalance;
  set openingBalance(String? openingBalance) =>
      _$this._openingBalance = openingBalance;

  bool? _archived;
  bool? get archived => _$this._archived;
  set archived(bool? archived) => _$this._archived = archived;

  AccountsUpdateRequestBuilder() {
    AccountsUpdateRequest._defaults(this);
  }

  AccountsUpdateRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _type = $v.type;
      _openingBalance = $v.openingBalance;
      _archived = $v.archived;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AccountsUpdateRequest other) {
    _$v = other as _$AccountsUpdateRequest;
  }

  @override
  void update(void Function(AccountsUpdateRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AccountsUpdateRequest build() => _build();

  _$AccountsUpdateRequest _build() {
    final _$result = _$v ??
        _$AccountsUpdateRequest._(
          name: name,
          type: type,
          openingBalance: openingBalance,
          archived: archived,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
