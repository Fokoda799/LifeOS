//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:lifeos_api/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'body_list200_response_entries_inner.g.dart';

/// BodyList200ResponseEntriesInner
///
/// Properties:
/// * [id] 
/// * [date] 
/// * [weightKg] 
/// * [bodyFatPct] 
/// * [waistCm] 
/// * [createdAt] 
@BuiltValue()
abstract class BodyList200ResponseEntriesInner implements Built<BodyList200ResponseEntriesInner, BodyList200ResponseEntriesInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'date')
  Date get date;

  @BuiltValueField(wireName: r'weightKg')
  num get weightKg;

  @BuiltValueField(wireName: r'bodyFatPct')
  num? get bodyFatPct;

  @BuiltValueField(wireName: r'waistCm')
  num? get waistCm;

  @BuiltValueField(wireName: r'createdAt')
  DateTime get createdAt;

  BodyList200ResponseEntriesInner._();

  factory BodyList200ResponseEntriesInner([void updates(BodyList200ResponseEntriesInnerBuilder b)]) = _$BodyList200ResponseEntriesInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BodyList200ResponseEntriesInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BodyList200ResponseEntriesInner> get serializer => _$BodyList200ResponseEntriesInnerSerializer();
}

class _$BodyList200ResponseEntriesInnerSerializer implements PrimitiveSerializer<BodyList200ResponseEntriesInner> {
  @override
  final Iterable<Type> types = const [BodyList200ResponseEntriesInner, _$BodyList200ResponseEntriesInner];

  @override
  final String wireName = r'BodyList200ResponseEntriesInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BodyList200ResponseEntriesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'date';
    yield serializers.serialize(
      object.date,
      specifiedType: const FullType(Date),
    );
    yield r'weightKg';
    yield serializers.serialize(
      object.weightKg,
      specifiedType: const FullType(num),
    );
    yield r'bodyFatPct';
    yield object.bodyFatPct == null ? null : serializers.serialize(
      object.bodyFatPct,
      specifiedType: const FullType.nullable(num),
    );
    yield r'waistCm';
    yield object.waistCm == null ? null : serializers.serialize(
      object.waistCm,
      specifiedType: const FullType.nullable(num),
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
    BodyList200ResponseEntriesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BodyList200ResponseEntriesInnerBuilder result,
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
        case r'date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Date),
          ) as Date;
          result.date = valueDes;
          break;
        case r'weightKg':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.weightKg = valueDes;
          break;
        case r'bodyFatPct':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.bodyFatPct = valueDes;
          break;
        case r'waistCm':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.waistCm = valueDes;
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
  BodyList200ResponseEntriesInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BodyList200ResponseEntriesInnerBuilder();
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

