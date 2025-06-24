import 'package:flutter/material.dart';

class DetailsScreenWihid extends StatelessWidget {
  final String deepId;
   DetailsScreenWihid({super.key, required this.deepId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Second Deep link"),),
      body: Center(child: Text(deepId),),
    );
  }
}
