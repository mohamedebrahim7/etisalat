/*
 Mohamed Ebrahim | mohamed7ebrahim7@gmail.com | 27/12/2026 9:41 AM
 ==================================================================
*/
import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material App',
      home: Scaffold(
        appBar: AppBar(
          title: Text('Material App Bar'),
        ),
        body: Center(
          child: Container(
            child: NewWidget(),
          ),
        ),
      ),
    );
  }


}

class NewWidget extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text("gello");
  }
}


