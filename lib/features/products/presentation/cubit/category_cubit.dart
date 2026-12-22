import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/usecases/get_categories.dart';
import 'category_state.dart';

@injectable
class CategoryCubit extends Cubit<CategoryState> {
  CategoryCubit(this._getCategories) : super(const CategoryState());

  final GetCategories _getCategories;

  Future<void> loadCategories() async {
    final result = await _getCategories();
    result.fold(
      onFailure: (_) {},
      onSuccess: (categories) => emit(state.copyWith(categories: categories)),
    );
  }

  void selectCategory(String? slug) {
    if (slug == state.selectedSlug) return;
    emit(state.copyWith(selectedSlug: slug));
  }

  void clearSelection() {
    if (state.selectedSlug == null) return;
    emit(state.copyWith(selectedSlug: null));
  }
}
