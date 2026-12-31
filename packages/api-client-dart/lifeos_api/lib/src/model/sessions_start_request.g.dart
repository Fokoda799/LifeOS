// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sessions_start_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SessionsStartRequest extends SessionsStartRequest {
  @override
  final String? name;
  @override
  final String? templateId;

  factory _$SessionsStartRequest(
          [void Function(SessionsStartRequestBuilder)? updates]) =>
      (SessionsStartRequestBuilder()..update(updates))._build();

  _$SessionsStartRequest._({this.name, this.templateId}) : super._();
  @override
  SessionsStartRequest rebuild(
          void Function(SessionsStartRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SessionsStartRequestBuilder toBuilder() =>
      SessionsStartRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SessionsStartRequest &&
        name == other.name &&
        templateId == other.templateId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, templateId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SessionsStartRequest')
          ..add('name', name)
          ..add('templateId', templateId))
        .toString();
  }
}

class SessionsStartRequestBuilder
    implements Builder<SessionsStartRequest, SessionsStartRequestBuilder> {
  _$SessionsStartRequest? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _templateId;
  String? get templateId => _$this._templateId;
  set templateId(String? templateId) => _$this._templateId = templateId;

  SessionsStartRequestBuilder() {
    SessionsStartRequest._defaults(this);
  }

  SessionsStartRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _templateId = $v.templateId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SessionsStartRequest other) {
    _$v = other as _$SessionsStartRequest;
  }

  @override
  void update(void Function(SessionsStartRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SessionsStartRequest build() => _build();

  _$SessionsStartRequest _build() {
    final _$result = _$v ??
        _$SessionsStartRequest._(
          name: name,
          templateId: templateId,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
