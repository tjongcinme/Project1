import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  final String nama;
  const LoginPage({Key? key, required this.nama}) : super (key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Login Page'),
          leading: Container(),
        ),
        body: Center(
          child: Text("Halo, $nama",
          style: TextStyle(fontSize: 30,
          fontWeight: FontWeight.bold)),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: Icon(Icons.keyboard_arrow_left),
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      );
  }
}