// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_list_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductListEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductListEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProductListEvent()';
}


}

/// @nodoc
class $ProductListEventCopyWith<$Res>  {
$ProductListEventCopyWith(ProductListEvent _, $Res Function(ProductListEvent) __);
}


/// Adds pattern-matching-related methods to [ProductListEvent].
extension ProductListEventPatterns on ProductListEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ProductListStarted value)?  started,TResult Function( ProductListLoadMore value)?  loadMore,TResult Function( ProductListRefreshed value)?  refreshed,TResult Function( ProductListSearchQueryChanged value)?  searchQueryChanged,TResult Function( ProductListCategorySelected value)?  categorySelected,TResult Function( ProductListRetried value)?  retried,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ProductListStarted() when started != null:
return started(_that);case ProductListLoadMore() when loadMore != null:
return loadMore(_that);case ProductListRefreshed() when refreshed != null:
return refreshed(_that);case ProductListSearchQueryChanged() when searchQueryChanged != null:
return searchQueryChanged(_that);case ProductListCategorySelected() when categorySelected != null:
return categorySelected(_that);case ProductListRetried() when retried != null:
return retried(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ProductListStarted value)  started,required TResult Function( ProductListLoadMore value)  loadMore,required TResult Function( ProductListRefreshed value)  refreshed,required TResult Function( ProductListSearchQueryChanged value)  searchQueryChanged,required TResult Function( ProductListCategorySelected value)  categorySelected,required TResult Function( ProductListRetried value)  retried,}){
final _that = this;
switch (_that) {
case ProductListStarted():
return started(_that);case ProductListLoadMore():
return loadMore(_that);case ProductListRefreshed():
return refreshed(_that);case ProductListSearchQueryChanged():
return searchQueryChanged(_that);case ProductListCategorySelected():
return categorySelected(_that);case ProductListRetried():
return retried(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ProductListStarted value)?  started,TResult? Function( ProductListLoadMore value)?  loadMore,TResult? Function( ProductListRefreshed value)?  refreshed,TResult? Function( ProductListSearchQueryChanged value)?  searchQueryChanged,TResult? Function( ProductListCategorySelected value)?  categorySelected,TResult? Function( ProductListRetried value)?  retried,}){
final _that = this;
switch (_that) {
case ProductListStarted() when started != null:
return started(_that);case ProductListLoadMore() when loadMore != null:
return loadMore(_that);case ProductListRefreshed() when refreshed != null:
return refreshed(_that);case ProductListSearchQueryChanged() when searchQueryChanged != null:
return searchQueryChanged(_that);case ProductListCategorySelected() when categorySelected != null:
return categorySelected(_that);case ProductListRetried() when retried != null:
return retried(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  loadMore,TResult Function()?  refreshed,TResult Function( String query)?  searchQueryChanged,TResult Function( String? slug)?  categorySelected,TResult Function()?  retried,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ProductListStarted() when started != null:
return started();case ProductListLoadMore() when loadMore != null:
return loadMore();case ProductListRefreshed() when refreshed != null:
return refreshed();case ProductListSearchQueryChanged() when searchQueryChanged != null:
return searchQueryChanged(_that.query);case ProductListCategorySelected() when categorySelected != null:
return categorySelected(_that.slug);case ProductListRetried() when retried != null:
return retried();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  loadMore,required TResult Function()  refreshed,required TResult Function( String query)  searchQueryChanged,required TResult Function( String? slug)  categorySelected,required TResult Function()  retried,}) {final _that = this;
switch (_that) {
case ProductListStarted():
return started();case ProductListLoadMore():
return loadMore();case ProductListRefreshed():
return refreshed();case ProductListSearchQueryChanged():
return searchQueryChanged(_that.query);case ProductListCategorySelected():
return categorySelected(_that.slug);case ProductListRetried():
return retried();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  loadMore,TResult? Function()?  refreshed,TResult? Function( String query)?  searchQueryChanged,TResult? Function( String? slug)?  categorySelected,TResult? Function()?  retried,}) {final _that = this;
switch (_that) {
case ProductListStarted() when started != null:
return started();case ProductListLoadMore() when loadMore != null:
return loadMore();case ProductListRefreshed() when refreshed != null:
return refreshed();case ProductListSearchQueryChanged() when searchQueryChanged != null:
return searchQueryChanged(_that.query);case ProductListCategorySelected() when categorySelected != null:
return categorySelected(_that.slug);case ProductListRetried() when retried != null:
return retried();case _:
  return null;

}
}

}

/// @nodoc


class ProductListStarted implements ProductListEvent {
  const ProductListStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductListStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProductListEvent.started()';
}


}




/// @nodoc


class ProductListLoadMore implements ProductListEvent {
  const ProductListLoadMore();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductListLoadMore);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProductListEvent.loadMore()';
}


}




/// @nodoc


class ProductListRefreshed implements ProductListEvent {
  const ProductListRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductListRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProductListEvent.refreshed()';
}


}




/// @nodoc


class ProductListSearchQueryChanged implements ProductListEvent {
  const ProductListSearchQueryChanged(this.query);
  

 final  String query;

/// Create a copy of ProductListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductListSearchQueryChangedCopyWith<ProductListSearchQueryChanged> get copyWith => _$ProductListSearchQueryChangedCopyWithImpl<ProductListSearchQueryChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductListSearchQueryChanged&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query);
}

@override
String toString() {
    return 'ProductListEvent.searchQueryChanged(query: $query)';
}


}

/// @nodoc
abstract mixin class $ProductListSearchQueryChangedCopyWith<$Res> implements $ProductListEventCopyWith<$Res> {
  factory $ProductListSearchQueryChangedCopyWith(ProductListSearchQueryChanged value, $Res Function(ProductListSearchQueryChanged) _then) = _$ProductListSearchQueryChangedCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class _$ProductListSearchQueryChangedCopyWithImpl<$Res>
    implements $ProductListSearchQueryChangedCopyWith<$Res> {
  _$ProductListSearchQueryChangedCopyWithImpl(this._self, this._then);

  final ProductListSearchQueryChanged _self;
  final $Res Function(ProductListSearchQueryChanged) _then;

/// Create a copy of ProductListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(ProductListSearchQueryChanged(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ProductListCategorySelected implements ProductListEvent {
  const ProductListCategorySelected(this.slug);
  

 final  String? slug;

/// Create a copy of ProductListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductListCategorySelectedCopyWith<ProductListCategorySelected> get copyWith => _$ProductListCategorySelectedCopyWithImpl<ProductListCategorySelected>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductListCategorySelected&&(identical(other.slug, slug) || other.slug == slug));
}


@override
int get hashCode {
    return Object.hash(runtimeType,slug);
}

@override
String toString() {
    return 'ProductListEvent.categorySelected(slug: $slug)';
}


}

/// @nodoc
abstract mixin class $ProductListCategorySelectedCopyWith<$Res> implements $ProductListEventCopyWith<$Res> {
  factory $ProductListCategorySelectedCopyWith(ProductListCategorySelected value, $Res Function(ProductListCategorySelected) _then) = _$ProductListCategorySelectedCopyWithImpl;
@useResult
$Res call({
 String? slug
});




}
/// @nodoc
class _$ProductListCategorySelectedCopyWithImpl<$Res>
    implements $ProductListCategorySelectedCopyWith<$Res> {
  _$ProductListCategorySelectedCopyWithImpl(this._self, this._then);

  final ProductListCategorySelected _self;
  final $Res Function(ProductListCategorySelected) _then;

/// Create a copy of ProductListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? slug = freezed,}) {
  return _then(ProductListCategorySelected(
freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class ProductListRetried implements ProductListEvent {
  const ProductListRetried();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductListRetried);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProductListEvent.retried()';
}


}




// dart format on
