//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'recurring_list200_response_recurring_inner.g.dart';

/// RecurringList200ResponseRecurringInner
///
/// Properties:
/// * [id] 
/// * [type] 
/// * [amount] 
/// * [currency] 
/// * [accountId] 
/// * [toAccountId] 
/// * [categoryId] 
/// * [note] 
/// * [frequency] 
/// * [interval] 
/// * [startsOn] 
/// * [endsOn] 
/// * [nextRunOn] 
/// * [paused] 
/// * [createdAt] 
@BuiltValue()
abstract class RecurringList200ResponseRecurringInner implements Built<RecurringList200ResponseRecurringInner, RecurringList200ResponseRecurringInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'type')
  RecurringList200ResponseRecurringInnerTypeEnum get type;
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

  @BuiltValueField(wireName: r'note')
  String? get note;

  @BuiltValueField(wireName: r'frequency')
  RecurringList200ResponseRecurringInnerFrequencyEnum get frequency;
  // enum frequencyEnum {  weekly,  monthly,  yearly,  };

  @BuiltValueField(wireName: r'interval')
  int get interval;

  @BuiltValueField(wireName: r'startsOn')
  Date get startsOn;

  @BuiltValueField(wireName: r'endsOn')
  Date? get endsOn;

  @BuiltValueField(wireName: r'nextRunOn')
  Date? get nextRunOn;

  @BuiltValueField(wireName: r'paused')
  bool get paused;

  @BuiltValueField(wireName: r'createdAt')
  DateTime get createdAt;

  RecurringList200ResponseRecurringInner._();

  factory RecurringList200ResponseRecurringInner([void updates(RecurringList200ResponseRecurringInnerBuilder b)]) = _$RecurringList200ResponseRecurringInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RecurringList200ResponseRecurringInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RecurringList200ResponseRecurringInner> get serializer => _$RecurringList200ResponseRecurringInnerSerializer();
}

class _$RecurringList200ResponseRecurringInnerSerializer implements PrimitiveSerializer<RecurringList200ResponseRecurringInner> {
  @override
  final Iterable<Type> types = const [RecurringList200ResponseRecurringInner, _$RecurringList200ResponseRecurringInner];

  @override
  final String wireName = r'RecurringList200ResponseRecurringInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RecurringList200ResponseRecurringInner object, {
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
      specifiedType: const FullType(RecurringList200ResponseRecurringInnerTypeEnum),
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
    yield r'note';
    yield object.note == null ? null : serializers.serialize(
      object.note,
      specifiedType: const FullType.nullable(String),
    );
    yield r'frequency';
    yield serializers.serialize(
      object.frequency,
      specifiedType: const FullType(RecurringList200ResponseRecurringInnerFrequencyEnum),
    );
    yield r'interval';
    yield serializers.serialize(
      object.interval,
      specifiedType: const FullType(int),
    );
    yield r'startsOn';
    yield serializers.serialize(
      object.startsOn,
      specifiedType: const FullType(Date),
    );
    yield r'endsOn';
    yield object.endsOn == null ? null : serializers.serialize(
      object.endsOn,
      specifiedType: const FullType.nullable(Date),
    );
    yield r'nextRunOn';
    yield object.nextRunOn == null ? null : serializers.serialize(
      object.nextRunOn,
      specifiedType: const FullType.nullable(Date),
    );
    yield r'paused';
    yield serializers.serialize(
      object.paused,
      specifiedType: const FullType(bool),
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
    RecurringList200ResponseRecurringInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RecurringList200ResponseRecurringInnerBuilder result,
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
            specifiedType: const FullType(RecurringList200ResponseRecurringInnerTypeEnum),
          ) as RecurringList200ResponseRecurringInnerTypeEnum;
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
        case r'note':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.note = valueDes;
          break;
        case r'frequency':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RecurringList200ResponseRecurringInnerFrequencyEnum),
          ) as RecurringList200ResponseRecurringInnerFrequencyEnum;
          result.frequency = valueDes;
          break;
        case r'interval':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.interval = valueDes;
          break;
        case r'startsOn':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Date),
          ) as Date;
          result.startsOn = valueDes;
          break;
        case r'endsOn':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(Date),
          ) as Date?;
          if (valueDes == null) continue;
          result.endsOn = valueDes;
          break;
        case r'nextRunOn':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(Date),
          ) as Date?;
          if (valueDes == null) continue;
          result.nextRunOn = valueDes;
          break;
        case r'paused':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.paused = valueDes;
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
  RecurringList200ResponseRecurringInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RecurringList200ResponseRecurringInnerBuilder();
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

class RecurringList200ResponseRecurringInnerTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'income')
  static const RecurringList200ResponseRecurringInnerTypeEnum income = _$recurringList200ResponseRecurringInnerTypeEnum_income;
  @BuiltValueEnumConst(wireName: r'expense')
  static const RecurringList200ResponseRecurringInnerTypeEnum expense = _$recurringList200ResponseRecurringInnerTypeEnum_expense;
  @BuiltValueEnumConst(wireName: r'transfer')
  static const RecurringList200ResponseRecurringInnerTypeEnum transfer = _$recurringList200ResponseRecurringInnerTypeEnum_transfer;

  static Serializer<RecurringList200ResponseRecurringInnerTypeEnum> get serializer => _$recurringList200ResponseRecurringInnerTypeEnumSerializer;

  const RecurringList200ResponseRecurringInnerTypeEnum._(String name): super(name);

  static BuiltSet<RecurringList200ResponseRecurringInnerTypeEnum> get values => _$recurringList200ResponseRecurringInnerTypeEnumValues;
  static RecurringList200ResponseRecurringInnerTypeEnum valueOf(String name) => _$recurringList200ResponseRecurringInnerTypeEnumValueOf(name);
}

class RecurringList200ResponseRecurringInnerFrequencyEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'weekly')
  static const RecurringList200ResponseRecurringInnerFrequencyEnum weekly = _$recurringList200ResponseRecurringInnerFrequencyEnum_weekly;
  @BuiltValueEnumConst(wireName: r'monthly')
  static const RecurringList200ResponseRecurringInnerFrequencyEnum monthly = _$recurringList200ResponseRecurringInnerFrequencyEnum_monthly;
  @BuiltValueEnumConst(wireName: r'yearly')
  static const RecurringList200ResponseRecurringInnerFrequencyEnum yearly = _$recurringList200ResponseRecurringInnerFrequencyEnum_yearly;

  static Serializer<RecurringList200ResponseRecurringInnerFrequencyEnum> get serializer => _$recurringList200ResponseRecurringInnerFrequencyEnumSerializer;

  const RecurringList200ResponseRecurringInnerFrequencyEnum._(String name): super(name);

  static BuiltSet<RecurringList200ResponseRecurringInnerFrequencyEnum> get values => _$recurringList200ResponseRecurringInnerFrequencyEnumValues;
  static RecurringList200ResponseRecurringInnerFrequencyEnum valueOf(String name) => _$recurringList200ResponseRecurringInnerFrequencyEnumValueOf(name);
}

