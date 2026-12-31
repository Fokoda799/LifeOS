//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'progress_get200_response_exercises_inner_points_inner.g.dart';

/// ProgressGet200ResponseExercisesInnerPointsInner
///
/// Properties:
/// * [at] 
/// * [top] 
/// * [total] 
@BuiltValue()
abstract class ProgressGet200ResponseExercisesInnerPointsInner implements Built<ProgressGet200ResponseExercisesInnerPointsInner, ProgressGet200ResponseExercisesInnerPointsInnerBuilder> {
  @BuiltValueField(wireName: r'at')
  DateTime get at;

  @BuiltValueField(wireName: r'top')
  num get top;

  @BuiltValueField(wireName: r'total')
  num get total;

  ProgressGet200ResponseExercisesInnerPointsInner._();

  factory ProgressGet200ResponseExercisesInnerPointsInner([void updates(ProgressGet200ResponseExercisesInnerPointsInnerBuilder b)]) = _$ProgressGet200ResponseExercisesInnerPointsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ProgressGet200ResponseExercisesInnerPointsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ProgressGet200ResponseExercisesInnerPointsInner> get serializer => _$ProgressGet200ResponseExercisesInnerPointsInnerSerializer();
}

class _$ProgressGet200ResponseExercisesInnerPointsInnerSerializer implements PrimitiveSerializer<ProgressGet200ResponseExercisesInnerPointsInner> {
  @override
  final Iterable<Type> types = const [ProgressGet200ResponseExercisesInnerPointsInner, _$ProgressGet200ResponseExercisesInnerPointsInner];

  @override
  final String wireName = r'ProgressGet200ResponseExercisesInnerPointsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ProgressGet200ResponseExercisesInnerPointsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'at';
    yield serializers.serialize(
      object.at,
      specifiedType: const FullType(DateTime),
    );
    yield r'top';
    yield serializers.serialize(
      object.top,
      specifiedType: const FullType(num),
    );
    yield r'total';
    yield serializers.serialize(
      object.total,
      specifiedType: const FullType(num),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ProgressGet200ResponseExercisesInnerPointsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ProgressGet200ResponseExercisesInnerPointsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.at = valueDes;
          break;
        case r'top':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.top = valueDes;
          break;
        case r'total':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.total = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ProgressGet200ResponseExercisesInnerPointsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ProgressGet200ResponseExercisesInnerPointsInnerBuilder();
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

