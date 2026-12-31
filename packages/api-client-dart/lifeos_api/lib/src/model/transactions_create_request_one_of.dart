//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'transactions_create_request_one_of.g.dart';

/// TransactionsCreateRequestOneOf
///
/// Properties:
/// * [type] 
/// * [amount] 
/// * [accountId] 
/// * [categoryId] 
/// * [date] 
/// * [note] 
@BuiltValue()
abstract class TransactionsCreateRequestOneOf implements Built<TransactionsCreateRequestOneOf, TransactionsCreateRequestOneOfBuilder> {
  @BuiltValueField(wireName: r'type')
  TransactionsCreateRequestOneOfTypeEnum get type;
  // enum typeEnum {  income,  expense,  };

  @BuiltValueField(wireName: r'amount')
  String get amount;

  @BuiltValueField(wireName: r'accountId')
  String get accountId;

  @BuiltValueField(wireName: r'categoryId')
  String get categoryId;

  @BuiltValueField(wireName: r'date')
  Date get date;

  @BuiltValueField(wireName: r'note')
  String? get note;

  TransactionsCreateRequestOneOf._();

  factory TransactionsCreateRequestOneOf([void updates(TransactionsCreateRequestOneOfBuilder b)]) = _$TransactionsCreateRequestOneOf;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TransactionsCreateRequestOneOfBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TransactionsCreateRequestOneOf> get serializer => _$TransactionsCreateRequestOneOfSerializer();
}

class _$TransactionsCreateRequestOneOfSerializer implements PrimitiveSerializer<TransactionsCreateRequestOneOf> {
  @override
  final Iterable<Type> types = const [TransactionsCreateRequestOneOf, _$TransactionsCreateRequestOneOf];

  @override
  final String wireName = r'TransactionsCreateRequestOneOf';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TransactionsCreateRequestOneOf object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(TransactionsCreateRequestOneOfTypeEnum),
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
    TransactionsCreateRequestOneOf object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TransactionsCreateRequestOneOfBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TransactionsCreateRequestOneOfTypeEnum),
          ) as TransactionsCreateRequestOneOfTypeEnum;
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
  TransactionsCreateRequestOneOf deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TransactionsCreateRequestOneOfBuilder();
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

class TransactionsCreateRequestOneOfTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'income')
  static const TransactionsCreateRequestOneOfTypeEnum income = _$transactionsCreateRequestOneOfTypeEnum_income;
  @BuiltValueEnumConst(wireName: r'expense')
  static const TransactionsCreateRequestOneOfTypeEnum expense = _$transactionsCreateRequestOneOfTypeEnum_expense;

  static Serializer<TransactionsCreateRequestOneOfTypeEnum> get serializer => _$transactionsCreateRequestOneOfTypeEnumSerializer;

  const TransactionsCreateRequestOneOfTypeEnum._(String name): super(name);

  static BuiltSet<TransactionsCreateRequestOneOfTypeEnum> get values => _$transactionsCreateRequestOneOfTypeEnumValues;
  static TransactionsCreateRequestOneOfTypeEnum valueOf(String name) => _$transactionsCreateRequestOneOfTypeEnumValueOf(name);
}

