//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'goals_create_request.g.dart';

/// GoalsCreateRequest
///
/// Properties:
/// * [name] 
/// * [icon] 
/// * [color] 
/// * [currency] - Defaults to the user's currency
/// * [targetAmount] 
/// * [deadline] 
@BuiltValue()
abstract class GoalsCreateRequest implements Built<GoalsCreateRequest, GoalsCreateRequestBuilder> {
  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'icon')
  String? get icon;

  @BuiltValueField(wireName: r'color')
  GoalsCreateRequestColorEnum? get color;
  // enum colorEnum {  teal,  blue,  indigo,  purple,  pink,  red,  orange,  amber,  green,  slate,  };

  /// Defaults to the user's currency
  @BuiltValueField(wireName: r'currency')
  String? get currency;

  @BuiltValueField(wireName: r'targetAmount')
  String get targetAmount;

  @BuiltValueField(wireName: r'deadline')
  Date? get deadline;

  GoalsCreateRequest._();

  factory GoalsCreateRequest([void updates(GoalsCreateRequestBuilder b)]) = _$GoalsCreateRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GoalsCreateRequestBuilder b) => b
      ..icon = 'wallet'
      ..color = const GoalsCreateRequestColorEnum._('teal');

  @BuiltValueSerializer(custom: true)
  static Serializer<GoalsCreateRequest> get serializer => _$GoalsCreateRequestSerializer();
}

class _$GoalsCreateRequestSerializer implements PrimitiveSerializer<GoalsCreateRequest> {
  @override
  final Iterable<Type> types = const [GoalsCreateRequest, _$GoalsCreateRequest];

  @override
  final String wireName = r'GoalsCreateRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GoalsCreateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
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
        specifiedType: const FullType(GoalsCreateRequestColorEnum),
      );
    }
    if (object.currency != null) {
      yield r'currency';
      yield serializers.serialize(
        object.currency,
        specifiedType: const FullType(String),
      );
    }
    yield r'targetAmount';
    yield serializers.serialize(
      object.targetAmount,
      specifiedType: const FullType(String),
    );
    if (object.deadline != null) {
      yield r'deadline';
      yield serializers.serialize(
        object.deadline,
        specifiedType: const FullType(Date),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    GoalsCreateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GoalsCreateRequestBuilder result,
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
            specifiedType: const FullType(GoalsCreateRequestColorEnum),
          ) as GoalsCreateRequestColorEnum;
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
        case r'deadline':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Date),
          ) as Date;
          result.deadline = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  GoalsCreateRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GoalsCreateRequestBuilder();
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

class GoalsCreateRequestColorEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'teal')
  static const GoalsCreateRequestColorEnum teal = _$goalsCreateRequestColorEnum_teal;
  @BuiltValueEnumConst(wireName: r'blue')
  static const GoalsCreateRequestColorEnum blue = _$goalsCreateRequestColorEnum_blue;
  @BuiltValueEnumConst(wireName: r'indigo')
  static const GoalsCreateRequestColorEnum indigo = _$goalsCreateRequestColorEnum_indigo;
  @BuiltValueEnumConst(wireName: r'purple')
  static const GoalsCreateRequestColorEnum purple = _$goalsCreateRequestColorEnum_purple;
  @BuiltValueEnumConst(wireName: r'pink')
  static const GoalsCreateRequestColorEnum pink = _$goalsCreateRequestColorEnum_pink;
  @BuiltValueEnumConst(wireName: r'red')
  static const GoalsCreateRequestColorEnum red = _$goalsCreateRequestColorEnum_red;
  @BuiltValueEnumConst(wireName: r'orange')
  static const GoalsCreateRequestColorEnum orange = _$goalsCreateRequestColorEnum_orange;
  @BuiltValueEnumConst(wireName: r'amber')
  static const GoalsCreateRequestColorEnum amber = _$goalsCreateRequestColorEnum_amber;
  @BuiltValueEnumConst(wireName: r'green')
  static const GoalsCreateRequestColorEnum green = _$goalsCreateRequestColorEnum_green;
  @BuiltValueEnumConst(wireName: r'slate')
  static const GoalsCreateRequestColorEnum slate = _$goalsCreateRequestColorEnum_slate;

  static Serializer<GoalsCreateRequestColorEnum> get serializer => _$goalsCreateRequestColorEnumSerializer;

  const GoalsCreateRequestColorEnum._(String name): super(name);

  static BuiltSet<GoalsCreateRequestColorEnum> get values => _$goalsCreateRequestColorEnumValues;
  static GoalsCreateRequestColorEnum valueOf(String name) => _$goalsCreateRequestColorEnumValueOf(name);
}

