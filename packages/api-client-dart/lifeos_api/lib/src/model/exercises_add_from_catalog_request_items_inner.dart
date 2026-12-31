//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'exercises_add_from_catalog_request_items_inner.g.dart';

/// ExercisesAddFromCatalogRequestItemsInner
///
/// Properties:
/// * [slug] 
/// * [name] 
@BuiltValue()
abstract class ExercisesAddFromCatalogRequestItemsInner implements Built<ExercisesAddFromCatalogRequestItemsInner, ExercisesAddFromCatalogRequestItemsInnerBuilder> {
  @BuiltValueField(wireName: r'slug')
  ExercisesAddFromCatalogRequestItemsInnerSlugEnum get slug;
  // enum slugEnum {  bench_press,  incline_dumbbell_press,  push_up,  cable_fly,  pull_up,  barbell_row,  lat_pulldown,  seated_cable_row,  deadlift,  overhead_press,  lateral_raise,  face_pull,  biceps_curl,  hammer_curl,  triceps_pushdown,  triceps_dip,  squat,  leg_press,  romanian_deadlift,  lunge,  leg_curl,  leg_extension,  calf_raise,  hip_thrust,  nordic_curl,  plank,  side_plank,  crunch,  hanging_leg_raise,  russian_twist,  running,  sprints,  walking,  cycling,  rowing_machine,  swimming,  jump_rope,  burpee,  box_jump,  kettlebell_swing,  };

  @BuiltValueField(wireName: r'name')
  String get name;

  ExercisesAddFromCatalogRequestItemsInner._();

  factory ExercisesAddFromCatalogRequestItemsInner([void updates(ExercisesAddFromCatalogRequestItemsInnerBuilder b)]) = _$ExercisesAddFromCatalogRequestItemsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ExercisesAddFromCatalogRequestItemsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ExercisesAddFromCatalogRequestItemsInner> get serializer => _$ExercisesAddFromCatalogRequestItemsInnerSerializer();
}

class _$ExercisesAddFromCatalogRequestItemsInnerSerializer implements PrimitiveSerializer<ExercisesAddFromCatalogRequestItemsInner> {
  @override
  final Iterable<Type> types = const [ExercisesAddFromCatalogRequestItemsInner, _$ExercisesAddFromCatalogRequestItemsInner];

  @override
  final String wireName = r'ExercisesAddFromCatalogRequestItemsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ExercisesAddFromCatalogRequestItemsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'slug';
    yield serializers.serialize(
      object.slug,
      specifiedType: const FullType(ExercisesAddFromCatalogRequestItemsInnerSlugEnum),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ExercisesAddFromCatalogRequestItemsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ExercisesAddFromCatalogRequestItemsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'slug':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ExercisesAddFromCatalogRequestItemsInnerSlugEnum),
          ) as ExercisesAddFromCatalogRequestItemsInnerSlugEnum;
          result.slug = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ExercisesAddFromCatalogRequestItemsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ExercisesAddFromCatalogRequestItemsInnerBuilder();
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

class ExercisesAddFromCatalogRequestItemsInnerSlugEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'bench_press')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum benchPress = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_benchPress;
  @BuiltValueEnumConst(wireName: r'incline_dumbbell_press')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum inclineDumbbellPress = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_inclineDumbbellPress;
  @BuiltValueEnumConst(wireName: r'push_up')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum pushUp = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_pushUp;
  @BuiltValueEnumConst(wireName: r'cable_fly')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum cableFly = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_cableFly;
  @BuiltValueEnumConst(wireName: r'pull_up')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum pullUp = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_pullUp;
  @BuiltValueEnumConst(wireName: r'barbell_row')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum barbellRow = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_barbellRow;
  @BuiltValueEnumConst(wireName: r'lat_pulldown')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum latPulldown = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_latPulldown;
  @BuiltValueEnumConst(wireName: r'seated_cable_row')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum seatedCableRow = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_seatedCableRow;
  @BuiltValueEnumConst(wireName: r'deadlift')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum deadlift = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_deadlift;
  @BuiltValueEnumConst(wireName: r'overhead_press')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum overheadPress = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_overheadPress;
  @BuiltValueEnumConst(wireName: r'lateral_raise')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum lateralRaise = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_lateralRaise;
  @BuiltValueEnumConst(wireName: r'face_pull')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum facePull = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_facePull;
  @BuiltValueEnumConst(wireName: r'biceps_curl')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum bicepsCurl = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_bicepsCurl;
  @BuiltValueEnumConst(wireName: r'hammer_curl')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum hammerCurl = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_hammerCurl;
  @BuiltValueEnumConst(wireName: r'triceps_pushdown')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum tricepsPushdown = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_tricepsPushdown;
  @BuiltValueEnumConst(wireName: r'triceps_dip')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum tricepsDip = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_tricepsDip;
  @BuiltValueEnumConst(wireName: r'squat')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum squat = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_squat;
  @BuiltValueEnumConst(wireName: r'leg_press')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum legPress = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_legPress;
  @BuiltValueEnumConst(wireName: r'romanian_deadlift')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum romanianDeadlift = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_romanianDeadlift;
  @BuiltValueEnumConst(wireName: r'lunge')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum lunge = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_lunge;
  @BuiltValueEnumConst(wireName: r'leg_curl')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum legCurl = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_legCurl;
  @BuiltValueEnumConst(wireName: r'leg_extension')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum legExtension = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_legExtension;
  @BuiltValueEnumConst(wireName: r'calf_raise')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum calfRaise = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_calfRaise;
  @BuiltValueEnumConst(wireName: r'hip_thrust')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum hipThrust = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_hipThrust;
  @BuiltValueEnumConst(wireName: r'nordic_curl')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum nordicCurl = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_nordicCurl;
  @BuiltValueEnumConst(wireName: r'plank')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum plank = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_plank;
  @BuiltValueEnumConst(wireName: r'side_plank')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum sidePlank = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_sidePlank;
  @BuiltValueEnumConst(wireName: r'crunch')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum crunch = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_crunch;
  @BuiltValueEnumConst(wireName: r'hanging_leg_raise')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum hangingLegRaise = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_hangingLegRaise;
  @BuiltValueEnumConst(wireName: r'russian_twist')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum russianTwist = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_russianTwist;
  @BuiltValueEnumConst(wireName: r'running')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum running = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_running;
  @BuiltValueEnumConst(wireName: r'sprints')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum sprints = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_sprints;
  @BuiltValueEnumConst(wireName: r'walking')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum walking = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_walking;
  @BuiltValueEnumConst(wireName: r'cycling')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum cycling = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_cycling;
  @BuiltValueEnumConst(wireName: r'rowing_machine')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum rowingMachine = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_rowingMachine;
  @BuiltValueEnumConst(wireName: r'swimming')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum swimming = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_swimming;
  @BuiltValueEnumConst(wireName: r'jump_rope')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum jumpRope = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_jumpRope;
  @BuiltValueEnumConst(wireName: r'burpee')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum burpee = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_burpee;
  @BuiltValueEnumConst(wireName: r'box_jump')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum boxJump = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_boxJump;
  @BuiltValueEnumConst(wireName: r'kettlebell_swing')
  static const ExercisesAddFromCatalogRequestItemsInnerSlugEnum kettlebellSwing = _$exercisesAddFromCatalogRequestItemsInnerSlugEnum_kettlebellSwing;

  static Serializer<ExercisesAddFromCatalogRequestItemsInnerSlugEnum> get serializer => _$exercisesAddFromCatalogRequestItemsInnerSlugEnumSerializer;

  const ExercisesAddFromCatalogRequestItemsInnerSlugEnum._(String name): super(name);

  static BuiltSet<ExercisesAddFromCatalogRequestItemsInnerSlugEnum> get values => _$exercisesAddFromCatalogRequestItemsInnerSlugEnumValues;
  static ExercisesAddFromCatalogRequestItemsInnerSlugEnum valueOf(String name) => _$exercisesAddFromCatalogRequestItemsInnerSlugEnumValueOf(name);
}

