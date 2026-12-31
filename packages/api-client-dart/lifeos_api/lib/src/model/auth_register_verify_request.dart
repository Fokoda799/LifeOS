//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'auth_register_verify_request.g.dart';

/// AuthRegisterVerifyRequest
///
/// Properties:
/// * [email] 
/// * [code] 
@BuiltValue()
abstract class AuthRegisterVerifyRequest implements Built<AuthRegisterVerifyRequest, AuthRegisterVerifyRequestBuilder> {
  @BuiltValueField(wireName: r'email')
  String get email;

  @BuiltValueField(wireName: r'code')
  String get code;

  AuthRegisterVerifyRequest._();

  factory AuthRegisterVerifyRequest([void updates(AuthRegisterVerifyRequestBuilder b)]) = _$AuthRegisterVerifyRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AuthRegisterVerifyRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AuthRegisterVerifyRequest> get serializer => _$AuthRegisterVerifyRequestSerializer();
}

class _$AuthRegisterVerifyRequestSerializer implements PrimitiveSerializer<AuthRegisterVerifyRequest> {
  @override
  final Iterable<Type> types = const [AuthRegisterVerifyRequest, _$AuthRegisterVerifyRequest];

  @override
  final String wireName = r'AuthRegisterVerifyRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AuthRegisterVerifyRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'email';
    yield serializers.serialize(
      object.email,
      specifiedType: const FullType(String),
    );
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AuthRegisterVerifyRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AuthRegisterVerifyRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'email':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.email = valueDes;
          break;
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.code = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AuthRegisterVerifyRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AuthRegisterVerifyRequestBuilder();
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

