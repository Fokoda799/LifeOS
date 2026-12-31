// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_login400_response_errors_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AuthLogin400ResponseErrorsInner
    extends AuthLogin400ResponseErrorsInner {
  @override
  final String path;
  @override
  final String message;

  factory _$AuthLogin400ResponseErrorsInner(
          [void Function(AuthLogin400ResponseErrorsInnerBuilder)? updates]) =>
      (AuthLogin400ResponseErrorsInnerBuilder()..update(updates))._build();

  _$AuthLogin400ResponseErrorsInner._(
      {required this.path, required this.message})
      : super._();
  @override
  AuthLogin400ResponseErrorsInner rebuild(
          void Function(AuthLogin400ResponseErrorsInnerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AuthLogin400ResponseErrorsInnerBuilder toBuilder() =>
      AuthLogin400ResponseErrorsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AuthLogin400ResponseErrorsInner &&
        path == other.path &&
        message == other.message;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, path.hashCode);
    _$hash = $jc(_$hash, message.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AuthLogin400ResponseErrorsInner')
          ..add('path', path)
          ..add('message', message))
        .toString();
  }
}

class AuthLogin400ResponseErrorsInnerBuilder
    implements
        Builder<AuthLogin400ResponseErrorsInner,
            AuthLogin400ResponseErrorsInnerBuilder> {
  _$AuthLogin400ResponseErrorsInner? _$v;

  String? _path;
  String? get path => _$this._path;
  set path(String? path) => _$this._path = path;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  AuthLogin400ResponseErrorsInnerBuilder() {
    AuthLogin400ResponseErrorsInner._defaults(this);
  }

  AuthLogin400ResponseErrorsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _path = $v.path;
      _message = $v.message;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AuthLogin400ResponseErrorsInner other) {
    _$v = other as _$AuthLogin400ResponseErrorsInner;
  }

  @override
  void update(void Function(AuthLogin400ResponseErrorsInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AuthLogin400ResponseErrorsInner build() => _build();

  _$AuthLogin400ResponseErrorsInner _build() {
    final _$result = _$v ??
        _$AuthLogin400ResponseErrorsInner._(
          path: BuiltValueNullFieldError.checkNotNull(
              path, r'AuthLogin400ResponseErrorsInner', 'path'),
          message: BuiltValueNullFieldError.checkNotNull(
              message, r'AuthLogin400ResponseErrorsInner', 'message'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
