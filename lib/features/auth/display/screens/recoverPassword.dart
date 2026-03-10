import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smartbuy/core/utils/custom_input_text.dart';
import 'package:smartbuy/core/utils/filled_button.dart';
import 'package:smartbuy/core/utils/geometrical_background.dart';
import 'package:smartbuy/core/utils/ui_utils.dart';
import 'package:smartbuy/features/auth/display/providers/auth_provider.dart';

class RecoveryPasswordScreen extends StatefulWidget {
  const RecoveryPasswordScreen({super.key});

  @override
  State<RecoveryPasswordScreen> createState() => _RecoveryPasswordScreenState();
}

class _RecoveryPasswordScreenState extends State<RecoveryPasswordScreen> {
  UiUtils uiUtils = UiUtils();
  late AuthProvider authProvider;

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
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
          body: GeometricalBackground(
              child: SingleChildScrollView(
        physics: const ClampingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 80),
            // Icon Banner
            const Icon(
              Icons.person_pin_circle_outlined,
              color: Colors.white,
              size: 100,
            ),
            const SizedBox(height: 80),

            Container(
                height: uiUtils.screenHeight -
                    260, // 80 los dos sizebox y 100 el ícono
                width: double.infinity,
                decoration: BoxDecoration(
                  color: scaffoldBackgroundColor,
                  borderRadius:
                      const BorderRadius.only(topLeft: Radius.circular(100)),
                ),
                child: !authProvider.isSendingRecoveryCode
                    ? buildSendCodeForm()
                    : buildRecoveryForm())
          ],
        ),
      ))),
    );
  }

  Widget buildSendCodeForm() {
    final textStyles = Theme.of(context).textTheme;
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 50),
        child: Column(children: [
          const SizedBox(height: 50),
          Text(
              'Ingresa el correo electronico al que se enviara el codigo de recuperacion',
              style: textStyles.titleSmall),
          const SizedBox(height: 30),
          CustomTextFormField(
              label: 'email',
              keyboardType: TextInputType.emailAddress,
              onChanged: (value) {
                authProvider.emailController.text = value;
              }),
          const SizedBox(height: 30),
          SizedBox(
              width: double.infinity,
              height: 55,
              child: CustomFilledButton(
                text: 'Enviar',
                buttonColor: authProvider.isLoading ? Colors.grey : Colors.red,
                onPressed: () {
                  authProvider.failOrSendEmailForCode(
                      authProvider.emailController.text);
                },
              )),
          const Spacer(flex: 2),
          const Spacer(flex: 1),
        ]));
  }

  Widget buildRecoveryForm() {
    final textStyles = Theme.of(context).textTheme;
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 50),
        child: Column(children: [
          const SizedBox(height: 50),
          Text('Ingresa el codigo de verficacion y la nueva contraseña',
              style: textStyles.titleSmall),
          const SizedBox(height: 30),
          CustomTextFormField(
              label: 'Correo',
              keyboardType: TextInputType.emailAddress,
              onChanged: (value) {
                authProvider.emailController.text = value;
              }),
          const SizedBox(height: 30),
          CustomTextFormField(
              label: 'Código',
              keyboardType: TextInputType.number,
              onChanged: (value) {
                authProvider.recoverCodeController.text = value;
              }),
          const SizedBox(height: 30),
          CustomTextFormField(
              obscureText: true,
              label: 'Nueva Contraseña',
              keyboardType: TextInputType.text,
              onChanged: (value) {
                authProvider.newPasswordController.text = value;
              }),
          const SizedBox(height: 30),
          SizedBox(
              width: double.infinity,
              height: 55,
              child: CustomFilledButton(
                text: 'Guardar',
                buttonColor: authProvider.isLoading ? Colors.grey : Colors.red,
                onPressed: () {
                  authProvider.failOrRecoveryPass(
                      context,
                      authProvider.emailController.text,
                      authProvider.recoverCodeController.text,
                      authProvider.newPasswordController.text);
                },
              )),
          const Spacer(flex: 2),
          const Spacer(flex: 1),
        ]));
  }
}
