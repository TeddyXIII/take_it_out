import 'package:flutter/material.dart';
// import 'package:take_it_out/presentation/widget/navigation.dart';

class HomeYou extends StatelessWidget {
  const HomeYou({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        //AppBar
        title: Text('Take it out'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        // top section
        //defining leading width
        leadingWidth: 40,
        //hamburger menu
        leading: IconButton(
          onPressed: () {},
          icon: const Icon(Icons.account_circle),
        ),
        // title label: Text('You'),
        actions: <Widget>[
          IconButton(onPressed: () {}, icon: Icon(Icons.menu_rounded)),
        ],
      ),
    );
  }
}
