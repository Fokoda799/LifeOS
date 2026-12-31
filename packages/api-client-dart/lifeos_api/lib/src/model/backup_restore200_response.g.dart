// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'backup_restore200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const BackupRestore200ResponseModeEnum
    _$backupRestore200ResponseModeEnum_merge =
    const BackupRestore200ResponseModeEnum._('merge');
const BackupRestore200ResponseModeEnum
    _$backupRestore200ResponseModeEnum_replace =
    const BackupRestore200ResponseModeEnum._('replace');

BackupRestore200ResponseModeEnum _$backupRestore200ResponseModeEnumValueOf(
    String name) {
  switch (name) {
    case 'merge':
      return _$backupRestore200ResponseModeEnum_merge;
    case 'replace':
      return _$backupRestore200ResponseModeEnum_replace;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<BackupRestore200ResponseModeEnum>
    _$backupRestore200ResponseModeEnumValues = BuiltSet<
        BackupRestore200ResponseModeEnum>(const <BackupRestore200ResponseModeEnum>[
  _$backupRestore200ResponseModeEnum_merge,
  _$backupRestore200ResponseModeEnum_replace,
]);

Serializer<BackupRestore200ResponseModeEnum>
    _$backupRestore200ResponseModeEnumSerializer =
    _$BackupRestore200ResponseModeEnumSerializer();

class _$BackupRestore200ResponseModeEnumSerializer
    implements PrimitiveSerializer<BackupRestore200ResponseModeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'merge': 'merge',
    'replace': 'replace',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'merge': 'merge',
    'replace': 'replace',
  };

  @override
  final Iterable<Type> types = const <Type>[BackupRestore200ResponseModeEnum];
  @override
  final String wireName = 'BackupRestore200ResponseModeEnum';

  @override
  Object serialize(
          Serializers serializers, BackupRestore200ResponseModeEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  BackupRestore200ResponseModeEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      BackupRestore200ResponseModeEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$BackupRestore200Response extends BackupRestore200Response {
  @override
  final BackupRestore200ResponseModeEnum mode;
  @override
  final BuiltMap<String, BackupRestore200ResponseSectionsValue> sections;
  @override
  final BuiltList<String> ignored;

  factory _$BackupRestore200Response(
          [void Function(BackupRestore200ResponseBuilder)? updates]) =>
      (BackupRestore200ResponseBuilder()..update(updates))._build();

  _$BackupRestore200Response._(
      {required this.mode, required this.sections, required this.ignored})
      : super._();
  @override
  BackupRestore200Response rebuild(
          void Function(BackupRestore200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BackupRestore200ResponseBuilder toBuilder() =>
      BackupRestore200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BackupRestore200Response &&
        mode == other.mode &&
        sections == other.sections &&
        ignored == other.ignored;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, mode.hashCode);
    _$hash = $jc(_$hash, sections.hashCode);
    _$hash = $jc(_$hash, ignored.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BackupRestore200Response')
          ..add('mode', mode)
          ..add('sections', sections)
          ..add('ignored', ignored))
        .toString();
  }
}

class BackupRestore200ResponseBuilder
    implements
        Builder<BackupRestore200Response, BackupRestore200ResponseBuilder> {
  _$BackupRestore200Response? _$v;

  BackupRestore200ResponseModeEnum? _mode;
  BackupRestore200ResponseModeEnum? get mode => _$this._mode;
  set mode(BackupRestore200ResponseModeEnum? mode) => _$this._mode = mode;

  MapBuilder<String, BackupRestore200ResponseSectionsValue>? _sections;
  MapBuilder<String, BackupRestore200ResponseSectionsValue> get sections =>
      _$this._sections ??=
          MapBuilder<String, BackupRestore200ResponseSectionsValue>();
  set sections(
          MapBuilder<String, BackupRestore200ResponseSectionsValue>?
              sections) =>
      _$this._sections = sections;

  ListBuilder<String>? _ignored;
  ListBuilder<String> get ignored => _$this._ignored ??= ListBuilder<String>();
  set ignored(ListBuilder<String>? ignored) => _$this._ignored = ignored;

  BackupRestore200ResponseBuilder() {
    BackupRestore200Response._defaults(this);
  }

  BackupRestore200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _mode = $v.mode;
      _sections = $v.sections.toBuilder();
      _ignored = $v.ignored.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BackupRestore200Response other) {
    _$v = other as _$BackupRestore200Response;
  }

  @override
  void update(void Function(BackupRestore200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BackupRestore200Response build() => _build();

  _$BackupRestore200Response _build() {
    _$BackupRestore200Response _$result;
    try {
      _$result = _$v ??
          _$BackupRestore200Response._(
            mode: BuiltValueNullFieldError.checkNotNull(
                mode, r'BackupRestore200Response', 'mode'),
            sections: sections.build(),
            ignored: ignored.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'sections';
        sections.build();
        _$failedField = 'ignored';
        ignored.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'BackupRestore200Response', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
