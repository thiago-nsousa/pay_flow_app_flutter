import 'package:flutter/material.dart';
import '../../shared/themes/app_colors.dart';
import '../../shared/themes/app_images.dart';
import '../../shared/themes/app_text_styles.dart';
import '../../shared/widgets/social_login/social_login_button.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    final sizePage = MediaQuery.of(context).size;

    return Scaffold(
        backgroundColor: AppColors.background,
        body: SizedBox(
          width: sizePage.width,
          height: sizePage.height,
          child: Stack(
            children: [
              Container(
                width: sizePage.width,
                height: sizePage.height * 0.36,
                color: AppColors.primary,
              ),
              Positioned(
                top: 40,
                left: 0,
                right: 0,
                child: Image.asset(
                  AppImages.person,
                  width: 208,
                  height: 320,
                ),
              ),
              Positioned(
                bottom: sizePage.height * 0.12,
                left: 0,
                right: 0,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(AppImages.logomedium),
                    Padding(
                      padding:
                          const EdgeInsets.only(top: 30, left: 65, right: 65),
                      child: Text(
                        "Organize os seus boletos em um só lugar",
                        style: TextStyles.titleHome,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(top: 40, left: 20, right: 20),
                      child: SocialLoginButton(),
                    ),
                  ],
                ),
              )
            ],
          ),
        ));
  }
}
