//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'auth_register_start202_response.g.dart';

/// AuthRegisterStart202Response
///
/// Properties:
/// * [ok] 
@BuiltValue()
abstract class AuthRegisterStart202Response implements Built<AuthRegisterStart202Response, AuthRegisterStart202ResponseBuilder> {
  @BuiltValueField(wireName: r'ok')
  bool get ok;

  AuthRegisterStart202Response._();

  factory AuthRegisterStart202Response([void updates(AuthRegisterStart202ResponseBuilder b)]) = _$AuthRegisterStart202Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AuthRegisterStart202ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AuthRegisterStart202Response> get serializer => _$AuthRegisterStart202ResponseSerializer();
}

class _$AuthRegisterStart202ResponseSerializer implements PrimitiveSerializer<AuthRegisterStart202Response> {
  @override
  final Iterable<Type> types = const [AuthRegisterStart202Response, _$AuthRegisterStart202Response];

  @override
  final String wireName = r'AuthRegisterStart202Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AuthRegisterStart202Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'ok';
    yield serializers.serialize(
      object.ok,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AuthRegisterStart202Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AuthRegisterStart202ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'ok':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.ok = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AuthRegisterStart202Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AuthRegisterStart202ResponseBuilder();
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

