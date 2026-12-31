//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'labels_create_request.g.dart';

/// LabelsCreateRequest
///
/// Properties:
/// * [name] 
/// * [color] 
@BuiltValue()
abstract class LabelsCreateRequest implements Built<LabelsCreateRequest, LabelsCreateRequestBuilder> {
  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'color')
  LabelsCreateRequestColorEnum? get color;
  // enum colorEnum {  teal,  blue,  indigo,  purple,  pink,  red,  orange,  amber,  green,  slate,  };

  LabelsCreateRequest._();

  factory LabelsCreateRequest([void updates(LabelsCreateRequestBuilder b)]) = _$LabelsCreateRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LabelsCreateRequestBuilder b) => b
      ..color = const LabelsCreateRequestColorEnum._('slate');

  @BuiltValueSerializer(custom: true)
  static Serializer<LabelsCreateRequest> get serializer => _$LabelsCreateRequestSerializer();
}

class _$LabelsCreateRequestSerializer implements PrimitiveSerializer<LabelsCreateRequest> {
  @override
  final Iterable<Type> types = const [LabelsCreateRequest, _$LabelsCreateRequest];

  @override
  final String wireName = r'LabelsCreateRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LabelsCreateRequest object, {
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
        specifiedType: const FullType(LabelsCreateRequestColorEnum),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    LabelsCreateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LabelsCreateRequestBuilder result,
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
            specifiedType: const FullType(LabelsCreateRequestColorEnum),
          ) as LabelsCreateRequestColorEnum;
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
  LabelsCreateRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LabelsCreateRequestBuilder();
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

class LabelsCreateRequestColorEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'teal')
  static const LabelsCreateRequestColorEnum teal = _$labelsCreateRequestColorEnum_teal;
  @BuiltValueEnumConst(wireName: r'blue')
  static const LabelsCreateRequestColorEnum blue = _$labelsCreateRequestColorEnum_blue;
  @BuiltValueEnumConst(wireName: r'indigo')
  static const LabelsCreateRequestColorEnum indigo = _$labelsCreateRequestColorEnum_indigo;
  @BuiltValueEnumConst(wireName: r'purple')
  static const LabelsCreateRequestColorEnum purple = _$labelsCreateRequestColorEnum_purple;
  @BuiltValueEnumConst(wireName: r'pink')
  static const LabelsCreateRequestColorEnum pink = _$labelsCreateRequestColorEnum_pink;
  @BuiltValueEnumConst(wireName: r'red')
  static const LabelsCreateRequestColorEnum red = _$labelsCreateRequestColorEnum_red;
  @BuiltValueEnumConst(wireName: r'orange')
  static const LabelsCreateRequestColorEnum orange = _$labelsCreateRequestColorEnum_orange;
  @BuiltValueEnumConst(wireName: r'amber')
  static const LabelsCreateRequestColorEnum amber = _$labelsCreateRequestColorEnum_amber;
  @BuiltValueEnumConst(wireName: r'green')
  static const LabelsCreateRequestColorEnum green = _$labelsCreateRequestColorEnum_green;
  @BuiltValueEnumConst(wireName: r'slate')
  static const LabelsCreateRequestColorEnum slate = _$labelsCreateRequestColorEnum_slate;

  static Serializer<LabelsCreateRequestColorEnum> get serializer => _$labelsCreateRequestColorEnumSerializer;

  const LabelsCreateRequestColorEnum._(String name): super(name);

  static BuiltSet<LabelsCreateRequestColorEnum> get values => _$labelsCreateRequestColorEnumValues;
  static LabelsCreateRequestColorEnum valueOf(String name) => _$labelsCreateRequestColorEnumValueOf(name);
}

