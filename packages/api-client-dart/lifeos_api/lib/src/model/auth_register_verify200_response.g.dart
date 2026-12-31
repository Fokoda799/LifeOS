// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_register_verify200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AuthRegisterVerify200Response extends AuthRegisterVerify200Response {
  @override
  final String token;

  factory _$AuthRegisterVerify200Response(
          [void Function(AuthRegisterVerify200ResponseBuilder)? updates]) =>
      (AuthRegisterVerify200ResponseBuilder()..update(updates))._build();

  _$AuthRegisterVerify200Response._({required this.token}) : super._();
  @override
  AuthRegisterVerify200Response rebuild(
          void Function(AuthRegisterVerify200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AuthRegisterVerify200ResponseBuilder toBuilder() =>
      AuthRegisterVerify200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AuthRegisterVerify200Response && token == other.token;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, token.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AuthRegisterVerify200Response')
          ..add('token', token))
        .toString();
  }
}

class AuthRegisterVerify200ResponseBuilder
    implements
        Builder<AuthRegisterVerify200Response,
            AuthRegisterVerify200ResponseBuilder> {
  _$AuthRegisterVerify200Response? _$v;

  String? _token;
  String? get token => _$this._token;
  set token(String? token) => _$this._token = token;

  AuthRegisterVerify200ResponseBuilder() {
    AuthRegisterVerify200Response._defaults(this);
  }

  AuthRegisterVerify200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _token = $v.token;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AuthRegisterVerify200Response other) {
    _$v = other as _$AuthRegisterVerify200Response;
  }

  @override
  void update(void Function(AuthRegisterVerify200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AuthRegisterVerify200Response build() => _build();

  _$AuthRegisterVerify200Response _build() {
    final _$result = _$v ??
        _$AuthRegisterVerify200Response._(
          token: BuiltValueNullFieldError.checkNotNull(
              token, r'AuthRegisterVerify200Response', 'token'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
