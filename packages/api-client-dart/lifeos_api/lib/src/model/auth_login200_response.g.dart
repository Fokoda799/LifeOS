// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_login200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AuthLogin200Response extends AuthLogin200Response {
  @override
  final AuthLogin200ResponseUser user;
  @override
  final String? accessToken;
  @override
  final String? refreshToken;

  factory _$AuthLogin200Response(
          [void Function(AuthLogin200ResponseBuilder)? updates]) =>
      (AuthLogin200ResponseBuilder()..update(updates))._build();

  _$AuthLogin200Response._(
      {required this.user, this.accessToken, this.refreshToken})
      : super._();
  @override
  AuthLogin200Response rebuild(
          void Function(AuthLogin200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AuthLogin200ResponseBuilder toBuilder() =>
      AuthLogin200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AuthLogin200Response &&
        user == other.user &&
        accessToken == other.accessToken &&
        refreshToken == other.refreshToken;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, user.hashCode);
    _$hash = $jc(_$hash, accessToken.hashCode);
    _$hash = $jc(_$hash, refreshToken.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AuthLogin200Response')
          ..add('user', user)
          ..add('accessToken', accessToken)
          ..add('refreshToken', refreshToken))
        .toString();
  }
}

class AuthLogin200ResponseBuilder
    implements Builder<AuthLogin200Response, AuthLogin200ResponseBuilder> {
  _$AuthLogin200Response? _$v;

  AuthLogin200ResponseUserBuilder? _user;
  AuthLogin200ResponseUserBuilder get user =>
      _$this._user ??= AuthLogin200ResponseUserBuilder();
  set user(AuthLogin200ResponseUserBuilder? user) => _$this._user = user;

  String? _accessToken;
  String? get accessToken => _$this._accessToken;
  set accessToken(String? accessToken) => _$this._accessToken = accessToken;

  String? _refreshToken;
  String? get refreshToken => _$this._refreshToken;
  set refreshToken(String? refreshToken) => _$this._refreshToken = refreshToken;

  AuthLogin200ResponseBuilder() {
    AuthLogin200Response._defaults(this);
  }

  AuthLogin200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _user = $v.user.toBuilder();
      _accessToken = $v.accessToken;
      _refreshToken = $v.refreshToken;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AuthLogin200Response other) {
    _$v = other as _$AuthLogin200Response;
  }

  @override
  void update(void Function(AuthLogin200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AuthLogin200Response build() => _build();

  _$AuthLogin200Response _build() {
    _$AuthLogin200Response _$result;
    try {
      _$result = _$v ??
          _$AuthLogin200Response._(
            user: user.build(),
            accessToken: accessToken,
            refreshToken: refreshToken,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'user';
        user.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'AuthLogin200Response', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
