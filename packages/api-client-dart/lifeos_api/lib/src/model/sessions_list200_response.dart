//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/sessions_list200_response_sessions_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'sessions_list200_response.g.dart';

/// SessionsList200Response
///
/// Properties:
/// * [sessions] 
/// * [truncated] 
@BuiltValue()
abstract class SessionsList200Response implements Built<SessionsList200Response, SessionsList200ResponseBuilder> {
  @BuiltValueField(wireName: r'sessions')
  BuiltList<SessionsList200ResponseSessionsInner> get sessions;

  @BuiltValueField(wireName: r'truncated')
  bool get truncated;

  SessionsList200Response._();

  factory SessionsList200Response([void updates(SessionsList200ResponseBuilder b)]) = _$SessionsList200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SessionsList200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SessionsList200Response> get serializer => _$SessionsList200ResponseSerializer();
}

class _$SessionsList200ResponseSerializer implements PrimitiveSerializer<SessionsList200Response> {
  @override
  final Iterable<Type> types = const [SessionsList200Response, _$SessionsList200Response];

  @override
  final String wireName = r'SessionsList200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SessionsList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'sessions';
    yield serializers.serialize(
      object.sessions,
      specifiedType: const FullType(BuiltList, [FullType(SessionsList200ResponseSessionsInner)]),
    );
    yield r'truncated';
    yield serializers.serialize(
      object.truncated,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SessionsList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SessionsList200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'sessions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(SessionsList200ResponseSessionsInner)]),
          ) as BuiltList<SessionsList200ResponseSessionsInner>;
          result.sessions.replace(valueDes);
          break;
        case r'truncated':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.truncated = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SessionsList200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SessionsList200ResponseBuilder();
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

