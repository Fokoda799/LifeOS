//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/progress_get200_response_exercises_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'progress_get200_response.g.dart';

/// ProgressGet200Response
///
/// Properties:
/// * [exercises] 
/// * [truncated] 
@BuiltValue()
abstract class ProgressGet200Response implements Built<ProgressGet200Response, ProgressGet200ResponseBuilder> {
  @BuiltValueField(wireName: r'exercises')
  BuiltList<ProgressGet200ResponseExercisesInner> get exercises;

  @BuiltValueField(wireName: r'truncated')
  bool get truncated;

  ProgressGet200Response._();

  factory ProgressGet200Response([void updates(ProgressGet200ResponseBuilder b)]) = _$ProgressGet200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ProgressGet200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ProgressGet200Response> get serializer => _$ProgressGet200ResponseSerializer();
}

class _$ProgressGet200ResponseSerializer implements PrimitiveSerializer<ProgressGet200Response> {
  @override
  final Iterable<Type> types = const [ProgressGet200Response, _$ProgressGet200Response];

  @override
  final String wireName = r'ProgressGet200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ProgressGet200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'exercises';
    yield serializers.serialize(
      object.exercises,
      specifiedType: const FullType(BuiltList, [FullType(ProgressGet200ResponseExercisesInner)]),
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
    ProgressGet200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ProgressGet200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'exercises':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ProgressGet200ResponseExercisesInner)]),
          ) as BuiltList<ProgressGet200ResponseExercisesInner>;
          result.exercises.replace(valueDes);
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
  ProgressGet200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ProgressGet200ResponseBuilder();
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

