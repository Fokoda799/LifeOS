//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'budgets_list200_response_budgets_inner.g.dart';

/// BudgetsList200ResponseBudgetsInner
///
/// Properties:
/// * [id] 
/// * [categoryId] 
/// * [currency] 
/// * [amount] 
/// * [spent] 
/// * [remaining] 
/// * [startsOn] 
@BuiltValue()
abstract class BudgetsList200ResponseBudgetsInner implements Built<BudgetsList200ResponseBudgetsInner, BudgetsList200ResponseBudgetsInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'categoryId')
  String? get categoryId;

  @BuiltValueField(wireName: r'currency')
  String get currency;

  @BuiltValueField(wireName: r'amount')
  String get amount;

  @BuiltValueField(wireName: r'spent')
  String get spent;

  @BuiltValueField(wireName: r'remaining')
  String get remaining;

  @BuiltValueField(wireName: r'startsOn')
  String get startsOn;

  BudgetsList200ResponseBudgetsInner._();

  factory BudgetsList200ResponseBudgetsInner([void updates(BudgetsList200ResponseBudgetsInnerBuilder b)]) = _$BudgetsList200ResponseBudgetsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BudgetsList200ResponseBudgetsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BudgetsList200ResponseBudgetsInner> get serializer => _$BudgetsList200ResponseBudgetsInnerSerializer();
}

class _$BudgetsList200ResponseBudgetsInnerSerializer implements PrimitiveSerializer<BudgetsList200ResponseBudgetsInner> {
  @override
  final Iterable<Type> types = const [BudgetsList200ResponseBudgetsInner, _$BudgetsList200ResponseBudgetsInner];

  @override
  final String wireName = r'BudgetsList200ResponseBudgetsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BudgetsList200ResponseBudgetsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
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
    yield r'amount';
    yield serializers.serialize(
      object.amount,
      specifiedType: const FullType(String),
    );
    yield r'spent';
    yield serializers.serialize(
      object.spent,
      specifiedType: const FullType(String),
    );
    yield r'remaining';
    yield serializers.serialize(
      object.remaining,
      specifiedType: const FullType(String),
    );
    yield r'startsOn';
    yield serializers.serialize(
      object.startsOn,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BudgetsList200ResponseBudgetsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BudgetsList200ResponseBudgetsInnerBuilder result,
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
        case r'amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.amount = valueDes;
          break;
        case r'spent':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.spent = valueDes;
          break;
        case r'remaining':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.remaining = valueDes;
          break;
        case r'startsOn':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.startsOn = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BudgetsList200ResponseBudgetsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BudgetsList200ResponseBudgetsInnerBuilder();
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

