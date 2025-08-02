abstract class ProductEvent {}

class FetchProducts extends ProductEvent {
  final int page;

  FetchProducts({required this.page});
}
