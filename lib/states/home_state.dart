import 'package:flutter_exam/model/home_model.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeSuccess extends HomeState {
  final List<HomeModel> users;   // ✅ must match Cubit emit
  HomeSuccess(this.users);
}

class HomeFailure extends HomeState {
  final String error;            // ✅ must match Cubit emit
  HomeFailure(this.error);
}

