import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/utils/code_utils.dart';
import '../../../../core/utils/custom_input_text.dart';
import '../../../../core/utils/filled_button.dart';
import '../../../../core/utils/geometrical_background.dart';
import '../../../../core/utils/text.dart';
import '../../../../core/utils/ui_utils.dart';
import '../providers/auth_provider.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  late AuthProvider authProvider;
  UiUtils uiUtils = UiUtils();
  bool isLoaded = false;
  @override
  void didChangeDependencies() {
    if (!isLoaded) {
      isLoaded = true;
      authProvider = Provider.of<AuthProvider>(context);
    }
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    final scaffoldBackgroundColor = Theme.of(context).scaffoldBackgroundColor;
    final textStyles = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
          body: GeometricalBackground(
              child: SingleChildScrollView(
        physics: const ClampingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: uiUtils.screenHeight * 0.1),
            // Icon Banner
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                IconButton(
                    onPressed: () {
                      if (Navigator.canPop(context)) return;
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.arrow_back_rounded,
                        size: 40, color: Colors.white)),
                const Spacer(flex: 1),
                Text('Crear cuenta',
                    style:
                        textStyles.titleLarge?.copyWith(color: Colors.white)),
                const Spacer(flex: 2),
              ],
            ),

            SizedBox(height: uiUtils.screenHeight * 0.1),

            Container(
                height: uiUtils.screenHeight *
                    0.9, // 80 los dos sizebox y 100 el ícono 260 //
                width: double.infinity,
                decoration: BoxDecoration(
                  color: scaffoldBackgroundColor,
                  borderRadius:
                      const BorderRadius.only(topLeft: Radius.circular(100)),
                ),
                child: buildRegisterForm(context, authProvider))
          ],
        ),
      ))),
    );
  }

  Widget buildRegisterForm(BuildContext context, AuthProvider authProvider) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 50),
      child: Column(
        children: [
          const SizedBox(height: 30),
          const TextView(
            texto: 'Completa los datos',
            fontSize: 15,
            fontWeight: FontWeight.w400,
          ),
          const SizedBox(height: 35),

          CustomTextFormField(
              label: 'email@example.com',
              keyboardType: TextInputType.emailAddress,
              controller: authProvider.emailController,
              onChanged: (p0) {
                authProvider.emailController.text = p0;
              }),
          const SizedBox(height: 15),

          CustomTextFormField(
              label: 'Nombre completo',
              keyboardType: TextInputType.emailAddress,
              controller: authProvider.nameController,
              onChanged: (p0) {
                authProvider.nameController.text = p0;
              }),
          const SizedBox(height: 15),

          CustomTextFormField(
              label: 'telefono',
              keyboardType: TextInputType.emailAddress,
              controller: authProvider.phoneController,
              onChanged: (p0) {
                authProvider.phoneController.text = p0;
              }),

          const SizedBox(height: 15),

          CustomTextFormField(
              label: 'contraseña',
              obscureText: true,
              controller: authProvider.passwordController,
              onChanged: (p0) {
                authProvider.passwordController.text = p0;
              }),

          const SizedBox(height: 15),

          SizedBox(
              width: double.infinity,
              height: 55,
              child: CustomFilledButton(
                  text: 'Crear Cuenta',
                  buttonColor:
                      authProvider.isLoading ? Colors.grey : Colors.red,
                  onPressed: () async {
                    validadeField();
                    if (!validadeField()) return;
                    await authProvider.signUpUserOrFail(
                        context,
                        authProvider.emailController.text,
                        authProvider.nameController.text,
                        authProvider.phoneController.text,
                        authProvider.passwordController.text);
                  })),

          // const Spacer( flex: 1 ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const TextView(
                texto: '¿Ya tienes cuenta?',
                fontSize: 12,
                fontWeight: FontWeight.w300,
              ),
              TextButton(
                  onPressed: () {
                    if (Navigator.canPop(context)) {
                      return Navigator.pop(context);
                    }
                  },
                  child: const Text('Ingresa aquí'))
            ],
          ),

          const Spacer(flex: 1),
        ],
      ),
    );
  }

  bool validadeField() {
    if (authProvider.emailController.text.isEmpty ||
        authProvider.nameController.text.isEmpty ||
        authProvider.phoneController.text.isEmpty ||
        authProvider.passwordController.text.isEmpty) {
      uiUtils.showFlushBar(
          context: context,
          title: 'Informacion incompleta',
          message: 'Por favor rellena todos los campos',
          icon: Icons.error);
      return false;
    }
    if (!CodeUtils.checkValidEmail(authProvider.emailController.text)) {
      uiUtils.showFlushBar(
          context: context,
          title: 'Correo Invalido',
          message: 'Ingresa un correo valido',
          icon: Icons.error);
      return false;
    }
    if (!CodeUtils.validatePassword(authProvider.passwordController.text)) {
      uiUtils.showFlushBar(
          context: context,
          title: 'Contraseña Invalido',
          message:
              'La contraseña debe tener al menos 8 caracteres, una mayúscula, una minúscula y un número.',
          icon: Icons.error);
      return false;
    }
    return true;
  }
}
