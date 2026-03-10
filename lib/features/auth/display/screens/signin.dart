import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smartbuy/features/auth/display/screens/recoverPassword.dart';
import 'package:smartbuy/features/auth/display/screens/signup.dart';
import 'package:smartbuy/features/auth/display/screens/validate.dart';

import '../../../../core/utils/code_utils.dart';
import '../../../../core/utils/custom_input_text.dart';
import '../../../../core/utils/filled_button.dart';
import '../../../../core/utils/geometrical_background.dart';
import '../../../../core/utils/theme.dart';
import '../../../../core/utils/ui_utils.dart';
import '../providers/auth_provider.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AuthProvider authProvider = Provider.of<AuthProvider>(context);
    UiUtils uiUtils = UiUtils();
    return GestureDetector(
      child: SafeArea(
        child: Scaffold(
            body: GeometricalBackground(
          child: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: uiUtils.screenHeight * 0.1),
                // Icon Banner
                Icon(
                  Icons.person_pin_circle_outlined,
                  color: Colors.white,
                  size: uiUtils.screenWidth * 0.2,
                ),
                SizedBox(height: uiUtils.screenHeight * 0.1),

                Container(
                  height: uiUtils.screenHeight *
                      0.8, // Ajusta el tamaño según el dispositivo
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: scaffoldBackgroundColor,
                    borderRadius:
                        BorderRadius.only(topLeft: Radius.circular(100)),
                  ),
                  child: buildSigninForm(context, authProvider),
                )
              ],
            ),
          ),
        )),
      ),
    );
  }

  Widget buildSigninForm(BuildContext context, AuthProvider authProvider) {
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          children: [
            const SizedBox(height: 50),
            CustomTextFormField(
                label: 'email@example.com',
                keyboardType: TextInputType.emailAddress,
                controller: authProvider.emailController,
                onChanged: (p0) {
                  authProvider.emailController.text = p0;
                }),
            const SizedBox(height: 30),
            Column(
              children: [
                CustomTextFormField(
                    label: 'contraseña',
                    obscureText: true,
                    controller: authProvider.passwordController,
                    onChanged: (p0) {
                      authProvider.passwordController.text = p0;
                    }),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    GestureDetector(
                      child: Text(
                        '¿Olvidaste tu contraseña?',
                        style: TextStyle(decoration: TextDecoration.underline),
                      ),
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) =>
                                    const RecoveryPasswordScreen()));
                      },
                    )
                  ],
                )
              ],
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: CustomFilledButton(
                text: !authProvider.isLoading ? 'Ingresar ' : 'Cargando...',
                buttonColor: !authProvider.isLoading ? Colors.red : Colors.grey,
                onPressed: () async {
                  log(authProvider.emailController.text);
                  await validateFields(context, authProvider);
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('¿No tienes cuenta?'),
                TextButton(
                  onPressed: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const SignUpScreen())),
                  child: const Text('Crea una aquí'),
                )
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('¿Tienes un codigo?'),
                TextButton(
                  onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const ValidateAccountScreen())),
                  child: const Text('Confirma tu cuenta'),
                )
              ],
            ),
          ],
        ));
  }

  Future<void> validateFields(
      BuildContext context, AuthProvider authProvider) async {
    try {
      if (authProvider.emailController.text.isNotEmpty ||
          authProvider.passwordController.text.isNotEmpty) {
        bool isAvalidEmail =
            CodeUtils.checkValidEmail(authProvider.emailController.text);
        if (!isAvalidEmail) {
          UiUtils().showFlushBar(
              context: context,
              title: 'Error',
              message: 'Correo invalido',
              icon: Icons.error);
          return;
        }
        log(authProvider.isLoading.toString());
        await authProvider.signinUserOrFail(
            context,
            authProvider.emailController.text,
            authProvider.passwordController.text);
        // await authProvider.findNearestSuperMarket(authProvider.storedToken!);
        // await authProvider.getMarkets(context, authProvider.storedToken!);
      }
    } catch (e) {
      log('Error al iniciar $e');
    }
  }
}
