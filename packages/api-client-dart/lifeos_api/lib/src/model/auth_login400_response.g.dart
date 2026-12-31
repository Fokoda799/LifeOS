// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_login400_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AuthLogin400Response extends AuthLogin400Response {
  @override
  final int statusCode;
  @override
  final String error;
  @override
  final String message;
  @override
  final BuiltList<AuthLogin400ResponseErrorsInner>? errors;
  @override
  final String path;
  @override
  final String timestamp;

  factory _$AuthLogin400Response(
          [void Function(AuthLogin400ResponseBuilder)? updates]) =>
      (AuthLogin400ResponseBuilder()..update(updates))._build();

  _$AuthLogin400Response._(
      {required this.statusCode,
      required this.error,
      required this.message,
      this.errors,
      required this.path,
      required this.timestamp})
      : super._();
  @override
  AuthLogin400Response rebuild(
          void Function(AuthLogin400ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AuthLogin400ResponseBuilder toBuilder() =>
      AuthLogin400ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AuthLogin400Response &&
        statusCode == other.statusCode &&
        error == other.error &&
        message == other.message &&
        errors == other.errors &&
        path == other.path &&
        timestamp == other.timestamp;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, statusCode.hashCode);
    _$hash = $jc(_$hash, error.hashCode);
    _$hash = $jc(_$hash, message.hashCode);
    _$hash = $jc(_$hash, errors.hashCode);
    _$hash = $jc(_$hash, path.hashCode);
    _$hash = $jc(_$hash, timestamp.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AuthLogin400Response')
          ..add('statusCode', statusCode)
          ..add('error', error)
          ..add('message', message)
          ..add('errors', errors)
          ..add('path', path)
          ..add('timestamp', timestamp))
        .toString();
  }
}

class AuthLogin400ResponseBuilder
    implements Builder<AuthLogin400Response, AuthLogin400ResponseBuilder> {
  _$AuthLogin400Response? _$v;

  int? _statusCode;
  int? get statusCode => _$this._statusCode;
  set statusCode(int? statusCode) => _$this._statusCode = statusCode;

  String? _error;
  String? get error => _$this._error;
  set error(String? error) => _$this._error = error;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  ListBuilder<AuthLogin400ResponseErrorsInner>? _errors;
  ListBuilder<AuthLogin400ResponseErrorsInner> get errors =>
      _$this._errors ??= ListBuilder<AuthLogin400ResponseErrorsInner>();
  set errors(ListBuilder<AuthLogin400ResponseErrorsInner>? errors) =>
      _$this._errors = errors;

  String? _path;
  String? get path => _$this._path;
  set path(String? path) => _$this._path = path;

  String? _timestamp;
  String? get timestamp => _$this._timestamp;
  set timestamp(String? timestamp) => _$this._timestamp = timestamp;

  AuthLogin400ResponseBuilder() {
    AuthLogin400Response._defaults(this);
  }

  AuthLogin400ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _statusCode = $v.statusCode;
      _error = $v.error;
      _message = $v.message;
      _errors = $v.errors?.toBuilder();
      _path = $v.path;
      _timestamp = $v.timestamp;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AuthLogin400Response other) {
    _$v = other as _$AuthLogin400Response;
  }

  @override
  void update(void Function(AuthLogin400ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AuthLogin400Response build() => _build();

  _$AuthLogin400Response _build() {
    _$AuthLogin400Response _$result;
    try {
      _$result = _$v ??
          _$AuthLogin400Response._(
            statusCode: BuiltValueNullFieldError.checkNotNull(
                statusCode, r'AuthLogin400Response', 'statusCode'),
            error: BuiltValueNullFieldError.checkNotNull(
                error, r'AuthLogin400Response', 'error'),
            message: BuiltValueNullFieldError.checkNotNull(
                message, r'AuthLogin400Response', 'message'),
            errors: _errors?.build(),
            path: BuiltValueNullFieldError.checkNotNull(
                path, r'AuthLogin400Response', 'path'),
            timestamp: BuiltValueNullFieldError.checkNotNull(
                timestamp, r'AuthLogin400Response', 'timestamp'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'errors';
        _errors?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'AuthLogin400Response', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
