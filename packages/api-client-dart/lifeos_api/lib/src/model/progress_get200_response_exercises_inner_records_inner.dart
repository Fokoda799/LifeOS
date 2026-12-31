//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'progress_get200_response_exercises_inner_records_inner.g.dart';

/// ProgressGet200ResponseExercisesInnerRecordsInner
///
/// Properties:
/// * [type] 
/// * [value] 
/// * [at] 
/// * [reps] 
@BuiltValue()
abstract class ProgressGet200ResponseExercisesInnerRecordsInner implements Built<ProgressGet200ResponseExercisesInnerRecordsInner, ProgressGet200ResponseExercisesInnerRecordsInnerBuilder> {
  @BuiltValueField(wireName: r'type')
  ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum get type;
  // enum typeEnum {  maxWeight,  est1rm,  maxReps,  maxSeconds,  maxDistance,  bestPace,  bestTotal,  };

  @BuiltValueField(wireName: r'value')
  num get value;

  @BuiltValueField(wireName: r'at')
  DateTime get at;

  @BuiltValueField(wireName: r'reps')
  int? get reps;

  ProgressGet200ResponseExercisesInnerRecordsInner._();

  factory ProgressGet200ResponseExercisesInnerRecordsInner([void updates(ProgressGet200ResponseExercisesInnerRecordsInnerBuilder b)]) = _$ProgressGet200ResponseExercisesInnerRecordsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ProgressGet200ResponseExercisesInnerRecordsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ProgressGet200ResponseExercisesInnerRecordsInner> get serializer => _$ProgressGet200ResponseExercisesInnerRecordsInnerSerializer();
}

class _$ProgressGet200ResponseExercisesInnerRecordsInnerSerializer implements PrimitiveSerializer<ProgressGet200ResponseExercisesInnerRecordsInner> {
  @override
  final Iterable<Type> types = const [ProgressGet200ResponseExercisesInnerRecordsInner, _$ProgressGet200ResponseExercisesInnerRecordsInner];

  @override
  final String wireName = r'ProgressGet200ResponseExercisesInnerRecordsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ProgressGet200ResponseExercisesInnerRecordsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum),
    );
    yield r'value';
    yield serializers.serialize(
      object.value,
      specifiedType: const FullType(num),
    );
    yield r'at';
    yield serializers.serialize(
      object.at,
      specifiedType: const FullType(DateTime),
    );
    yield r'reps';
    yield object.reps == null ? null : serializers.serialize(
      object.reps,
      specifiedType: const FullType.nullable(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ProgressGet200ResponseExercisesInnerRecordsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ProgressGet200ResponseExercisesInnerRecordsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum),
          ) as ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum;
          result.type = valueDes;
          break;
        case r'value':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.value = valueDes;
          break;
        case r'at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.at = valueDes;
          break;
        case r'reps':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.reps = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ProgressGet200ResponseExercisesInnerRecordsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ProgressGet200ResponseExercisesInnerRecordsInnerBuilder();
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

class ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'maxWeight')
  static const ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum maxWeight = _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnum_maxWeight;
  @BuiltValueEnumConst(wireName: r'est1rm')
  static const ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum est1rm = _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnum_est1rm;
  @BuiltValueEnumConst(wireName: r'maxReps')
  static const ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum maxReps = _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnum_maxReps;
  @BuiltValueEnumConst(wireName: r'maxSeconds')
  static const ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum maxSeconds = _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnum_maxSeconds;
  @BuiltValueEnumConst(wireName: r'maxDistance')
  static const ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum maxDistance = _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnum_maxDistance;
  @BuiltValueEnumConst(wireName: r'bestPace')
  static const ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum bestPace = _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnum_bestPace;
  @BuiltValueEnumConst(wireName: r'bestTotal')
  static const ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum bestTotal = _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnum_bestTotal;

  static Serializer<ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum> get serializer => _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnumSerializer;

  const ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum._(String name): super(name);

  static BuiltSet<ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum> get values => _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnumValues;
  static ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum valueOf(String name) => _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnumValueOf(name);
}

