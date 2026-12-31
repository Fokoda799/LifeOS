//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'labels_list200_response_labels_inner.g.dart';

/// LabelsList200ResponseLabelsInner
///
/// Properties:
/// * [id] 
/// * [name] 
/// * [color] 
/// * [createdAt] 
@BuiltValue()
abstract class LabelsList200ResponseLabelsInner implements Built<LabelsList200ResponseLabelsInner, LabelsList200ResponseLabelsInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'color')
  LabelsList200ResponseLabelsInnerColorEnum get color;
  // enum colorEnum {  teal,  blue,  indigo,  purple,  pink,  red,  orange,  amber,  green,  slate,  };

  @BuiltValueField(wireName: r'createdAt')
  DateTime get createdAt;

  LabelsList200ResponseLabelsInner._();

  factory LabelsList200ResponseLabelsInner([void updates(LabelsList200ResponseLabelsInnerBuilder b)]) = _$LabelsList200ResponseLabelsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LabelsList200ResponseLabelsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LabelsList200ResponseLabelsInner> get serializer => _$LabelsList200ResponseLabelsInnerSerializer();
}

class _$LabelsList200ResponseLabelsInnerSerializer implements PrimitiveSerializer<LabelsList200ResponseLabelsInner> {
  @override
  final Iterable<Type> types = const [LabelsList200ResponseLabelsInner, _$LabelsList200ResponseLabelsInner];

  @override
  final String wireName = r'LabelsList200ResponseLabelsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LabelsList200ResponseLabelsInner object, {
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
      specifiedType: const FullType(LabelsList200ResponseLabelsInnerColorEnum),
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
    LabelsList200ResponseLabelsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LabelsList200ResponseLabelsInnerBuilder result,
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
            specifiedType: const FullType(LabelsList200ResponseLabelsInnerColorEnum),
          ) as LabelsList200ResponseLabelsInnerColorEnum;
          result.color = valueDes;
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
  LabelsList200ResponseLabelsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LabelsList200ResponseLabelsInnerBuilder();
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

class LabelsList200ResponseLabelsInnerColorEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'teal')
  static const LabelsList200ResponseLabelsInnerColorEnum teal = _$labelsList200ResponseLabelsInnerColorEnum_teal;
  @BuiltValueEnumConst(wireName: r'blue')
  static const LabelsList200ResponseLabelsInnerColorEnum blue = _$labelsList200ResponseLabelsInnerColorEnum_blue;
  @BuiltValueEnumConst(wireName: r'indigo')
  static const LabelsList200ResponseLabelsInnerColorEnum indigo = _$labelsList200ResponseLabelsInnerColorEnum_indigo;
  @BuiltValueEnumConst(wireName: r'purple')
  static const LabelsList200ResponseLabelsInnerColorEnum purple = _$labelsList200ResponseLabelsInnerColorEnum_purple;
  @BuiltValueEnumConst(wireName: r'pink')
  static const LabelsList200ResponseLabelsInnerColorEnum pink = _$labelsList200ResponseLabelsInnerColorEnum_pink;
  @BuiltValueEnumConst(wireName: r'red')
  static const LabelsList200ResponseLabelsInnerColorEnum red = _$labelsList200ResponseLabelsInnerColorEnum_red;
  @BuiltValueEnumConst(wireName: r'orange')
  static const LabelsList200ResponseLabelsInnerColorEnum orange = _$labelsList200ResponseLabelsInnerColorEnum_orange;
  @BuiltValueEnumConst(wireName: r'amber')
  static const LabelsList200ResponseLabelsInnerColorEnum amber = _$labelsList200ResponseLabelsInnerColorEnum_amber;
  @BuiltValueEnumConst(wireName: r'green')
  static const LabelsList200ResponseLabelsInnerColorEnum green = _$labelsList200ResponseLabelsInnerColorEnum_green;
  @BuiltValueEnumConst(wireName: r'slate')
  static const LabelsList200ResponseLabelsInnerColorEnum slate = _$labelsList200ResponseLabelsInnerColorEnum_slate;

  static Serializer<LabelsList200ResponseLabelsInnerColorEnum> get serializer => _$labelsList200ResponseLabelsInnerColorEnumSerializer;

  const LabelsList200ResponseLabelsInnerColorEnum._(String name): super(name);

  static BuiltSet<LabelsList200ResponseLabelsInnerColorEnum> get values => _$labelsList200ResponseLabelsInnerColorEnumValues;
  static LabelsList200ResponseLabelsInnerColorEnum valueOf(String name) => _$labelsList200ResponseLabelsInnerColorEnumValueOf(name);
}

