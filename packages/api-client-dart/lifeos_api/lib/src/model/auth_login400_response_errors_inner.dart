//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'auth_login400_response_errors_inner.g.dart';

/// AuthLogin400ResponseErrorsInner
///
/// Properties:
/// * [path] 
/// * [message] 
@BuiltValue()
abstract class AuthLogin400ResponseErrorsInner implements Built<AuthLogin400ResponseErrorsInner, AuthLogin400ResponseErrorsInnerBuilder> {
  @BuiltValueField(wireName: r'path')
  String get path;

  @BuiltValueField(wireName: r'message')
  String get message;

  AuthLogin400ResponseErrorsInner._();

  factory AuthLogin400ResponseErrorsInner([void updates(AuthLogin400ResponseErrorsInnerBuilder b)]) = _$AuthLogin400ResponseErrorsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AuthLogin400ResponseErrorsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AuthLogin400ResponseErrorsInner> get serializer => _$AuthLogin400ResponseErrorsInnerSerializer();
}

class _$AuthLogin400ResponseErrorsInnerSerializer implements PrimitiveSerializer<AuthLogin400ResponseErrorsInner> {
  @override
  final Iterable<Type> types = const [AuthLogin400ResponseErrorsInner, _$AuthLogin400ResponseErrorsInner];

  @override
  final String wireName = r'AuthLogin400ResponseErrorsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AuthLogin400ResponseErrorsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'path';
    yield serializers.serialize(
      object.path,
      specifiedType: const FullType(String),
    );
    yield r'message';
    yield serializers.serialize(
      object.message,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AuthLogin400ResponseErrorsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AuthLogin400ResponseErrorsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'path':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.path = valueDes;
          break;
        case r'message':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.message = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AuthLogin400ResponseErrorsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AuthLogin400ResponseErrorsInnerBuilder();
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

