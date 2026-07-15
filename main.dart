import 'package:flutter/material.dart';
import 'chat_item1.dart';
import 'login_page.dart';


void main() {
  runApp(MyPage());
}

class MyPage extends StatelessWidget {
  MyPage({super.key});

final data = [
  "Cin Me",
  "Jason Reynard",
  "Ferdinand Binsar Lumban Tobing",
  "Andreas Mendrofa",
];

final komentar = [
  "Okee",
  "Otw",
  "Nanti ajah",
  "Besok Bu",
];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("Chat Item"),
        ),
        body: ListView.separated(
          separatorBuilder: (context, index) {
            return Divider();
          },
          itemCount : data.length,
          itemBuilder: (context, index) {
          var nama1 = data[index];
          var komentar1 = komentar[index];
          return Card(
          
          child: ListTile(
          title: ChatItem1(nama1: nama1, komentar1: komentar1),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) {
                  return LoginPage(nama: data[index]);
                })
              );
            },
          )
          );
        }),        
        ),
        
    );
  }
}