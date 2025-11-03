import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:statemanagement/controllers/productcontroller.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Products")),
      body: _body(context),
    );
  }

  _body(BuildContext context) {
    if (context.watch<ProductController>().isloading) {
      return Center(child: CircularProgressIndicator());
    } else if (context.watch<ProductController>().productlist!.isEmpty) {
      return Center(child: Text("No data"));
    } else {
      return ListView.builder(
        itemCount: context.watch<ProductController>().productlist!.length,
        itemBuilder: (BuildContext context, int index) {
          var product = context.watch<ProductController>().productlist![index];
          return ListTile(
            title: Text("${product.name}"),
            subtitle: Text("description: ${product.description ?? "N/A"}"),
            leading: product.imageUrl != null
                ? Image.network(
                    product.imageUrl!,
                    width: 50,
                    height: 50,
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(Icons.error);
                    },
                  )
                : Icon(Icons.image_not_supported),
          );
        },
      );
    }
  }
}
