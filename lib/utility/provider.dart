import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../storage/app_provider.dart';
import '../storage/book_provider.dart';

List<SingleChildWidget> providerList = [
  ChangeNotifierProvider(create: (_) => AppProvider()),
  ChangeNotifierProvider(create: (_) => BookProvider()),
];
