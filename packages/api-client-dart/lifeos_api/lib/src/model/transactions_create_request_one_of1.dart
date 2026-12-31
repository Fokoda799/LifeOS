//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'transactions_create_request_one_of1.g.dart';

/// TransactionsCreateRequestOneOf1
///
/// Properties:
/// * [type] 
/// * [amount] 
/// * [accountId] - Source account
/// * [toAccountId] - Destination account, in the same currency
/// * [date] 
/// * [note] 
@BuiltValue()
abstract class TransactionsCreateRequestOneOf1 implements Built<TransactionsCreateRequestOneOf1, TransactionsCreateRequestOneOf1Builder> {
  @BuiltValueField(wireName: r'type')
  TransactionsCreateRequestOneOf1TypeEnum get type;
  // enum typeEnum {  transfer,  };

  @BuiltValueField(wireName: r'amount')
  String get amount;

  /// Source account
  @BuiltValueField(wireName: r'accountId')
  String get accountId;

  /// Destination account, in the same currency
  @BuiltValueField(wireName: r'toAccountId')
  String get toAccountId;

  @BuiltValueField(wireName: r'date')
  Date get date;

  @BuiltValueField(wireName: r'note')
  String? get note;

  TransactionsCreateRequestOneOf1._();

  factory TransactionsCreateRequestOneOf1([void updates(TransactionsCreateRequestOneOf1Builder b)]) = _$TransactionsCreateRequestOneOf1;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TransactionsCreateRequestOneOf1Builder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TransactionsCreateRequestOneOf1> get serializer => _$TransactionsCreateRequestOneOf1Serializer();
}

class _$TransactionsCreateRequestOneOf1Serializer implements PrimitiveSerializer<TransactionsCreateRequestOneOf1> {
  @override
  final Iterable<Type> types = const [TransactionsCreateRequestOneOf1, _$TransactionsCreateRequestOneOf1];

  @override
  final String wireName = r'TransactionsCreateRequestOneOf1';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TransactionsCreateRequestOneOf1 object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(TransactionsCreateRequestOneOf1TypeEnum),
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
    yield r'date';
    yield serializers.serialize(
      object.date,
      specifiedType: const FullType(Date),
    );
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
    TransactionsCreateRequestOneOf1 object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TransactionsCreateRequestOneOf1Builder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TransactionsCreateRequestOneOf1TypeEnum),
          ) as TransactionsCreateRequestOneOf1TypeEnum;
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
  TransactionsCreateRequestOneOf1 deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TransactionsCreateRequestOneOf1Builder();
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

class TransactionsCreateRequestOneOf1TypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'transfer')
  static const TransactionsCreateRequestOneOf1TypeEnum transfer = _$transactionsCreateRequestOneOf1TypeEnum_transfer;

  static Serializer<TransactionsCreateRequestOneOf1TypeEnum> get serializer => _$transactionsCreateRequestOneOf1TypeEnumSerializer;

  const TransactionsCreateRequestOneOf1TypeEnum._(String name): super(name);

  static BuiltSet<TransactionsCreateRequestOneOf1TypeEnum> get values => _$transactionsCreateRequestOneOf1TypeEnumValues;
  static TransactionsCreateRequestOneOf1TypeEnum valueOf(String name) => _$transactionsCreateRequestOneOf1TypeEnumValueOf(name);
}

