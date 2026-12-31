//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'transactions_spending200_response_items_inner.g.dart';

/// TransactionsSpending200ResponseItemsInner
///
/// Properties:
/// * [categoryId] 
/// * [currency] 
/// * [total] 
@BuiltValue()
abstract class TransactionsSpending200ResponseItemsInner implements Built<TransactionsSpending200ResponseItemsInner, TransactionsSpending200ResponseItemsInnerBuilder> {
  @BuiltValueField(wireName: r'categoryId')
  String? get categoryId;

  @BuiltValueField(wireName: r'currency')
  String get currency;

  @BuiltValueField(wireName: r'total')
  String get total;

  TransactionsSpending200ResponseItemsInner._();

  factory TransactionsSpending200ResponseItemsInner([void updates(TransactionsSpending200ResponseItemsInnerBuilder b)]) = _$TransactionsSpending200ResponseItemsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TransactionsSpending200ResponseItemsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TransactionsSpending200ResponseItemsInner> get serializer => _$TransactionsSpending200ResponseItemsInnerSerializer();
}

class _$TransactionsSpending200ResponseItemsInnerSerializer implements PrimitiveSerializer<TransactionsSpending200ResponseItemsInner> {
  @override
  final Iterable<Type> types = const [TransactionsSpending200ResponseItemsInner, _$TransactionsSpending200ResponseItemsInner];

  @override
  final String wireName = r'TransactionsSpending200ResponseItemsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TransactionsSpending200ResponseItemsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'categoryId';
    yield object.categoryId == null ? null : serializers.serialize(
      object.categoryId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'currency';
    yield serializers.serialize(
      object.currency,
      specifiedType: const FullType(String),
    );
    yield r'total';
    yield serializers.serialize(
      object.total,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TransactionsSpending200ResponseItemsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TransactionsSpending200ResponseItemsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'categoryId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.categoryId = valueDes;
          break;
        case r'currency':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.currency = valueDes;
          break;
        case r'total':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.total = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TransactionsSpending200ResponseItemsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TransactionsSpending200ResponseItemsInnerBuilder();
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

