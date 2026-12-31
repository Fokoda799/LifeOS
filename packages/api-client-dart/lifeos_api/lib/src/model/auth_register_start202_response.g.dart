// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_register_start202_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AuthRegisterStart202Response extends AuthRegisterStart202Response {
  @override
  final bool ok;

  factory _$AuthRegisterStart202Response(
          [void Function(AuthRegisterStart202ResponseBuilder)? updates]) =>
      (AuthRegisterStart202ResponseBuilder()..update(updates))._build();

  _$AuthRegisterStart202Response._({required this.ok}) : super._();
  @override
  AuthRegisterStart202Response rebuild(
          void Function(AuthRegisterStart202ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AuthRegisterStart202ResponseBuilder toBuilder() =>
      AuthRegisterStart202ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AuthRegisterStart202Response && ok == other.ok;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, ok.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AuthRegisterStart202Response')
          ..add('ok', ok))
        .toString();
  }
}

class AuthRegisterStart202ResponseBuilder
    implements
        Builder<AuthRegisterStart202Response,
            AuthRegisterStart202ResponseBuilder> {
  _$AuthRegisterStart202Response? _$v;

  bool? _ok;
  bool? get ok => _$this._ok;
  set ok(bool? ok) => _$this._ok = ok;

  AuthRegisterStart202ResponseBuilder() {
    AuthRegisterStart202Response._defaults(this);
  }

  AuthRegisterStart202ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _ok = $v.ok;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AuthRegisterStart202Response other) {
    _$v = other as _$AuthRegisterStart202Response;
  }

  @override
  void update(void Function(AuthRegisterStart202ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AuthRegisterStart202Response build() => _build();

  _$AuthRegisterStart202Response _build() {
    final _$result = _$v ??
        _$AuthRegisterStart202Response._(
          ok: BuiltValueNullFieldError.checkNotNull(
              ok, r'AuthRegisterStart202Response', 'ok'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
