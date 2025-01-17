//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'httputil_http_error.g.dart';

/// HttputilHTTPError
///
/// Properties:
/// * [code] 
/// * [message] 
@BuiltValue()
abstract class HttputilHTTPError implements Built<HttputilHTTPError, HttputilHTTPErrorBuilder> {
  @BuiltValueField(wireName: r'code')
  int? get code;

  @BuiltValueField(wireName: r'message')
  String? get message;

  HttputilHTTPError._();

  factory HttputilHTTPError([void updates(HttputilHTTPErrorBuilder b)]) = _$HttputilHTTPError;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(HttputilHTTPErrorBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<HttputilHTTPError> get serializer => _$HttputilHTTPErrorSerializer();
}

class _$HttputilHTTPErrorSerializer implements PrimitiveSerializer<HttputilHTTPError> {
  @override
  final Iterable<Type> types = const [HttputilHTTPError, _$HttputilHTTPError];

  @override
  final String wireName = r'HttputilHTTPError';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    HttputilHTTPError object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.code != null) {
      yield r'code';
      yield serializers.serialize(
        object.code,
        specifiedType: const FullType(int),
      );
    }
    if (object.message != null) {
      yield r'message';
      yield serializers.serialize(
        object.message,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    HttputilHTTPError object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required HttputilHTTPErrorBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.code = valueDes;
          break;
        case r'message':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.message = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  HttputilHTTPError deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = HttputilHTTPErrorBuilder();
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

