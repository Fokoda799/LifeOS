//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'auth_register_verify200_response.g.dart';

/// AuthRegisterVerify200Response
///
/// Properties:
/// * [token] 
@BuiltValue()
abstract class AuthRegisterVerify200Response implements Built<AuthRegisterVerify200Response, AuthRegisterVerify200ResponseBuilder> {
  @BuiltValueField(wireName: r'token')
  String get token;

  AuthRegisterVerify200Response._();

  factory AuthRegisterVerify200Response([void updates(AuthRegisterVerify200ResponseBuilder b)]) = _$AuthRegisterVerify200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AuthRegisterVerify200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AuthRegisterVerify200Response> get serializer => _$AuthRegisterVerify200ResponseSerializer();
}

class _$AuthRegisterVerify200ResponseSerializer implements PrimitiveSerializer<AuthRegisterVerify200Response> {
  @override
  final Iterable<Type> types = const [AuthRegisterVerify200Response, _$AuthRegisterVerify200Response];

  @override
  final String wireName = r'AuthRegisterVerify200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AuthRegisterVerify200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'token';
    yield serializers.serialize(
      object.token,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AuthRegisterVerify200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AuthRegisterVerify200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'token':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.token = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AuthRegisterVerify200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AuthRegisterVerify200ResponseBuilder();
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

