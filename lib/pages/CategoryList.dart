import 'package:flutter/material.dart';
import 'package:poopak_app/classes/CategoryItem.dart';
import 'package:poopak_app/classes/Products.dart';
import 'package:poopak_app/providers/ProductService.dart';
import 'package:provider/provider.dart';

class CategoryList extends StatelessWidget {
  final CategoryItem _category;

  CategoryList(this._category);

  @override
  Widget build(BuildContext context) {
    var products = Provider.of<ProductsProvider>(context, listen: false);
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(_category.title),
          centerTitle: true,
        ),
        body: ListView.builder(
          itemCount: _category.products.length,
          itemBuilder: (context, index) {
            ProductItem temp = products.listProducts.firstWhere(
                (element) => element.key == _category.products[index]);
            return Card(
              child: ListTile(
                title: Text(temp.title),
              ),
            );
          },
        ),
      ),
    );
  }
}
