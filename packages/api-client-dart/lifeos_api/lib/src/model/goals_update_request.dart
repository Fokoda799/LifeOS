//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'goals_update_request.g.dart';

/// GoalsUpdateRequest
///
/// Properties:
/// * [name] 
/// * [icon] 
/// * [color] 
/// * [targetAmount] 
/// * [deadline] 
/// * [archived] 
@BuiltValue()
abstract class GoalsUpdateRequest implements Built<GoalsUpdateRequest, GoalsUpdateRequestBuilder> {
  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'icon')
  String? get icon;

  @BuiltValueField(wireName: r'color')
  GoalsUpdateRequestColorEnum? get color;
  // enum colorEnum {  teal,  blue,  indigo,  purple,  pink,  red,  orange,  amber,  green,  slate,  };

  @BuiltValueField(wireName: r'targetAmount')
  String? get targetAmount;

  @BuiltValueField(wireName: r'deadline')
  Date? get deadline;

  @BuiltValueField(wireName: r'archived')
  bool? get archived;

  GoalsUpdateRequest._();

  factory GoalsUpdateRequest([void updates(GoalsUpdateRequestBuilder b)]) = _$GoalsUpdateRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GoalsUpdateRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<GoalsUpdateRequest> get serializer => _$GoalsUpdateRequestSerializer();
}

class _$GoalsUpdateRequestSerializer implements PrimitiveSerializer<GoalsUpdateRequest> {
  @override
  final Iterable<Type> types = const [GoalsUpdateRequest, _$GoalsUpdateRequest];

  @override
  final String wireName = r'GoalsUpdateRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GoalsUpdateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
    if (object.icon != null) {
      yield r'icon';
      yield serializers.serialize(
        object.icon,
        specifiedType: const FullType(String),
      );
    }
    if (object.color != null) {
      yield r'color';
      yield serializers.serialize(
        object.color,
        specifiedType: const FullType(GoalsUpdateRequestColorEnum),
      );
    }
    if (object.targetAmount != null) {
      yield r'targetAmount';
      yield serializers.serialize(
        object.targetAmount,
        specifiedType: const FullType(String),
      );
    }
    if (object.deadline != null) {
      yield r'deadline';
      yield serializers.serialize(
        object.deadline,
        specifiedType: const FullType.nullable(Date),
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
    GoalsUpdateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GoalsUpdateRequestBuilder result,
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
            specifiedType: const FullType(GoalsUpdateRequestColorEnum),
          ) as GoalsUpdateRequestColorEnum;
          result.color = valueDes;
          break;
        case r'targetAmount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.targetAmount = valueDes;
          break;
        case r'deadline':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(Date),
          ) as Date?;
          if (valueDes == null) continue;
          result.deadline = valueDes;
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
  GoalsUpdateRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GoalsUpdateRequestBuilder();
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

class GoalsUpdateRequestColorEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'teal')
  static const GoalsUpdateRequestColorEnum teal = _$goalsUpdateRequestColorEnum_teal;
  @BuiltValueEnumConst(wireName: r'blue')
  static const GoalsUpdateRequestColorEnum blue = _$goalsUpdateRequestColorEnum_blue;
  @BuiltValueEnumConst(wireName: r'indigo')
  static const GoalsUpdateRequestColorEnum indigo = _$goalsUpdateRequestColorEnum_indigo;
  @BuiltValueEnumConst(wireName: r'purple')
  static const GoalsUpdateRequestColorEnum purple = _$goalsUpdateRequestColorEnum_purple;
  @BuiltValueEnumConst(wireName: r'pink')
  static const GoalsUpdateRequestColorEnum pink = _$goalsUpdateRequestColorEnum_pink;
  @BuiltValueEnumConst(wireName: r'red')
  static const GoalsUpdateRequestColorEnum red = _$goalsUpdateRequestColorEnum_red;
  @BuiltValueEnumConst(wireName: r'orange')
  static const GoalsUpdateRequestColorEnum orange = _$goalsUpdateRequestColorEnum_orange;
  @BuiltValueEnumConst(wireName: r'amber')
  static const GoalsUpdateRequestColorEnum amber = _$goalsUpdateRequestColorEnum_amber;
  @BuiltValueEnumConst(wireName: r'green')
  static const GoalsUpdateRequestColorEnum green = _$goalsUpdateRequestColorEnum_green;
  @BuiltValueEnumConst(wireName: r'slate')
  static const GoalsUpdateRequestColorEnum slate = _$goalsUpdateRequestColorEnum_slate;

  static Serializer<GoalsUpdateRequestColorEnum> get serializer => _$goalsUpdateRequestColorEnumSerializer;

  const GoalsUpdateRequestColorEnum._(String name): super(name);

  static BuiltSet<GoalsUpdateRequestColorEnum> get values => _$goalsUpdateRequestColorEnumValues;
  static GoalsUpdateRequestColorEnum valueOf(String name) => _$goalsUpdateRequestColorEnumValueOf(name);
}

