// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'backup_restore_request_backup.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const BackupRestoreRequestBackupAppEnum
    _$backupRestoreRequestBackupAppEnum_lifeos =
    const BackupRestoreRequestBackupAppEnum._('lifeos');

BackupRestoreRequestBackupAppEnum _$backupRestoreRequestBackupAppEnumValueOf(
    String name) {
  switch (name) {
    case 'lifeos':
      return _$backupRestoreRequestBackupAppEnum_lifeos;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<BackupRestoreRequestBackupAppEnum>
    _$backupRestoreRequestBackupAppEnumValues = BuiltSet<
        BackupRestoreRequestBackupAppEnum>(const <BackupRestoreRequestBackupAppEnum>[
  _$backupRestoreRequestBackupAppEnum_lifeos,
]);

const BackupRestoreRequestBackupToolEnum
    _$backupRestoreRequestBackupToolEnum_money =
    const BackupRestoreRequestBackupToolEnum._('money');

BackupRestoreRequestBackupToolEnum _$backupRestoreRequestBackupToolEnumValueOf(
    String name) {
  switch (name) {
    case 'money':
      return _$backupRestoreRequestBackupToolEnum_money;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<BackupRestoreRequestBackupToolEnum>
    _$backupRestoreRequestBackupToolEnumValues = BuiltSet<
        BackupRestoreRequestBackupToolEnum>(const <BackupRestoreRequestBackupToolEnum>[
  _$backupRestoreRequestBackupToolEnum_money,
]);

Serializer<BackupRestoreRequestBackupAppEnum>
    _$backupRestoreRequestBackupAppEnumSerializer =
    _$BackupRestoreRequestBackupAppEnumSerializer();
Serializer<BackupRestoreRequestBackupToolEnum>
    _$backupRestoreRequestBackupToolEnumSerializer =
    _$BackupRestoreRequestBackupToolEnumSerializer();

class _$BackupRestoreRequestBackupAppEnumSerializer
    implements PrimitiveSerializer<BackupRestoreRequestBackupAppEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'lifeos': 'lifeos',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'lifeos': 'lifeos',
  };

  @override
  final Iterable<Type> types = const <Type>[BackupRestoreRequestBackupAppEnum];
  @override
  final String wireName = 'BackupRestoreRequestBackupAppEnum';

  @override
  Object serialize(
          Serializers serializers, BackupRestoreRequestBackupAppEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  BackupRestoreRequestBackupAppEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      BackupRestoreRequestBackupAppEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$BackupRestoreRequestBackupToolEnumSerializer
    implements PrimitiveSerializer<BackupRestoreRequestBackupToolEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'money': 'money',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'money': 'money',
  };

  @override
  final Iterable<Type> types = const <Type>[BackupRestoreRequestBackupToolEnum];
  @override
  final String wireName = 'BackupRestoreRequestBackupToolEnum';

  @override
  Object serialize(
          Serializers serializers, BackupRestoreRequestBackupToolEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  BackupRestoreRequestBackupToolEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      BackupRestoreRequestBackupToolEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$BackupRestoreRequestBackup extends BackupRestoreRequestBackup {
  @override
  final BackupRestoreRequestBackupAppEnum app;
  @override
  final BackupRestoreRequestBackupToolEnum tool;
  @override
  final int version;
  @override
  final DateTime exportedAt;
  @override
  final BuiltMap<String, BuiltList<JsonObject?>> data;

  factory _$BackupRestoreRequestBackup(
          [void Function(BackupRestoreRequestBackupBuilder)? updates]) =>
      (BackupRestoreRequestBackupBuilder()..update(updates))._build();

  _$BackupRestoreRequestBackup._(
      {required this.app,
      required this.tool,
      required this.version,
      required this.exportedAt,
      required this.data})
      : super._();
  @override
  BackupRestoreRequestBackup rebuild(
          void Function(BackupRestoreRequestBackupBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BackupRestoreRequestBackupBuilder toBuilder() =>
      BackupRestoreRequestBackupBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BackupRestoreRequestBackup &&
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
    return (newBuiltValueToStringHelper(r'BackupRestoreRequestBackup')
          ..add('app', app)
          ..add('tool', tool)
          ..add('version', version)
          ..add('exportedAt', exportedAt)
          ..add('data', data))
        .toString();
  }
}

class BackupRestoreRequestBackupBuilder
    implements
        Builder<BackupRestoreRequestBackup, BackupRestoreRequestBackupBuilder> {
  _$BackupRestoreRequestBackup? _$v;

  BackupRestoreRequestBackupAppEnum? _app;
  BackupRestoreRequestBackupAppEnum? get app => _$this._app;
  set app(BackupRestoreRequestBackupAppEnum? app) => _$this._app = app;

  BackupRestoreRequestBackupToolEnum? _tool;
  BackupRestoreRequestBackupToolEnum? get tool => _$this._tool;
  set tool(BackupRestoreRequestBackupToolEnum? tool) => _$this._tool = tool;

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

  BackupRestoreRequestBackupBuilder() {
    BackupRestoreRequestBackup._defaults(this);
  }

  BackupRestoreRequestBackupBuilder get _$this {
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
  void replace(BackupRestoreRequestBackup other) {
    _$v = other as _$BackupRestoreRequestBackup;
  }

  @override
  void update(void Function(BackupRestoreRequestBackupBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BackupRestoreRequestBackup build() => _build();

  _$BackupRestoreRequestBackup _build() {
    _$BackupRestoreRequestBackup _$result;
    try {
      _$result = _$v ??
          _$BackupRestoreRequestBackup._(
            app: BuiltValueNullFieldError.checkNotNull(
                app, r'BackupRestoreRequestBackup', 'app'),
            tool: BuiltValueNullFieldError.checkNotNull(
                tool, r'BackupRestoreRequestBackup', 'tool'),
            version: BuiltValueNullFieldError.checkNotNull(
                version, r'BackupRestoreRequestBackup', 'version'),
            exportedAt: BuiltValueNullFieldError.checkNotNull(
                exportedAt, r'BackupRestoreRequestBackup', 'exportedAt'),
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'BackupRestoreRequestBackup', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
