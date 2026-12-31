//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'transactions_list200_response_transactions_inner.g.dart';

/// TransactionsList200ResponseTransactionsInner
///
/// Properties:
/// * [id] 
/// * [type] 
/// * [amount] 
/// * [currency] 
/// * [accountId] 
/// * [toAccountId] 
/// * [categoryId] 
/// * [date] 
/// * [note] 
/// * [createdAt] 
@BuiltValue()
abstract class TransactionsList200ResponseTransactionsInner implements Built<TransactionsList200ResponseTransactionsInner, TransactionsList200ResponseTransactionsInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'type')
  TransactionsList200ResponseTransactionsInnerTypeEnum get type;
  // enum typeEnum {  income,  expense,  transfer,  };

  @BuiltValueField(wireName: r'amount')
  String get amount;

  @BuiltValueField(wireName: r'currency')
  String get currency;

  @BuiltValueField(wireName: r'accountId')
  String get accountId;

  @BuiltValueField(wireName: r'toAccountId')
  String? get toAccountId;

  @BuiltValueField(wireName: r'categoryId')
  String? get categoryId;

  @BuiltValueField(wireName: r'date')
  Date get date;

  @BuiltValueField(wireName: r'note')
  String? get note;

  @BuiltValueField(wireName: r'createdAt')
  DateTime get createdAt;

  TransactionsList200ResponseTransactionsInner._();

  factory TransactionsList200ResponseTransactionsInner([void updates(TransactionsList200ResponseTransactionsInnerBuilder b)]) = _$TransactionsList200ResponseTransactionsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TransactionsList200ResponseTransactionsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TransactionsList200ResponseTransactionsInner> get serializer => _$TransactionsList200ResponseTransactionsInnerSerializer();
}

class _$TransactionsList200ResponseTransactionsInnerSerializer implements PrimitiveSerializer<TransactionsList200ResponseTransactionsInner> {
  @override
  final Iterable<Type> types = const [TransactionsList200ResponseTransactionsInner, _$TransactionsList200ResponseTransactionsInner];

  @override
  final String wireName = r'TransactionsList200ResponseTransactionsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TransactionsList200ResponseTransactionsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(TransactionsList200ResponseTransactionsInnerTypeEnum),
    );
    yield r'amount';
    yield serializers.serialize(
      object.amount,
      specifiedType: const FullType(String),
    );
    yield r'currency';
    yield serializers.serialize(
      object.currency,
      specifiedType: const FullType(String),
    );
    yield r'accountId';
    yield serializers.serialize(
      object.accountId,
      specifiedType: const FullType(String),
    );
    yield r'toAccountId';
    yield object.toAccountId == null ? null : serializers.serialize(
      object.toAccountId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'categoryId';
    yield object.categoryId == null ? null : serializers.serialize(
      object.categoryId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'date';
    yield serializers.serialize(
      object.date,
      specifiedType: const FullType(Date),
    );
    yield r'note';
    yield object.note == null ? null : serializers.serialize(
      object.note,
      specifiedType: const FullType.nullable(String),
    );
    yield r'createdAt';
    yield serializers.serialize(
      object.createdAt,
      specifiedType: const FullType(DateTime),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TransactionsList200ResponseTransactionsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TransactionsList200ResponseTransactionsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TransactionsList200ResponseTransactionsInnerTypeEnum),
          ) as TransactionsList200ResponseTransactionsInnerTypeEnum;
          result.type = valueDes;
          break;
        case r'amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.amount = valueDes;
          break;
        case r'currency':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.currency = valueDes;
          break;
        case r'accountId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.accountId = valueDes;
          break;
        case r'toAccountId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.toAccountId = valueDes;
          break;
        case r'categoryId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.categoryId = valueDes;
          break;
        case r'date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Date),
          ) as Date;
          result.date = valueDes;
          break;
        case r'note':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.note = valueDes;
          break;
        case r'createdAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.createdAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TransactionsList200ResponseTransactionsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TransactionsList200ResponseTransactionsInnerBuilder();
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

class TransactionsList200ResponseTransactionsInnerTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'income')
  static const TransactionsList200ResponseTransactionsInnerTypeEnum income = _$transactionsList200ResponseTransactionsInnerTypeEnum_income;
  @BuiltValueEnumConst(wireName: r'expense')
  static const TransactionsList200ResponseTransactionsInnerTypeEnum expense = _$transactionsList200ResponseTransactionsInnerTypeEnum_expense;
  @BuiltValueEnumConst(wireName: r'transfer')
  static const TransactionsList200ResponseTransactionsInnerTypeEnum transfer = _$transactionsList200ResponseTransactionsInnerTypeEnum_transfer;

  static Serializer<TransactionsList200ResponseTransactionsInnerTypeEnum> get serializer => _$transactionsList200ResponseTransactionsInnerTypeEnumSerializer;

  const TransactionsList200ResponseTransactionsInnerTypeEnum._(String name): super(name);

  static BuiltSet<TransactionsList200ResponseTransactionsInnerTypeEnum> get values => _$transactionsList200ResponseTransactionsInnerTypeEnumValues;
  static TransactionsList200ResponseTransactionsInnerTypeEnum valueOf(String name) => _$transactionsList200ResponseTransactionsInnerTypeEnumValueOf(name);
}

