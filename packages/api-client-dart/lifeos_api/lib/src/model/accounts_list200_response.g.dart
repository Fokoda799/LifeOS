// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'accounts_list200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AccountsList200Response extends AccountsList200Response {
  @override
  final BuiltList<AccountsList200ResponseAccountsInner> accounts;

  factory _$AccountsList200Response(
          [void Function(AccountsList200ResponseBuilder)? updates]) =>
      (AccountsList200ResponseBuilder()..update(updates))._build();

  _$AccountsList200Response._({required this.accounts}) : super._();
  @override
  AccountsList200Response rebuild(
          void Function(AccountsList200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AccountsList200ResponseBuilder toBuilder() =>
      AccountsList200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AccountsList200Response && accounts == other.accounts;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, accounts.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AccountsList200Response')
          ..add('accounts', accounts))
        .toString();
  }
}

class AccountsList200ResponseBuilder
    implements
        Builder<AccountsList200Response, AccountsList200ResponseBuilder> {
  _$AccountsList200Response? _$v;

  ListBuilder<AccountsList200ResponseAccountsInner>? _accounts;
  ListBuilder<AccountsList200ResponseAccountsInner> get accounts =>
      _$this._accounts ??= ListBuilder<AccountsList200ResponseAccountsInner>();
  set accounts(ListBuilder<AccountsList200ResponseAccountsInner>? accounts) =>
      _$this._accounts = accounts;

  AccountsList200ResponseBuilder() {
    AccountsList200Response._defaults(this);
  }

  AccountsList200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _accounts = $v.accounts.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AccountsList200Response other) {
    _$v = other as _$AccountsList200Response;
  }

  @override
  void update(void Function(AccountsList200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AccountsList200Response build() => _build();

  _$AccountsList200Response _build() {
    _$AccountsList200Response _$result;
    try {
      _$result = _$v ??
          _$AccountsList200Response._(
            accounts: accounts.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'accounts';
        accounts.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'AccountsList200Response', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
