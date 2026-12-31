//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'backup_export200_response.g.dart';

/// BackupExport200Response
///
/// Properties:
/// * [app] 
/// * [tool] 
/// * [version] 
/// * [exportedAt] 
/// * [data] 
@BuiltValue()
abstract class BackupExport200Response implements Built<BackupExport200Response, BackupExport200ResponseBuilder> {
  @BuiltValueField(wireName: r'app')
  BackupExport200ResponseAppEnum get app;
  // enum appEnum {  lifeos,  };

  @BuiltValueField(wireName: r'tool')
  BackupExport200ResponseToolEnum get tool;
  // enum toolEnum {  money,  };

  @BuiltValueField(wireName: r'version')
  int get version;

  @BuiltValueField(wireName: r'exportedAt')
  DateTime get exportedAt;

  @BuiltValueField(wireName: r'data')
  BuiltMap<String, BuiltList<JsonObject?>> get data;

  BackupExport200Response._();

  factory BackupExport200Response([void updates(BackupExport200ResponseBuilder b)]) = _$BackupExport200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BackupExport200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BackupExport200Response> get serializer => _$BackupExport200ResponseSerializer();
}

class _$BackupExport200ResponseSerializer implements PrimitiveSerializer<BackupExport200Response> {
  @override
  final Iterable<Type> types = const [BackupExport200Response, _$BackupExport200Response];

  @override
  final String wireName = r'BackupExport200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BackupExport200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'app';
    yield serializers.serialize(
      object.app,
      specifiedType: const FullType(BackupExport200ResponseAppEnum),
    );
    yield r'tool';
    yield serializers.serialize(
      object.tool,
      specifiedType: const FullType(BackupExport200ResponseToolEnum),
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
    BackupExport200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BackupExport200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'app':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BackupExport200ResponseAppEnum),
          ) as BackupExport200ResponseAppEnum;
          result.app = valueDes;
          break;
        case r'tool':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BackupExport200ResponseToolEnum),
          ) as BackupExport200ResponseToolEnum;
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
  BackupExport200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BackupExport200ResponseBuilder();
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

class BackupExport200ResponseAppEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'lifeos')
  static const BackupExport200ResponseAppEnum lifeos = _$backupExport200ResponseAppEnum_lifeos;

  static Serializer<BackupExport200ResponseAppEnum> get serializer => _$backupExport200ResponseAppEnumSerializer;

  const BackupExport200ResponseAppEnum._(String name): super(name);

  static BuiltSet<BackupExport200ResponseAppEnum> get values => _$backupExport200ResponseAppEnumValues;
  static BackupExport200ResponseAppEnum valueOf(String name) => _$backupExport200ResponseAppEnumValueOf(name);
}

class BackupExport200ResponseToolEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'money')
  static const BackupExport200ResponseToolEnum money = _$backupExport200ResponseToolEnum_money;

  static Serializer<BackupExport200ResponseToolEnum> get serializer => _$backupExport200ResponseToolEnumSerializer;

  const BackupExport200ResponseToolEnum._(String name): super(name);

  static BuiltSet<BackupExport200ResponseToolEnum> get values => _$backupExport200ResponseToolEnumValues;
  static BackupExport200ResponseToolEnum valueOf(String name) => _$backupExport200ResponseToolEnumValueOf(name);
}

