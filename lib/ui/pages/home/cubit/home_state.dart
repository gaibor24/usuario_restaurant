// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'home_cubit.dart';

class HomeState extends Equatable {
  const HomeState({this.status = StatusPage.loading, this.orders = const []});

  final StatusPage status;
  final List<OrderEntityModel> orders;

  @override
  List<Object> get props => [status, orders];

  HomeState copyWith({StatusPage? status, List<OrderEntityModel>? orders}) {
    return HomeState(
      status: status ?? this.status,
      orders: orders ?? this.orders,
    );
  }
}
