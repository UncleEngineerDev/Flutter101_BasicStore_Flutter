import 'package:flutter_101_basic_store/models/products.dart';

abstract class ProductState {}

class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class ProductLoaded extends ProductState {
  final List<Product> products;
  final int totalPage;
  final int currentPage;

  ProductLoaded({ required this.products, required this.totalPage, required this.currentPage });
}

class ProductError extends ProductState {
  final String message;
  ProductError(this.message);
}
