//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'exercises_list200_response_exercises_inner.g.dart';

/// ExercisesList200ResponseExercisesInner
///
/// Properties:
/// * [id] 
/// * [name] 
/// * [muscleGroup] 
/// * [equipment] 
/// * [kind] 
/// * [notes] 
/// * [catalogSlug] 
/// * [archivedAt] 
/// * [createdAt] 
@BuiltValue()
abstract class ExercisesList200ResponseExercisesInner implements Built<ExercisesList200ResponseExercisesInner, ExercisesList200ResponseExercisesInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'muscleGroup')
  ExercisesList200ResponseExercisesInnerMuscleGroupEnum get muscleGroup;
  // enum muscleGroupEnum {  chest,  back,  shoulders,  arms,  legs,  core,  cardio,  full_body,  };

  @BuiltValueField(wireName: r'equipment')
  ExercisesList200ResponseExercisesInnerEquipmentEnum get equipment;
  // enum equipmentEnum {  barbell,  dumbbell,  machine,  cable,  bodyweight,  band,  other,  };

  @BuiltValueField(wireName: r'kind')
  ExercisesList200ResponseExercisesInnerKindEnum get kind;
  // enum kindEnum {  weight_reps,  reps,  time,  distance_time,  };

  @BuiltValueField(wireName: r'notes')
  String? get notes;

  @BuiltValueField(wireName: r'catalogSlug')
  String? get catalogSlug;

  @BuiltValueField(wireName: r'archivedAt')
  DateTime? get archivedAt;

  @BuiltValueField(wireName: r'createdAt')
  DateTime get createdAt;

  ExercisesList200ResponseExercisesInner._();

  factory ExercisesList200ResponseExercisesInner([void updates(ExercisesList200ResponseExercisesInnerBuilder b)]) = _$ExercisesList200ResponseExercisesInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ExercisesList200ResponseExercisesInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ExercisesList200ResponseExercisesInner> get serializer => _$ExercisesList200ResponseExercisesInnerSerializer();
}

class _$ExercisesList200ResponseExercisesInnerSerializer implements PrimitiveSerializer<ExercisesList200ResponseExercisesInner> {
  @override
  final Iterable<Type> types = const [ExercisesList200ResponseExercisesInner, _$ExercisesList200ResponseExercisesInner];

  @override
  final String wireName = r'ExercisesList200ResponseExercisesInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ExercisesList200ResponseExercisesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'muscleGroup';
    yield serializers.serialize(
      object.muscleGroup,
      specifiedType: const FullType(ExercisesList200ResponseExercisesInnerMuscleGroupEnum),
    );
    yield r'equipment';
    yield serializers.serialize(
      object.equipment,
      specifiedType: const FullType(ExercisesList200ResponseExercisesInnerEquipmentEnum),
    );
    yield r'kind';
    yield serializers.serialize(
      object.kind,
      specifiedType: const FullType(ExercisesList200ResponseExercisesInnerKindEnum),
    );
    yield r'notes';
    yield object.notes == null ? null : serializers.serialize(
      object.notes,
      specifiedType: const FullType.nullable(String),
    );
    yield r'catalogSlug';
    yield object.catalogSlug == null ? null : serializers.serialize(
      object.catalogSlug,
      specifiedType: const FullType.nullable(String),
    );
    yield r'archivedAt';
    yield object.archivedAt == null ? null : serializers.serialize(
      object.archivedAt,
      specifiedType: const FullType.nullable(DateTime),
    );
    yield r'createdAt';
    yield serializers.serialize(
      object.createdAt,
      specifiedType: const FullType(DateTime),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ExercisesList200ResponseExercisesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ExercisesList200ResponseExercisesInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'muscleGroup':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ExercisesList200ResponseExercisesInnerMuscleGroupEnum),
          ) as ExercisesList200ResponseExercisesInnerMuscleGroupEnum;
          result.muscleGroup = valueDes;
          break;
        case r'equipment':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ExercisesList200ResponseExercisesInnerEquipmentEnum),
          ) as ExercisesList200ResponseExercisesInnerEquipmentEnum;
          result.equipment = valueDes;
          break;
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ExercisesList200ResponseExercisesInnerKindEnum),
          ) as ExercisesList200ResponseExercisesInnerKindEnum;
          result.kind = valueDes;
          break;
        case r'notes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.notes = valueDes;
          break;
        case r'catalogSlug':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.catalogSlug = valueDes;
          break;
        case r'archivedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.archivedAt = valueDes;
          break;
        case r'createdAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.createdAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ExercisesList200ResponseExercisesInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ExercisesList200ResponseExercisesInnerBuilder();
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

class ExercisesList200ResponseExercisesInnerMuscleGroupEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'chest')
  static const ExercisesList200ResponseExercisesInnerMuscleGroupEnum chest = _$exercisesList200ResponseExercisesInnerMuscleGroupEnum_chest;
  @BuiltValueEnumConst(wireName: r'back')
  static const ExercisesList200ResponseExercisesInnerMuscleGroupEnum back = _$exercisesList200ResponseExercisesInnerMuscleGroupEnum_back;
  @BuiltValueEnumConst(wireName: r'shoulders')
  static const ExercisesList200ResponseExercisesInnerMuscleGroupEnum shoulders = _$exercisesList200ResponseExercisesInnerMuscleGroupEnum_shoulders;
  @BuiltValueEnumConst(wireName: r'arms')
  static const ExercisesList200ResponseExercisesInnerMuscleGroupEnum arms = _$exercisesList200ResponseExercisesInnerMuscleGroupEnum_arms;
  @BuiltValueEnumConst(wireName: r'legs')
  static const ExercisesList200ResponseExercisesInnerMuscleGroupEnum legs = _$exercisesList200ResponseExercisesInnerMuscleGroupEnum_legs;
  @BuiltValueEnumConst(wireName: r'core')
  static const ExercisesList200ResponseExercisesInnerMuscleGroupEnum core = _$exercisesList200ResponseExercisesInnerMuscleGroupEnum_core;
  @BuiltValueEnumConst(wireName: r'cardio')
  static const ExercisesList200ResponseExercisesInnerMuscleGroupEnum cardio = _$exercisesList200ResponseExercisesInnerMuscleGroupEnum_cardio;
  @BuiltValueEnumConst(wireName: r'full_body')
  static const ExercisesList200ResponseExercisesInnerMuscleGroupEnum fullBody = _$exercisesList200ResponseExercisesInnerMuscleGroupEnum_fullBody;

  static Serializer<ExercisesList200ResponseExercisesInnerMuscleGroupEnum> get serializer => _$exercisesList200ResponseExercisesInnerMuscleGroupEnumSerializer;

  const ExercisesList200ResponseExercisesInnerMuscleGroupEnum._(String name): super(name);

  static BuiltSet<ExercisesList200ResponseExercisesInnerMuscleGroupEnum> get values => _$exercisesList200ResponseExercisesInnerMuscleGroupEnumValues;
  static ExercisesList200ResponseExercisesInnerMuscleGroupEnum valueOf(String name) => _$exercisesList200ResponseExercisesInnerMuscleGroupEnumValueOf(name);
}

class ExercisesList200ResponseExercisesInnerEquipmentEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'barbell')
  static const ExercisesList200ResponseExercisesInnerEquipmentEnum barbell = _$exercisesList200ResponseExercisesInnerEquipmentEnum_barbell;
  @BuiltValueEnumConst(wireName: r'dumbbell')
  static const ExercisesList200ResponseExercisesInnerEquipmentEnum dumbbell = _$exercisesList200ResponseExercisesInnerEquipmentEnum_dumbbell;
  @BuiltValueEnumConst(wireName: r'machine')
  static const ExercisesList200ResponseExercisesInnerEquipmentEnum machine = _$exercisesList200ResponseExercisesInnerEquipmentEnum_machine;
  @BuiltValueEnumConst(wireName: r'cable')
  static const ExercisesList200ResponseExercisesInnerEquipmentEnum cable = _$exercisesList200ResponseExercisesInnerEquipmentEnum_cable;
  @BuiltValueEnumConst(wireName: r'bodyweight')
  static const ExercisesList200ResponseExercisesInnerEquipmentEnum bodyweight = _$exercisesList200ResponseExercisesInnerEquipmentEnum_bodyweight;
  @BuiltValueEnumConst(wireName: r'band')
  static const ExercisesList200ResponseExercisesInnerEquipmentEnum band = _$exercisesList200ResponseExercisesInnerEquipmentEnum_band;
  @BuiltValueEnumConst(wireName: r'other')
  static const ExercisesList200ResponseExercisesInnerEquipmentEnum other = _$exercisesList200ResponseExercisesInnerEquipmentEnum_other;

  static Serializer<ExercisesList200ResponseExercisesInnerEquipmentEnum> get serializer => _$exercisesList200ResponseExercisesInnerEquipmentEnumSerializer;

  const ExercisesList200ResponseExercisesInnerEquipmentEnum._(String name): super(name);

  static BuiltSet<ExercisesList200ResponseExercisesInnerEquipmentEnum> get values => _$exercisesList200ResponseExercisesInnerEquipmentEnumValues;
  static ExercisesList200ResponseExercisesInnerEquipmentEnum valueOf(String name) => _$exercisesList200ResponseExercisesInnerEquipmentEnumValueOf(name);
}

class ExercisesList200ResponseExercisesInnerKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'weight_reps')
  static const ExercisesList200ResponseExercisesInnerKindEnum weightReps = _$exercisesList200ResponseExercisesInnerKindEnum_weightReps;
  @BuiltValueEnumConst(wireName: r'reps')
  static const ExercisesList200ResponseExercisesInnerKindEnum reps = _$exercisesList200ResponseExercisesInnerKindEnum_reps;
  @BuiltValueEnumConst(wireName: r'time')
  static const ExercisesList200ResponseExercisesInnerKindEnum time = _$exercisesList200ResponseExercisesInnerKindEnum_time;
  @BuiltValueEnumConst(wireName: r'distance_time')
  static const ExercisesList200ResponseExercisesInnerKindEnum distanceTime = _$exercisesList200ResponseExercisesInnerKindEnum_distanceTime;

  static Serializer<ExercisesList200ResponseExercisesInnerKindEnum> get serializer => _$exercisesList200ResponseExercisesInnerKindEnumSerializer;

  const ExercisesList200ResponseExercisesInnerKindEnum._(String name): super(name);

  static BuiltSet<ExercisesList200ResponseExercisesInnerKindEnum> get values => _$exercisesList200ResponseExercisesInnerKindEnumValues;
  static ExercisesList200ResponseExercisesInnerKindEnum valueOf(String name) => _$exercisesList200ResponseExercisesInnerKindEnumValueOf(name);
}

