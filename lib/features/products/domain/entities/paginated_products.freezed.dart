// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'paginated_products.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PaginatedProducts {

 List<Product> get items; int get total; int get skip; int get limit;
/// Create a copy of PaginatedProducts
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaginatedProductsCopyWith<PaginatedProducts> get copyWith => _$PaginatedProductsCopyWithImpl<PaginatedProducts>(this as PaginatedProducts, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PaginatedProducts;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaginatedProducts&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.skip, _this.skip) || other.skip == _this.skip)&&(identical(other.limit, _this.limit) || other.limit == _this.limit));
}


@override
int get hashCode {
  final _this = this as PaginatedProducts;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.total,_this.skip,_this.limit);
}

@override
String toString() {
  final _this = this as PaginatedProducts;
  return 'PaginatedProducts(items: ${_this.items}, total: ${_this.total}, skip: ${_this.skip}, limit: ${_this.limit})';
}


}

/// @nodoc
abstract mixin class $PaginatedProductsCopyWith<$Res>  {
  factory $PaginatedProductsCopyWith(PaginatedProducts value, $Res Function(PaginatedProducts) _then) = _$PaginatedProductsCopyWithImpl;
@useResult
$Res call({
 List<Product> items, int total, int skip, int limit
});




}
/// @nodoc
class _$PaginatedProductsCopyWithImpl<$Res>
    implements $PaginatedProductsCopyWith<$Res> {
  _$PaginatedProductsCopyWithImpl(this._self, this._then);

  final PaginatedProducts _self;
  final $Res Function(PaginatedProducts) _then;

/// Create a copy of PaginatedProducts
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? total = null,Object? skip = null,Object? limit = null,}) {
  return _then(PaginatedProducts(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<Product>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,skip: null == skip ? _self.skip : skip // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PaginatedProducts].
extension PaginatedProductsPatterns on PaginatedProducts {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaginatedProducts value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaginatedProducts() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaginatedProducts value)  $default,){
final _that = this;
switch (_that) {
case _PaginatedProducts():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaginatedProducts value)?  $default,){
final _that = this;
switch (_that) {
case _PaginatedProducts() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Product> items,  int total,  int skip,  int limit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaginatedProducts() when $default != null:
return $default(_that.items,_that.total,_that.skip,_that.limit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Product> items,  int total,  int skip,  int limit)  $default,) {final _that = this;
switch (_that) {
case _PaginatedProducts():
return $default(_that.items,_that.total,_that.skip,_that.limit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Product> items,  int total,  int skip,  int limit)?  $default,) {final _that = this;
switch (_that) {
case _PaginatedProducts() when $default != null:
return $default(_that.items,_that.total,_that.skip,_that.limit);case _:
  return null;

}
}

}

/// @nodoc


class _PaginatedProducts extends PaginatedProducts {
  const _PaginatedProducts({required  List<Product> items, required this.total, required this.skip, required this.limit}): _items = items,super._();
  

 final  List<Product> _items;
@override List<Product> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  int total;
@override final  int skip;
@override final  int limit;

/// Create a copy of PaginatedProducts
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaginatedProductsCopyWith<_PaginatedProducts> get copyWith => __$PaginatedProductsCopyWithImpl<_PaginatedProducts>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaginatedProducts&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.total, total) || other.total == total)&&(identical(other.skip, skip) || other.skip == skip)&&(identical(other.limit, limit) || other.limit == limit));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),total,skip,limit);
}

@override
String toString() {
    return 'PaginatedProducts(items: $items, total: $total, skip: $skip, limit: $limit)';
}


}

/// @nodoc
abstract mixin class _$PaginatedProductsCopyWith<$Res> implements $PaginatedProductsCopyWith<$Res> {
  factory _$PaginatedProductsCopyWith(_PaginatedProducts value, $Res Function(_PaginatedProducts) _then) = __$PaginatedProductsCopyWithImpl;
@override @useResult
$Res call({
 List<Product> items, int total, int skip, int limit
});




}
/// @nodoc
class __$PaginatedProductsCopyWithImpl<$Res>
    implements _$PaginatedProductsCopyWith<$Res> {
  __$PaginatedProductsCopyWithImpl(this._self, this._then);

  final _PaginatedProducts _self;
  final $Res Function(_PaginatedProducts) _then;

/// Create a copy of PaginatedProducts
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? total = null,Object? skip = null,Object? limit = null,}) {
  return _then(_PaginatedProducts(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Product>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,skip: null == skip ? _self.skip : skip // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
