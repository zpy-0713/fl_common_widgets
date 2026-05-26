import 'package:flutter/material.dart';

Widget buildInfoRow(BuildContext context, String title, String value,
    {TextStyle? titleStyle, TextStyle? valueStyle}) {
  return Row(
    children: <Widget>[
      SelectableText(title,
          style: titleStyle ??
              Theme.of(context)
                  .textTheme
                  .labelMedium
                  ?.copyWith(color: Colors.grey)),
      const Spacer(),
      SelectableText(value.isEmpty ? '----' : value,
          style: valueStyle ?? Theme.of(context).textTheme.bodySmall),
    ],
  );
}
