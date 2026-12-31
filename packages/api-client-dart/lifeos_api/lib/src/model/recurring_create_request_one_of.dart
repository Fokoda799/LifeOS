//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'recurring_create_request_one_of.g.dart';

/// RecurringCreateRequestOneOf
///
/// Properties:
/// * [type] 
/// * [amount] 
/// * [accountId] 
/// * [categoryId] 
/// * [frequency] 
/// * [interval] 
/// * [startsOn] 
/// * [endsOn] 
/// * [note] 
@BuiltValue()
abstract class RecurringCreateRequestOneOf implements Built<RecurringCreateRequestOneOf, RecurringCreateRequestOneOfBuilder> {
  @BuiltValueField(wireName: r'type')
  RecurringCreateRequestOneOfTypeEnum get type;
  // enum typeEnum {  income,  expense,  };

  @BuiltValueField(wireName: r'amount')
  String get amount;

  @BuiltValueField(wireName: r'accountId')
  String get accountId;

  @BuiltValueField(wireName: r'categoryId')
  String get categoryId;

  @BuiltValueField(wireName: r'frequency')
  RecurringCreateRequestOneOfFrequencyEnum get frequency;
  // enum frequencyEnum {  weekly,  monthly,  yearly,  };

  @BuiltValueField(wireName: r'interval')
  int? get interval;

  @BuiltValueField(wireName: r'startsOn')
  Date get startsOn;

  @BuiltValueField(wireName: r'endsOn')
  Date? get endsOn;

  @BuiltValueField(wireName: r'note')
  String? get note;

  RecurringCreateRequestOneOf._();

  factory RecurringCreateRequestOneOf([void updates(RecurringCreateRequestOneOfBuilder b)]) = _$RecurringCreateRequestOneOf;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RecurringCreateRequestOneOfBuilder b) => b
      ..interval = 1;

  @BuiltValueSerializer(custom: true)
  static Serializer<RecurringCreateRequestOneOf> get serializer => _$RecurringCreateRequestOneOfSerializer();
}

class _$RecurringCreateRequestOneOfSerializer implements PrimitiveSerializer<RecurringCreateRequestOneOf> {
  @override
  final Iterable<Type> types = const [RecurringCreateRequestOneOf, _$RecurringCreateRequestOneOf];

  @override
  final String wireName = r'RecurringCreateRequestOneOf';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RecurringCreateRequestOneOf object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(RecurringCreateRequestOneOfTypeEnum),
    );
    yield r'amount';
    yield serializers.serialize(
      object.amount,
      specifiedType: const FullType(String),
    );
    yield r'accountId';
    yield serializers.serialize(
      object.accountId,
      specifiedType: const FullType(String),
    );
    yield r'categoryId';
    yield serializers.serialize(
      object.categoryId,
      specifiedType: const FullType(String),
    );
    yield r'frequency';
    yield serializers.serialize(
      object.frequency,
      specifiedType: const FullType(RecurringCreateRequestOneOfFrequencyEnum),
    );
    if (object.interval != null) {
      yield r'interval';
      yield serializers.serialize(
        object.interval,
        specifiedType: const FullType(int),
      );
    }
    yield r'startsOn';
    yield serializers.serialize(
      object.startsOn,
      specifiedType: const FullType(Date),
    );
    if (object.endsOn != null) {
      yield r'endsOn';
      yield serializers.serialize(
        object.endsOn,
        specifiedType: const FullType(Date),
      );
    }
    if (object.note != null) {
      yield r'note';
      yield serializers.serialize(
        object.note,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    RecurringCreateRequestOneOf object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RecurringCreateRequestOneOfBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RecurringCreateRequestOneOfTypeEnum),
          ) as RecurringCreateRequestOneOfTypeEnum;
          result.type = valueDes;
          break;
        case r'amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.amount = valueDes;
          break;
        case r'accountId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.accountId = valueDes;
          break;
        case r'categoryId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.categoryId = valueDes;
          break;
        case r'frequency':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RecurringCreateRequestOneOfFrequencyEnum),
          ) as RecurringCreateRequestOneOfFrequencyEnum;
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
            specifiedType: const FullType(Date),
          ) as Date;
          result.endsOn = valueDes;
          break;
        case r'note':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.note = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RecurringCreateRequestOneOf deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RecurringCreateRequestOneOfBuilder();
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

class RecurringCreateRequestOneOfTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'income')
  static const RecurringCreateRequestOneOfTypeEnum income = _$recurringCreateRequestOneOfTypeEnum_income;
  @BuiltValueEnumConst(wireName: r'expense')
  static const RecurringCreateRequestOneOfTypeEnum expense = _$recurringCreateRequestOneOfTypeEnum_expense;

  static Serializer<RecurringCreateRequestOneOfTypeEnum> get serializer => _$recurringCreateRequestOneOfTypeEnumSerializer;

  const RecurringCreateRequestOneOfTypeEnum._(String name): super(name);

  static BuiltSet<RecurringCreateRequestOneOfTypeEnum> get values => _$recurringCreateRequestOneOfTypeEnumValues;
  static RecurringCreateRequestOneOfTypeEnum valueOf(String name) => _$recurringCreateRequestOneOfTypeEnumValueOf(name);
}

class RecurringCreateRequestOneOfFrequencyEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'weekly')
  static const RecurringCreateRequestOneOfFrequencyEnum weekly = _$recurringCreateRequestOneOfFrequencyEnum_weekly;
  @BuiltValueEnumConst(wireName: r'monthly')
  static const RecurringCreateRequestOneOfFrequencyEnum monthly = _$recurringCreateRequestOneOfFrequencyEnum_monthly;
  @BuiltValueEnumConst(wireName: r'yearly')
  static const RecurringCreateRequestOneOfFrequencyEnum yearly = _$recurringCreateRequestOneOfFrequencyEnum_yearly;

  static Serializer<RecurringCreateRequestOneOfFrequencyEnum> get serializer => _$recurringCreateRequestOneOfFrequencyEnumSerializer;

  const RecurringCreateRequestOneOfFrequencyEnum._(String name): super(name);

  static BuiltSet<RecurringCreateRequestOneOfFrequencyEnum> get values => _$recurringCreateRequestOneOfFrequencyEnumValues;
  static RecurringCreateRequestOneOfFrequencyEnum valueOf(String name) => _$recurringCreateRequestOneOfFrequencyEnumValueOf(name);
}

