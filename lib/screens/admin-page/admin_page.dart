import 'package:barika_admin_panel/widgets/side-bar-widget/all-category.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_admin_scaffold/admin_scaffold.dart';

import '../../constants/app-color.dart';
import '../../constants/theme.dart';
import '../../widgets/side-bar-widget/category_widget.dart';
import '../../widgets/side-bar-widget/order_widget.dart';
import '../../widgets/side-bar-widget/product_widget.dart';
import '../../widgets/side-bar-widget/withdrawal_widget.dart';
import '../add-product/add-product.dart';
import 'dashboard.dart';

class AdminHomePage extends StatefulWidget {
  const AdminHomePage({Key? key}) : super(key: key);

  @override
  State<AdminHomePage> createState() => _AdminHomePageState();
}

class _AdminHomePageState extends State<AdminHomePage> {
  Widget _selectedItem = DashboardPage();

  screenSelector(item) {
    switch (item.route) {
      case DashboardPage.routeName:
        setState(() {
          _selectedItem = DashboardPage();
        });
        break;
      case AllCategoryWidget.routeName:
        setState(() {
          _selectedItem = AllCategoryWidget();
        });
        break;
      case WithdrawalWidget.routeName:
        setState(() {
          _selectedItem = WithdrawalWidget();
        });
        break;
      case OrderWidget.routeName:
        setState(() {
          _selectedItem = OrderWidget();
        });
        break;
      case ProductWidget.routeName:
        setState(() {
          _selectedItem = ProductWidget();
        });
        break;
      case AddProduct.routeName:
        setState(() {
          _selectedItem = AddProduct();
        });
        break;
      case CategoryWidget.routeName:
        setState(() {
          _selectedItem = CategoryWidget();
        });
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AdminScaffold(
      appBar: AppBar(
        elevation: 0.0,
        backgroundColor: AppColors.mainBlueColor,
        title: Text("Management"),
      ),
      sideBar: SideBar(
        textStyle: TextStyle(fontSize: 18),
        items: [
          AdminMenuItem(
              title: 'Dashboard',
              icon: Icons.dashboard,
              route: DashboardPage.routeName),
          AdminMenuItem(
              title: 'All Category',
              icon: Icons.category,
              route: AllCategoryWidget.routeName),
          AdminMenuItem(
              title: 'Withdrawal',
              icon: CupertinoIcons.money_dollar,
              route: WithdrawalWidget.routeName),
          AdminMenuItem(
              title: 'Orders',
              icon: CupertinoIcons.shopping_cart,
              route: OrderWidget.routeName),
          AdminMenuItem(
              title: 'All Products',
              icon: Icons.shop,
              route: ProductWidget.routeName),
          AdminMenuItem(
              title: 'Add Product',
              icon: CupertinoIcons.add,
              route: AddProduct.routeName),
          AdminMenuItem(
              title: 'Add Category',
              icon: CupertinoIcons.add,
              route: CategoryWidget.routeName),
        ],
        selectedRoute: '',
        onSelected: (item){
          screenSelector(item);
        },
        header: Container(
          height: 50,
          width: double.infinity,
          color: drawerBgColor,
          child: const Center(
            child: Text(
              'header',
              style: TextStyle(
                color: Colors.white,
              ),
            ),
          ),
        ),
        footer: Container(
          height: 50,
          width: double.infinity,
          color: drawerBgColor,
          child: const Center(
            child: Text(
              'footer',
              style: TextStyle(
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
      body: _selectedItem,
    );
  }
}
