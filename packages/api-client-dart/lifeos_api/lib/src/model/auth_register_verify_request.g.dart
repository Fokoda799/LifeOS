// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_register_verify_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AuthRegisterVerifyRequest extends AuthRegisterVerifyRequest {
  @override
  final String email;
  @override
  final String code;

  factory _$AuthRegisterVerifyRequest(
          [void Function(AuthRegisterVerifyRequestBuilder)? updates]) =>
      (AuthRegisterVerifyRequestBuilder()..update(updates))._build();

  _$AuthRegisterVerifyRequest._({required this.email, required this.code})
      : super._();
  @override
  AuthRegisterVerifyRequest rebuild(
          void Function(AuthRegisterVerifyRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AuthRegisterVerifyRequestBuilder toBuilder() =>
      AuthRegisterVerifyRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AuthRegisterVerifyRequest &&
        email == other.email &&
        code == other.code;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AuthRegisterVerifyRequest')
          ..add('email', email)
          ..add('code', code))
        .toString();
  }
}

class AuthRegisterVerifyRequestBuilder
    implements
        Builder<AuthRegisterVerifyRequest, AuthRegisterVerifyRequestBuilder> {
  _$AuthRegisterVerifyRequest? _$v;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  AuthRegisterVerifyRequestBuilder() {
    AuthRegisterVerifyRequest._defaults(this);
  }

  AuthRegisterVerifyRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _email = $v.email;
      _code = $v.code;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AuthRegisterVerifyRequest other) {
    _$v = other as _$AuthRegisterVerifyRequest;
  }

  @override
  void update(void Function(AuthRegisterVerifyRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AuthRegisterVerifyRequest build() => _build();

  _$AuthRegisterVerifyRequest _build() {
    final _$result = _$v ??
        _$AuthRegisterVerifyRequest._(
          email: BuiltValueNullFieldError.checkNotNull(
              email, r'AuthRegisterVerifyRequest', 'email'),
          code: BuiltValueNullFieldError.checkNotNull(
              code, r'AuthRegisterVerifyRequest', 'code'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
