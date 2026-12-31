//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:lifeos_api/src/model/budgets_list200_response_budgets_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'budgets_list200_response.g.dart';

/// BudgetsList200Response
///
/// Properties:
/// * [month] 
/// * [budgets] 
@BuiltValue()
abstract class BudgetsList200Response implements Built<BudgetsList200Response, BudgetsList200ResponseBuilder> {
  @BuiltValueField(wireName: r'month')
  String get month;

  @BuiltValueField(wireName: r'budgets')
  BuiltList<BudgetsList200ResponseBudgetsInner> get budgets;

  BudgetsList200Response._();

  factory BudgetsList200Response([void updates(BudgetsList200ResponseBuilder b)]) = _$BudgetsList200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BudgetsList200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BudgetsList200Response> get serializer => _$BudgetsList200ResponseSerializer();
}

class _$BudgetsList200ResponseSerializer implements PrimitiveSerializer<BudgetsList200Response> {
  @override
  final Iterable<Type> types = const [BudgetsList200Response, _$BudgetsList200Response];

  @override
  final String wireName = r'BudgetsList200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BudgetsList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'month';
    yield serializers.serialize(
      object.month,
      specifiedType: const FullType(String),
    );
    yield r'budgets';
    yield serializers.serialize(
      object.budgets,
      specifiedType: const FullType(BuiltList, [FullType(BudgetsList200ResponseBudgetsInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BudgetsList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BudgetsList200ResponseBuilder result,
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
        case r'budgets':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(BudgetsList200ResponseBudgetsInner)]),
          ) as BuiltList<BudgetsList200ResponseBudgetsInner>;
          result.budgets.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BudgetsList200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BudgetsList200ResponseBuilder();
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

