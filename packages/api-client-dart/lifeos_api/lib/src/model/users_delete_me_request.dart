//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'users_delete_me_request.g.dart';

/// UsersDeleteMeRequest
///
/// Properties:
/// * [password] 
@BuiltValue()
abstract class UsersDeleteMeRequest implements Built<UsersDeleteMeRequest, UsersDeleteMeRequestBuilder> {
  @BuiltValueField(wireName: r'password')
  String get password;

  UsersDeleteMeRequest._();

  factory UsersDeleteMeRequest([void updates(UsersDeleteMeRequestBuilder b)]) = _$UsersDeleteMeRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UsersDeleteMeRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UsersDeleteMeRequest> get serializer => _$UsersDeleteMeRequestSerializer();
}

class _$UsersDeleteMeRequestSerializer implements PrimitiveSerializer<UsersDeleteMeRequest> {
  @override
  final Iterable<Type> types = const [UsersDeleteMeRequest, _$UsersDeleteMeRequest];

  @override
  final String wireName = r'UsersDeleteMeRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UsersDeleteMeRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'password';
    yield serializers.serialize(
      object.password,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    UsersDeleteMeRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UsersDeleteMeRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'password':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.password = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  UsersDeleteMeRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UsersDeleteMeRequestBuilder();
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

