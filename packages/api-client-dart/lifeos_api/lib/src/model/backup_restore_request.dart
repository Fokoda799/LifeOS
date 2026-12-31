//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/backup_restore_request_backup.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'backup_restore_request.g.dart';

/// BackupRestoreRequest
///
/// Properties:
/// * [mode] 
/// * [backup] 
@BuiltValue()
abstract class BackupRestoreRequest implements Built<BackupRestoreRequest, BackupRestoreRequestBuilder> {
  @BuiltValueField(wireName: r'mode')
  BackupRestoreRequestModeEnum get mode;
  // enum modeEnum {  merge,  replace,  };

  @BuiltValueField(wireName: r'backup')
  BackupRestoreRequestBackup get backup;

  BackupRestoreRequest._();

  factory BackupRestoreRequest([void updates(BackupRestoreRequestBuilder b)]) = _$BackupRestoreRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BackupRestoreRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BackupRestoreRequest> get serializer => _$BackupRestoreRequestSerializer();
}

class _$BackupRestoreRequestSerializer implements PrimitiveSerializer<BackupRestoreRequest> {
  @override
  final Iterable<Type> types = const [BackupRestoreRequest, _$BackupRestoreRequest];

  @override
  final String wireName = r'BackupRestoreRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BackupRestoreRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'mode';
    yield serializers.serialize(
      object.mode,
      specifiedType: const FullType(BackupRestoreRequestModeEnum),
    );
    yield r'backup';
    yield serializers.serialize(
      object.backup,
      specifiedType: const FullType(BackupRestoreRequestBackup),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BackupRestoreRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BackupRestoreRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'mode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BackupRestoreRequestModeEnum),
          ) as BackupRestoreRequestModeEnum;
          result.mode = valueDes;
          break;
        case r'backup':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BackupRestoreRequestBackup),
          ) as BackupRestoreRequestBackup;
          result.backup.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BackupRestoreRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BackupRestoreRequestBuilder();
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

class BackupRestoreRequestModeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'merge')
  static const BackupRestoreRequestModeEnum merge = _$backupRestoreRequestModeEnum_merge;
  @BuiltValueEnumConst(wireName: r'replace')
  static const BackupRestoreRequestModeEnum replace = _$backupRestoreRequestModeEnum_replace;

  static Serializer<BackupRestoreRequestModeEnum> get serializer => _$backupRestoreRequestModeEnumSerializer;

  const BackupRestoreRequestModeEnum._(String name): super(name);

  static BuiltSet<BackupRestoreRequestModeEnum> get values => _$backupRestoreRequestModeEnumValues;
  static BackupRestoreRequestModeEnum valueOf(String name) => _$backupRestoreRequestModeEnumValueOf(name);
}

