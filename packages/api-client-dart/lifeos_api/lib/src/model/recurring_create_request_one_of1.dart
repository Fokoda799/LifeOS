//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'recurring_create_request_one_of1.g.dart';

/// RecurringCreateRequestOneOf1
///
/// Properties:
/// * [type] 
/// * [amount] 
/// * [accountId] - Source account
/// * [toAccountId] - Destination account, in the same currency
/// * [frequency] 
/// * [interval] 
/// * [startsOn] 
/// * [endsOn] 
/// * [note] 
@BuiltValue()
abstract class RecurringCreateRequestOneOf1 implements Built<RecurringCreateRequestOneOf1, RecurringCreateRequestOneOf1Builder> {
  @BuiltValueField(wireName: r'type')
  RecurringCreateRequestOneOf1TypeEnum get type;
  // enum typeEnum {  transfer,  };

  @BuiltValueField(wireName: r'amount')
  String get amount;

  /// Source account
  @BuiltValueField(wireName: r'accountId')
  String get accountId;

  /// Destination account, in the same currency
  @BuiltValueField(wireName: r'toAccountId')
  String get toAccountId;

  @BuiltValueField(wireName: r'frequency')
  RecurringCreateRequestOneOf1FrequencyEnum get frequency;
  // enum frequencyEnum {  weekly,  monthly,  yearly,  };

  @BuiltValueField(wireName: r'interval')
  int? get interval;

  @BuiltValueField(wireName: r'startsOn')
  Date get startsOn;

  @BuiltValueField(wireName: r'endsOn')
  Date? get endsOn;

  @BuiltValueField(wireName: r'note')
  String? get note;

  RecurringCreateRequestOneOf1._();

  factory RecurringCreateRequestOneOf1([void updates(RecurringCreateRequestOneOf1Builder b)]) = _$RecurringCreateRequestOneOf1;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RecurringCreateRequestOneOf1Builder b) => b
      ..interval = 1;

  @BuiltValueSerializer(custom: true)
  static Serializer<RecurringCreateRequestOneOf1> get serializer => _$RecurringCreateRequestOneOf1Serializer();
}

class _$RecurringCreateRequestOneOf1Serializer implements PrimitiveSerializer<RecurringCreateRequestOneOf1> {
  @override
  final Iterable<Type> types = const [RecurringCreateRequestOneOf1, _$RecurringCreateRequestOneOf1];

  @override
  final String wireName = r'RecurringCreateRequestOneOf1';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RecurringCreateRequestOneOf1 object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(RecurringCreateRequestOneOf1TypeEnum),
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
    yield r'toAccountId';
    yield serializers.serialize(
      object.toAccountId,
      specifiedType: const FullType(String),
    );
    yield r'frequency';
    yield serializers.serialize(
      object.frequency,
      specifiedType: const FullType(RecurringCreateRequestOneOf1FrequencyEnum),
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
    RecurringCreateRequestOneOf1 object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RecurringCreateRequestOneOf1Builder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RecurringCreateRequestOneOf1TypeEnum),
          ) as RecurringCreateRequestOneOf1TypeEnum;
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
        case r'toAccountId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.toAccountId = valueDes;
          break;
        case r'frequency':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RecurringCreateRequestOneOf1FrequencyEnum),
          ) as RecurringCreateRequestOneOf1FrequencyEnum;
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
  RecurringCreateRequestOneOf1 deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RecurringCreateRequestOneOf1Builder();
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

class RecurringCreateRequestOneOf1TypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'transfer')
  static const RecurringCreateRequestOneOf1TypeEnum transfer = _$recurringCreateRequestOneOf1TypeEnum_transfer;

  static Serializer<RecurringCreateRequestOneOf1TypeEnum> get serializer => _$recurringCreateRequestOneOf1TypeEnumSerializer;

  const RecurringCreateRequestOneOf1TypeEnum._(String name): super(name);

  static BuiltSet<RecurringCreateRequestOneOf1TypeEnum> get values => _$recurringCreateRequestOneOf1TypeEnumValues;
  static RecurringCreateRequestOneOf1TypeEnum valueOf(String name) => _$recurringCreateRequestOneOf1TypeEnumValueOf(name);
}

class RecurringCreateRequestOneOf1FrequencyEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'weekly')
  static const RecurringCreateRequestOneOf1FrequencyEnum weekly = _$recurringCreateRequestOneOf1FrequencyEnum_weekly;
  @BuiltValueEnumConst(wireName: r'monthly')
  static const RecurringCreateRequestOneOf1FrequencyEnum monthly = _$recurringCreateRequestOneOf1FrequencyEnum_monthly;
  @BuiltValueEnumConst(wireName: r'yearly')
  static const RecurringCreateRequestOneOf1FrequencyEnum yearly = _$recurringCreateRequestOneOf1FrequencyEnum_yearly;

  static Serializer<RecurringCreateRequestOneOf1FrequencyEnum> get serializer => _$recurringCreateRequestOneOf1FrequencyEnumSerializer;

  const RecurringCreateRequestOneOf1FrequencyEnum._(String name): super(name);

  static BuiltSet<RecurringCreateRequestOneOf1FrequencyEnum> get values => _$recurringCreateRequestOneOf1FrequencyEnumValues;
  static RecurringCreateRequestOneOf1FrequencyEnum valueOf(String name) => _$recurringCreateRequestOneOf1FrequencyEnumValueOf(name);
}

