import 'package:flutter/material.dart';
import '../utils/currency_formatter.dart';

class PriceText extends StatelessWidget {
  final double price;
  final TextStyle? style;

  const PriceText({
    super.key,
    required this.price,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      price.toRupiah(),
      style: style ??
          Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).primaryColor,
              ),
    );
  }
}

