// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sessions_update_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SessionsUpdateRequest extends SessionsUpdateRequest {
  @override
  final String? name;
  @override
  final String? notes;
  @override
  final bool? finished;

  factory _$SessionsUpdateRequest(
          [void Function(SessionsUpdateRequestBuilder)? updates]) =>
      (SessionsUpdateRequestBuilder()..update(updates))._build();

  _$SessionsUpdateRequest._({this.name, this.notes, this.finished}) : super._();
  @override
  SessionsUpdateRequest rebuild(
          void Function(SessionsUpdateRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SessionsUpdateRequestBuilder toBuilder() =>
      SessionsUpdateRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SessionsUpdateRequest &&
        name == other.name &&
        notes == other.notes &&
        finished == other.finished;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, notes.hashCode);
    _$hash = $jc(_$hash, finished.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SessionsUpdateRequest')
          ..add('name', name)
          ..add('notes', notes)
          ..add('finished', finished))
        .toString();
  }
}

class SessionsUpdateRequestBuilder
    implements Builder<SessionsUpdateRequest, SessionsUpdateRequestBuilder> {
  _$SessionsUpdateRequest? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _notes;
  String? get notes => _$this._notes;
  set notes(String? notes) => _$this._notes = notes;

  bool? _finished;
  bool? get finished => _$this._finished;
  set finished(bool? finished) => _$this._finished = finished;

  SessionsUpdateRequestBuilder() {
    SessionsUpdateRequest._defaults(this);
  }

  SessionsUpdateRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _notes = $v.notes;
      _finished = $v.finished;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SessionsUpdateRequest other) {
    _$v = other as _$SessionsUpdateRequest;
  }

  @override
  void update(void Function(SessionsUpdateRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SessionsUpdateRequest build() => _build();

  _$SessionsUpdateRequest _build() {
    final _$result = _$v ??
        _$SessionsUpdateRequest._(
          name: name,
          notes: notes,
          finished: finished,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
