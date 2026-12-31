//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'goals_list200_response_goals_inner.g.dart';

/// GoalsList200ResponseGoalsInner
///
/// Properties:
/// * [id] 
/// * [name] 
/// * [icon] 
/// * [color] 
/// * [currency] 
/// * [targetAmount] 
/// * [saved] 
/// * [deadline] 
/// * [archivedAt] 
/// * [createdAt] 
@BuiltValue()
abstract class GoalsList200ResponseGoalsInner implements Built<GoalsList200ResponseGoalsInner, GoalsList200ResponseGoalsInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'icon')
  String get icon;

  @BuiltValueField(wireName: r'color')
  GoalsList200ResponseGoalsInnerColorEnum get color;
  // enum colorEnum {  teal,  blue,  indigo,  purple,  pink,  red,  orange,  amber,  green,  slate,  };

  @BuiltValueField(wireName: r'currency')
  String get currency;

  @BuiltValueField(wireName: r'targetAmount')
  String get targetAmount;

  @BuiltValueField(wireName: r'saved')
  String get saved;

  @BuiltValueField(wireName: r'deadline')
  Date? get deadline;

  @BuiltValueField(wireName: r'archivedAt')
  DateTime? get archivedAt;

  @BuiltValueField(wireName: r'createdAt')
  DateTime get createdAt;

  GoalsList200ResponseGoalsInner._();

  factory GoalsList200ResponseGoalsInner([void updates(GoalsList200ResponseGoalsInnerBuilder b)]) = _$GoalsList200ResponseGoalsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GoalsList200ResponseGoalsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<GoalsList200ResponseGoalsInner> get serializer => _$GoalsList200ResponseGoalsInnerSerializer();
}

class _$GoalsList200ResponseGoalsInnerSerializer implements PrimitiveSerializer<GoalsList200ResponseGoalsInner> {
  @override
  final Iterable<Type> types = const [GoalsList200ResponseGoalsInner, _$GoalsList200ResponseGoalsInner];

  @override
  final String wireName = r'GoalsList200ResponseGoalsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GoalsList200ResponseGoalsInner object, {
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
    yield r'icon';
    yield serializers.serialize(
      object.icon,
      specifiedType: const FullType(String),
    );
    yield r'color';
    yield serializers.serialize(
      object.color,
      specifiedType: const FullType(GoalsList200ResponseGoalsInnerColorEnum),
    );
    yield r'currency';
    yield serializers.serialize(
      object.currency,
      specifiedType: const FullType(String),
    );
    yield r'targetAmount';
    yield serializers.serialize(
      object.targetAmount,
      specifiedType: const FullType(String),
    );
    yield r'saved';
    yield serializers.serialize(
      object.saved,
      specifiedType: const FullType(String),
    );
    yield r'deadline';
    yield object.deadline == null ? null : serializers.serialize(
      object.deadline,
      specifiedType: const FullType.nullable(Date),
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
    GoalsList200ResponseGoalsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GoalsList200ResponseGoalsInnerBuilder result,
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
        case r'icon':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.icon = valueDes;
          break;
        case r'color':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(GoalsList200ResponseGoalsInnerColorEnum),
          ) as GoalsList200ResponseGoalsInnerColorEnum;
          result.color = valueDes;
          break;
        case r'currency':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.currency = valueDes;
          break;
        case r'targetAmount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.targetAmount = valueDes;
          break;
        case r'saved':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.saved = valueDes;
          break;
        case r'deadline':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(Date),
          ) as Date?;
          if (valueDes == null) continue;
          result.deadline = valueDes;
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
  GoalsList200ResponseGoalsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GoalsList200ResponseGoalsInnerBuilder();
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

class GoalsList200ResponseGoalsInnerColorEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'teal')
  static const GoalsList200ResponseGoalsInnerColorEnum teal = _$goalsList200ResponseGoalsInnerColorEnum_teal;
  @BuiltValueEnumConst(wireName: r'blue')
  static const GoalsList200ResponseGoalsInnerColorEnum blue = _$goalsList200ResponseGoalsInnerColorEnum_blue;
  @BuiltValueEnumConst(wireName: r'indigo')
  static const GoalsList200ResponseGoalsInnerColorEnum indigo = _$goalsList200ResponseGoalsInnerColorEnum_indigo;
  @BuiltValueEnumConst(wireName: r'purple')
  static const GoalsList200ResponseGoalsInnerColorEnum purple = _$goalsList200ResponseGoalsInnerColorEnum_purple;
  @BuiltValueEnumConst(wireName: r'pink')
  static const GoalsList200ResponseGoalsInnerColorEnum pink = _$goalsList200ResponseGoalsInnerColorEnum_pink;
  @BuiltValueEnumConst(wireName: r'red')
  static const GoalsList200ResponseGoalsInnerColorEnum red = _$goalsList200ResponseGoalsInnerColorEnum_red;
  @BuiltValueEnumConst(wireName: r'orange')
  static const GoalsList200ResponseGoalsInnerColorEnum orange = _$goalsList200ResponseGoalsInnerColorEnum_orange;
  @BuiltValueEnumConst(wireName: r'amber')
  static const GoalsList200ResponseGoalsInnerColorEnum amber = _$goalsList200ResponseGoalsInnerColorEnum_amber;
  @BuiltValueEnumConst(wireName: r'green')
  static const GoalsList200ResponseGoalsInnerColorEnum green = _$goalsList200ResponseGoalsInnerColorEnum_green;
  @BuiltValueEnumConst(wireName: r'slate')
  static const GoalsList200ResponseGoalsInnerColorEnum slate = _$goalsList200ResponseGoalsInnerColorEnum_slate;

  static Serializer<GoalsList200ResponseGoalsInnerColorEnum> get serializer => _$goalsList200ResponseGoalsInnerColorEnumSerializer;

  const GoalsList200ResponseGoalsInnerColorEnum._(String name): super(name);

  static BuiltSet<GoalsList200ResponseGoalsInnerColorEnum> get values => _$goalsList200ResponseGoalsInnerColorEnumValues;
  static GoalsList200ResponseGoalsInnerColorEnum valueOf(String name) => _$goalsList200ResponseGoalsInnerColorEnumValueOf(name);
}

