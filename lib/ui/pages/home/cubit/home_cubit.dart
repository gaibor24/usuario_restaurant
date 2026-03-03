import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app/domain/modals/orders/order_entity_model.dart';
import 'package:mobile_app/domain/repositories/orders_repository.dart';
import 'package:mobile_app/presentation/presentation.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this.ordersRepository) : super(HomeState());

  final OrdersRepository ordersRepository;

  void getOrders() async {
    emit(state.copyWith(status: StatusPage.loading));

    final response = await ordersRepository.getHistory();

    response.fold(
      (l) {
        emit(state.copyWith(status: StatusPage.error));
      },
      (r) {
        emit(state.copyWith(status: StatusPage.complete, orders: r.history));
      },
    );
  }
}
