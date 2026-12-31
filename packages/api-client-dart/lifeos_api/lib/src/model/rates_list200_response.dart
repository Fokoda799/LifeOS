//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/rates_list200_response_rates_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'rates_list200_response.g.dart';

/// RatesList200Response
///
/// Properties:
/// * [base_] 
/// * [rates] 
/// * [used] 
@BuiltValue()
abstract class RatesList200Response implements Built<RatesList200Response, RatesList200ResponseBuilder> {
  @BuiltValueField(wireName: r'base')
  String get base_;

  @BuiltValueField(wireName: r'rates')
  BuiltList<RatesList200ResponseRatesInner> get rates;

  @BuiltValueField(wireName: r'used')
  BuiltList<String> get used;

  RatesList200Response._();

  factory RatesList200Response([void updates(RatesList200ResponseBuilder b)]) = _$RatesList200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RatesList200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RatesList200Response> get serializer => _$RatesList200ResponseSerializer();
}

class _$RatesList200ResponseSerializer implements PrimitiveSerializer<RatesList200Response> {
  @override
  final Iterable<Type> types = const [RatesList200Response, _$RatesList200Response];

  @override
  final String wireName = r'RatesList200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RatesList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'base';
    yield serializers.serialize(
      object.base_,
      specifiedType: const FullType(String),
    );
    yield r'rates';
    yield serializers.serialize(
      object.rates,
      specifiedType: const FullType(BuiltList, [FullType(RatesList200ResponseRatesInner)]),
    );
    yield r'used';
    yield serializers.serialize(
      object.used,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RatesList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RatesList200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'base':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.base_ = valueDes;
          break;
        case r'rates':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(RatesList200ResponseRatesInner)]),
          ) as BuiltList<RatesList200ResponseRatesInner>;
          result.rates.replace(valueDes);
          break;
        case r'used':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.used.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RatesList200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RatesList200ResponseBuilder();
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

