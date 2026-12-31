// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'backup_restore_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const BackupRestoreRequestModeEnum _$backupRestoreRequestModeEnum_merge =
    const BackupRestoreRequestModeEnum._('merge');
const BackupRestoreRequestModeEnum _$backupRestoreRequestModeEnum_replace =
    const BackupRestoreRequestModeEnum._('replace');

BackupRestoreRequestModeEnum _$backupRestoreRequestModeEnumValueOf(
    String name) {
  switch (name) {
    case 'merge':
      return _$backupRestoreRequestModeEnum_merge;
    case 'replace':
      return _$backupRestoreRequestModeEnum_replace;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<BackupRestoreRequestModeEnum>
    _$backupRestoreRequestModeEnumValues =
    BuiltSet<BackupRestoreRequestModeEnum>(const <BackupRestoreRequestModeEnum>[
  _$backupRestoreRequestModeEnum_merge,
  _$backupRestoreRequestModeEnum_replace,
]);

Serializer<BackupRestoreRequestModeEnum>
    _$backupRestoreRequestModeEnumSerializer =
    _$BackupRestoreRequestModeEnumSerializer();

class _$BackupRestoreRequestModeEnumSerializer
    implements PrimitiveSerializer<BackupRestoreRequestModeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'merge': 'merge',
    'replace': 'replace',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'merge': 'merge',
    'replace': 'replace',
  };

  @override
  final Iterable<Type> types = const <Type>[BackupRestoreRequestModeEnum];
  @override
  final String wireName = 'BackupRestoreRequestModeEnum';

  @override
  Object serialize(Serializers serializers, BackupRestoreRequestModeEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  BackupRestoreRequestModeEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      BackupRestoreRequestModeEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$BackupRestoreRequest extends BackupRestoreRequest {
  @override
  final BackupRestoreRequestModeEnum mode;
  @override
  final BackupRestoreRequestBackup backup;

  factory _$BackupRestoreRequest(
          [void Function(BackupRestoreRequestBuilder)? updates]) =>
      (BackupRestoreRequestBuilder()..update(updates))._build();

  _$BackupRestoreRequest._({required this.mode, required this.backup})
      : super._();
  @override
  BackupRestoreRequest rebuild(
          void Function(BackupRestoreRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BackupRestoreRequestBuilder toBuilder() =>
      BackupRestoreRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BackupRestoreRequest &&
        mode == other.mode &&
        backup == other.backup;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, mode.hashCode);
    _$hash = $jc(_$hash, backup.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BackupRestoreRequest')
          ..add('mode', mode)
          ..add('backup', backup))
        .toString();
  }
}

class BackupRestoreRequestBuilder
    implements Builder<BackupRestoreRequest, BackupRestoreRequestBuilder> {
  _$BackupRestoreRequest? _$v;

  BackupRestoreRequestModeEnum? _mode;
  BackupRestoreRequestModeEnum? get mode => _$this._mode;
  set mode(BackupRestoreRequestModeEnum? mode) => _$this._mode = mode;

  BackupRestoreRequestBackupBuilder? _backup;
  BackupRestoreRequestBackupBuilder get backup =>
      _$this._backup ??= BackupRestoreRequestBackupBuilder();
  set backup(BackupRestoreRequestBackupBuilder? backup) =>
      _$this._backup = backup;

  BackupRestoreRequestBuilder() {
    BackupRestoreRequest._defaults(this);
  }

  BackupRestoreRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _mode = $v.mode;
      _backup = $v.backup.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BackupRestoreRequest other) {
    _$v = other as _$BackupRestoreRequest;
  }

  @override
  void update(void Function(BackupRestoreRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BackupRestoreRequest build() => _build();

  _$BackupRestoreRequest _build() {
    _$BackupRestoreRequest _$result;
    try {
      _$result = _$v ??
          _$BackupRestoreRequest._(
            mode: BuiltValueNullFieldError.checkNotNull(
                mode, r'BackupRestoreRequest', 'mode'),
            backup: backup.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'backup';
        backup.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'BackupRestoreRequest', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
