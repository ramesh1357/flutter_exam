import 'package:flutter_bloc/flutter_bloc.dart';
import '../api_repo/products_respositry.dart';
import '../model/products_model.dart';
import '../states/products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final ProductsRepository repository;

  List<ProductsModel> allProducts = []; // store all products

  ProductsCubit({required this.repository}) : super(ProductsInitial());

  Future<void> fetchProducts() async {
    try {
      emit(ProductsLoading());
      allProducts = await repository.fetchProducts();
      emit(ProductsSuccess(allProducts));
    } catch (e) {
      emit(ProductsFailure(e.toString()));
    }
  }

  // Filter products by category
  void filterByCategory(String category) {
    final filtered = category == "All"
        ? allProducts
        : allProducts.where((p) => p.category == category).toList();
    emit(ProductsSuccess(filtered));
  }
}



