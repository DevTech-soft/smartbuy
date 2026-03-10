import 'package:flutter/material.dart';
import 'package:smartbuy/features/auth/display/screens/signin.dart';

import '../../../core/utils/filled_button.dart';

class ButtonNext extends StatelessWidget {
  const ButtonNext({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: Dismissible(
        key: const Key('go_sing_in'),
        direction: DismissDirection.startToEnd,
        onDismissed: (direction) {
          // Aquí navegamos a otra pantalla cuando el botón es deslizado
          Navigator.of(context)
              .push(MaterialPageRoute(builder: (_) => const SignInScreen()));
          // context.go('/signin');
        },
        background: Container(
          color: Colors.transparent,
          alignment: Alignment.center,
          padding: const EdgeInsets.only(left: 20),
          child: const Icon(
            Icons.person_2_outlined,
            size: 50,
            color: Colors.white,
          ),
        ),
        child: SizedBox(
          height: 55,
          child: CustomFilledButton(
              text: 'Desliza para Iniciar ',
              buttonColor: const Color.fromARGB(192, 124, 14, 0),
              onPressed: () {}),
        ),
      ),
    );
  }
}
