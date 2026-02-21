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

class RegisterScreen extends StatefulWidget {
  RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

TextEditingController nameController = TextEditingController();
TextEditingController emailController = TextEditingController();
TextEditingController passController = TextEditingController();
TextEditingController rePassController = TextEditingController();
var formKey = GlobalKey<FormState>();
final AuthService _authService = AuthService();

class _RegisterScreenState extends State<RegisterScreen> {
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
                  AppLocalizations.of(context)!.create_your_account,
                  style: Theme.of(context).textTheme.labelLarge,
                ),

                CustomTextfield(
                  hint: AppLocalizations.of(context)!.enter_your_name,
                  prefixIcon: Icon(Icons.person_2_outlined),
                  controller: nameController,
                  validator: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return AppLocalizations.of(context)!.enter_your_name;
                    }
                    return null;
                  },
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
                  prefixIcon: Icon(Icons.lock_outline),
                  isPassWord: true,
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
                CustomTextfield(
                  hint: AppLocalizations.of(context)!.confirm_your_password,
                  prefixIcon: Icon(Icons.lock_outline),
                  isPassWord: true,
                  controller: rePassController,
                  validator: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return AppLocalizations.of(
                        context,
                      )!.please_enter_password;
                    }
                    if (text != passController.text) {
                      return AppLocalizations.of(context)!.re_pass;
                    }
                    return null;
                  },
                ),

                SizedBox(height: height * 0.03),
                MainButton(
                  mainButtonTitle: AppLocalizations.of(context)!.sign_up,
                  mainonPressedButton: register,
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.already_have_an_account,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(
                          context,
                        ).pushReplacementNamed(AppRoutes.loginScreenRoute);
                      },
                      child: Text(
                        AppLocalizations.of(context)!.login,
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

                SizedBox(height: height * 0.02),

                SizedBox(
                  width: double.infinity,
                  height: height * 0.07,
                  child: ElevatedButton(
                    onPressed: () async {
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
                        Image.asset(
                          AppAssets.google, 
                        ),
                        const SizedBox(width: 12),
                        Text(
                          AppLocalizations.of(context)!.sign_up_with_Google,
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

  void register() async {
    if (formKey.currentState!.validate() == true) {
      try {
        final credential = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(
              email: emailController.text,
              password: passController.text,
            );
        DialogUtiles.hideLoading(context: context);
        DialogUtiles.showMsg(
          context: context,
          message: 'Register Successfully',
        );

        print('register successfully');
        print('id: ${credential.user?.uid ?? ''}');
      } on FirebaseAuthException catch (e) {
        if (e.code == 'weak-password') {
          DialogUtiles.hideLoading(context: context);
          DialogUtiles.showMsg(
            context: context,
            message: 'The password provided is too weak.',
            title: 'Error',
          );
        } else if (e.code == 'email-already-in-use') {
          DialogUtiles.hideLoading(context: context);
          DialogUtiles.showMsg(
            context: context,
            message: 'The account already exists for that email',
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
