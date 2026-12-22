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

 ProductListStatus get status; List<Product> get products; List<Category> get categories; String? get selectedCategorySlug; String get searchQuery; int get skip; int get total; bool get hasReachedMax; bool get isLoadingMore; Failure? get failure; Failure? get loadMoreFailure; Failure? get refreshFailure; int get refreshErrorVersion;
/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductListStateCopyWith<ProductListState> get copyWith => _$ProductListStateCopyWithImpl<ProductListState>(this as ProductListState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProductListState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductListState&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.products, _this.products)&&const DeepCollectionEquality().equals(other.categories, _this.categories)&&(identical(other.selectedCategorySlug, _this.selectedCategorySlug) || other.selectedCategorySlug == _this.selectedCategorySlug)&&(identical(other.searchQuery, _this.searchQuery) || other.searchQuery == _this.searchQuery)&&(identical(other.skip, _this.skip) || other.skip == _this.skip)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.hasReachedMax, _this.hasReachedMax) || other.hasReachedMax == _this.hasReachedMax)&&(identical(other.isLoadingMore, _this.isLoadingMore) || other.isLoadingMore == _this.isLoadingMore)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.loadMoreFailure, _this.loadMoreFailure) || other.loadMoreFailure == _this.loadMoreFailure)&&(identical(other.refreshFailure, _this.refreshFailure) || other.refreshFailure == _this.refreshFailure)&&(identical(other.refreshErrorVersion, _this.refreshErrorVersion) || other.refreshErrorVersion == _this.refreshErrorVersion));
}


@override
int get hashCode {
  final _this = this as ProductListState;
  return Object.hash(runtimeType,_this.status,const DeepCollectionEquality().hash(_this.products),const DeepCollectionEquality().hash(_this.categories),_this.selectedCategorySlug,_this.searchQuery,_this.skip,_this.total,_this.hasReachedMax,_this.isLoadingMore,_this.failure,_this.loadMoreFailure,_this.refreshFailure,_this.refreshErrorVersion);
}

@override
String toString() {
  final _this = this as ProductListState;
  return 'ProductListState(status: ${_this.status}, products: ${_this.products}, categories: ${_this.categories}, selectedCategorySlug: ${_this.selectedCategorySlug}, searchQuery: ${_this.searchQuery}, skip: ${_this.skip}, total: ${_this.total}, hasReachedMax: ${_this.hasReachedMax}, isLoadingMore: ${_this.isLoadingMore}, failure: ${_this.failure}, loadMoreFailure: ${_this.loadMoreFailure}, refreshFailure: ${_this.refreshFailure}, refreshErrorVersion: ${_this.refreshErrorVersion})';
}


}

/// @nodoc
abstract mixin class $ProductListStateCopyWith<$Res>  {
  factory $ProductListStateCopyWith(ProductListState value, $Res Function(ProductListState) _then) = _$ProductListStateCopyWithImpl;
@useResult
$Res call({
 ProductListStatus status, List<Product> products, List<Category> categories, String? selectedCategorySlug, String searchQuery, int skip, int total, bool hasReachedMax, bool isLoadingMore, Failure? failure, Failure? loadMoreFailure, Failure? refreshFailure, int refreshErrorVersion
});


$FailureCopyWith<$Res>? get failure;$FailureCopyWith<$Res>? get loadMoreFailure;$FailureCopyWith<$Res>? get refreshFailure;

}
/// @nodoc
class _$ProductListStateCopyWithImpl<$Res>
    implements $ProductListStateCopyWith<$Res> {
  _$ProductListStateCopyWithImpl(this._self, this._then);

  final ProductListState _self;
  final $Res Function(ProductListState) _then;

/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? products = null,Object? categories = null,Object? selectedCategorySlug = freezed,Object? searchQuery = null,Object? skip = null,Object? total = null,Object? hasReachedMax = null,Object? isLoadingMore = null,Object? failure = freezed,Object? loadMoreFailure = freezed,Object? refreshFailure = freezed,Object? refreshErrorVersion = null,}) {
  return _then(ProductListState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProductListStatus,products: null == products ? _self.products : products // ignore: cast_nullable_to_non_nullable
as List<Product>,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<Category>,selectedCategorySlug: freezed == selectedCategorySlug ? _self.selectedCategorySlug : selectedCategorySlug // ignore: cast_nullable_to_non_nullable
as String?,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,skip: null == skip ? _self.skip : skip // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,hasReachedMax: null == hasReachedMax ? _self.hasReachedMax : hasReachedMax // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,loadMoreFailure: freezed == loadMoreFailure ? _self.loadMoreFailure : loadMoreFailure // ignore: cast_nullable_to_non_nullable
as Failure?,refreshFailure: freezed == refreshFailure ? _self.refreshFailure : refreshFailure // ignore: cast_nullable_to_non_nullable
as Failure?,refreshErrorVersion: null == refreshErrorVersion ? _self.refreshErrorVersion : refreshErrorVersion // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get loadMoreFailure {
    if (_self.loadMoreFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.loadMoreFailure!, (value) {
    return _then(_self.copyWith(loadMoreFailure: value));
  });
}/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get refreshFailure {
    if (_self.refreshFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.refreshFailure!, (value) {
    return _then(_self.copyWith(refreshFailure: value));
  });
}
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductListState value)  $default,){
final _that = this;
switch (_that) {
case _ProductListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductListState value)?  $default,){
final _that = this;
switch (_that) {
case _ProductListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProductListStatus status,  List<Product> products,  List<Category> categories,  String? selectedCategorySlug,  String searchQuery,  int skip,  int total,  bool hasReachedMax,  bool isLoadingMore,  Failure? failure,  Failure? loadMoreFailure,  Failure? refreshFailure,  int refreshErrorVersion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductListState() when $default != null:
return $default(_that.status,_that.products,_that.categories,_that.selectedCategorySlug,_that.searchQuery,_that.skip,_that.total,_that.hasReachedMax,_that.isLoadingMore,_that.failure,_that.loadMoreFailure,_that.refreshFailure,_that.refreshErrorVersion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProductListStatus status,  List<Product> products,  List<Category> categories,  String? selectedCategorySlug,  String searchQuery,  int skip,  int total,  bool hasReachedMax,  bool isLoadingMore,  Failure? failure,  Failure? loadMoreFailure,  Failure? refreshFailure,  int refreshErrorVersion)  $default,) {final _that = this;
switch (_that) {
case _ProductListState():
return $default(_that.status,_that.products,_that.categories,_that.selectedCategorySlug,_that.searchQuery,_that.skip,_that.total,_that.hasReachedMax,_that.isLoadingMore,_that.failure,_that.loadMoreFailure,_that.refreshFailure,_that.refreshErrorVersion);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProductListStatus status,  List<Product> products,  List<Category> categories,  String? selectedCategorySlug,  String searchQuery,  int skip,  int total,  bool hasReachedMax,  bool isLoadingMore,  Failure? failure,  Failure? loadMoreFailure,  Failure? refreshFailure,  int refreshErrorVersion)?  $default,) {final _that = this;
switch (_that) {
case _ProductListState() when $default != null:
return $default(_that.status,_that.products,_that.categories,_that.selectedCategorySlug,_that.searchQuery,_that.skip,_that.total,_that.hasReachedMax,_that.isLoadingMore,_that.failure,_that.loadMoreFailure,_that.refreshFailure,_that.refreshErrorVersion);case _:
  return null;

}
}

}

/// @nodoc


class _ProductListState implements ProductListState {
  const _ProductListState({this.status = ProductListStatus.initial,  List<Product> products = const <Product>[],  List<Category> categories = const <Category>[], this.selectedCategorySlug, this.searchQuery = '', this.skip = 0, this.total = 0, this.hasReachedMax = false, this.isLoadingMore = false, this.failure, this.loadMoreFailure, this.refreshFailure, this.refreshErrorVersion = 0}): _products = products,_categories = categories;
  

@override@JsonKey() final  ProductListStatus status;
 final  List<Product> _products;
@override@JsonKey() List<Product> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}

 final  List<Category> _categories;
@override@JsonKey() List<Category> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

@override final  String? selectedCategorySlug;
@override@JsonKey() final  String searchQuery;
@override@JsonKey() final  int skip;
@override@JsonKey() final  int total;
@override@JsonKey() final  bool hasReachedMax;
@override@JsonKey() final  bool isLoadingMore;
@override final  Failure? failure;
@override final  Failure? loadMoreFailure;
@override final  Failure? refreshFailure;
@override@JsonKey() final  int refreshErrorVersion;

/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductListStateCopyWith<_ProductListState> get copyWith => __$ProductListStateCopyWithImpl<_ProductListState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductListState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.products, _products)&&const DeepCollectionEquality().equals(other.categories, _categories)&&(identical(other.selectedCategorySlug, selectedCategorySlug) || other.selectedCategorySlug == selectedCategorySlug)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.skip, skip) || other.skip == skip)&&(identical(other.total, total) || other.total == total)&&(identical(other.hasReachedMax, hasReachedMax) || other.hasReachedMax == hasReachedMax)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.loadMoreFailure, loadMoreFailure) || other.loadMoreFailure == loadMoreFailure)&&(identical(other.refreshFailure, refreshFailure) || other.refreshFailure == refreshFailure)&&(identical(other.refreshErrorVersion, refreshErrorVersion) || other.refreshErrorVersion == refreshErrorVersion));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_products),const DeepCollectionEquality().hash(_categories),selectedCategorySlug,searchQuery,skip,total,hasReachedMax,isLoadingMore,failure,loadMoreFailure,refreshFailure,refreshErrorVersion);
}

@override
String toString() {
    return 'ProductListState(status: $status, products: $products, categories: $categories, selectedCategorySlug: $selectedCategorySlug, searchQuery: $searchQuery, skip: $skip, total: $total, hasReachedMax: $hasReachedMax, isLoadingMore: $isLoadingMore, failure: $failure, loadMoreFailure: $loadMoreFailure, refreshFailure: $refreshFailure, refreshErrorVersion: $refreshErrorVersion)';
}


}

/// @nodoc
abstract mixin class _$ProductListStateCopyWith<$Res> implements $ProductListStateCopyWith<$Res> {
  factory _$ProductListStateCopyWith(_ProductListState value, $Res Function(_ProductListState) _then) = __$ProductListStateCopyWithImpl;
@override @useResult
$Res call({
 ProductListStatus status, List<Product> products, List<Category> categories, String? selectedCategorySlug, String searchQuery, int skip, int total, bool hasReachedMax, bool isLoadingMore, Failure? failure, Failure? loadMoreFailure, Failure? refreshFailure, int refreshErrorVersion
});


@override $FailureCopyWith<$Res>? get failure;@override $FailureCopyWith<$Res>? get loadMoreFailure;@override $FailureCopyWith<$Res>? get refreshFailure;

}
/// @nodoc
class __$ProductListStateCopyWithImpl<$Res>
    implements _$ProductListStateCopyWith<$Res> {
  __$ProductListStateCopyWithImpl(this._self, this._then);

  final _ProductListState _self;
  final $Res Function(_ProductListState) _then;

/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? products = null,Object? categories = null,Object? selectedCategorySlug = freezed,Object? searchQuery = null,Object? skip = null,Object? total = null,Object? hasReachedMax = null,Object? isLoadingMore = null,Object? failure = freezed,Object? loadMoreFailure = freezed,Object? refreshFailure = freezed,Object? refreshErrorVersion = null,}) {
  return _then(_ProductListState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProductListStatus,products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<Product>,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<Category>,selectedCategorySlug: freezed == selectedCategorySlug ? _self.selectedCategorySlug : selectedCategorySlug // ignore: cast_nullable_to_non_nullable
as String?,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,skip: null == skip ? _self.skip : skip // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,hasReachedMax: null == hasReachedMax ? _self.hasReachedMax : hasReachedMax // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,loadMoreFailure: freezed == loadMoreFailure ? _self.loadMoreFailure : loadMoreFailure // ignore: cast_nullable_to_non_nullable
as Failure?,refreshFailure: freezed == refreshFailure ? _self.refreshFailure : refreshFailure // ignore: cast_nullable_to_non_nullable
as Failure?,refreshErrorVersion: null == refreshErrorVersion ? _self.refreshErrorVersion : refreshErrorVersion // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get loadMoreFailure {
    if (_self.loadMoreFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.loadMoreFailure!, (value) {
    return _then(_self.copyWith(loadMoreFailure: value));
  });
}/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get refreshFailure {
    if (_self.refreshFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.refreshFailure!, (value) {
    return _then(_self.copyWith(refreshFailure: value));
  });
}
}

// dart format on
