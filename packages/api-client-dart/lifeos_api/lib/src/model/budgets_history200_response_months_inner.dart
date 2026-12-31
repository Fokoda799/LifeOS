//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'budgets_history200_response_months_inner.g.dart';

/// BudgetsHistory200ResponseMonthsInner
///
/// Properties:
/// * [month] 
/// * [currency] 
/// * [limit] 
/// * [spent] 
/// * [leftover] 
@BuiltValue()
abstract class BudgetsHistory200ResponseMonthsInner implements Built<BudgetsHistory200ResponseMonthsInner, BudgetsHistory200ResponseMonthsInnerBuilder> {
  @BuiltValueField(wireName: r'month')
  String get month;

  @BuiltValueField(wireName: r'currency')
  String get currency;

  @BuiltValueField(wireName: r'limit')
  String get limit;

  @BuiltValueField(wireName: r'spent')
  String get spent;

  @BuiltValueField(wireName: r'leftover')
  String get leftover;

  BudgetsHistory200ResponseMonthsInner._();

  factory BudgetsHistory200ResponseMonthsInner([void updates(BudgetsHistory200ResponseMonthsInnerBuilder b)]) = _$BudgetsHistory200ResponseMonthsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BudgetsHistory200ResponseMonthsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BudgetsHistory200ResponseMonthsInner> get serializer => _$BudgetsHistory200ResponseMonthsInnerSerializer();
}

class _$BudgetsHistory200ResponseMonthsInnerSerializer implements PrimitiveSerializer<BudgetsHistory200ResponseMonthsInner> {
  @override
  final Iterable<Type> types = const [BudgetsHistory200ResponseMonthsInner, _$BudgetsHistory200ResponseMonthsInner];

  @override
  final String wireName = r'BudgetsHistory200ResponseMonthsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BudgetsHistory200ResponseMonthsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'month';
    yield serializers.serialize(
      object.month,
      specifiedType: const FullType(String),
    );
    yield r'currency';
    yield serializers.serialize(
      object.currency,
      specifiedType: const FullType(String),
    );
    yield r'limit';
    yield serializers.serialize(
      object.limit,
      specifiedType: const FullType(String),
    );
    yield r'spent';
    yield serializers.serialize(
      object.spent,
      specifiedType: const FullType(String),
    );
    yield r'leftover';
    yield serializers.serialize(
      object.leftover,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BudgetsHistory200ResponseMonthsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BudgetsHistory200ResponseMonthsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'month':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.month = valueDes;
          break;
        case r'currency':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.currency = valueDes;
          break;
        case r'limit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.limit = valueDes;
          break;
        case r'spent':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.spent = valueDes;
          break;
        case r'leftover':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.leftover = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BudgetsHistory200ResponseMonthsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BudgetsHistory200ResponseMonthsInnerBuilder();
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

