import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:blocshop/core/theming/colors.dart';
import 'package:blocshop/features/cart/presentation/logic/cart_cubit.dart';
import 'package:blocshop/features/cart/presentation/logic/cart_states.dart';
import 'package:blocshop/features/cart/presentation/widgets/cart_item_widget.dart';
import 'package:blocshop/features/cart/presentation/widgets/delivery_address_section.dart';
import 'package:blocshop/features/cart/presentation/widgets/payment_method_section.dart';
import 'package:blocshop/features/cart/presentation/widgets/order_info_section.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch cart data when screen loads
    context.read<CartCubit>().getCart();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.lightBackground,
      appBar: AppBar(
        backgroundColor: ColorsManager.white,
        elevation: 0,
  
        title: const Text(
          'Cart',
          style: TextStyle(
            color: ColorsManager.textDark,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<CartCubit, CartStates>(
        builder: (context, state) {
          if (state is CartLoading) {
            return const Center(
              child: CircularProgressIndicator(
                color: ColorsManager.primary,
              ),
            );
          }

          if (state is CartFailure) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    color: ColorsManager.error,
                    size: 60,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    state.message,
                    style: const TextStyle(
                      color: ColorsManager.textDark,
                      fontSize: 16,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => context.read<CartCubit>().getCart(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ColorsManager.primary,
                    ),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (state is CartSuccess) {
            final cartResponse = state.response;
            final cartItems = cartResponse.cartItems;

            if (cartItems.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.shopping_cart_outlined,
                      size: 80,
                      color: ColorsManager.textGrey.withValues(alpha: 0.5),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Your cart is empty',
                      style: TextStyle(
                        color: ColorsManager.textGrey,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              );
            }

            // Calculate order totals
            final subtotal = cartResponse.totalAmount;
            const shippingCost = 10.0; // This should come from backend
            final total = subtotal + shippingCost;

            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Cart Items List
                        ...cartItems.map((item) => Padding(
                              padding: const EdgeInsets.only(bottom: 16),
                              child: CartItemWidget(item: item),
                            )),
                        const SizedBox(height: 8),

                        // Delivery Address Section
                        const DeliveryAddressSection(),
                        const SizedBox(height: 16),

                        // Payment Method Section
                        const PaymentMethodSection(),
                        const SizedBox(height: 16),

                        // Order Info Section
                        OrderInfoSection(
                          subtotal: subtotal,
                          shippingCost: shippingCost,
                          total: total,
                        ),
                        const SizedBox(height: 100), // Space for checkout button
                      ],
                    ),
                  ),
                ),

                // Checkout Button (Fixed at bottom)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: ColorsManager.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, -5),
                      ),
                    ],
                  ),
                  child: SafeArea(
                    child: SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: () {
                          // Handle checkout
                          // TODO: Navigate to checkout screen
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ColorsManager.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Checkout',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
