//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'habits_create_request.g.dart';

/// HabitsCreateRequest
///
/// Properties:
/// * [name] 
/// * [color] 
/// * [days] 
@BuiltValue()
abstract class HabitsCreateRequest implements Built<HabitsCreateRequest, HabitsCreateRequestBuilder> {
  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'color')
  HabitsCreateRequestColorEnum? get color;
  // enum colorEnum {  teal,  blue,  indigo,  purple,  pink,  red,  orange,  amber,  green,  slate,  };

  @BuiltValueField(wireName: r'days')
  BuiltList<int>? get days;

  HabitsCreateRequest._();

  factory HabitsCreateRequest([void updates(HabitsCreateRequestBuilder b)]) = _$HabitsCreateRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(HabitsCreateRequestBuilder b) => b
      ..color = const HabitsCreateRequestColorEnum._('green')
      ..days = ListBuilder();

  @BuiltValueSerializer(custom: true)
  static Serializer<HabitsCreateRequest> get serializer => _$HabitsCreateRequestSerializer();
}

class _$HabitsCreateRequestSerializer implements PrimitiveSerializer<HabitsCreateRequest> {
  @override
  final Iterable<Type> types = const [HabitsCreateRequest, _$HabitsCreateRequest];

  @override
  final String wireName = r'HabitsCreateRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    HabitsCreateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    if (object.color != null) {
      yield r'color';
      yield serializers.serialize(
        object.color,
        specifiedType: const FullType(HabitsCreateRequestColorEnum),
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
    HabitsCreateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required HabitsCreateRequestBuilder result,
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
            specifiedType: const FullType(HabitsCreateRequestColorEnum),
          ) as HabitsCreateRequestColorEnum;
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
  HabitsCreateRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = HabitsCreateRequestBuilder();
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

class HabitsCreateRequestColorEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'teal')
  static const HabitsCreateRequestColorEnum teal = _$habitsCreateRequestColorEnum_teal;
  @BuiltValueEnumConst(wireName: r'blue')
  static const HabitsCreateRequestColorEnum blue = _$habitsCreateRequestColorEnum_blue;
  @BuiltValueEnumConst(wireName: r'indigo')
  static const HabitsCreateRequestColorEnum indigo = _$habitsCreateRequestColorEnum_indigo;
  @BuiltValueEnumConst(wireName: r'purple')
  static const HabitsCreateRequestColorEnum purple = _$habitsCreateRequestColorEnum_purple;
  @BuiltValueEnumConst(wireName: r'pink')
  static const HabitsCreateRequestColorEnum pink = _$habitsCreateRequestColorEnum_pink;
  @BuiltValueEnumConst(wireName: r'red')
  static const HabitsCreateRequestColorEnum red = _$habitsCreateRequestColorEnum_red;
  @BuiltValueEnumConst(wireName: r'orange')
  static const HabitsCreateRequestColorEnum orange = _$habitsCreateRequestColorEnum_orange;
  @BuiltValueEnumConst(wireName: r'amber')
  static const HabitsCreateRequestColorEnum amber = _$habitsCreateRequestColorEnum_amber;
  @BuiltValueEnumConst(wireName: r'green')
  static const HabitsCreateRequestColorEnum green = _$habitsCreateRequestColorEnum_green;
  @BuiltValueEnumConst(wireName: r'slate')
  static const HabitsCreateRequestColorEnum slate = _$habitsCreateRequestColorEnum_slate;

  static Serializer<HabitsCreateRequestColorEnum> get serializer => _$habitsCreateRequestColorEnumSerializer;

  const HabitsCreateRequestColorEnum._(String name): super(name);

  static BuiltSet<HabitsCreateRequestColorEnum> get values => _$habitsCreateRequestColorEnumValues;
  static HabitsCreateRequestColorEnum valueOf(String name) => _$habitsCreateRequestColorEnumValueOf(name);
}

