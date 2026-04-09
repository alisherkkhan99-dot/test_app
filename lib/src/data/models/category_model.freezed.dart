// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'category_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NewsCategory {

 String get id; String get nameKey;
/// Create a copy of NewsCategory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewsCategoryCopyWith<NewsCategory> get copyWith => _$NewsCategoryCopyWithImpl<NewsCategory>(this as NewsCategory, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewsCategory&&(identical(other.id, id) || other.id == id)&&(identical(other.nameKey, nameKey) || other.nameKey == nameKey));
}


@override
int get hashCode => Object.hash(runtimeType,id,nameKey);

@override
String toString() {
  return 'NewsCategory(id: $id, nameKey: $nameKey)';
}


}

/// @nodoc
abstract mixin class $NewsCategoryCopyWith<$Res>  {
  factory $NewsCategoryCopyWith(NewsCategory value, $Res Function(NewsCategory) _then) = _$NewsCategoryCopyWithImpl;
@useResult
$Res call({
 String id, String nameKey
});




}
/// @nodoc
class _$NewsCategoryCopyWithImpl<$Res>
    implements $NewsCategoryCopyWith<$Res> {
  _$NewsCategoryCopyWithImpl(this._self, this._then);

  final NewsCategory _self;
  final $Res Function(NewsCategory) _then;

/// Create a copy of NewsCategory
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nameKey = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameKey: null == nameKey ? _self.nameKey : nameKey // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [NewsCategory].
extension NewsCategoryPatterns on NewsCategory {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NewsCategory value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NewsCategory() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NewsCategory value)  $default,){
final _that = this;
switch (_that) {
case _NewsCategory():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NewsCategory value)?  $default,){
final _that = this;
switch (_that) {
case _NewsCategory() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String nameKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NewsCategory() when $default != null:
return $default(_that.id,_that.nameKey);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String nameKey)  $default,) {final _that = this;
switch (_that) {
case _NewsCategory():
return $default(_that.id,_that.nameKey);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String nameKey)?  $default,) {final _that = this;
switch (_that) {
case _NewsCategory() when $default != null:
return $default(_that.id,_that.nameKey);case _:
  return null;

}
}

}

/// @nodoc


class _NewsCategory implements NewsCategory {
  const _NewsCategory({required this.id, required this.nameKey});
  

@override final  String id;
@override final  String nameKey;

/// Create a copy of NewsCategory
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NewsCategoryCopyWith<_NewsCategory> get copyWith => __$NewsCategoryCopyWithImpl<_NewsCategory>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NewsCategory&&(identical(other.id, id) || other.id == id)&&(identical(other.nameKey, nameKey) || other.nameKey == nameKey));
}


@override
int get hashCode => Object.hash(runtimeType,id,nameKey);

@override
String toString() {
  return 'NewsCategory(id: $id, nameKey: $nameKey)';
}


}

/// @nodoc
abstract mixin class _$NewsCategoryCopyWith<$Res> implements $NewsCategoryCopyWith<$Res> {
  factory _$NewsCategoryCopyWith(_NewsCategory value, $Res Function(_NewsCategory) _then) = __$NewsCategoryCopyWithImpl;
@override @useResult
$Res call({
 String id, String nameKey
});




}
/// @nodoc
class __$NewsCategoryCopyWithImpl<$Res>
    implements _$NewsCategoryCopyWith<$Res> {
  __$NewsCategoryCopyWithImpl(this._self, this._then);

  final _NewsCategory _self;
  final $Res Function(_NewsCategory) _then;

/// Create a copy of NewsCategory
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nameKey = null,}) {
  return _then(_NewsCategory(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameKey: null == nameKey ? _self.nameKey : nameKey // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
