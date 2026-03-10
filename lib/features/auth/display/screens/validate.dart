import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/utils/custom_input_text.dart';
import '../../../../core/utils/filled_button.dart';
import '../../../../core/utils/geometrical_background.dart';
import '../../../../core/utils/ui_utils.dart';
import '../providers/auth_provider.dart';

class ValidateAccountScreen extends StatefulWidget {
  const ValidateAccountScreen({super.key});

  @override
  State<ValidateAccountScreen> createState() => _ValidateAccountScreenState();
}

class _ValidateAccountScreenState extends State<ValidateAccountScreen> {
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
                child: buildValidateForm())
          ],
        ),
      ))),
    );
  }

  Widget buildValidateForm() {
    final textStyles = Theme.of(context).textTheme;
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 50),
        child: Column(children: [
          const SizedBox(height: 50),
          Text(
              'Confirma tu cuenta con el codigo enviado a tu correo electronico',
              style: textStyles.titleSmall),

          const SizedBox(height: 30),
          CustomTextFormField(
              label: 'Codigo de verificacion',
              keyboardType: TextInputType.number,
              onChanged: (value) {
                authProvider.codeController.text = value;
              }),

          const SizedBox(height: 30),
          SizedBox(
              width: double.infinity,
              height: 55,
              child: CustomFilledButton(
                text: 'Comfirmar',
                buttonColor: authProvider.isLoading ? Colors.grey : Colors.red,
                onPressed: () {
                  authProvider.failOrValidateAccount(
                      context, authProvider.codeController.text);
                },
              )),
          const Spacer(flex: 2),
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.center,
          //   children: [
          //     const Text('¿No tienes cuenta?'),
          //     TextButton(
          //         onPressed: () => context.push('/signup'),
          //         child: const Text('Crea una aquí'))
          //   ],
          // ),
          const Spacer(flex: 1),
        ]));
  }
}
