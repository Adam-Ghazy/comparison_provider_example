import 'package:flutter/material.dart';
import 'package:meet_dentist_app/constants/asset_constant.dart';
import 'package:meet_dentist_app/modules/splash/view_models/splash_view_model.dart';
import 'package:provider/provider.dart';

class SplashPage extends StatefulWidget {
  static const routeName = '/splash';
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SplashViewModel>().init(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset(
          AssetConstant.logo,
          width: MediaQuery.of(context).size.width / 2,
        ),
      ),
    );
  }
}
