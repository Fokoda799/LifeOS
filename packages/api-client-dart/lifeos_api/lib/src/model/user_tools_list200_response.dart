//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:lifeos_api/src/model/user_tools_list200_response_tools_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'user_tools_list200_response.g.dart';

/// UserToolsList200Response
///
/// Properties:
/// * [tools] 
@BuiltValue()
abstract class UserToolsList200Response implements Built<UserToolsList200Response, UserToolsList200ResponseBuilder> {
  @BuiltValueField(wireName: r'tools')
  BuiltList<UserToolsList200ResponseToolsInner> get tools;

  UserToolsList200Response._();

  factory UserToolsList200Response([void updates(UserToolsList200ResponseBuilder b)]) = _$UserToolsList200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UserToolsList200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UserToolsList200Response> get serializer => _$UserToolsList200ResponseSerializer();
}

class _$UserToolsList200ResponseSerializer implements PrimitiveSerializer<UserToolsList200Response> {
  @override
  final Iterable<Type> types = const [UserToolsList200Response, _$UserToolsList200Response];

  @override
  final String wireName = r'UserToolsList200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UserToolsList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'tools';
    yield serializers.serialize(
      object.tools,
      specifiedType: const FullType(BuiltList, [FullType(UserToolsList200ResponseToolsInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    UserToolsList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UserToolsList200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'tools':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(UserToolsList200ResponseToolsInner)]),
          ) as BuiltList<UserToolsList200ResponseToolsInner>;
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
  UserToolsList200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UserToolsList200ResponseBuilder();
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

