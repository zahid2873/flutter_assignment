import 'package:flutter_assignment/presentation/home/provider/product_provider.dart';
import 'package:flutter_assignment/presentation/login/provider.dart/auth_provider.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

class DependencyInjection {
 // static late ApiService apiService;

  static List<SingleChildWidget> get providers => [

    // State Management Providers
    ChangeNotifierProvider<AuthProvider>(create: (_) => AuthProvider()),
    ChangeNotifierProvider<ProductProvider>(create: (_) => ProductProvider()),
    
  ];
}
