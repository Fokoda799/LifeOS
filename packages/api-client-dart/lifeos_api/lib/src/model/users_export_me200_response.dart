//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/users_export_me200_response_user.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'users_export_me200_response.g.dart';

/// UsersExportMe200Response
///
/// Properties:
/// * [formatVersion] 
/// * [exportedAt] 
/// * [user] 
/// * [tools] 
@BuiltValue()
abstract class UsersExportMe200Response implements Built<UsersExportMe200Response, UsersExportMe200ResponseBuilder> {
  @BuiltValueField(wireName: r'formatVersion')
  UsersExportMe200ResponseFormatVersionEnum get formatVersion;
  // enum formatVersionEnum {  1,  };

  @BuiltValueField(wireName: r'exportedAt')
  String get exportedAt;

  @BuiltValueField(wireName: r'user')
  UsersExportMe200ResponseUser get user;

  @BuiltValueField(wireName: r'tools')
  BuiltMap<String, JsonObject?> get tools;

  UsersExportMe200Response._();

  factory UsersExportMe200Response([void updates(UsersExportMe200ResponseBuilder b)]) = _$UsersExportMe200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UsersExportMe200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UsersExportMe200Response> get serializer => _$UsersExportMe200ResponseSerializer();
}

class _$UsersExportMe200ResponseSerializer implements PrimitiveSerializer<UsersExportMe200Response> {
  @override
  final Iterable<Type> types = const [UsersExportMe200Response, _$UsersExportMe200Response];

  @override
  final String wireName = r'UsersExportMe200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UsersExportMe200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'formatVersion';
    yield serializers.serialize(
      object.formatVersion,
      specifiedType: const FullType(UsersExportMe200ResponseFormatVersionEnum),
    );
    yield r'exportedAt';
    yield serializers.serialize(
      object.exportedAt,
      specifiedType: const FullType(String),
    );
    yield r'user';
    yield serializers.serialize(
      object.user,
      specifiedType: const FullType(UsersExportMe200ResponseUser),
    );
    yield r'tools';
    yield serializers.serialize(
      object.tools,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    UsersExportMe200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UsersExportMe200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'formatVersion':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(UsersExportMe200ResponseFormatVersionEnum),
          ) as UsersExportMe200ResponseFormatVersionEnum;
          result.formatVersion = valueDes;
          break;
        case r'exportedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.exportedAt = valueDes;
          break;
        case r'user':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(UsersExportMe200ResponseUser),
          ) as UsersExportMe200ResponseUser;
          result.user.replace(valueDes);
          break;
        case r'tools':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>;
          result.tools.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  UsersExportMe200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UsersExportMe200ResponseBuilder();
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

class UsersExportMe200ResponseFormatVersionEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'1')
  static const UsersExportMe200ResponseFormatVersionEnum n1 = _$usersExportMe200ResponseFormatVersionEnum_n1;

  static Serializer<UsersExportMe200ResponseFormatVersionEnum> get serializer => _$usersExportMe200ResponseFormatVersionEnumSerializer;

  const UsersExportMe200ResponseFormatVersionEnum._(String name): super(name);

  static BuiltSet<UsersExportMe200ResponseFormatVersionEnum> get values => _$usersExportMe200ResponseFormatVersionEnumValues;
  static UsersExportMe200ResponseFormatVersionEnum valueOf(String name) => _$usersExportMe200ResponseFormatVersionEnumValueOf(name);
}

