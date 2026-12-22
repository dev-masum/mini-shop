// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'paginated_products_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PaginatedProductsModel {

 List<ProductModel> get products; int get total; int get skip; int get limit;
/// Create a copy of PaginatedProductsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaginatedProductsModelCopyWith<PaginatedProductsModel> get copyWith => _$PaginatedProductsModelCopyWithImpl<PaginatedProductsModel>(this as PaginatedProductsModel, _$identity);

  /// Serializes this PaginatedProductsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PaginatedProductsModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaginatedProductsModel&&const DeepCollectionEquality().equals(other.products, _this.products)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.skip, _this.skip) || other.skip == _this.skip)&&(identical(other.limit, _this.limit) || other.limit == _this.limit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PaginatedProductsModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.products),_this.total,_this.skip,_this.limit);
}

@override
String toString() {
  final _this = this as PaginatedProductsModel;
  return 'PaginatedProductsModel(products: ${_this.products}, total: ${_this.total}, skip: ${_this.skip}, limit: ${_this.limit})';
}


}

/// @nodoc
abstract mixin class $PaginatedProductsModelCopyWith<$Res>  {
  factory $PaginatedProductsModelCopyWith(PaginatedProductsModel value, $Res Function(PaginatedProductsModel) _then) = _$PaginatedProductsModelCopyWithImpl;
@useResult
$Res call({
 List<ProductModel> products, int total, int skip, int limit
});




}
/// @nodoc
class _$PaginatedProductsModelCopyWithImpl<$Res>
    implements $PaginatedProductsModelCopyWith<$Res> {
  _$PaginatedProductsModelCopyWithImpl(this._self, this._then);

  final PaginatedProductsModel _self;
  final $Res Function(PaginatedProductsModel) _then;

/// Create a copy of PaginatedProductsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? products = null,Object? total = null,Object? skip = null,Object? limit = null,}) {
  return _then(PaginatedProductsModel(
products: null == products ? _self.products : products // ignore: cast_nullable_to_non_nullable
as List<ProductModel>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,skip: null == skip ? _self.skip : skip // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PaginatedProductsModel].
extension PaginatedProductsModelPatterns on PaginatedProductsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaginatedProductsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaginatedProductsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaginatedProductsModel value)  $default,){
final _that = this;
switch (_that) {
case _PaginatedProductsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaginatedProductsModel value)?  $default,){
final _that = this;
switch (_that) {
case _PaginatedProductsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ProductModel> products,  int total,  int skip,  int limit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaginatedProductsModel() when $default != null:
return $default(_that.products,_that.total,_that.skip,_that.limit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ProductModel> products,  int total,  int skip,  int limit)  $default,) {final _that = this;
switch (_that) {
case _PaginatedProductsModel():
return $default(_that.products,_that.total,_that.skip,_that.limit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ProductModel> products,  int total,  int skip,  int limit)?  $default,) {final _that = this;
switch (_that) {
case _PaginatedProductsModel() when $default != null:
return $default(_that.products,_that.total,_that.skip,_that.limit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PaginatedProductsModel extends PaginatedProductsModel {
  const _PaginatedProductsModel({ List<ProductModel> products = const <ProductModel>[], this.total = 0, this.skip = 0, this.limit = 10}): _products = products,super._();
  factory _PaginatedProductsModel.fromJson(Map<String, dynamic> json) => _$PaginatedProductsModelFromJson(json);

 final  List<ProductModel> _products;
@override@JsonKey() List<ProductModel> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}

@override@JsonKey() final  int total;
@override@JsonKey() final  int skip;
@override@JsonKey() final  int limit;

/// Create a copy of PaginatedProductsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaginatedProductsModelCopyWith<_PaginatedProductsModel> get copyWith => __$PaginatedProductsModelCopyWithImpl<_PaginatedProductsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaginatedProductsModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaginatedProductsModel&&const DeepCollectionEquality().equals(other.products, _products)&&(identical(other.total, total) || other.total == total)&&(identical(other.skip, skip) || other.skip == skip)&&(identical(other.limit, limit) || other.limit == limit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_products),total,skip,limit);
}

@override
String toString() {
    return 'PaginatedProductsModel(products: $products, total: $total, skip: $skip, limit: $limit)';
}


}

/// @nodoc
abstract mixin class _$PaginatedProductsModelCopyWith<$Res> implements $PaginatedProductsModelCopyWith<$Res> {
  factory _$PaginatedProductsModelCopyWith(_PaginatedProductsModel value, $Res Function(_PaginatedProductsModel) _then) = __$PaginatedProductsModelCopyWithImpl;
@override @useResult
$Res call({
 List<ProductModel> products, int total, int skip, int limit
});




}
/// @nodoc
class __$PaginatedProductsModelCopyWithImpl<$Res>
    implements _$PaginatedProductsModelCopyWith<$Res> {
  __$PaginatedProductsModelCopyWithImpl(this._self, this._then);

  final _PaginatedProductsModel _self;
  final $Res Function(_PaginatedProductsModel) _then;

/// Create a copy of PaginatedProductsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? products = null,Object? total = null,Object? skip = null,Object? limit = null,}) {
  return _then(_PaginatedProductsModel(
products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<ProductModel>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,skip: null == skip ? _self.skip : skip // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
