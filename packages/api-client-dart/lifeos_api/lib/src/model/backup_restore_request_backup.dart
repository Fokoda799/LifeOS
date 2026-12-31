//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'backup_restore_request_backup.g.dart';

/// BackupRestoreRequestBackup
///
/// Properties:
/// * [app] 
/// * [tool] 
/// * [version] 
/// * [exportedAt] 
/// * [data] 
@BuiltValue()
abstract class BackupRestoreRequestBackup implements Built<BackupRestoreRequestBackup, BackupRestoreRequestBackupBuilder> {
  @BuiltValueField(wireName: r'app')
  BackupRestoreRequestBackupAppEnum get app;
  // enum appEnum {  lifeos,  };

  @BuiltValueField(wireName: r'tool')
  BackupRestoreRequestBackupToolEnum get tool;
  // enum toolEnum {  money,  };

  @BuiltValueField(wireName: r'version')
  int get version;

  @BuiltValueField(wireName: r'exportedAt')
  DateTime get exportedAt;

  @BuiltValueField(wireName: r'data')
  BuiltMap<String, BuiltList<JsonObject?>> get data;

  BackupRestoreRequestBackup._();

  factory BackupRestoreRequestBackup([void updates(BackupRestoreRequestBackupBuilder b)]) = _$BackupRestoreRequestBackup;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BackupRestoreRequestBackupBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BackupRestoreRequestBackup> get serializer => _$BackupRestoreRequestBackupSerializer();
}

class _$BackupRestoreRequestBackupSerializer implements PrimitiveSerializer<BackupRestoreRequestBackup> {
  @override
  final Iterable<Type> types = const [BackupRestoreRequestBackup, _$BackupRestoreRequestBackup];

  @override
  final String wireName = r'BackupRestoreRequestBackup';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BackupRestoreRequestBackup object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'app';
    yield serializers.serialize(
      object.app,
      specifiedType: const FullType(BackupRestoreRequestBackupAppEnum),
    );
    yield r'tool';
    yield serializers.serialize(
      object.tool,
      specifiedType: const FullType(BackupRestoreRequestBackupToolEnum),
    );
    yield r'version';
    yield serializers.serialize(
      object.version,
      specifiedType: const FullType(int),
    );
    yield r'exportedAt';
    yield serializers.serialize(
      object.exportedAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType(BuiltList, [FullType.nullable(JsonObject)])]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BackupRestoreRequestBackup object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BackupRestoreRequestBackupBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'app':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BackupRestoreRequestBackupAppEnum),
          ) as BackupRestoreRequestBackupAppEnum;
          result.app = valueDes;
          break;
        case r'tool':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BackupRestoreRequestBackupToolEnum),
          ) as BackupRestoreRequestBackupToolEnum;
          result.tool = valueDes;
          break;
        case r'version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.version = valueDes;
          break;
        case r'exportedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.exportedAt = valueDes;
          break;
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType(BuiltList, [FullType.nullable(JsonObject)])]),
          ) as BuiltMap<String, BuiltList<JsonObject?>>;
          result.data.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BackupRestoreRequestBackup deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BackupRestoreRequestBackupBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}

class BackupRestoreRequestBackupAppEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'lifeos')
  static const BackupRestoreRequestBackupAppEnum lifeos = _$backupRestoreRequestBackupAppEnum_lifeos;

  static Serializer<BackupRestoreRequestBackupAppEnum> get serializer => _$backupRestoreRequestBackupAppEnumSerializer;

  const BackupRestoreRequestBackupAppEnum._(String name): super(name);

  static BuiltSet<BackupRestoreRequestBackupAppEnum> get values => _$backupRestoreRequestBackupAppEnumValues;
  static BackupRestoreRequestBackupAppEnum valueOf(String name) => _$backupRestoreRequestBackupAppEnumValueOf(name);
}

class BackupRestoreRequestBackupToolEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'money')
  static const BackupRestoreRequestBackupToolEnum money = _$backupRestoreRequestBackupToolEnum_money;

  static Serializer<BackupRestoreRequestBackupToolEnum> get serializer => _$backupRestoreRequestBackupToolEnumSerializer;

  const BackupRestoreRequestBackupToolEnum._(String name): super(name);

  static BuiltSet<BackupRestoreRequestBackupToolEnum> get values => _$backupRestoreRequestBackupToolEnumValues;
  static BackupRestoreRequestBackupToolEnum valueOf(String name) => _$backupRestoreRequestBackupToolEnumValueOf(name);
}

