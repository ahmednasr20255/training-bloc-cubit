import 'package:equatable/equatable.dart';
import '../models/product_model.dart';

sealed class ProductState extends Equatable {
  const ProductState();

  @override
  List<Object?> get props => [];
}

/// Initial state - no API call made yet
class ProductInitial extends ProductState {
  const ProductInitial();
}

/// Loading state - API call is in progress
/// The UI should show a loading indicator during this state
class ProductLoading extends ProductState {
  const ProductLoading();
}

/// Loaded state - API call succeeded and we have products
/// The UI should display the list of products
class ProductLoaded extends ProductState {
  final List<ProductModel> products;

  const ProductLoaded(this.products);

  @override
  List<Object?> get props => [products];
}

/// Error state - API call failed
/// The UI should display the error message to the user
class ProductError extends ProductState {
  final String message;

  const ProductError(this.message);

  @override
  List<Object?> get props => [message];
}
