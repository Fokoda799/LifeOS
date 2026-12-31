//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'rates_list200_response_rates_inner.g.dart';

/// RatesList200ResponseRatesInner
///
/// Properties:
/// * [currency] 
/// * [rate] 
/// * [updatedAt] 
@BuiltValue()
abstract class RatesList200ResponseRatesInner implements Built<RatesList200ResponseRatesInner, RatesList200ResponseRatesInnerBuilder> {
  @BuiltValueField(wireName: r'currency')
  String get currency;

  @BuiltValueField(wireName: r'rate')
  String get rate;

  @BuiltValueField(wireName: r'updatedAt')
  DateTime get updatedAt;

  RatesList200ResponseRatesInner._();

  factory RatesList200ResponseRatesInner([void updates(RatesList200ResponseRatesInnerBuilder b)]) = _$RatesList200ResponseRatesInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RatesList200ResponseRatesInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RatesList200ResponseRatesInner> get serializer => _$RatesList200ResponseRatesInnerSerializer();
}

class _$RatesList200ResponseRatesInnerSerializer implements PrimitiveSerializer<RatesList200ResponseRatesInner> {
  @override
  final Iterable<Type> types = const [RatesList200ResponseRatesInner, _$RatesList200ResponseRatesInner];

  @override
  final String wireName = r'RatesList200ResponseRatesInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RatesList200ResponseRatesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'currency';
    yield serializers.serialize(
      object.currency,
      specifiedType: const FullType(String),
    );
    yield r'rate';
    yield serializers.serialize(
      object.rate,
      specifiedType: const FullType(String),
    );
    yield r'updatedAt';
    yield serializers.serialize(
      object.updatedAt,
      specifiedType: const FullType(DateTime),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RatesList200ResponseRatesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RatesList200ResponseRatesInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'currency':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.currency = valueDes;
          break;
        case r'rate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.rate = valueDes;
          break;
        case r'updatedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.updatedAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RatesList200ResponseRatesInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RatesList200ResponseRatesInnerBuilder();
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

