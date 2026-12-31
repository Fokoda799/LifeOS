//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'sessions_add_exercise_request.g.dart';

/// SessionsAddExerciseRequest
///
/// Properties:
/// * [exerciseId] 
@BuiltValue()
abstract class SessionsAddExerciseRequest implements Built<SessionsAddExerciseRequest, SessionsAddExerciseRequestBuilder> {
  @BuiltValueField(wireName: r'exerciseId')
  String get exerciseId;

  SessionsAddExerciseRequest._();

  factory SessionsAddExerciseRequest([void updates(SessionsAddExerciseRequestBuilder b)]) = _$SessionsAddExerciseRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SessionsAddExerciseRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SessionsAddExerciseRequest> get serializer => _$SessionsAddExerciseRequestSerializer();
}

class _$SessionsAddExerciseRequestSerializer implements PrimitiveSerializer<SessionsAddExerciseRequest> {
  @override
  final Iterable<Type> types = const [SessionsAddExerciseRequest, _$SessionsAddExerciseRequest];

  @override
  final String wireName = r'SessionsAddExerciseRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SessionsAddExerciseRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'exerciseId';
    yield serializers.serialize(
      object.exerciseId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SessionsAddExerciseRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SessionsAddExerciseRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'exerciseId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.exerciseId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SessionsAddExerciseRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SessionsAddExerciseRequestBuilder();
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

