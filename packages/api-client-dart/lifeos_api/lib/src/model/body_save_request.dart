//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:lifeos_api/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'body_save_request.g.dart';

/// BodySaveRequest
///
/// Properties:
/// * [date] 
/// * [weightKg] 
/// * [bodyFatPct] 
/// * [waistCm] 
@BuiltValue()
abstract class BodySaveRequest implements Built<BodySaveRequest, BodySaveRequestBuilder> {
  @BuiltValueField(wireName: r'date')
  Date get date;

  @BuiltValueField(wireName: r'weightKg')
  num get weightKg;

  @BuiltValueField(wireName: r'bodyFatPct')
  num? get bodyFatPct;

  @BuiltValueField(wireName: r'waistCm')
  num? get waistCm;

  BodySaveRequest._();

  factory BodySaveRequest([void updates(BodySaveRequestBuilder b)]) = _$BodySaveRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BodySaveRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BodySaveRequest> get serializer => _$BodySaveRequestSerializer();
}

class _$BodySaveRequestSerializer implements PrimitiveSerializer<BodySaveRequest> {
  @override
  final Iterable<Type> types = const [BodySaveRequest, _$BodySaveRequest];

  @override
  final String wireName = r'BodySaveRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BodySaveRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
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
    if (object.bodyFatPct != null) {
      yield r'bodyFatPct';
      yield serializers.serialize(
        object.bodyFatPct,
        specifiedType: const FullType.nullable(num),
      );
    }
    if (object.waistCm != null) {
      yield r'waistCm';
      yield serializers.serialize(
        object.waistCm,
        specifiedType: const FullType.nullable(num),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    BodySaveRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BodySaveRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BodySaveRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BodySaveRequestBuilder();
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

