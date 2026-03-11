import 'package:flutter/material.dart';
import 'package:api/productmodel.dart';

class ProductItem extends StatefulWidget {
  final ProductModel theproduct;
  const ProductItem({super.key, required this.theproduct});

  @override
  State<ProductItem> createState() => _ProductItemState();
}

class _ProductItemState extends State<ProductItem> {
  Color _iconcolor = Colors.grey;
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 15,
      color: Colors.white,
      child: Column(
        children: [
          Image.network(widget.theproduct.image, fit: BoxFit.fill),
          SizedBox(height: 5),
          Text(
            widget.theproduct.name,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: [
                Text("\$${widget.theproduct.price.toString()}"),
                Spacer(),
                Column(
                  children: [
                    InkWell(
                      onTap: () {
                        setState(() {
                          if (_iconcolor == Colors.red) {
                            _iconcolor = Colors.grey;
                          } else {
                            _iconcolor = Colors.red;
                          }
                        });
                      },
                      child: Icon(Icons.favorite, color: _iconcolor),
                    ),

                    Text(widget.theproduct.rating.toString()),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

enum Keyvalue { required, optional }

class CustomTextField extends StatelessWidget {
  final String label;
  final Keyvalue widgetKey;
  final TextInputType? keyboardType;
  final void Function(String)? onFieldSubmitted;
  const CustomTextField({
    super.key,
    required this.label,
    this.widgetKey = Keyvalue.optional,
    this.onFieldSubmitted,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: TextFormField(
        keyboardType: keyboardType,
        key: ValueKey(widgetKey),
        onFieldSubmitted: onFieldSubmitted,

        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
        ),
        validator: (value) {
          if (widgetKey == Keyvalue.required &&
              (value == null || value.isEmpty)) {
            return 'Please enter $label';
          } else {
            return null;
          }
        },
      ),
    );
  }
}
