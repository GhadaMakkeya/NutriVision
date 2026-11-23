import 'package:flutter_bloc/flutter_bloc.dart';

/// بيحتفظ بالـ index بتاع الـ tab الحالي (UI state بس).
class MainLayoutCubit extends Cubit<int> {
  MainLayoutCubit() : super(0);

  void changeTab(int index) {
    if (index == state) return;
    emit(index);
  }
}