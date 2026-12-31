//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'exercises_update_request.g.dart';

/// ExercisesUpdateRequest
///
/// Properties:
/// * [name] 
/// * [muscleGroup] 
/// * [equipment] 
/// * [kind] 
/// * [notes] 
/// * [archived] 
@BuiltValue()
abstract class ExercisesUpdateRequest implements Built<ExercisesUpdateRequest, ExercisesUpdateRequestBuilder> {
  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'muscleGroup')
  ExercisesUpdateRequestMuscleGroupEnum? get muscleGroup;
  // enum muscleGroupEnum {  chest,  back,  shoulders,  arms,  legs,  core,  cardio,  full_body,  };

  @BuiltValueField(wireName: r'equipment')
  ExercisesUpdateRequestEquipmentEnum? get equipment;
  // enum equipmentEnum {  barbell,  dumbbell,  machine,  cable,  bodyweight,  band,  other,  };

  @BuiltValueField(wireName: r'kind')
  ExercisesUpdateRequestKindEnum? get kind;
  // enum kindEnum {  weight_reps,  reps,  time,  distance_time,  };

  @BuiltValueField(wireName: r'notes')
  String? get notes;

  @BuiltValueField(wireName: r'archived')
  bool? get archived;

  ExercisesUpdateRequest._();

  factory ExercisesUpdateRequest([void updates(ExercisesUpdateRequestBuilder b)]) = _$ExercisesUpdateRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ExercisesUpdateRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ExercisesUpdateRequest> get serializer => _$ExercisesUpdateRequestSerializer();
}

class _$ExercisesUpdateRequestSerializer implements PrimitiveSerializer<ExercisesUpdateRequest> {
  @override
  final Iterable<Type> types = const [ExercisesUpdateRequest, _$ExercisesUpdateRequest];

  @override
  final String wireName = r'ExercisesUpdateRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ExercisesUpdateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
    if (object.muscleGroup != null) {
      yield r'muscleGroup';
      yield serializers.serialize(
        object.muscleGroup,
        specifiedType: const FullType(ExercisesUpdateRequestMuscleGroupEnum),
      );
    }
    if (object.equipment != null) {
      yield r'equipment';
      yield serializers.serialize(
        object.equipment,
        specifiedType: const FullType(ExercisesUpdateRequestEquipmentEnum),
      );
    }
    if (object.kind != null) {
      yield r'kind';
      yield serializers.serialize(
        object.kind,
        specifiedType: const FullType(ExercisesUpdateRequestKindEnum),
      );
    }
    if (object.notes != null) {
      yield r'notes';
      yield serializers.serialize(
        object.notes,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.archived != null) {
      yield r'archived';
      yield serializers.serialize(
        object.archived,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ExercisesUpdateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ExercisesUpdateRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
            specifiedType: const FullType(ExercisesUpdateRequestMuscleGroupEnum),
          ) as ExercisesUpdateRequestMuscleGroupEnum;
          result.muscleGroup = valueDes;
          break;
        case r'equipment':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ExercisesUpdateRequestEquipmentEnum),
          ) as ExercisesUpdateRequestEquipmentEnum;
          result.equipment = valueDes;
          break;
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ExercisesUpdateRequestKindEnum),
          ) as ExercisesUpdateRequestKindEnum;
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
        case r'archived':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.archived = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ExercisesUpdateRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ExercisesUpdateRequestBuilder();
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

class ExercisesUpdateRequestMuscleGroupEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'chest')
  static const ExercisesUpdateRequestMuscleGroupEnum chest = _$exercisesUpdateRequestMuscleGroupEnum_chest;
  @BuiltValueEnumConst(wireName: r'back')
  static const ExercisesUpdateRequestMuscleGroupEnum back = _$exercisesUpdateRequestMuscleGroupEnum_back;
  @BuiltValueEnumConst(wireName: r'shoulders')
  static const ExercisesUpdateRequestMuscleGroupEnum shoulders = _$exercisesUpdateRequestMuscleGroupEnum_shoulders;
  @BuiltValueEnumConst(wireName: r'arms')
  static const ExercisesUpdateRequestMuscleGroupEnum arms = _$exercisesUpdateRequestMuscleGroupEnum_arms;
  @BuiltValueEnumConst(wireName: r'legs')
  static const ExercisesUpdateRequestMuscleGroupEnum legs = _$exercisesUpdateRequestMuscleGroupEnum_legs;
  @BuiltValueEnumConst(wireName: r'core')
  static const ExercisesUpdateRequestMuscleGroupEnum core = _$exercisesUpdateRequestMuscleGroupEnum_core;
  @BuiltValueEnumConst(wireName: r'cardio')
  static const ExercisesUpdateRequestMuscleGroupEnum cardio = _$exercisesUpdateRequestMuscleGroupEnum_cardio;
  @BuiltValueEnumConst(wireName: r'full_body')
  static const ExercisesUpdateRequestMuscleGroupEnum fullBody = _$exercisesUpdateRequestMuscleGroupEnum_fullBody;

  static Serializer<ExercisesUpdateRequestMuscleGroupEnum> get serializer => _$exercisesUpdateRequestMuscleGroupEnumSerializer;

  const ExercisesUpdateRequestMuscleGroupEnum._(String name): super(name);

  static BuiltSet<ExercisesUpdateRequestMuscleGroupEnum> get values => _$exercisesUpdateRequestMuscleGroupEnumValues;
  static ExercisesUpdateRequestMuscleGroupEnum valueOf(String name) => _$exercisesUpdateRequestMuscleGroupEnumValueOf(name);
}

class ExercisesUpdateRequestEquipmentEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'barbell')
  static const ExercisesUpdateRequestEquipmentEnum barbell = _$exercisesUpdateRequestEquipmentEnum_barbell;
  @BuiltValueEnumConst(wireName: r'dumbbell')
  static const ExercisesUpdateRequestEquipmentEnum dumbbell = _$exercisesUpdateRequestEquipmentEnum_dumbbell;
  @BuiltValueEnumConst(wireName: r'machine')
  static const ExercisesUpdateRequestEquipmentEnum machine = _$exercisesUpdateRequestEquipmentEnum_machine;
  @BuiltValueEnumConst(wireName: r'cable')
  static const ExercisesUpdateRequestEquipmentEnum cable = _$exercisesUpdateRequestEquipmentEnum_cable;
  @BuiltValueEnumConst(wireName: r'bodyweight')
  static const ExercisesUpdateRequestEquipmentEnum bodyweight = _$exercisesUpdateRequestEquipmentEnum_bodyweight;
  @BuiltValueEnumConst(wireName: r'band')
  static const ExercisesUpdateRequestEquipmentEnum band = _$exercisesUpdateRequestEquipmentEnum_band;
  @BuiltValueEnumConst(wireName: r'other')
  static const ExercisesUpdateRequestEquipmentEnum other = _$exercisesUpdateRequestEquipmentEnum_other;

  static Serializer<ExercisesUpdateRequestEquipmentEnum> get serializer => _$exercisesUpdateRequestEquipmentEnumSerializer;

  const ExercisesUpdateRequestEquipmentEnum._(String name): super(name);

  static BuiltSet<ExercisesUpdateRequestEquipmentEnum> get values => _$exercisesUpdateRequestEquipmentEnumValues;
  static ExercisesUpdateRequestEquipmentEnum valueOf(String name) => _$exercisesUpdateRequestEquipmentEnumValueOf(name);
}

class ExercisesUpdateRequestKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'weight_reps')
  static const ExercisesUpdateRequestKindEnum weightReps = _$exercisesUpdateRequestKindEnum_weightReps;
  @BuiltValueEnumConst(wireName: r'reps')
  static const ExercisesUpdateRequestKindEnum reps = _$exercisesUpdateRequestKindEnum_reps;
  @BuiltValueEnumConst(wireName: r'time')
  static const ExercisesUpdateRequestKindEnum time = _$exercisesUpdateRequestKindEnum_time;
  @BuiltValueEnumConst(wireName: r'distance_time')
  static const ExercisesUpdateRequestKindEnum distanceTime = _$exercisesUpdateRequestKindEnum_distanceTime;

  static Serializer<ExercisesUpdateRequestKindEnum> get serializer => _$exercisesUpdateRequestKindEnumSerializer;

  const ExercisesUpdateRequestKindEnum._(String name): super(name);

  static BuiltSet<ExercisesUpdateRequestKindEnum> get values => _$exercisesUpdateRequestKindEnumValues;
  static ExercisesUpdateRequestKindEnum valueOf(String name) => _$exercisesUpdateRequestKindEnumValueOf(name);
}

