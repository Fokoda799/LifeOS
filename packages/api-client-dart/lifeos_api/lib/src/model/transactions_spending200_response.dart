//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:lifeos_api/src/model/transactions_spending200_response_items_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'transactions_spending200_response.g.dart';

/// TransactionsSpending200Response
///
/// Properties:
/// * [items] 
@BuiltValue()
abstract class TransactionsSpending200Response implements Built<TransactionsSpending200Response, TransactionsSpending200ResponseBuilder> {
  @BuiltValueField(wireName: r'items')
  BuiltList<TransactionsSpending200ResponseItemsInner> get items;

  TransactionsSpending200Response._();

  factory TransactionsSpending200Response([void updates(TransactionsSpending200ResponseBuilder b)]) = _$TransactionsSpending200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TransactionsSpending200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TransactionsSpending200Response> get serializer => _$TransactionsSpending200ResponseSerializer();
}

class _$TransactionsSpending200ResponseSerializer implements PrimitiveSerializer<TransactionsSpending200Response> {
  @override
  final Iterable<Type> types = const [TransactionsSpending200Response, _$TransactionsSpending200Response];

  @override
  final String wireName = r'TransactionsSpending200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TransactionsSpending200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'items';
    yield serializers.serialize(
      object.items,
      specifiedType: const FullType(BuiltList, [FullType(TransactionsSpending200ResponseItemsInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TransactionsSpending200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TransactionsSpending200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'items':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(TransactionsSpending200ResponseItemsInner)]),
          ) as BuiltList<TransactionsSpending200ResponseItemsInner>;
          result.items.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TransactionsSpending200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TransactionsSpending200ResponseBuilder();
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

