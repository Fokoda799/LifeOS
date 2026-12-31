//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/transactions_summary200_response_totals_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'transactions_summary200_response.g.dart';

/// TransactionsSummary200Response
///
/// Properties:
/// * [totals] 
@BuiltValue()
abstract class TransactionsSummary200Response implements Built<TransactionsSummary200Response, TransactionsSummary200ResponseBuilder> {
  @BuiltValueField(wireName: r'totals')
  BuiltList<TransactionsSummary200ResponseTotalsInner> get totals;

  TransactionsSummary200Response._();

  factory TransactionsSummary200Response([void updates(TransactionsSummary200ResponseBuilder b)]) = _$TransactionsSummary200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TransactionsSummary200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TransactionsSummary200Response> get serializer => _$TransactionsSummary200ResponseSerializer();
}

class _$TransactionsSummary200ResponseSerializer implements PrimitiveSerializer<TransactionsSummary200Response> {
  @override
  final Iterable<Type> types = const [TransactionsSummary200Response, _$TransactionsSummary200Response];

  @override
  final String wireName = r'TransactionsSummary200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TransactionsSummary200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'totals';
    yield serializers.serialize(
      object.totals,
      specifiedType: const FullType(BuiltList, [FullType(TransactionsSummary200ResponseTotalsInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TransactionsSummary200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TransactionsSummary200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'totals':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(TransactionsSummary200ResponseTotalsInner)]),
          ) as BuiltList<TransactionsSummary200ResponseTotalsInner>;
          result.totals.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TransactionsSummary200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TransactionsSummary200ResponseBuilder();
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

