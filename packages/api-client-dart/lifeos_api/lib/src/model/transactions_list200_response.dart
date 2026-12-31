//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/transactions_list200_response_transactions_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'transactions_list200_response.g.dart';

/// TransactionsList200Response
///
/// Properties:
/// * [transactions] 
/// * [nextCursor] 
@BuiltValue()
abstract class TransactionsList200Response implements Built<TransactionsList200Response, TransactionsList200ResponseBuilder> {
  @BuiltValueField(wireName: r'transactions')
  BuiltList<TransactionsList200ResponseTransactionsInner> get transactions;

  @BuiltValueField(wireName: r'nextCursor')
  String? get nextCursor;

  TransactionsList200Response._();

  factory TransactionsList200Response([void updates(TransactionsList200ResponseBuilder b)]) = _$TransactionsList200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TransactionsList200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TransactionsList200Response> get serializer => _$TransactionsList200ResponseSerializer();
}

class _$TransactionsList200ResponseSerializer implements PrimitiveSerializer<TransactionsList200Response> {
  @override
  final Iterable<Type> types = const [TransactionsList200Response, _$TransactionsList200Response];

  @override
  final String wireName = r'TransactionsList200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TransactionsList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'transactions';
    yield serializers.serialize(
      object.transactions,
      specifiedType: const FullType(BuiltList, [FullType(TransactionsList200ResponseTransactionsInner)]),
    );
    yield r'nextCursor';
    yield object.nextCursor == null ? null : serializers.serialize(
      object.nextCursor,
      specifiedType: const FullType.nullable(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TransactionsList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TransactionsList200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'transactions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(TransactionsList200ResponseTransactionsInner)]),
          ) as BuiltList<TransactionsList200ResponseTransactionsInner>;
          result.transactions.replace(valueDes);
          break;
        case r'nextCursor':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.nextCursor = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TransactionsList200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TransactionsList200ResponseBuilder();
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

