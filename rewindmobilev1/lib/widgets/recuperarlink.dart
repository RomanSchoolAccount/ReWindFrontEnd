
import 'package:flutter/material.dart';

class RecuperarLink extends StatelessWidget {
  const RecuperarLink({super.key});


  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: SingleChildScrollView(
        child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                      "Recuperar",
                                      style: TextStyle(fontSize: 32.0, fontWeight: FontWeight.w700),
                                    ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Email *",
                                          style: TextStyle(fontSize: 32.0, fontWeight: FontWeight.w700),
                                        ),
                                        TextField(
                                          decoration: InputDecoration(
                                            border: OutlineInputBorder(),
                                            hintText: "Digite seu email mestre",
                                          ),
                                          keyboardType: TextInputType.emailAddress,
                                        ),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        ElevatedButton(
                                          onPressed: () {},
                                          child: Text("Mandar Email"),
                                        ),
                                        Text(
                                          "Entrar na conta",
                                          style: TextStyle(fontSize: 16.0),
                                        ),
                                        Text(
                                          "Criar a conta",
                                          style: TextStyle(fontSize: 16.0),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
      ),
    );
  }
}
