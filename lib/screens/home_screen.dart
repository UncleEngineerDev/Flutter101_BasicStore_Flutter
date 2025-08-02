import 'package:flutter/material.dart';
import 'package:flutter_101_basic_store/bloc/product_bloc.dart';
import 'package:flutter_101_basic_store/bloc/product_event.dart';
import 'package:flutter_101_basic_store/components/pagination_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/product_state.dart';
import '../components/product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

    // Start Fetch Product
    context.read<ProductBloc>().add(FetchProducts(page: 1));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Flutter 101: Basic Store"),
      ),
      body: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {
          // ถ้า Product Load เสร็จ
          if (state is ProductLoaded) {
            return Padding(
              padding: EdgeInsetsGeometry.directional(
                start: 20,
                end: 20,
                top: 20,
                bottom: 0,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: state.products.length,
                      itemBuilder: (_, index) {
                        final product = state.products[index];
                        return ProductCard(product: product);
                      },
                    ),
                  ),
                  SizedBox(
                    height: 50,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: state.totalPage,
                              itemBuilder: (_, index) {
                                return Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 4),
                                  child: PaginationButton(
                                    onPressed: () {
                                      context.read<ProductBloc>().add(
                                        FetchProducts(page: index + 1),
                                      );
                                    },
                                    pageNumber: index + 1,
                                    currentPage: state.currentPage,
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          } else if (state is ProductError) {
            return Center(child: Text("Error: ${state.message}"));
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
