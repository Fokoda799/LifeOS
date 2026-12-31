//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'rates_set_request.g.dart';

/// RatesSetRequest
///
/// Properties:
/// * [rate] 
@BuiltValue()
abstract class RatesSetRequest implements Built<RatesSetRequest, RatesSetRequestBuilder> {
  @BuiltValueField(wireName: r'rate')
  String get rate;

  RatesSetRequest._();

  factory RatesSetRequest([void updates(RatesSetRequestBuilder b)]) = _$RatesSetRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RatesSetRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RatesSetRequest> get serializer => _$RatesSetRequestSerializer();
}

class _$RatesSetRequestSerializer implements PrimitiveSerializer<RatesSetRequest> {
  @override
  final Iterable<Type> types = const [RatesSetRequest, _$RatesSetRequest];

  @override
  final String wireName = r'RatesSetRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RatesSetRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'rate';
    yield serializers.serialize(
      object.rate,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RatesSetRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RatesSetRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'rate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.rate = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RatesSetRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RatesSetRequestBuilder();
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

