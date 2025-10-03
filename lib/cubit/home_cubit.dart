import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_exam/api_repo/home_respository.dart';
import 'package:flutter_exam/model/home_model.dart';
import 'package:flutter_exam/states/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRespository repository;

  HomeCubit({required this.repository}) : super(HomeInitial());

  /// Fetch users/posts from API
  Future<void> fetchUsers() async {
    try {
      emit(HomeLoading()); // show loading spinner

      // Call repository to fetch data
      final List<HomeModel> users = await repository.fetchUsers();

      // Emit success state with fetched data
      emit(HomeSuccess(users));
    } catch (e) {
      // Emit failure state with error message
      emit(HomeFailure(e.toString()));
    }
  }
}

