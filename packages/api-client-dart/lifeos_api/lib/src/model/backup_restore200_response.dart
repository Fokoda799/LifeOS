//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:lifeos_api/src/model/backup_restore200_response_sections_value.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'backup_restore200_response.g.dart';

/// BackupRestore200Response
///
/// Properties:
/// * [mode] 
/// * [sections] 
/// * [ignored] 
@BuiltValue()
abstract class BackupRestore200Response implements Built<BackupRestore200Response, BackupRestore200ResponseBuilder> {
  @BuiltValueField(wireName: r'mode')
  BackupRestore200ResponseModeEnum get mode;
  // enum modeEnum {  merge,  replace,  };

  @BuiltValueField(wireName: r'sections')
  BuiltMap<String, BackupRestore200ResponseSectionsValue> get sections;

  @BuiltValueField(wireName: r'ignored')
  BuiltList<String> get ignored;

  BackupRestore200Response._();

  factory BackupRestore200Response([void updates(BackupRestore200ResponseBuilder b)]) = _$BackupRestore200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BackupRestore200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BackupRestore200Response> get serializer => _$BackupRestore200ResponseSerializer();
}

class _$BackupRestore200ResponseSerializer implements PrimitiveSerializer<BackupRestore200Response> {
  @override
  final Iterable<Type> types = const [BackupRestore200Response, _$BackupRestore200Response];

  @override
  final String wireName = r'BackupRestore200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BackupRestore200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'mode';
    yield serializers.serialize(
      object.mode,
      specifiedType: const FullType(BackupRestore200ResponseModeEnum),
    );
    yield r'sections';
    yield serializers.serialize(
      object.sections,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType(BackupRestore200ResponseSectionsValue)]),
    );
    yield r'ignored';
    yield serializers.serialize(
      object.ignored,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BackupRestore200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BackupRestore200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'mode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BackupRestore200ResponseModeEnum),
          ) as BackupRestore200ResponseModeEnum;
          result.mode = valueDes;
          break;
        case r'sections':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType(BackupRestore200ResponseSectionsValue)]),
          ) as BuiltMap<String, BackupRestore200ResponseSectionsValue>;
          result.sections.replace(valueDes);
          break;
        case r'ignored':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.ignored.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BackupRestore200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BackupRestore200ResponseBuilder();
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

class BackupRestore200ResponseModeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'merge')
  static const BackupRestore200ResponseModeEnum merge = _$backupRestore200ResponseModeEnum_merge;
  @BuiltValueEnumConst(wireName: r'replace')
  static const BackupRestore200ResponseModeEnum replace = _$backupRestore200ResponseModeEnum_replace;

  static Serializer<BackupRestore200ResponseModeEnum> get serializer => _$backupRestore200ResponseModeEnumSerializer;

  const BackupRestore200ResponseModeEnum._(String name): super(name);

  static BuiltSet<BackupRestore200ResponseModeEnum> get values => _$backupRestore200ResponseModeEnumValues;
  static BackupRestore200ResponseModeEnum valueOf(String name) => _$backupRestore200ResponseModeEnumValueOf(name);
}

