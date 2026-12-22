// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductListState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductListState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProductListState()';
}


}

/// @nodoc
class $ProductListStateCopyWith<$Res>  {
$ProductListStateCopyWith(ProductListState _, $Res Function(ProductListState) __);
}


/// Adds pattern-matching-related methods to [ProductListState].
extension ProductListStatePatterns on ProductListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ProductListInitial value)?  initial,TResult Function( ProductListLoading value)?  loading,TResult Function( ProductListEmpty value)?  empty,TResult Function( ProductListFailure value)?  failure,TResult Function( ProductListLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ProductListInitial() when initial != null:
return initial(_that);case ProductListLoading() when loading != null:
return loading(_that);case ProductListEmpty() when empty != null:
return empty(_that);case ProductListFailure() when failure != null:
return failure(_that);case ProductListLoaded() when loaded != null:
return loaded(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ProductListInitial value)  initial,required TResult Function( ProductListLoading value)  loading,required TResult Function( ProductListEmpty value)  empty,required TResult Function( ProductListFailure value)  failure,required TResult Function( ProductListLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case ProductListInitial():
return initial(_that);case ProductListLoading():
return loading(_that);case ProductListEmpty():
return empty(_that);case ProductListFailure():
return failure(_that);case ProductListLoaded():
return loaded(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ProductListInitial value)?  initial,TResult? Function( ProductListLoading value)?  loading,TResult? Function( ProductListEmpty value)?  empty,TResult? Function( ProductListFailure value)?  failure,TResult? Function( ProductListLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case ProductListInitial() when initial != null:
return initial(_that);case ProductListLoading() when loading != null:
return loading(_that);case ProductListEmpty() when empty != null:
return empty(_that);case ProductListFailure() when failure != null:
return failure(_that);case ProductListLoaded() when loaded != null:
return loaded(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( String searchQuery,  bool isRefreshing)?  empty,TResult Function( Failure failure)?  failure,TResult Function( List<Product> products,  bool isLoadingMore,  bool isRefreshing,  Failure? loadMoreFailure,  Failure? refreshFailure,  int refreshErrorVersion)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ProductListInitial() when initial != null:
return initial();case ProductListLoading() when loading != null:
return loading();case ProductListEmpty() when empty != null:
return empty(_that.searchQuery,_that.isRefreshing);case ProductListFailure() when failure != null:
return failure(_that.failure);case ProductListLoaded() when loaded != null:
return loaded(_that.products,_that.isLoadingMore,_that.isRefreshing,_that.loadMoreFailure,_that.refreshFailure,_that.refreshErrorVersion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( String searchQuery,  bool isRefreshing)  empty,required TResult Function( Failure failure)  failure,required TResult Function( List<Product> products,  bool isLoadingMore,  bool isRefreshing,  Failure? loadMoreFailure,  Failure? refreshFailure,  int refreshErrorVersion)  loaded,}) {final _that = this;
switch (_that) {
case ProductListInitial():
return initial();case ProductListLoading():
return loading();case ProductListEmpty():
return empty(_that.searchQuery,_that.isRefreshing);case ProductListFailure():
return failure(_that.failure);case ProductListLoaded():
return loaded(_that.products,_that.isLoadingMore,_that.isRefreshing,_that.loadMoreFailure,_that.refreshFailure,_that.refreshErrorVersion);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( String searchQuery,  bool isRefreshing)?  empty,TResult? Function( Failure failure)?  failure,TResult? Function( List<Product> products,  bool isLoadingMore,  bool isRefreshing,  Failure? loadMoreFailure,  Failure? refreshFailure,  int refreshErrorVersion)?  loaded,}) {final _that = this;
switch (_that) {
case ProductListInitial() when initial != null:
return initial();case ProductListLoading() when loading != null:
return loading();case ProductListEmpty() when empty != null:
return empty(_that.searchQuery,_that.isRefreshing);case ProductListFailure() when failure != null:
return failure(_that.failure);case ProductListLoaded() when loaded != null:
return loaded(_that.products,_that.isLoadingMore,_that.isRefreshing,_that.loadMoreFailure,_that.refreshFailure,_that.refreshErrorVersion);case _:
  return null;

}
}

}

/// @nodoc


class ProductListInitial implements ProductListState {
  const ProductListInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductListInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProductListState.initial()';
}


}




/// @nodoc


class ProductListLoading implements ProductListState {
  const ProductListLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductListLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProductListState.loading()';
}


}




/// @nodoc


class ProductListEmpty implements ProductListState {
  const ProductListEmpty({this.searchQuery = '', this.isRefreshing = false});
  

@JsonKey() final  String searchQuery;
@JsonKey() final  bool isRefreshing;

/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductListEmptyCopyWith<ProductListEmpty> get copyWith => _$ProductListEmptyCopyWithImpl<ProductListEmpty>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductListEmpty&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.isRefreshing, isRefreshing) || other.isRefreshing == isRefreshing));
}


@override
int get hashCode {
    return Object.hash(runtimeType,searchQuery,isRefreshing);
}

@override
String toString() {
    return 'ProductListState.empty(searchQuery: $searchQuery, isRefreshing: $isRefreshing)';
}


}

/// @nodoc
abstract mixin class $ProductListEmptyCopyWith<$Res> implements $ProductListStateCopyWith<$Res> {
  factory $ProductListEmptyCopyWith(ProductListEmpty value, $Res Function(ProductListEmpty) _then) = _$ProductListEmptyCopyWithImpl;
@useResult
$Res call({
 String searchQuery, bool isRefreshing
});




}
/// @nodoc
class _$ProductListEmptyCopyWithImpl<$Res>
    implements $ProductListEmptyCopyWith<$Res> {
  _$ProductListEmptyCopyWithImpl(this._self, this._then);

  final ProductListEmpty _self;
  final $Res Function(ProductListEmpty) _then;

/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? searchQuery = null,Object? isRefreshing = null,}) {
  return _then(ProductListEmpty(
searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ProductListFailure implements ProductListState {
  const ProductListFailure(this.failure);
  

 final  Failure failure;

/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductListFailureCopyWith<ProductListFailure> get copyWith => _$ProductListFailureCopyWithImpl<ProductListFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductListFailure&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'ProductListState.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $ProductListFailureCopyWith<$Res> implements $ProductListStateCopyWith<$Res> {
  factory $ProductListFailureCopyWith(ProductListFailure value, $Res Function(ProductListFailure) _then) = _$ProductListFailureCopyWithImpl;
@useResult
$Res call({
 Failure failure
});




}
/// @nodoc
class _$ProductListFailureCopyWithImpl<$Res>
    implements $ProductListFailureCopyWith<$Res> {
  _$ProductListFailureCopyWithImpl(this._self, this._then);

  final ProductListFailure _self;
  final $Res Function(ProductListFailure) _then;

/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(ProductListFailure(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}


}

/// @nodoc


class ProductListLoaded implements ProductListState {
  const ProductListLoaded({required  List<Product> products, this.isLoadingMore = false, this.isRefreshing = false, this.loadMoreFailure, this.refreshFailure, this.refreshErrorVersion = 0}): _products = products;
  

 final  List<Product> _products;
 List<Product> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}

@JsonKey() final  bool isLoadingMore;
@JsonKey() final  bool isRefreshing;
 final  Failure? loadMoreFailure;
 final  Failure? refreshFailure;
@JsonKey() final  int refreshErrorVersion;

/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductListLoadedCopyWith<ProductListLoaded> get copyWith => _$ProductListLoadedCopyWithImpl<ProductListLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductListLoaded&&const DeepCollectionEquality().equals(other.products, _products)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.isRefreshing, isRefreshing) || other.isRefreshing == isRefreshing)&&(identical(other.loadMoreFailure, loadMoreFailure) || other.loadMoreFailure == loadMoreFailure)&&(identical(other.refreshFailure, refreshFailure) || other.refreshFailure == refreshFailure)&&(identical(other.refreshErrorVersion, refreshErrorVersion) || other.refreshErrorVersion == refreshErrorVersion));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_products),isLoadingMore,isRefreshing,loadMoreFailure,refreshFailure,refreshErrorVersion);
}

@override
String toString() {
    return 'ProductListState.loaded(products: $products, isLoadingMore: $isLoadingMore, isRefreshing: $isRefreshing, loadMoreFailure: $loadMoreFailure, refreshFailure: $refreshFailure, refreshErrorVersion: $refreshErrorVersion)';
}


}

/// @nodoc
abstract mixin class $ProductListLoadedCopyWith<$Res> implements $ProductListStateCopyWith<$Res> {
  factory $ProductListLoadedCopyWith(ProductListLoaded value, $Res Function(ProductListLoaded) _then) = _$ProductListLoadedCopyWithImpl;
@useResult
$Res call({
 List<Product> products, bool isLoadingMore, bool isRefreshing, Failure? loadMoreFailure, Failure? refreshFailure, int refreshErrorVersion
});




}
/// @nodoc
class _$ProductListLoadedCopyWithImpl<$Res>
    implements $ProductListLoadedCopyWith<$Res> {
  _$ProductListLoadedCopyWithImpl(this._self, this._then);

  final ProductListLoaded _self;
  final $Res Function(ProductListLoaded) _then;

/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? products = null,Object? isLoadingMore = null,Object? isRefreshing = null,Object? loadMoreFailure = freezed,Object? refreshFailure = freezed,Object? refreshErrorVersion = null,}) {
  return _then(ProductListLoaded(
products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<Product>,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,loadMoreFailure: freezed == loadMoreFailure ? _self.loadMoreFailure : loadMoreFailure // ignore: cast_nullable_to_non_nullable
as Failure?,refreshFailure: freezed == refreshFailure ? _self.refreshFailure : refreshFailure // ignore: cast_nullable_to_non_nullable
as Failure?,refreshErrorVersion: null == refreshErrorVersion ? _self.refreshErrorVersion : refreshErrorVersion // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
