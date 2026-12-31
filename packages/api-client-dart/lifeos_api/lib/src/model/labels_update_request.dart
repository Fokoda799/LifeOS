//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'labels_update_request.g.dart';

/// LabelsUpdateRequest
///
/// Properties:
/// * [name] 
/// * [color] 
@BuiltValue()
abstract class LabelsUpdateRequest implements Built<LabelsUpdateRequest, LabelsUpdateRequestBuilder> {
  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'color')
  LabelsUpdateRequestColorEnum? get color;
  // enum colorEnum {  teal,  blue,  indigo,  purple,  pink,  red,  orange,  amber,  green,  slate,  };

  LabelsUpdateRequest._();

  factory LabelsUpdateRequest([void updates(LabelsUpdateRequestBuilder b)]) = _$LabelsUpdateRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LabelsUpdateRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LabelsUpdateRequest> get serializer => _$LabelsUpdateRequestSerializer();
}

class _$LabelsUpdateRequestSerializer implements PrimitiveSerializer<LabelsUpdateRequest> {
  @override
  final Iterable<Type> types = const [LabelsUpdateRequest, _$LabelsUpdateRequest];

  @override
  final String wireName = r'LabelsUpdateRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LabelsUpdateRequest object, {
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
        specifiedType: const FullType(LabelsUpdateRequestColorEnum),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    LabelsUpdateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LabelsUpdateRequestBuilder result,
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
            specifiedType: const FullType(LabelsUpdateRequestColorEnum),
          ) as LabelsUpdateRequestColorEnum;
          result.color = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LabelsUpdateRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LabelsUpdateRequestBuilder();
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

class LabelsUpdateRequestColorEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'teal')
  static const LabelsUpdateRequestColorEnum teal = _$labelsUpdateRequestColorEnum_teal;
  @BuiltValueEnumConst(wireName: r'blue')
  static const LabelsUpdateRequestColorEnum blue = _$labelsUpdateRequestColorEnum_blue;
  @BuiltValueEnumConst(wireName: r'indigo')
  static const LabelsUpdateRequestColorEnum indigo = _$labelsUpdateRequestColorEnum_indigo;
  @BuiltValueEnumConst(wireName: r'purple')
  static const LabelsUpdateRequestColorEnum purple = _$labelsUpdateRequestColorEnum_purple;
  @BuiltValueEnumConst(wireName: r'pink')
  static const LabelsUpdateRequestColorEnum pink = _$labelsUpdateRequestColorEnum_pink;
  @BuiltValueEnumConst(wireName: r'red')
  static const LabelsUpdateRequestColorEnum red = _$labelsUpdateRequestColorEnum_red;
  @BuiltValueEnumConst(wireName: r'orange')
  static const LabelsUpdateRequestColorEnum orange = _$labelsUpdateRequestColorEnum_orange;
  @BuiltValueEnumConst(wireName: r'amber')
  static const LabelsUpdateRequestColorEnum amber = _$labelsUpdateRequestColorEnum_amber;
  @BuiltValueEnumConst(wireName: r'green')
  static const LabelsUpdateRequestColorEnum green = _$labelsUpdateRequestColorEnum_green;
  @BuiltValueEnumConst(wireName: r'slate')
  static const LabelsUpdateRequestColorEnum slate = _$labelsUpdateRequestColorEnum_slate;

  static Serializer<LabelsUpdateRequestColorEnum> get serializer => _$labelsUpdateRequestColorEnumSerializer;

  const LabelsUpdateRequestColorEnum._(String name): super(name);

  static BuiltSet<LabelsUpdateRequestColorEnum> get values => _$labelsUpdateRequestColorEnumValues;
  static LabelsUpdateRequestColorEnum valueOf(String name) => _$labelsUpdateRequestColorEnumValueOf(name);
}

