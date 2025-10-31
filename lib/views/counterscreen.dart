import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:statemanagement/controllers/countcontroller.dart';

class Counterscreen extends StatelessWidget {
  const Counterscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<Countcontroller>(context);
    var count = context.watch<Countcontroller>().count;
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 50),
          Center(
            child: Text(style: TextStyle(fontSize: 35), "${provider.count}"),
          ),
          Center(child: Text(style: TextStyle(fontSize: 35), "$count")),
        ],
      ),
      floatingActionButton: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            onPressed: () {
              // provider.increment();
              context.read<Countcontroller>().increment();
            },
            child: Icon(Icons.add),
          ),
          SizedBox(width: 10),
          FloatingActionButton(
            onPressed: () {
              // provider.decrement();
              context.read<Countcontroller>().decrement();
            },
            child: Icon(Icons.remove),
          ),
        ],
      ),
    );
  }
}
