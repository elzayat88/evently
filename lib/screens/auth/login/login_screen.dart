import 'package:_04_evently/l10n/app_localizations.dart';
import 'package:_04_evently/provider/app_theme_provider.dart';
import 'package:_04_evently/utiles/app_assets.dart';
import 'package:_04_evently/utiles/app_routes.dart';
import 'package:_04_evently/utiles/dialog_utiles.dart';
import 'package:_04_evently/widgets/custom_textField.dart';
import 'package:_04_evently/widgets/main_button.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:_04_evently/screens/auth/sign_in_with_google.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

TextEditingController emailController = TextEditingController();
TextEditingController passController = TextEditingController();
var formKey = GlobalKey<FormState>();
final AuthService _authService = AuthService();

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    var themeprovider = Provider.of<AppThemeProvider>(context);
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Image.asset(
          themeprovider.isDark() ? AppAssets.darkLogo : AppAssets.logo,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.02,
            vertical: height * 0.04,
          ),
          child: Form(
            key: formKey,
            child: Column(
              spacing: height * 0.02,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppLocalizations.of(context)!.login_to_your_account,
                  style: Theme.of(context).textTheme.labelLarge,
                ),

                CustomTextfield(
                  hint: AppLocalizations.of(context)!.enter_your_email,
                  prefixIcon: Icon(Icons.email_outlined),
                  controller: emailController,
                  validator: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return AppLocalizations.of(context)!.please_enter_email;
                    }

                    final bool validEmail = RegExp(
                      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                    ).hasMatch(text);

                    if (!validEmail) {
                      return AppLocalizations.of(
                        context,
                      )!.please_enter_valid_email;
                    }
                    return null;
                  },
                ),
                CustomTextfield(
                  hint: AppLocalizations.of(context)!.enter_your_password,
                  prefixIcon: Icon(Icons.email_outlined),
                  isPassWord: true,
                  togglePassIcon: passEye(),
                  controller: passController,
                  validator: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return AppLocalizations.of(
                        context,
                      )!.please_enter_password;
                    }
                    if (text.length < 6) {
                      return AppLocalizations.of(context)!.password_min_length;
                    }
                    return null;
                  },
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () {
                        // todo : navigation to reset password
                      },
                      child: Text(
                        AppLocalizations.of(context)!.forget_Password,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          decoration: TextDecoration.underline,
                          decorationColor: Theme.of(context).cardColor,
                        ),
                      ),
                    ),
                  ],
                ),

                MainButton(
                  mainButtonTitle: AppLocalizations.of(context)!.login,
                  mainonPressedButton: login,
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.do_not_have_an_account,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(
                          context,
                        ).pushNamed(AppRoutes.registerScreenRoute);
                      },
                      child: Text(
                        AppLocalizations.of(context)!.sign_up,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          decoration: TextDecoration.underline,
                          decorationColor: Theme.of(context).cardColor,
                        ),
                      ),
                    ),
                  ],
                ),

                Row(
                  children: [
                    Expanded(
                      child: Divider(color: Theme.of(context).dividerColor),
                    ),
                    Text(
                      AppLocalizations.of(context)!.or,
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                    Expanded(
                      child: Divider(color: Theme.of(context).dividerColor),
                    ),
                  ],
                ),

                SizedBox(height: height * 0.04),

                SizedBox(
                  width: double.infinity,
                  height: height * 0.07,
                  child: ElevatedButton(
                    onPressed:  () async {
                      final user = await _authService.signInWithGoogle();
                      if (user != null) {
                        print("User signed in: ${user.displayName}");
                        Navigator.of(context).pushNamed(AppRoutes.homeRoute);
                      } else {
                        print("Sign in failed or cancelled");
                      }
                    },
                    style: Theme.of(context).elevatedButtonTheme.style,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(AppAssets.google),
                        const SizedBox(width: 12),
                        Text(
                          AppLocalizations.of(context)!.login_with_google,
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  bool _obscureText = false;
  IconButton passEye() {
    return IconButton(
      onPressed: () {
        setState(() {
          _obscureText = !_obscureText;
        });
      },

      icon: Icon(_obscureText ? Icons.visibility : Icons.visibility_off),
    );
  }

  void login() async {
    if (formKey.currentState!.validate() == true) {
      DialogUtiles.showLoading(context: context, loadingMsg: 'Loading...');
      try {
        final credential = await FirebaseAuth.instance
            .signInWithEmailAndPassword(
              email: emailController.text,
              password: passController.text,
            );

        DialogUtiles.hideLoading(context: context);
        Navigator.of(context).pushReplacementNamed(AppRoutes.homeRoute);
      } on FirebaseAuthException catch (e) {
        if (e.code == 'user-not-found') {
          DialogUtiles.hideLoading(context: context);
          DialogUtiles.showMsg(
            context: context,
            message: 'No user found for that email.',
            title: 'Error',
          );
        } else if (e.code == 'wrong-password') {
          DialogUtiles.hideLoading(context: context);
          DialogUtiles.showMsg(
            context: context,
            message: 'Wrong password provided for that user.',
            title: 'Error',
          );
        }
      } catch (e) {
        DialogUtiles.hideLoading(context: context);
        DialogUtiles.showMsg(
          context: context,
          message: e.toString(),
          title: 'Error',
        );
      }
    }
  }
}
