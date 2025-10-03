import 'package:flutter_bloc/flutter_bloc.dart';
import '../model/products_model.dart';

class CartCubit extends Cubit<List<ProductsModel>> {
  CartCubit() : super([]);

  void addProduct(ProductsModel product) {
    final updatedCart = List<ProductsModel>.from(state)..add(product);
    emit(updatedCart);
  }

  void removeProduct(ProductsModel product) {
    final updatedCart = List<ProductsModel>.from(state)..remove(product);
    emit(updatedCart);
  }

  void clearCart() => emit([]);
}

