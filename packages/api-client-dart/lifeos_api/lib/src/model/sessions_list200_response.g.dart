// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sessions_list200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SessionsList200Response extends SessionsList200Response {
  @override
  final BuiltList<SessionsList200ResponseSessionsInner> sessions;
  @override
  final bool truncated;

  factory _$SessionsList200Response(
          [void Function(SessionsList200ResponseBuilder)? updates]) =>
      (SessionsList200ResponseBuilder()..update(updates))._build();

  _$SessionsList200Response._({required this.sessions, required this.truncated})
      : super._();
  @override
  SessionsList200Response rebuild(
          void Function(SessionsList200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SessionsList200ResponseBuilder toBuilder() =>
      SessionsList200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SessionsList200Response &&
        sessions == other.sessions &&
        truncated == other.truncated;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, sessions.hashCode);
    _$hash = $jc(_$hash, truncated.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SessionsList200Response')
          ..add('sessions', sessions)
          ..add('truncated', truncated))
        .toString();
  }
}

class SessionsList200ResponseBuilder
    implements
        Builder<SessionsList200Response, SessionsList200ResponseBuilder> {
  _$SessionsList200Response? _$v;

  ListBuilder<SessionsList200ResponseSessionsInner>? _sessions;
  ListBuilder<SessionsList200ResponseSessionsInner> get sessions =>
      _$this._sessions ??= ListBuilder<SessionsList200ResponseSessionsInner>();
  set sessions(ListBuilder<SessionsList200ResponseSessionsInner>? sessions) =>
      _$this._sessions = sessions;

  bool? _truncated;
  bool? get truncated => _$this._truncated;
  set truncated(bool? truncated) => _$this._truncated = truncated;

  SessionsList200ResponseBuilder() {
    SessionsList200Response._defaults(this);
  }

  SessionsList200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _sessions = $v.sessions.toBuilder();
      _truncated = $v.truncated;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SessionsList200Response other) {
    _$v = other as _$SessionsList200Response;
  }

  @override
  void update(void Function(SessionsList200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SessionsList200Response build() => _build();

  _$SessionsList200Response _build() {
    _$SessionsList200Response _$result;
    try {
      _$result = _$v ??
          _$SessionsList200Response._(
            sessions: sessions.build(),
            truncated: BuiltValueNullFieldError.checkNotNull(
                truncated, r'SessionsList200Response', 'truncated'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'sessions';
        sessions.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'SessionsList200Response', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
