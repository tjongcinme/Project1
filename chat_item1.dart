import 'package:flutter/material.dart';

class ChatItem1 extends StatelessWidget {
  final String nama1, komentar1;
  const ChatItem1({Key? key, required this.nama1, required this.komentar1,}) : super (key : key);

 
  @override
  Widget build(BuildContext context) {
    return Container(
            decoration: BoxDecoration(
              color: Colors.lightBlue,
              border: Border.all(color: Colors.red, width: 2),
              borderRadius: BorderRadius.circular(20)),
          padding: EdgeInsets.all(8),
          margin: EdgeInsets.all(8),
          //color: Colors.blueGrey,
          child: Row(children: [
            CircleAvatar(backgroundImage: AssetImage('images/avatar.jpg')),
            Expanded(child: Padding(padding: EdgeInsets.all(8),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  nama1,
                  style: TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  Padding(padding: EdgeInsets.all(2)),
                Row(
                  children: [
                    Icon(Icons.check, size: 18, color: Colors.blue), 
                    Text(
                      komentar1,
                      style: TextStyle(color: Colors.grey),
                      )
                    ],
                )
              ],
            ),      
            )),
            Text(
              'yesterday',
              style: TextStyle(color: Colors.grey),
            )
          ]),
        );
  }
}