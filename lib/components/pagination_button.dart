import 'package:flutter/material.dart';

class PaginationButton extends StatelessWidget {
  const PaginationButton({
    super.key,
    required this.onPressed,
    required this.pageNumber,
    required this.currentPage,
  });

  final dynamic onPressed;
  final int pageNumber;
  final int currentPage;

  @override
  Widget build(BuildContext context) {
    return pageNumber == currentPage
        ? FilledButton(onPressed: onPressed, child: Text('$pageNumber'))
        : ElevatedButton(onPressed: onPressed, child: Text('$pageNumber'));
  }
}
