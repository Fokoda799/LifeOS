//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:lifeos_api/src/model/progress_get200_response_exercises_inner_points_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/progress_get200_response_exercises_inner_records_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'progress_get200_response_exercises_inner.g.dart';

/// ProgressGet200ResponseExercisesInner
///
/// Properties:
/// * [exerciseId] 
/// * [kind] 
/// * [points] 
/// * [records] 
@BuiltValue()
abstract class ProgressGet200ResponseExercisesInner implements Built<ProgressGet200ResponseExercisesInner, ProgressGet200ResponseExercisesInnerBuilder> {
  @BuiltValueField(wireName: r'exerciseId')
  String get exerciseId;

  @BuiltValueField(wireName: r'kind')
  ProgressGet200ResponseExercisesInnerKindEnum get kind;
  // enum kindEnum {  weight_reps,  reps,  time,  distance_time,  };

  @BuiltValueField(wireName: r'points')
  BuiltList<ProgressGet200ResponseExercisesInnerPointsInner> get points;

  @BuiltValueField(wireName: r'records')
  BuiltList<ProgressGet200ResponseExercisesInnerRecordsInner> get records;

  ProgressGet200ResponseExercisesInner._();

  factory ProgressGet200ResponseExercisesInner([void updates(ProgressGet200ResponseExercisesInnerBuilder b)]) = _$ProgressGet200ResponseExercisesInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ProgressGet200ResponseExercisesInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ProgressGet200ResponseExercisesInner> get serializer => _$ProgressGet200ResponseExercisesInnerSerializer();
}

class _$ProgressGet200ResponseExercisesInnerSerializer implements PrimitiveSerializer<ProgressGet200ResponseExercisesInner> {
  @override
  final Iterable<Type> types = const [ProgressGet200ResponseExercisesInner, _$ProgressGet200ResponseExercisesInner];

  @override
  final String wireName = r'ProgressGet200ResponseExercisesInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ProgressGet200ResponseExercisesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'exerciseId';
    yield serializers.serialize(
      object.exerciseId,
      specifiedType: const FullType(String),
    );
    yield r'kind';
    yield serializers.serialize(
      object.kind,
      specifiedType: const FullType(ProgressGet200ResponseExercisesInnerKindEnum),
    );
    yield r'points';
    yield serializers.serialize(
      object.points,
      specifiedType: const FullType(BuiltList, [FullType(ProgressGet200ResponseExercisesInnerPointsInner)]),
    );
    yield r'records';
    yield serializers.serialize(
      object.records,
      specifiedType: const FullType(BuiltList, [FullType(ProgressGet200ResponseExercisesInnerRecordsInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ProgressGet200ResponseExercisesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ProgressGet200ResponseExercisesInnerBuilder result,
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
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ProgressGet200ResponseExercisesInnerKindEnum),
          ) as ProgressGet200ResponseExercisesInnerKindEnum;
          result.kind = valueDes;
          break;
        case r'points':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ProgressGet200ResponseExercisesInnerPointsInner)]),
          ) as BuiltList<ProgressGet200ResponseExercisesInnerPointsInner>;
          result.points.replace(valueDes);
          break;
        case r'records':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ProgressGet200ResponseExercisesInnerRecordsInner)]),
          ) as BuiltList<ProgressGet200ResponseExercisesInnerRecordsInner>;
          result.records.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ProgressGet200ResponseExercisesInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ProgressGet200ResponseExercisesInnerBuilder();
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

class ProgressGet200ResponseExercisesInnerKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'weight_reps')
  static const ProgressGet200ResponseExercisesInnerKindEnum weightReps = _$progressGet200ResponseExercisesInnerKindEnum_weightReps;
  @BuiltValueEnumConst(wireName: r'reps')
  static const ProgressGet200ResponseExercisesInnerKindEnum reps = _$progressGet200ResponseExercisesInnerKindEnum_reps;
  @BuiltValueEnumConst(wireName: r'time')
  static const ProgressGet200ResponseExercisesInnerKindEnum time = _$progressGet200ResponseExercisesInnerKindEnum_time;
  @BuiltValueEnumConst(wireName: r'distance_time')
  static const ProgressGet200ResponseExercisesInnerKindEnum distanceTime = _$progressGet200ResponseExercisesInnerKindEnum_distanceTime;

  static Serializer<ProgressGet200ResponseExercisesInnerKindEnum> get serializer => _$progressGet200ResponseExercisesInnerKindEnumSerializer;

  const ProgressGet200ResponseExercisesInnerKindEnum._(String name): super(name);

  static BuiltSet<ProgressGet200ResponseExercisesInnerKindEnum> get values => _$progressGet200ResponseExercisesInnerKindEnumValues;
  static ProgressGet200ResponseExercisesInnerKindEnum valueOf(String name) => _$progressGet200ResponseExercisesInnerKindEnumValueOf(name);
}

