//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/date.dart';
import 'package:lifeos_api/src/model/transactions_create_request_one_of.dart';
import 'package:lifeos_api/src/model/transactions_create_request_one_of1.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:one_of/one_of.dart';

part 'transactions_create_request.g.dart';

/// TransactionsCreateRequest
///
/// Properties:
/// * [type] 
/// * [amount] 
/// * [accountId] - Source account
/// * [categoryId] 
/// * [date] 
/// * [note] 
/// * [toAccountId] - Destination account, in the same currency
@BuiltValue()
abstract class TransactionsCreateRequest implements Built<TransactionsCreateRequest, TransactionsCreateRequestBuilder> {
  /// One Of [TransactionsCreateRequestOneOf], [TransactionsCreateRequestOneOf1]
  OneOf get oneOf;

  TransactionsCreateRequest._();

  factory TransactionsCreateRequest([void updates(TransactionsCreateRequestBuilder b)]) = _$TransactionsCreateRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TransactionsCreateRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TransactionsCreateRequest> get serializer => _$TransactionsCreateRequestSerializer();
}

class _$TransactionsCreateRequestSerializer implements PrimitiveSerializer<TransactionsCreateRequest> {
  @override
  final Iterable<Type> types = const [TransactionsCreateRequest, _$TransactionsCreateRequest];

  @override
  final String wireName = r'TransactionsCreateRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TransactionsCreateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
  }

  @override
  Object serialize(
    Serializers serializers,
    TransactionsCreateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final oneOf = object.oneOf;
    return serializers.serialize(oneOf.value, specifiedType: FullType(oneOf.valueType))!;
  }

  @override
  TransactionsCreateRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TransactionsCreateRequestBuilder();
    Object? oneOfDataSrc;
    final targetType = const FullType(OneOf, [FullType(TransactionsCreateRequestOneOf), FullType(TransactionsCreateRequestOneOf1), ]);
    oneOfDataSrc = serialized;
    result.oneOf = serializers.deserialize(oneOfDataSrc, specifiedType: targetType) as OneOf;
    return result.build();
  }
}

class TransactionsCreateRequestTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'income')
  static const TransactionsCreateRequestTypeEnum income = _$transactionsCreateRequestTypeEnum_income;
  @BuiltValueEnumConst(wireName: r'expense')
  static const TransactionsCreateRequestTypeEnum expense = _$transactionsCreateRequestTypeEnum_expense;
  @BuiltValueEnumConst(wireName: r'transfer')
  static const TransactionsCreateRequestTypeEnum transfer = _$transactionsCreateRequestTypeEnum_transfer;

  static Serializer<TransactionsCreateRequestTypeEnum> get serializer => _$transactionsCreateRequestTypeEnumSerializer;

  const TransactionsCreateRequestTypeEnum._(String name): super(name);

  static BuiltSet<TransactionsCreateRequestTypeEnum> get values => _$transactionsCreateRequestTypeEnumValues;
  static TransactionsCreateRequestTypeEnum valueOf(String name) => _$transactionsCreateRequestTypeEnumValueOf(name);
}

