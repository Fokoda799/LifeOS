// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feedback_create_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const FeedbackCreateRequestCategoryEnum
    _$feedbackCreateRequestCategoryEnum_bug =
    const FeedbackCreateRequestCategoryEnum._('bug');
const FeedbackCreateRequestCategoryEnum
    _$feedbackCreateRequestCategoryEnum_idea =
    const FeedbackCreateRequestCategoryEnum._('idea');
const FeedbackCreateRequestCategoryEnum
    _$feedbackCreateRequestCategoryEnum_praise =
    const FeedbackCreateRequestCategoryEnum._('praise');
const FeedbackCreateRequestCategoryEnum
    _$feedbackCreateRequestCategoryEnum_other =
    const FeedbackCreateRequestCategoryEnum._('other');

FeedbackCreateRequestCategoryEnum _$feedbackCreateRequestCategoryEnumValueOf(
    String name) {
  switch (name) {
    case 'bug':
      return _$feedbackCreateRequestCategoryEnum_bug;
    case 'idea':
      return _$feedbackCreateRequestCategoryEnum_idea;
    case 'praise':
      return _$feedbackCreateRequestCategoryEnum_praise;
    case 'other':
      return _$feedbackCreateRequestCategoryEnum_other;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<FeedbackCreateRequestCategoryEnum>
    _$feedbackCreateRequestCategoryEnumValues = BuiltSet<
        FeedbackCreateRequestCategoryEnum>(const <FeedbackCreateRequestCategoryEnum>[
  _$feedbackCreateRequestCategoryEnum_bug,
  _$feedbackCreateRequestCategoryEnum_idea,
  _$feedbackCreateRequestCategoryEnum_praise,
  _$feedbackCreateRequestCategoryEnum_other,
]);

Serializer<FeedbackCreateRequestCategoryEnum>
    _$feedbackCreateRequestCategoryEnumSerializer =
    _$FeedbackCreateRequestCategoryEnumSerializer();

class _$FeedbackCreateRequestCategoryEnumSerializer
    implements PrimitiveSerializer<FeedbackCreateRequestCategoryEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'bug': 'bug',
    'idea': 'idea',
    'praise': 'praise',
    'other': 'other',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'bug': 'bug',
    'idea': 'idea',
    'praise': 'praise',
    'other': 'other',
  };

  @override
  final Iterable<Type> types = const <Type>[FeedbackCreateRequestCategoryEnum];
  @override
  final String wireName = 'FeedbackCreateRequestCategoryEnum';

  @override
  Object serialize(
          Serializers serializers, FeedbackCreateRequestCategoryEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  FeedbackCreateRequestCategoryEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      FeedbackCreateRequestCategoryEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$FeedbackCreateRequest extends FeedbackCreateRequest {
  @override
  final FeedbackCreateRequestCategoryEnum category;
  @override
  final String message;
  @override
  final String? page;

  factory _$FeedbackCreateRequest(
          [void Function(FeedbackCreateRequestBuilder)? updates]) =>
      (FeedbackCreateRequestBuilder()..update(updates))._build();

  _$FeedbackCreateRequest._(
      {required this.category, required this.message, this.page})
      : super._();
  @override
  FeedbackCreateRequest rebuild(
          void Function(FeedbackCreateRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  FeedbackCreateRequestBuilder toBuilder() =>
      FeedbackCreateRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FeedbackCreateRequest &&
        category == other.category &&
        message == other.message &&
        page == other.page;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, category.hashCode);
    _$hash = $jc(_$hash, message.hashCode);
    _$hash = $jc(_$hash, page.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'FeedbackCreateRequest')
          ..add('category', category)
          ..add('message', message)
          ..add('page', page))
        .toString();
  }
}

class FeedbackCreateRequestBuilder
    implements Builder<FeedbackCreateRequest, FeedbackCreateRequestBuilder> {
  _$FeedbackCreateRequest? _$v;

  FeedbackCreateRequestCategoryEnum? _category;
  FeedbackCreateRequestCategoryEnum? get category => _$this._category;
  set category(FeedbackCreateRequestCategoryEnum? category) =>
      _$this._category = category;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  String? _page;
  String? get page => _$this._page;
  set page(String? page) => _$this._page = page;

  FeedbackCreateRequestBuilder() {
    FeedbackCreateRequest._defaults(this);
  }

  FeedbackCreateRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _category = $v.category;
      _message = $v.message;
      _page = $v.page;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(FeedbackCreateRequest other) {
    _$v = other as _$FeedbackCreateRequest;
  }

  @override
  void update(void Function(FeedbackCreateRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  FeedbackCreateRequest build() => _build();

  _$FeedbackCreateRequest _build() {
    final _$result = _$v ??
        _$FeedbackCreateRequest._(
          category: BuiltValueNullFieldError.checkNotNull(
              category, r'FeedbackCreateRequest', 'category'),
          message: BuiltValueNullFieldError.checkNotNull(
              message, r'FeedbackCreateRequest', 'message'),
          page: page,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
