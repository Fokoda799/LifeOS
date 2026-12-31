//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/labels_list200_response_labels_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'labels_list200_response.g.dart';

/// LabelsList200Response
///
/// Properties:
/// * [labels] 
@BuiltValue()
abstract class LabelsList200Response implements Built<LabelsList200Response, LabelsList200ResponseBuilder> {
  @BuiltValueField(wireName: r'labels')
  BuiltList<LabelsList200ResponseLabelsInner> get labels;

  LabelsList200Response._();

  factory LabelsList200Response([void updates(LabelsList200ResponseBuilder b)]) = _$LabelsList200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LabelsList200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LabelsList200Response> get serializer => _$LabelsList200ResponseSerializer();
}

class _$LabelsList200ResponseSerializer implements PrimitiveSerializer<LabelsList200Response> {
  @override
  final Iterable<Type> types = const [LabelsList200Response, _$LabelsList200Response];

  @override
  final String wireName = r'LabelsList200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LabelsList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'labels';
    yield serializers.serialize(
      object.labels,
      specifiedType: const FullType(BuiltList, [FullType(LabelsList200ResponseLabelsInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    LabelsList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LabelsList200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'labels':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(LabelsList200ResponseLabelsInner)]),
          ) as BuiltList<LabelsList200ResponseLabelsInner>;
          result.labels.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LabelsList200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LabelsList200ResponseBuilder();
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

