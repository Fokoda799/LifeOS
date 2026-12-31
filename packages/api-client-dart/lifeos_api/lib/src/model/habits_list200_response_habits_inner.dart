//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'habits_list200_response_habits_inner.g.dart';

/// HabitsList200ResponseHabitsInner
///
/// Properties:
/// * [id] 
/// * [name] 
/// * [color] 
/// * [days] 
/// * [streak] 
/// * [bestStreak] 
/// * [doneToday] 
/// * [recentDone] 
/// * [createdAt] 
@BuiltValue()
abstract class HabitsList200ResponseHabitsInner implements Built<HabitsList200ResponseHabitsInner, HabitsList200ResponseHabitsInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'color')
  HabitsList200ResponseHabitsInnerColorEnum get color;
  // enum colorEnum {  teal,  blue,  indigo,  purple,  pink,  red,  orange,  amber,  green,  slate,  };

  @BuiltValueField(wireName: r'days')
  BuiltList<int> get days;

  @BuiltValueField(wireName: r'streak')
  int get streak;

  @BuiltValueField(wireName: r'bestStreak')
  int get bestStreak;

  @BuiltValueField(wireName: r'doneToday')
  bool get doneToday;

  @BuiltValueField(wireName: r'recentDone')
  BuiltList<Date> get recentDone;

  @BuiltValueField(wireName: r'createdAt')
  DateTime get createdAt;

  HabitsList200ResponseHabitsInner._();

  factory HabitsList200ResponseHabitsInner([void updates(HabitsList200ResponseHabitsInnerBuilder b)]) = _$HabitsList200ResponseHabitsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(HabitsList200ResponseHabitsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<HabitsList200ResponseHabitsInner> get serializer => _$HabitsList200ResponseHabitsInnerSerializer();
}

class _$HabitsList200ResponseHabitsInnerSerializer implements PrimitiveSerializer<HabitsList200ResponseHabitsInner> {
  @override
  final Iterable<Type> types = const [HabitsList200ResponseHabitsInner, _$HabitsList200ResponseHabitsInner];

  @override
  final String wireName = r'HabitsList200ResponseHabitsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    HabitsList200ResponseHabitsInner object, {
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
    yield r'color';
    yield serializers.serialize(
      object.color,
      specifiedType: const FullType(HabitsList200ResponseHabitsInnerColorEnum),
    );
    yield r'days';
    yield serializers.serialize(
      object.days,
      specifiedType: const FullType(BuiltList, [FullType(int)]),
    );
    yield r'streak';
    yield serializers.serialize(
      object.streak,
      specifiedType: const FullType(int),
    );
    yield r'bestStreak';
    yield serializers.serialize(
      object.bestStreak,
      specifiedType: const FullType(int),
    );
    yield r'doneToday';
    yield serializers.serialize(
      object.doneToday,
      specifiedType: const FullType(bool),
    );
    yield r'recentDone';
    yield serializers.serialize(
      object.recentDone,
      specifiedType: const FullType(BuiltList, [FullType(Date)]),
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
    HabitsList200ResponseHabitsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required HabitsList200ResponseHabitsInnerBuilder result,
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
        case r'color':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(HabitsList200ResponseHabitsInnerColorEnum),
          ) as HabitsList200ResponseHabitsInnerColorEnum;
          result.color = valueDes;
          break;
        case r'days':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(int)]),
          ) as BuiltList<int>;
          result.days.replace(valueDes);
          break;
        case r'streak':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.streak = valueDes;
          break;
        case r'bestStreak':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.bestStreak = valueDes;
          break;
        case r'doneToday':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.doneToday = valueDes;
          break;
        case r'recentDone':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(Date)]),
          ) as BuiltList<Date>;
          result.recentDone.replace(valueDes);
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
  HabitsList200ResponseHabitsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = HabitsList200ResponseHabitsInnerBuilder();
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

class HabitsList200ResponseHabitsInnerColorEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'teal')
  static const HabitsList200ResponseHabitsInnerColorEnum teal = _$habitsList200ResponseHabitsInnerColorEnum_teal;
  @BuiltValueEnumConst(wireName: r'blue')
  static const HabitsList200ResponseHabitsInnerColorEnum blue = _$habitsList200ResponseHabitsInnerColorEnum_blue;
  @BuiltValueEnumConst(wireName: r'indigo')
  static const HabitsList200ResponseHabitsInnerColorEnum indigo = _$habitsList200ResponseHabitsInnerColorEnum_indigo;
  @BuiltValueEnumConst(wireName: r'purple')
  static const HabitsList200ResponseHabitsInnerColorEnum purple = _$habitsList200ResponseHabitsInnerColorEnum_purple;
  @BuiltValueEnumConst(wireName: r'pink')
  static const HabitsList200ResponseHabitsInnerColorEnum pink = _$habitsList200ResponseHabitsInnerColorEnum_pink;
  @BuiltValueEnumConst(wireName: r'red')
  static const HabitsList200ResponseHabitsInnerColorEnum red = _$habitsList200ResponseHabitsInnerColorEnum_red;
  @BuiltValueEnumConst(wireName: r'orange')
  static const HabitsList200ResponseHabitsInnerColorEnum orange = _$habitsList200ResponseHabitsInnerColorEnum_orange;
  @BuiltValueEnumConst(wireName: r'amber')
  static const HabitsList200ResponseHabitsInnerColorEnum amber = _$habitsList200ResponseHabitsInnerColorEnum_amber;
  @BuiltValueEnumConst(wireName: r'green')
  static const HabitsList200ResponseHabitsInnerColorEnum green = _$habitsList200ResponseHabitsInnerColorEnum_green;
  @BuiltValueEnumConst(wireName: r'slate')
  static const HabitsList200ResponseHabitsInnerColorEnum slate = _$habitsList200ResponseHabitsInnerColorEnum_slate;

  static Serializer<HabitsList200ResponseHabitsInnerColorEnum> get serializer => _$habitsList200ResponseHabitsInnerColorEnumSerializer;

  const HabitsList200ResponseHabitsInnerColorEnum._(String name): super(name);

  static BuiltSet<HabitsList200ResponseHabitsInnerColorEnum> get values => _$habitsList200ResponseHabitsInnerColorEnumValues;
  static HabitsList200ResponseHabitsInnerColorEnum valueOf(String name) => _$habitsList200ResponseHabitsInnerColorEnumValueOf(name);
}

