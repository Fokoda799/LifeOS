// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'users_delete_me_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UsersDeleteMeRequest extends UsersDeleteMeRequest {
  @override
  final String password;

  factory _$UsersDeleteMeRequest(
          [void Function(UsersDeleteMeRequestBuilder)? updates]) =>
      (UsersDeleteMeRequestBuilder()..update(updates))._build();

  _$UsersDeleteMeRequest._({required this.password}) : super._();
  @override
  UsersDeleteMeRequest rebuild(
          void Function(UsersDeleteMeRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UsersDeleteMeRequestBuilder toBuilder() =>
      UsersDeleteMeRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UsersDeleteMeRequest && password == other.password;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, password.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UsersDeleteMeRequest')
          ..add('password', password))
        .toString();
  }
}

class UsersDeleteMeRequestBuilder
    implements Builder<UsersDeleteMeRequest, UsersDeleteMeRequestBuilder> {
  _$UsersDeleteMeRequest? _$v;

  String? _password;
  String? get password => _$this._password;
  set password(String? password) => _$this._password = password;

  UsersDeleteMeRequestBuilder() {
    UsersDeleteMeRequest._defaults(this);
  }

  UsersDeleteMeRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _password = $v.password;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UsersDeleteMeRequest other) {
    _$v = other as _$UsersDeleteMeRequest;
  }

  @override
  void update(void Function(UsersDeleteMeRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UsersDeleteMeRequest build() => _build();

  _$UsersDeleteMeRequest _build() {
    final _$result = _$v ??
        _$UsersDeleteMeRequest._(
          password: BuiltValueNullFieldError.checkNotNull(
              password, r'UsersDeleteMeRequest', 'password'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
