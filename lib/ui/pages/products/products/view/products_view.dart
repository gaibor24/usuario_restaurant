import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app/presentation/presentation.dart';
import 'package:mobile_app/ui/core/routes/app_router_name.dart';
import 'package:mobile_app/ui/cubit/generic_cubit.dart';

class ProductsView extends StatefulWidget {
  const ProductsView({super.key});

  @override
  State<ProductsView> createState() => _ProductsViewState();
}

class _ProductsViewState extends State<ProductsView>
    with SingleTickerProviderStateMixin {
  late GenericCubit genericCubit;
  TabController? tabController;

  @override
  void initState() {
    super.initState();
    genericCubit = context.read<GenericCubit>();
    _createTabController(genericCubit.state.categories.length);
  }

  void _createTabController(int length) {
    tabController?.dispose();
    tabController = TabController(length: length, vsync: this);
  }

  @override
  void dispose() {
    tabController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<GenericCubit, GenericState>(
        listener: (context, state) {
          if (tabController?.length != state.categories.length) {
            _createTabController(state.categories.length);
            setState(() {});
          }
        },
        builder: (context, state) {
          final hasCategories = state.categories.isNotEmpty;

          return Column(
            children: [
              // Custom AppBar
              _buildAppBar(context),

              // Category tabs
              if (hasCategories)
                _buildCategoryTabs(state)
              else
                _buildEmptyState(),

              // Products grid
              Expanded(
                child: hasCategories
                    ? TabBarView(
                        controller: tabController,
                        children: state.categories.map((category) {
                          return _buildProductsGrid(category.products);
                        }).toList(),
                      )
                    : const SizedBox.shrink(),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        ThemeConstants.paddingHorizontal(context),
        MediaQuery.of(context).padding.top + 10,
        ThemeConstants.paddingHorizontal(context),
        15,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("Productos", style: TextsStyle(context).titleWidget),
          Row(
            children: [
              IconButton(
                onPressed: () {
                  Navigator.pushNamed(context, AppRouterName.cart);
                },
                icon: Icon(Icons.shopping_cart_outlined),
              ),
              IconButton(
                onPressed: () async {
                  await ModalsUtils.genericModal(
                    context,
                    title: 'Cancelar pedido',
                    subtitle:
                        '¿Seguro que desea cancelar su pedido?, una vez cancelado no podra volver atras',
                    onAccept: () {
                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        AppRouterName.home,
                        (_) => false,
                      );
                    },
                  );
                },
                icon: Icon(Icons.clear),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryTabs(GenericState state) {
    return Container(
      color: Colors.white,
      child: TabBar(
        controller: tabController,
        physics: const BouncingScrollPhysics(),
        isScrollable: true,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        dividerColor: Colors.transparent,
        indicatorSize: TabBarIndicatorSize.tab,
        tabAlignment: TabAlignment.start,
        indicator: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(14),
        ),
        labelColor: Colors.black87,
        unselectedLabelColor: Colors.grey.shade600,
        labelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        unselectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.normal,
          fontSize: 14,
        ),
        tabs: state.categories.map((cat) => Tab(text: cat.name)).toList(),
      ),
    );
  }

  Widget _buildProductsGrid(List products) {
    if (products.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inventory_2_outlined,
              size: 64,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 16),
            Text(
              'No hay productos disponibles',
              style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: EdgeInsets.all(ThemeConstants.paddingHorizontal(context)),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.5,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        return ProductsItemGrid(item: products[index]);
      },
    );
  }

  Widget _buildEmptyState() {
    return Expanded(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inventory_2_outlined,
              size: 80,
              color: Colors.grey.shade300,
            ),
            const SizedBox(height: 16),
            Text(
              'No hay categorías disponibles',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// New grid item widget for better product display in mobile
class ProductsItemGrid extends StatelessWidget {
  const ProductsItemGrid({super.key, required this.item});

  final dynamic item;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image section
          Expanded(
            flex: 3,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
                child: item.imageUrl != null && item.imageUrl.isNotEmpty
                    ? Image.network(
                        item.imageUrl,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                        errorBuilder: (_, __, ___) => Icon(
                          Icons.image,
                          size: 40,
                          color: Colors.grey.shade400,
                        ),
                      )
                    : Icon(Icons.image, size: 40, color: Colors.grey.shade400),
              ),
            ),
          ),
          // Content section
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextsStyle(context).bodyLarge,
                  ),
                  const SizedBox(height: 4),
                  Expanded(
                    child: Text(
                      item.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextsStyle(
                        context,
                      ).bodySmall.copyWith(color: Colors.grey.shade600),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          StringsUtils.formatPrice(item.price * item.quantity),
                          style: TextsStyle(context).bodyMedium,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          context.read<GenericCubit>().addCart(item).then((
                            value,
                          ) async {
                            if (value.isNotEmpty) {
                              await ModalsUtils.genericModal(
                                context,
                                title: 'Ocurrio un problema',
                                showCancelButton: false,
                                subtitle: value,
                              );
                            }
                          });
                        },
                        child: Icon(
                          Icons.add_circle,
                          color: AppColors.primary,
                          size: 28,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
