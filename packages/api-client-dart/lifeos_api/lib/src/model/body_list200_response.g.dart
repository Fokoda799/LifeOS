// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_list200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BodyList200Response extends BodyList200Response {
  @override
  final BuiltList<BodyList200ResponseEntriesInner> entries;
  @override
  final bool truncated;

  factory _$BodyList200Response(
          [void Function(BodyList200ResponseBuilder)? updates]) =>
      (BodyList200ResponseBuilder()..update(updates))._build();

  _$BodyList200Response._({required this.entries, required this.truncated})
      : super._();
  @override
  BodyList200Response rebuild(
          void Function(BodyList200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BodyList200ResponseBuilder toBuilder() =>
      BodyList200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BodyList200Response &&
        entries == other.entries &&
        truncated == other.truncated;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, entries.hashCode);
    _$hash = $jc(_$hash, truncated.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BodyList200Response')
          ..add('entries', entries)
          ..add('truncated', truncated))
        .toString();
  }
}

class BodyList200ResponseBuilder
    implements Builder<BodyList200Response, BodyList200ResponseBuilder> {
  _$BodyList200Response? _$v;

  ListBuilder<BodyList200ResponseEntriesInner>? _entries;
  ListBuilder<BodyList200ResponseEntriesInner> get entries =>
      _$this._entries ??= ListBuilder<BodyList200ResponseEntriesInner>();
  set entries(ListBuilder<BodyList200ResponseEntriesInner>? entries) =>
      _$this._entries = entries;

  bool? _truncated;
  bool? get truncated => _$this._truncated;
  set truncated(bool? truncated) => _$this._truncated = truncated;

  BodyList200ResponseBuilder() {
    BodyList200Response._defaults(this);
  }

  BodyList200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _entries = $v.entries.toBuilder();
      _truncated = $v.truncated;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BodyList200Response other) {
    _$v = other as _$BodyList200Response;
  }

  @override
  void update(void Function(BodyList200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BodyList200Response build() => _build();

  _$BodyList200Response _build() {
    _$BodyList200Response _$result;
    try {
      _$result = _$v ??
          _$BodyList200Response._(
            entries: entries.build(),
            truncated: BuiltValueNullFieldError.checkNotNull(
                truncated, r'BodyList200Response', 'truncated'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'entries';
        entries.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'BodyList200Response', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
