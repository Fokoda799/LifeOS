//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:lifeos_api/src/model/auth_login400_response_errors_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'auth_login400_response.g.dart';

/// AuthLogin400Response
///
/// Properties:
/// * [statusCode] 
/// * [error] 
/// * [message] 
/// * [errors] - Field-level validation problems
/// * [path] 
/// * [timestamp] 
@BuiltValue()
abstract class AuthLogin400Response implements Built<AuthLogin400Response, AuthLogin400ResponseBuilder> {
  @BuiltValueField(wireName: r'statusCode')
  int get statusCode;

  @BuiltValueField(wireName: r'error')
  String get error;

  @BuiltValueField(wireName: r'message')
  String get message;

  /// Field-level validation problems
  @BuiltValueField(wireName: r'errors')
  BuiltList<AuthLogin400ResponseErrorsInner>? get errors;

  @BuiltValueField(wireName: r'path')
  String get path;

  @BuiltValueField(wireName: r'timestamp')
  String get timestamp;

  AuthLogin400Response._();

  factory AuthLogin400Response([void updates(AuthLogin400ResponseBuilder b)]) = _$AuthLogin400Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AuthLogin400ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AuthLogin400Response> get serializer => _$AuthLogin400ResponseSerializer();
}

class _$AuthLogin400ResponseSerializer implements PrimitiveSerializer<AuthLogin400Response> {
  @override
  final Iterable<Type> types = const [AuthLogin400Response, _$AuthLogin400Response];

  @override
  final String wireName = r'AuthLogin400Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AuthLogin400Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'statusCode';
    yield serializers.serialize(
      object.statusCode,
      specifiedType: const FullType(int),
    );
    yield r'error';
    yield serializers.serialize(
      object.error,
      specifiedType: const FullType(String),
    );
    yield r'message';
    yield serializers.serialize(
      object.message,
      specifiedType: const FullType(String),
    );
    if (object.errors != null) {
      yield r'errors';
      yield serializers.serialize(
        object.errors,
        specifiedType: const FullType(BuiltList, [FullType(AuthLogin400ResponseErrorsInner)]),
      );
    }
    yield r'path';
    yield serializers.serialize(
      object.path,
      specifiedType: const FullType(String),
    );
    yield r'timestamp';
    yield serializers.serialize(
      object.timestamp,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AuthLogin400Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AuthLogin400ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'statusCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.statusCode = valueDes;
          break;
        case r'error':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.error = valueDes;
          break;
        case r'message':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.message = valueDes;
          break;
        case r'errors':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(AuthLogin400ResponseErrorsInner)]),
          ) as BuiltList<AuthLogin400ResponseErrorsInner>;
          result.errors.replace(valueDes);
          break;
        case r'path':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.path = valueDes;
          break;
        case r'timestamp':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.timestamp = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AuthLogin400Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AuthLogin400ResponseBuilder();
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

