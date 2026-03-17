import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:tafseel_app/core/data/cubit/customer_cubit.dart';
import 'package:tafseel_app/core/helpers/extensions.dart';
import 'package:tafseel_app/core/routing/routes.dart';
import 'package:tafseel_app/core/theming/colors.dart';
import 'package:tafseel_app/core/widgets/custom_app_bar.dart';
import 'package:tafseel_app/core/widgets/custom_text.dart';
import 'package:tafseel_app/features/home/ui/widgets/add_customer_button.dart';
import 'package:tafseel_app/features/home/ui/widgets/customer_card.dart';
import 'package:tafseel_app/features/home/ui/widgets/search_field.dart';
import 'package:tafseel_app/features/home/ui/widgets/selected_button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ValueNotifier<int> _selectedNotifire = ValueNotifier(0);
  final List<String> categories = ["الكل", "خالص", "دفع جزء", "لم يدفع"];

  final TextEditingController searchController = TextEditingController();
  @override
  void dispose() {
    _selectedNotifire.dispose();
    searchController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    context.read<CustomerCubit>().loadCustomers();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: CustomAppBar(
          leading: true,
          leadingWidget: IconButton(
            color: ColorsManager.mainGreenColor,
            onPressed: () => context.pushNamed(Routes.profileScreen),
            icon: Icon(
              Icons.person_outline_outlined,
              color: ColorsManager.mainGreenColor,
              size: 25.sp,
            ),
          ),
          actions: false,
          widget: Image.asset("assets/images/logo.png", width: 170.w),
        ),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.only(left: 20.w, right: 20.w),
            child: Column(
              children: [
                Gap(20.h),
                // Search Field  (Super Search 🔥)
                ValueListenableBuilder(
                  valueListenable: searchController,
                  builder: (context, value, child) {
                    return SearchField(
                      controller: searchController,
                      suffixIcon: searchController.text.isEmpty
                          ? null
                          : IconButton(
                              onPressed: () {
                                searchController.clear();
                                context.read<CustomerCubit>().clearSearch();
                              },
                              icon: Icon(
                                Icons.clear,
                                color: Colors.red.shade800,
                              ),
                            ),
                      onSearch: (v) {
                        context.read<CustomerCubit>().searchCustomers(v);
                      },
                    );
                  },
                ),
                Gap(15.h),
                // Categories
                ValueListenableBuilder(
                  valueListenable: _selectedNotifire,
                  builder: (context, select, child) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: List.generate(categories.length, (index) {
                        return SelectedButton(
                          title: categories[index],
                          onTap: () {
                            _selectedNotifire.value = index;

                            context.read<CustomerCubit>().filterCustomers(
                              categories[index],
                            );
                          },

                          cardColor: select == index
                              ? ColorsManager.mainGreenColor
                              : ColorsManager.filledColor,
                          textColor: select == index
                              ? Colors.white
                              : ColorsManager.mainGreenColor,
                          borderColor: select == index
                              ? ColorsManager.mainGreenColor
                              : ColorsManager.mainGreenColor.withValues(
                                  alpha: 0.5,
                                ),
                        );
                      }),
                    );
                  },
                ),
                Gap(20.h),
                // Customer Card
                Expanded(
                  child: BlocBuilder<CustomerCubit, CustomerState>(
                    builder: (context, state) {
                      if (state is CustomerLoading) {
                        return CupertinoActivityIndicator(
                          color: ColorsManager.mainGreenColor,
                        );
                      }
                      if (state is CustomerLoaded) {
                        if (state.customers.isEmpty) {
                          return Center(child: CustomText("لا يوجد زبائن"));
                        }

                        return ListView.builder(
                          itemCount: state.customers.length,
                          itemBuilder: (context, index) {
                            final customer = state.customers[index];

                            return CustomerCard(
                              onTap: () => context.pushNamed(
                                Routes.customerDetailsScreen,
                                arguments: customer,
                              ),
                              abbriviation: customer.name.isNotEmpty
                                  ? customer.name.substring(0, 1)
                                  : "",
                              name: customer.name,
                              phoneNumber: customer.phone,
                              status: customer.status,
                              price: customer.totalPrice.toString(),
                            );
                          },
                        );
                      }
                      if (state is CustomerError) {
                        return Center(child: CustomText(state.message));
                      }
                      return SizedBox.shrink();
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        floatingActionButton: AddCustomerButton(
          onAdd: () {
            // context.read<CustomerCubit>().addCustomer()
            context.pushNamed(Routes.addCustomerScreen);
          },
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.endContained,
      ),
    );
  }
}
