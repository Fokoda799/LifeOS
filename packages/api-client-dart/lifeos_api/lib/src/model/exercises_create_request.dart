//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'exercises_create_request.g.dart';

/// ExercisesCreateRequest
///
/// Properties:
/// * [name] 
/// * [muscleGroup] 
/// * [equipment] 
/// * [kind] 
/// * [notes] 
@BuiltValue()
abstract class ExercisesCreateRequest implements Built<ExercisesCreateRequest, ExercisesCreateRequestBuilder> {
  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'muscleGroup')
  ExercisesCreateRequestMuscleGroupEnum get muscleGroup;
  // enum muscleGroupEnum {  chest,  back,  shoulders,  arms,  legs,  core,  cardio,  full_body,  };

  @BuiltValueField(wireName: r'equipment')
  ExercisesCreateRequestEquipmentEnum? get equipment;
  // enum equipmentEnum {  barbell,  dumbbell,  machine,  cable,  bodyweight,  band,  other,  };

  @BuiltValueField(wireName: r'kind')
  ExercisesCreateRequestKindEnum? get kind;
  // enum kindEnum {  weight_reps,  reps,  time,  distance_time,  };

  @BuiltValueField(wireName: r'notes')
  String? get notes;

  ExercisesCreateRequest._();

  factory ExercisesCreateRequest([void updates(ExercisesCreateRequestBuilder b)]) = _$ExercisesCreateRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ExercisesCreateRequestBuilder b) => b
      ..equipment = const ExercisesCreateRequestEquipmentEnum._('other')
      ..kind = const ExercisesCreateRequestKindEnum._('weight_reps');

  @BuiltValueSerializer(custom: true)
  static Serializer<ExercisesCreateRequest> get serializer => _$ExercisesCreateRequestSerializer();
}

class _$ExercisesCreateRequestSerializer implements PrimitiveSerializer<ExercisesCreateRequest> {
  @override
  final Iterable<Type> types = const [ExercisesCreateRequest, _$ExercisesCreateRequest];

  @override
  final String wireName = r'ExercisesCreateRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ExercisesCreateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'muscleGroup';
    yield serializers.serialize(
      object.muscleGroup,
      specifiedType: const FullType(ExercisesCreateRequestMuscleGroupEnum),
    );
    if (object.equipment != null) {
      yield r'equipment';
      yield serializers.serialize(
        object.equipment,
        specifiedType: const FullType(ExercisesCreateRequestEquipmentEnum),
      );
    }
    if (object.kind != null) {
      yield r'kind';
      yield serializers.serialize(
        object.kind,
        specifiedType: const FullType(ExercisesCreateRequestKindEnum),
      );
    }
    if (object.notes != null) {
      yield r'notes';
      yield serializers.serialize(
        object.notes,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ExercisesCreateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ExercisesCreateRequestBuilder result,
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
            specifiedType: const FullType(ExercisesCreateRequestMuscleGroupEnum),
          ) as ExercisesCreateRequestMuscleGroupEnum;
          result.muscleGroup = valueDes;
          break;
        case r'equipment':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ExercisesCreateRequestEquipmentEnum),
          ) as ExercisesCreateRequestEquipmentEnum;
          result.equipment = valueDes;
          break;
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ExercisesCreateRequestKindEnum),
          ) as ExercisesCreateRequestKindEnum;
          result.kind = valueDes;
          break;
        case r'notes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.notes = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ExercisesCreateRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ExercisesCreateRequestBuilder();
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

class ExercisesCreateRequestMuscleGroupEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'chest')
  static const ExercisesCreateRequestMuscleGroupEnum chest = _$exercisesCreateRequestMuscleGroupEnum_chest;
  @BuiltValueEnumConst(wireName: r'back')
  static const ExercisesCreateRequestMuscleGroupEnum back = _$exercisesCreateRequestMuscleGroupEnum_back;
  @BuiltValueEnumConst(wireName: r'shoulders')
  static const ExercisesCreateRequestMuscleGroupEnum shoulders = _$exercisesCreateRequestMuscleGroupEnum_shoulders;
  @BuiltValueEnumConst(wireName: r'arms')
  static const ExercisesCreateRequestMuscleGroupEnum arms = _$exercisesCreateRequestMuscleGroupEnum_arms;
  @BuiltValueEnumConst(wireName: r'legs')
  static const ExercisesCreateRequestMuscleGroupEnum legs = _$exercisesCreateRequestMuscleGroupEnum_legs;
  @BuiltValueEnumConst(wireName: r'core')
  static const ExercisesCreateRequestMuscleGroupEnum core = _$exercisesCreateRequestMuscleGroupEnum_core;
  @BuiltValueEnumConst(wireName: r'cardio')
  static const ExercisesCreateRequestMuscleGroupEnum cardio = _$exercisesCreateRequestMuscleGroupEnum_cardio;
  @BuiltValueEnumConst(wireName: r'full_body')
  static const ExercisesCreateRequestMuscleGroupEnum fullBody = _$exercisesCreateRequestMuscleGroupEnum_fullBody;

  static Serializer<ExercisesCreateRequestMuscleGroupEnum> get serializer => _$exercisesCreateRequestMuscleGroupEnumSerializer;

  const ExercisesCreateRequestMuscleGroupEnum._(String name): super(name);

  static BuiltSet<ExercisesCreateRequestMuscleGroupEnum> get values => _$exercisesCreateRequestMuscleGroupEnumValues;
  static ExercisesCreateRequestMuscleGroupEnum valueOf(String name) => _$exercisesCreateRequestMuscleGroupEnumValueOf(name);
}

class ExercisesCreateRequestEquipmentEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'barbell')
  static const ExercisesCreateRequestEquipmentEnum barbell = _$exercisesCreateRequestEquipmentEnum_barbell;
  @BuiltValueEnumConst(wireName: r'dumbbell')
  static const ExercisesCreateRequestEquipmentEnum dumbbell = _$exercisesCreateRequestEquipmentEnum_dumbbell;
  @BuiltValueEnumConst(wireName: r'machine')
  static const ExercisesCreateRequestEquipmentEnum machine = _$exercisesCreateRequestEquipmentEnum_machine;
  @BuiltValueEnumConst(wireName: r'cable')
  static const ExercisesCreateRequestEquipmentEnum cable = _$exercisesCreateRequestEquipmentEnum_cable;
  @BuiltValueEnumConst(wireName: r'bodyweight')
  static const ExercisesCreateRequestEquipmentEnum bodyweight = _$exercisesCreateRequestEquipmentEnum_bodyweight;
  @BuiltValueEnumConst(wireName: r'band')
  static const ExercisesCreateRequestEquipmentEnum band = _$exercisesCreateRequestEquipmentEnum_band;
  @BuiltValueEnumConst(wireName: r'other')
  static const ExercisesCreateRequestEquipmentEnum other = _$exercisesCreateRequestEquipmentEnum_other;

  static Serializer<ExercisesCreateRequestEquipmentEnum> get serializer => _$exercisesCreateRequestEquipmentEnumSerializer;

  const ExercisesCreateRequestEquipmentEnum._(String name): super(name);

  static BuiltSet<ExercisesCreateRequestEquipmentEnum> get values => _$exercisesCreateRequestEquipmentEnumValues;
  static ExercisesCreateRequestEquipmentEnum valueOf(String name) => _$exercisesCreateRequestEquipmentEnumValueOf(name);
}

class ExercisesCreateRequestKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'weight_reps')
  static const ExercisesCreateRequestKindEnum weightReps = _$exercisesCreateRequestKindEnum_weightReps;
  @BuiltValueEnumConst(wireName: r'reps')
  static const ExercisesCreateRequestKindEnum reps = _$exercisesCreateRequestKindEnum_reps;
  @BuiltValueEnumConst(wireName: r'time')
  static const ExercisesCreateRequestKindEnum time = _$exercisesCreateRequestKindEnum_time;
  @BuiltValueEnumConst(wireName: r'distance_time')
  static const ExercisesCreateRequestKindEnum distanceTime = _$exercisesCreateRequestKindEnum_distanceTime;

  static Serializer<ExercisesCreateRequestKindEnum> get serializer => _$exercisesCreateRequestKindEnumSerializer;

  const ExercisesCreateRequestKindEnum._(String name): super(name);

  static BuiltSet<ExercisesCreateRequestKindEnum> get values => _$exercisesCreateRequestKindEnumValues;
  static ExercisesCreateRequestKindEnum valueOf(String name) => _$exercisesCreateRequestKindEnumValueOf(name);
}

