//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'transactions_summary200_response_totals_inner.g.dart';

/// TransactionsSummary200ResponseTotalsInner
///
/// Properties:
/// * [currency] 
/// * [income] 
/// * [expense] 
/// * [net] 
@BuiltValue()
abstract class TransactionsSummary200ResponseTotalsInner implements Built<TransactionsSummary200ResponseTotalsInner, TransactionsSummary200ResponseTotalsInnerBuilder> {
  @BuiltValueField(wireName: r'currency')
  String get currency;

  @BuiltValueField(wireName: r'income')
  String get income;

  @BuiltValueField(wireName: r'expense')
  String get expense;

  @BuiltValueField(wireName: r'net')
  String get net;

  TransactionsSummary200ResponseTotalsInner._();

  factory TransactionsSummary200ResponseTotalsInner([void updates(TransactionsSummary200ResponseTotalsInnerBuilder b)]) = _$TransactionsSummary200ResponseTotalsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TransactionsSummary200ResponseTotalsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TransactionsSummary200ResponseTotalsInner> get serializer => _$TransactionsSummary200ResponseTotalsInnerSerializer();
}

class _$TransactionsSummary200ResponseTotalsInnerSerializer implements PrimitiveSerializer<TransactionsSummary200ResponseTotalsInner> {
  @override
  final Iterable<Type> types = const [TransactionsSummary200ResponseTotalsInner, _$TransactionsSummary200ResponseTotalsInner];

  @override
  final String wireName = r'TransactionsSummary200ResponseTotalsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TransactionsSummary200ResponseTotalsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'currency';
    yield serializers.serialize(
      object.currency,
      specifiedType: const FullType(String),
    );
    yield r'income';
    yield serializers.serialize(
      object.income,
      specifiedType: const FullType(String),
    );
    yield r'expense';
    yield serializers.serialize(
      object.expense,
      specifiedType: const FullType(String),
    );
    yield r'net';
    yield serializers.serialize(
      object.net,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TransactionsSummary200ResponseTotalsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TransactionsSummary200ResponseTotalsInnerBuilder result,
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
        case r'income':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.income = valueDes;
          break;
        case r'expense':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.expense = valueDes;
          break;
        case r'net':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.net = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TransactionsSummary200ResponseTotalsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TransactionsSummary200ResponseTotalsInnerBuilder();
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

