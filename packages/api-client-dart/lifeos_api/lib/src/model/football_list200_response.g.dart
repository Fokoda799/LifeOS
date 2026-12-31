// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'football_list200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$FootballList200Response extends FootballList200Response {
  @override
  final BuiltList<FootballList200ResponseEntriesInner> entries;
  @override
  final bool truncated;

  factory _$FootballList200Response(
          [void Function(FootballList200ResponseBuilder)? updates]) =>
      (FootballList200ResponseBuilder()..update(updates))._build();

  _$FootballList200Response._({required this.entries, required this.truncated})
      : super._();
  @override
  FootballList200Response rebuild(
          void Function(FootballList200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  FootballList200ResponseBuilder toBuilder() =>
      FootballList200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FootballList200Response &&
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
    return (newBuiltValueToStringHelper(r'FootballList200Response')
          ..add('entries', entries)
          ..add('truncated', truncated))
        .toString();
  }
}

class FootballList200ResponseBuilder
    implements
        Builder<FootballList200Response, FootballList200ResponseBuilder> {
  _$FootballList200Response? _$v;

  ListBuilder<FootballList200ResponseEntriesInner>? _entries;
  ListBuilder<FootballList200ResponseEntriesInner> get entries =>
      _$this._entries ??= ListBuilder<FootballList200ResponseEntriesInner>();
  set entries(ListBuilder<FootballList200ResponseEntriesInner>? entries) =>
      _$this._entries = entries;

  bool? _truncated;
  bool? get truncated => _$this._truncated;
  set truncated(bool? truncated) => _$this._truncated = truncated;

  FootballList200ResponseBuilder() {
    FootballList200Response._defaults(this);
  }

  FootballList200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _entries = $v.entries.toBuilder();
      _truncated = $v.truncated;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(FootballList200Response other) {
    _$v = other as _$FootballList200Response;
  }

  @override
  void update(void Function(FootballList200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  FootballList200Response build() => _build();

  _$FootballList200Response _build() {
    _$FootballList200Response _$result;
    try {
      _$result = _$v ??
          _$FootballList200Response._(
            entries: entries.build(),
            truncated: BuiltValueNullFieldError.checkNotNull(
                truncated, r'FootballList200Response', 'truncated'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'entries';
        entries.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'FootballList200Response', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
