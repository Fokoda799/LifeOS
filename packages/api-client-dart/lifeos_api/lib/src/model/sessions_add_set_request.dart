//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'sessions_add_set_request.g.dart';

/// SessionsAddSetRequest
///
/// Properties:
/// * [reps] 
/// * [weightKg] 
/// * [durationSeconds] 
/// * [distanceMeters] 
/// * [done] 
@BuiltValue()
abstract class SessionsAddSetRequest implements Built<SessionsAddSetRequest, SessionsAddSetRequestBuilder> {
  @BuiltValueField(wireName: r'reps')
  int? get reps;

  @BuiltValueField(wireName: r'weightKg')
  num? get weightKg;

  @BuiltValueField(wireName: r'durationSeconds')
  int? get durationSeconds;

  @BuiltValueField(wireName: r'distanceMeters')
  int? get distanceMeters;

  @BuiltValueField(wireName: r'done')
  bool? get done;

  SessionsAddSetRequest._();

  factory SessionsAddSetRequest([void updates(SessionsAddSetRequestBuilder b)]) = _$SessionsAddSetRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SessionsAddSetRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SessionsAddSetRequest> get serializer => _$SessionsAddSetRequestSerializer();
}

class _$SessionsAddSetRequestSerializer implements PrimitiveSerializer<SessionsAddSetRequest> {
  @override
  final Iterable<Type> types = const [SessionsAddSetRequest, _$SessionsAddSetRequest];

  @override
  final String wireName = r'SessionsAddSetRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SessionsAddSetRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.reps != null) {
      yield r'reps';
      yield serializers.serialize(
        object.reps,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.weightKg != null) {
      yield r'weightKg';
      yield serializers.serialize(
        object.weightKg,
        specifiedType: const FullType.nullable(num),
      );
    }
    if (object.durationSeconds != null) {
      yield r'durationSeconds';
      yield serializers.serialize(
        object.durationSeconds,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.distanceMeters != null) {
      yield r'distanceMeters';
      yield serializers.serialize(
        object.distanceMeters,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.done != null) {
      yield r'done';
      yield serializers.serialize(
        object.done,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SessionsAddSetRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SessionsAddSetRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'reps':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.reps = valueDes;
          break;
        case r'weightKg':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.weightKg = valueDes;
          break;
        case r'durationSeconds':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.durationSeconds = valueDes;
          break;
        case r'distanceMeters':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.distanceMeters = valueDes;
          break;
        case r'done':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.done = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SessionsAddSetRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SessionsAddSetRequestBuilder();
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

