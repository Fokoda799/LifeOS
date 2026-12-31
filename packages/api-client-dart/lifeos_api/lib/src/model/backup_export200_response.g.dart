// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'backup_export200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const BackupExport200ResponseAppEnum _$backupExport200ResponseAppEnum_lifeos =
    const BackupExport200ResponseAppEnum._('lifeos');

BackupExport200ResponseAppEnum _$backupExport200ResponseAppEnumValueOf(
    String name) {
  switch (name) {
    case 'lifeos':
      return _$backupExport200ResponseAppEnum_lifeos;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<BackupExport200ResponseAppEnum>
    _$backupExport200ResponseAppEnumValues = BuiltSet<
        BackupExport200ResponseAppEnum>(const <BackupExport200ResponseAppEnum>[
  _$backupExport200ResponseAppEnum_lifeos,
]);

const BackupExport200ResponseToolEnum _$backupExport200ResponseToolEnum_money =
    const BackupExport200ResponseToolEnum._('money');

BackupExport200ResponseToolEnum _$backupExport200ResponseToolEnumValueOf(
    String name) {
  switch (name) {
    case 'money':
      return _$backupExport200ResponseToolEnum_money;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<BackupExport200ResponseToolEnum>
    _$backupExport200ResponseToolEnumValues = BuiltSet<
        BackupExport200ResponseToolEnum>(const <BackupExport200ResponseToolEnum>[
  _$backupExport200ResponseToolEnum_money,
]);

Serializer<BackupExport200ResponseAppEnum>
    _$backupExport200ResponseAppEnumSerializer =
    _$BackupExport200ResponseAppEnumSerializer();
Serializer<BackupExport200ResponseToolEnum>
    _$backupExport200ResponseToolEnumSerializer =
    _$BackupExport200ResponseToolEnumSerializer();

class _$BackupExport200ResponseAppEnumSerializer
    implements PrimitiveSerializer<BackupExport200ResponseAppEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'lifeos': 'lifeos',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'lifeos': 'lifeos',
  };

  @override
  final Iterable<Type> types = const <Type>[BackupExport200ResponseAppEnum];
  @override
  final String wireName = 'BackupExport200ResponseAppEnum';

  @override
  Object serialize(
          Serializers serializers, BackupExport200ResponseAppEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  BackupExport200ResponseAppEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      BackupExport200ResponseAppEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$BackupExport200ResponseToolEnumSerializer
    implements PrimitiveSerializer<BackupExport200ResponseToolEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'money': 'money',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'money': 'money',
  };

  @override
  final Iterable<Type> types = const <Type>[BackupExport200ResponseToolEnum];
  @override
  final String wireName = 'BackupExport200ResponseToolEnum';

  @override
  Object serialize(
          Serializers serializers, BackupExport200ResponseToolEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  BackupExport200ResponseToolEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      BackupExport200ResponseToolEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$BackupExport200Response extends BackupExport200Response {
  @override
  final BackupExport200ResponseAppEnum app;
  @override
  final BackupExport200ResponseToolEnum tool;
  @override
  final int version;
  @override
  final DateTime exportedAt;
  @override
  final BuiltMap<String, BuiltList<JsonObject?>> data;

  factory _$BackupExport200Response(
          [void Function(BackupExport200ResponseBuilder)? updates]) =>
      (BackupExport200ResponseBuilder()..update(updates))._build();

  _$BackupExport200Response._(
      {required this.app,
      required this.tool,
      required this.version,
      required this.exportedAt,
      required this.data})
      : super._();
  @override
  BackupExport200Response rebuild(
          void Function(BackupExport200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BackupExport200ResponseBuilder toBuilder() =>
      BackupExport200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BackupExport200Response &&
        app == other.app &&
        tool == other.tool &&
        version == other.version &&
        exportedAt == other.exportedAt &&
        data == other.data;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, app.hashCode);
    _$hash = $jc(_$hash, tool.hashCode);
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jc(_$hash, exportedAt.hashCode);
    _$hash = $jc(_$hash, data.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BackupExport200Response')
          ..add('app', app)
          ..add('tool', tool)
          ..add('version', version)
          ..add('exportedAt', exportedAt)
          ..add('data', data))
        .toString();
  }
}

class BackupExport200ResponseBuilder
    implements
        Builder<BackupExport200Response, BackupExport200ResponseBuilder> {
  _$BackupExport200Response? _$v;

  BackupExport200ResponseAppEnum? _app;
  BackupExport200ResponseAppEnum? get app => _$this._app;
  set app(BackupExport200ResponseAppEnum? app) => _$this._app = app;

  BackupExport200ResponseToolEnum? _tool;
  BackupExport200ResponseToolEnum? get tool => _$this._tool;
  set tool(BackupExport200ResponseToolEnum? tool) => _$this._tool = tool;

  int? _version;
  int? get version => _$this._version;
  set version(int? version) => _$this._version = version;

  DateTime? _exportedAt;
  DateTime? get exportedAt => _$this._exportedAt;
  set exportedAt(DateTime? exportedAt) => _$this._exportedAt = exportedAt;

  MapBuilder<String, BuiltList<JsonObject?>>? _data;
  MapBuilder<String, BuiltList<JsonObject?>> get data =>
      _$this._data ??= MapBuilder<String, BuiltList<JsonObject?>>();
  set data(MapBuilder<String, BuiltList<JsonObject?>>? data) =>
      _$this._data = data;

  BackupExport200ResponseBuilder() {
    BackupExport200Response._defaults(this);
  }

  BackupExport200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _app = $v.app;
      _tool = $v.tool;
      _version = $v.version;
      _exportedAt = $v.exportedAt;
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BackupExport200Response other) {
    _$v = other as _$BackupExport200Response;
  }

  @override
  void update(void Function(BackupExport200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BackupExport200Response build() => _build();

  _$BackupExport200Response _build() {
    _$BackupExport200Response _$result;
    try {
      _$result = _$v ??
          _$BackupExport200Response._(
            app: BuiltValueNullFieldError.checkNotNull(
                app, r'BackupExport200Response', 'app'),
            tool: BuiltValueNullFieldError.checkNotNull(
                tool, r'BackupExport200Response', 'tool'),
            version: BuiltValueNullFieldError.checkNotNull(
                version, r'BackupExport200Response', 'version'),
            exportedAt: BuiltValueNullFieldError.checkNotNull(
                exportedAt, r'BackupExport200Response', 'exportedAt'),
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'BackupExport200Response', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
