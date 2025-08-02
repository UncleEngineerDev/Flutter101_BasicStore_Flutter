import 'dart:convert';
import 'package:flutter_101_basic_store/models/products.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:http/http.dart' as http;

import 'product_event.dart';
import 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final String apiUrl = "https://fakestoreapi.com/products";
  final int productPerPage = 5;

  int calculateTotalPage(List<Product> allProducts) {
    return (allProducts.length / productPerPage).ceil();
  }

  List<Product> paginationProductList(List<Product> allProducts, int page) {
    // Simulate pagination
    final startIndex = (page - 1) * productPerPage;
    final endIndex = startIndex + productPerPage;
    return allProducts.sublist(
      startIndex,
      endIndex > allProducts.length ? allProducts.length : endIndex,
    );
  }

  ProductBloc() : super(ProductInitial()) {
    on<FetchProducts>((event, emit) async {
      emit(ProductLoading());

      // Real API Call
      try {
        final response = await http.get(Uri.parse(apiUrl));
        // Call Success
        if (response.statusCode == 200) {
          List<dynamic> jsonData = json.decode(response.body);
          List<Product> productDataList = jsonData
              .map((data) => Product.fromJson(data))
              .toList();

          // Pagination
          final totalPage = calculateTotalPage(productDataList);
          final products = paginationProductList(productDataList, event.page);

          emit(ProductLoaded(products: products, currentPage: event.page, totalPage: totalPage));
        } else {
          throw Exception("Failed to load products");
        }
      } catch (e) {
        emit(ProductError(e.toString()));
      }
    });
  }
}
