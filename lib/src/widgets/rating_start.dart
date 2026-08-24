import 'package:flutter/material.dart';
import 'package:flutter_healthcare_app/src/theme/light_color.dart';

class RatingStar extends StatefulWidget {
  RatingStar({Key key, this.rating}) : super(key: key);
  final double rating;

  @override
  _RatingStarState createState() => _RatingStarState();
}

class _RatingStarState extends State<RatingStar> {
  Widget _start(int index) {
	print("[DEBUG] >>> Entering _start(index=${index})");
    bool halfStar = false;
    if ((widget.rating * 2) % 2 != 0) {
	print("[DEBUG] _start(index=${index}): halfStar → ${halfStar}");
      if (index < widget.rating && index == widget.rating - .5) {
        halfStar = true;
      }
    }

	print("[DEBUG] <<< Exiting _start(index=${index})");
    return Icon(halfStar ? Icons.star_half : Icons.star,
        color: index < widget.rating
            ? ColorResources.orange
            : ColorResources.grey);
  }

  @override
  Widget build(BuildContext context) {
	print("[DEBUG] >>> Entering build(context=${context})");
    return Container(
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(begin: 0, end: 5),
        duration: Duration(milliseconds: 500),
        builder: (context, value, child) {
          return Wrap(
              children:
                  Iterable.generate(value.toInt(), (index) => _start(index))
                      .toList());
        },
      ),
    );
	print("[DEBUG] <<< Exiting build(context=${context})");
  }
}
