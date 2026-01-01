import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:meet_dentist_app/constants/asset_constant.dart';
import 'package:meet_dentist_app/constants/sizes_constant.dart';
import 'package:meet_dentist_app/modules/login/view_models/login_view_model.dart';
import 'package:meet_dentist_app/widgets/custom_outlined_button.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatelessWidget {
  static const routeName = '/login';
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Access the background scheme directly or via Theme
    final theme = Theme.of(context);
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Row(
          children: [
            SizedBox(width: Sizes.s24),
            Image.asset(AssetConstant.logoHor, width: Sizes.s140),
          ],
        ),
      ),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Positioned(
            top: -Sizes.s120,
            left: -width / 2.5,
            child: Image.asset(AssetConstant.bgLogo, width: width * 1.3),
          ),
          Positioned(
            bottom: -Sizes.s120,
            right: -width / 2.5,
            child: Image.asset(AssetConstant.bgLogo, width: width * 1.3),
          ),
          Positioned.fill(
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: Sizes.s24,
                  vertical: Sizes.s36,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Your dentist,\njust one tap away!",
                      style: theme.textTheme.displayLarge!.copyWith(
                        fontSize: FontSizes.s36,
                      ),
                    ),
                    SizedBox(height: Sizes.s24),
                    Expanded(
                      child: Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          Positioned(
                            bottom: 0,
                            right: 0,
                            left: 0,
                            child: Image.asset(
                              AssetConstant.ilust,
                              fit: BoxFit.fitWidth,
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            left: 0,
                            child: Container(
                              height: Sizes.s80,
                              width: width,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    theme.colorScheme.background.withOpacity(0),
                                    theme.colorScheme.background.withOpacity(
                                      0.25,
                                    ),
                                    theme.colorScheme.background.withOpacity(
                                      0.75,
                                    ),
                                    theme.colorScheme.background,
                                    theme.colorScheme.background,
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: Sizes.s16),
                    Text(
                      "Login to enjoy various features and conveniences",
                      style: theme.textTheme.titleSmall!.copyWith(
                        color: theme.colorScheme.surface,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: Sizes.s24),
                    Consumer<LoginViewModel>(
                      builder: (context, viewModel, child) {
                        return CustomOutlinedButton(
                          onPress: () => viewModel.onSignIn(context),
                          text: "Login with Google",
                          icon: FontAwesomeIcons.google,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
