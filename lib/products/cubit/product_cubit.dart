import 'package:flutter_bloc/flutter_bloc.dart';
import '../repositories/product_repository.dart';
import 'product_state.dart';

/// ProductCubit manages the product fetching logic.
///
/// KEY PRINCIPLES:
/// 1. Cubit NEVER calls API directly from UI (that's the Repository's job)
/// 2. Cubit emits states that UI listens to
/// 3. Cubit handles business logic (success/failure handling)
/// 4. UI is dumb - it just reacts to states
///
/// This separation makes:
/// - Testing easier (mock repository, not HTTP)
/// - Code more maintainable (UI logic separate from business logic)
/// - Reusable (other screens can use the same Cubit)
class ProductCubit extends Cubit<ProductState> {
  final ProductRepository _repository;

  ProductCubit(this._repository) : super(const ProductInitial());

  Future<void> fetchProducts() async {
    try {
      // Tell UI we're loading
      emit(const ProductLoading());

      // Call repository to fetch data (Repository is responsible for HTTP)
      final products = await _repository.fetchProducts();

      // Success! Emit products to UI
      emit(ProductLoaded(products));
    } catch (e) {
      // Error occurred - tell UI about it
      emit(ProductError(e.toString()));
    }
  }
}
