import 'package:flutter/material.dart';

class PersianText extends StatelessWidget {
  final String data;
  final TextStyle? style;
  const PersianText(this.data, {super.key, this.style});

  @override
  Widget build(BuildContext context) {
    const en = ['0','1','2','3','4','5','6','7','8','9'];
    const fa = ['۰','۱','۲','۳','۴','۵','۶','۷','۸','۹'];
    var res = data;
    for (var i = 0; i < en.length; i++) {
      res = res.replaceAll(en[i], fa[i]);
    }

    return Text(res, style: style);
  }
}
