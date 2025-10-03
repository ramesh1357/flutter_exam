import '../model/products_model.dart';

abstract class ProductsState {}

class ProductsInitial extends ProductsState {}

class ProductsLoading extends ProductsState {}

class ProductsSuccess extends ProductsState {
  final List<ProductsModel> products;
  ProductsSuccess(this.products);
}

class ProductsFailure extends ProductsState {
  final String error;
  ProductsFailure(this.error);
}


