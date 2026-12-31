//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/exercises_list200_response_exercises_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'exercises_list200_response.g.dart';

/// ExercisesList200Response
///
/// Properties:
/// * [exercises] 
@BuiltValue()
abstract class ExercisesList200Response implements Built<ExercisesList200Response, ExercisesList200ResponseBuilder> {
  @BuiltValueField(wireName: r'exercises')
  BuiltList<ExercisesList200ResponseExercisesInner> get exercises;

  ExercisesList200Response._();

  factory ExercisesList200Response([void updates(ExercisesList200ResponseBuilder b)]) = _$ExercisesList200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ExercisesList200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ExercisesList200Response> get serializer => _$ExercisesList200ResponseSerializer();
}

class _$ExercisesList200ResponseSerializer implements PrimitiveSerializer<ExercisesList200Response> {
  @override
  final Iterable<Type> types = const [ExercisesList200Response, _$ExercisesList200Response];

  @override
  final String wireName = r'ExercisesList200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ExercisesList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'exercises';
    yield serializers.serialize(
      object.exercises,
      specifiedType: const FullType(BuiltList, [FullType(ExercisesList200ResponseExercisesInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ExercisesList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ExercisesList200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'exercises':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ExercisesList200ResponseExercisesInner)]),
          ) as BuiltList<ExercisesList200ResponseExercisesInner>;
          result.exercises.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ExercisesList200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ExercisesList200ResponseBuilder();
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

