//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:lifeos_api/src/model/recurring_create_request_one_of.dart';
import 'package:lifeos_api/src/model/recurring_create_request_one_of1.dart';
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:one_of/one_of.dart';

part 'recurring_create_request.g.dart';

/// RecurringCreateRequest
///
/// Properties:
/// * [type] 
/// * [amount] 
/// * [accountId] - Source account
/// * [categoryId] 
/// * [frequency] 
/// * [interval] 
/// * [startsOn] 
/// * [endsOn] 
/// * [note] 
/// * [toAccountId] - Destination account, in the same currency
@BuiltValue()
abstract class RecurringCreateRequest implements Built<RecurringCreateRequest, RecurringCreateRequestBuilder> {
  /// One Of [RecurringCreateRequestOneOf], [RecurringCreateRequestOneOf1]
  OneOf get oneOf;

  RecurringCreateRequest._();

  factory RecurringCreateRequest([void updates(RecurringCreateRequestBuilder b)]) = _$RecurringCreateRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RecurringCreateRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RecurringCreateRequest> get serializer => _$RecurringCreateRequestSerializer();
}

class _$RecurringCreateRequestSerializer implements PrimitiveSerializer<RecurringCreateRequest> {
  @override
  final Iterable<Type> types = const [RecurringCreateRequest, _$RecurringCreateRequest];

  @override
  final String wireName = r'RecurringCreateRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RecurringCreateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
  }

  @override
  Object serialize(
    Serializers serializers,
    RecurringCreateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final oneOf = object.oneOf;
    return serializers.serialize(oneOf.value, specifiedType: FullType(oneOf.valueType))!;
  }

  @override
  RecurringCreateRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RecurringCreateRequestBuilder();
    Object? oneOfDataSrc;
    final targetType = const FullType(OneOf, [FullType(RecurringCreateRequestOneOf), FullType(RecurringCreateRequestOneOf1), ]);
    oneOfDataSrc = serialized;
    result.oneOf = serializers.deserialize(oneOfDataSrc, specifiedType: targetType) as OneOf;
    return result.build();
  }
}

class RecurringCreateRequestTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'income')
  static const RecurringCreateRequestTypeEnum income = _$recurringCreateRequestTypeEnum_income;
  @BuiltValueEnumConst(wireName: r'expense')
  static const RecurringCreateRequestTypeEnum expense = _$recurringCreateRequestTypeEnum_expense;
  @BuiltValueEnumConst(wireName: r'transfer')
  static const RecurringCreateRequestTypeEnum transfer = _$recurringCreateRequestTypeEnum_transfer;

  static Serializer<RecurringCreateRequestTypeEnum> get serializer => _$recurringCreateRequestTypeEnumSerializer;

  const RecurringCreateRequestTypeEnum._(String name): super(name);

  static BuiltSet<RecurringCreateRequestTypeEnum> get values => _$recurringCreateRequestTypeEnumValues;
  static RecurringCreateRequestTypeEnum valueOf(String name) => _$recurringCreateRequestTypeEnumValueOf(name);
}

class RecurringCreateRequestFrequencyEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'weekly')
  static const RecurringCreateRequestFrequencyEnum weekly = _$recurringCreateRequestFrequencyEnum_weekly;
  @BuiltValueEnumConst(wireName: r'monthly')
  static const RecurringCreateRequestFrequencyEnum monthly = _$recurringCreateRequestFrequencyEnum_monthly;
  @BuiltValueEnumConst(wireName: r'yearly')
  static const RecurringCreateRequestFrequencyEnum yearly = _$recurringCreateRequestFrequencyEnum_yearly;

  static Serializer<RecurringCreateRequestFrequencyEnum> get serializer => _$recurringCreateRequestFrequencyEnumSerializer;

  const RecurringCreateRequestFrequencyEnum._(String name): super(name);

  static BuiltSet<RecurringCreateRequestFrequencyEnum> get values => _$recurringCreateRequestFrequencyEnumValues;
  static RecurringCreateRequestFrequencyEnum valueOf(String name) => _$recurringCreateRequestFrequencyEnumValueOf(name);
}

