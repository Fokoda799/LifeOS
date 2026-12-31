//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'habits_update_request.g.dart';

/// HabitsUpdateRequest
///
/// Properties:
/// * [name] 
/// * [color] 
/// * [days] 
@BuiltValue()
abstract class HabitsUpdateRequest implements Built<HabitsUpdateRequest, HabitsUpdateRequestBuilder> {
  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'color')
  HabitsUpdateRequestColorEnum? get color;
  // enum colorEnum {  teal,  blue,  indigo,  purple,  pink,  red,  orange,  amber,  green,  slate,  };

  @BuiltValueField(wireName: r'days')
  BuiltList<int>? get days;

  HabitsUpdateRequest._();

  factory HabitsUpdateRequest([void updates(HabitsUpdateRequestBuilder b)]) = _$HabitsUpdateRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(HabitsUpdateRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<HabitsUpdateRequest> get serializer => _$HabitsUpdateRequestSerializer();
}

class _$HabitsUpdateRequestSerializer implements PrimitiveSerializer<HabitsUpdateRequest> {
  @override
  final Iterable<Type> types = const [HabitsUpdateRequest, _$HabitsUpdateRequest];

  @override
  final String wireName = r'HabitsUpdateRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    HabitsUpdateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
    if (object.color != null) {
      yield r'color';
      yield serializers.serialize(
        object.color,
        specifiedType: const FullType(HabitsUpdateRequestColorEnum),
      );
    }
    if (object.days != null) {
      yield r'days';
      yield serializers.serialize(
        object.days,
        specifiedType: const FullType(BuiltList, [FullType(int)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    HabitsUpdateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required HabitsUpdateRequestBuilder result,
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
        case r'color':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(HabitsUpdateRequestColorEnum),
          ) as HabitsUpdateRequestColorEnum;
          result.color = valueDes;
          break;
        case r'days':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(int)]),
          ) as BuiltList<int>;
          result.days.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  HabitsUpdateRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = HabitsUpdateRequestBuilder();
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

class HabitsUpdateRequestColorEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'teal')
  static const HabitsUpdateRequestColorEnum teal = _$habitsUpdateRequestColorEnum_teal;
  @BuiltValueEnumConst(wireName: r'blue')
  static const HabitsUpdateRequestColorEnum blue = _$habitsUpdateRequestColorEnum_blue;
  @BuiltValueEnumConst(wireName: r'indigo')
  static const HabitsUpdateRequestColorEnum indigo = _$habitsUpdateRequestColorEnum_indigo;
  @BuiltValueEnumConst(wireName: r'purple')
  static const HabitsUpdateRequestColorEnum purple = _$habitsUpdateRequestColorEnum_purple;
  @BuiltValueEnumConst(wireName: r'pink')
  static const HabitsUpdateRequestColorEnum pink = _$habitsUpdateRequestColorEnum_pink;
  @BuiltValueEnumConst(wireName: r'red')
  static const HabitsUpdateRequestColorEnum red = _$habitsUpdateRequestColorEnum_red;
  @BuiltValueEnumConst(wireName: r'orange')
  static const HabitsUpdateRequestColorEnum orange = _$habitsUpdateRequestColorEnum_orange;
  @BuiltValueEnumConst(wireName: r'amber')
  static const HabitsUpdateRequestColorEnum amber = _$habitsUpdateRequestColorEnum_amber;
  @BuiltValueEnumConst(wireName: r'green')
  static const HabitsUpdateRequestColorEnum green = _$habitsUpdateRequestColorEnum_green;
  @BuiltValueEnumConst(wireName: r'slate')
  static const HabitsUpdateRequestColorEnum slate = _$habitsUpdateRequestColorEnum_slate;

  static Serializer<HabitsUpdateRequestColorEnum> get serializer => _$habitsUpdateRequestColorEnumSerializer;

  const HabitsUpdateRequestColorEnum._(String name): super(name);

  static BuiltSet<HabitsUpdateRequestColorEnum> get values => _$habitsUpdateRequestColorEnumValues;
  static HabitsUpdateRequestColorEnum valueOf(String name) => _$habitsUpdateRequestColorEnumValueOf(name);
}

