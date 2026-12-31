//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'sessions_start201_response_exercises_inner_sets_inner.g.dart';

/// SessionsStart201ResponseExercisesInnerSetsInner
///
/// Properties:
/// * [id] 
/// * [position] 
/// * [reps] 
/// * [weightKg] 
/// * [durationSeconds] 
/// * [distanceMeters] 
/// * [done] 
@BuiltValue()
abstract class SessionsStart201ResponseExercisesInnerSetsInner implements Built<SessionsStart201ResponseExercisesInnerSetsInner, SessionsStart201ResponseExercisesInnerSetsInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'position')
  int get position;

  @BuiltValueField(wireName: r'reps')
  int? get reps;

  @BuiltValueField(wireName: r'weightKg')
  num? get weightKg;

  @BuiltValueField(wireName: r'durationSeconds')
  int? get durationSeconds;

  @BuiltValueField(wireName: r'distanceMeters')
  int? get distanceMeters;

  @BuiltValueField(wireName: r'done')
  bool get done;

  SessionsStart201ResponseExercisesInnerSetsInner._();

  factory SessionsStart201ResponseExercisesInnerSetsInner([void updates(SessionsStart201ResponseExercisesInnerSetsInnerBuilder b)]) = _$SessionsStart201ResponseExercisesInnerSetsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SessionsStart201ResponseExercisesInnerSetsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SessionsStart201ResponseExercisesInnerSetsInner> get serializer => _$SessionsStart201ResponseExercisesInnerSetsInnerSerializer();
}

class _$SessionsStart201ResponseExercisesInnerSetsInnerSerializer implements PrimitiveSerializer<SessionsStart201ResponseExercisesInnerSetsInner> {
  @override
  final Iterable<Type> types = const [SessionsStart201ResponseExercisesInnerSetsInner, _$SessionsStart201ResponseExercisesInnerSetsInner];

  @override
  final String wireName = r'SessionsStart201ResponseExercisesInnerSetsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SessionsStart201ResponseExercisesInnerSetsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'position';
    yield serializers.serialize(
      object.position,
      specifiedType: const FullType(int),
    );
    yield r'reps';
    yield object.reps == null ? null : serializers.serialize(
      object.reps,
      specifiedType: const FullType.nullable(int),
    );
    yield r'weightKg';
    yield object.weightKg == null ? null : serializers.serialize(
      object.weightKg,
      specifiedType: const FullType.nullable(num),
    );
    yield r'durationSeconds';
    yield object.durationSeconds == null ? null : serializers.serialize(
      object.durationSeconds,
      specifiedType: const FullType.nullable(int),
    );
    yield r'distanceMeters';
    yield object.distanceMeters == null ? null : serializers.serialize(
      object.distanceMeters,
      specifiedType: const FullType.nullable(int),
    );
    yield r'done';
    yield serializers.serialize(
      object.done,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SessionsStart201ResponseExercisesInnerSetsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SessionsStart201ResponseExercisesInnerSetsInnerBuilder result,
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
        case r'position':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.position = valueDes;
          break;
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
  SessionsStart201ResponseExercisesInnerSetsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SessionsStart201ResponseExercisesInnerSetsInnerBuilder();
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

