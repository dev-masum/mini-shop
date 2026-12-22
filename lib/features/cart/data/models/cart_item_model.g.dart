// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CartItemModel _$CartItemModelFromJson(Map<String, dynamic> json) =>
    _CartItemModel(
      productId: (json['productId'] as num).toInt(),
      title: json['title'] as String,
      thumbnail: json['thumbnail'] as String,
      unitPrice: (json['unitPrice'] as num).toDouble(),
      originalPrice: (json['originalPrice'] as num).toDouble(),
      stock: (json['stock'] as num).toInt(),
      quantity: (json['quantity'] as num).toInt(),
    );

Map<String, dynamic> _$CartItemModelToJson(_CartItemModel instance) =>
    <String, dynamic>{
      'productId': instance.productId,
      'title': instance.title,
      'thumbnail': instance.thumbnail,
      'unitPrice': instance.unitPrice,
      'originalPrice': instance.originalPrice,
      'stock': instance.stock,
      'quantity': instance.quantity,
    };
