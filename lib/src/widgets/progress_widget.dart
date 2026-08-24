import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_healthcare_app/src/theme/light_color.dart';
import 'package:flutter_healthcare_app/src/theme/theme.dart';

class ProgressWidget extends StatefulWidget {
  ProgressWidget(
      {Key key,
      this.value,
      this.totalValue = 100,
      this.activeColor,
      this.backgroundColor,
      this.title,
      this.durationTime})
      : super(key: key);
  final double totalValue;
  final double value;
  final Color activeColor;
  final Color backgroundColor;
  final String title;
  final durationTime;
  @override
  _ProgressWidgetState createState() => _ProgressWidgetState();
}

class _ProgressWidgetState extends State<ProgressWidget>
    with TickerProviderStateMixin {
  double progress;
  Color activeColor;
  Color backgroundColor;
  @override
  void initState() {
	print("[DEBUG] >>> Entering initState()");
    progress = (widget.value * 100) / widget.totalValue;
    progress = (progress / 100) * 360;
    activeColor = widget.activeColor;
	print("[DEBUG] initState(): progress → ${progress}");
    backgroundColor = widget.backgroundColor;

	print("[DEBUG] initState(): activeColor → ${activeColor}");
	print("[DEBUG] initState(): backgroundColor → ${backgroundColor}");
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
	print("[DEBUG] >>> Entering build(context=${context})");
    final dimenstion = (AppTheme.fullWidth(context) - 10) * .3;
    if (activeColor == null) {
	print("[DEBUG] build(context=${context}): dimenstion → ${dimenstion}");
      activeColor = Theme.of(context).primaryColor;
    }
	print("[DEBUG] build(context=${context}): activeColor → ${activeColor}");
    if (backgroundColor == null) {
      backgroundColor = Theme.of(context).disabledColor;
    }
	print("[DEBUG] build(context=${context}): backgroundColor → ${backgroundColor}");
    final inCurve = ElasticOutCurve(0.38);
	print("[DEBUG] build(context=${context}): inCurve → ${inCurve}");
    return Container(
      height: dimenstion,
      width: dimenstion,
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: <Widget>[
          Stack(
            alignment: Alignment.center,
            children: <Widget>[
              TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: 0, end: progress),
                duration: Duration(milliseconds: widget.durationTime),
                builder: (context, value, child) {
                  // print(value);
                  return CustomPaint(
                    painter: ProgressPainter(
                      value,
                      activeColor,
                      backgroundColor,
                    ),
                  );
                },
              ),
              Text(
                "${widget.value}",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          SizedBox(height: 40),
          Text(
            widget.title,
            style: TextStyle(fontSize: 14, color: ColorResources.grey),
          )
        ],
      ),
    );
	print("[DEBUG] <<< Exiting build(context=${context})");
  }
}

class ProgressPainter extends CustomPainter {
  final double value;
  final Color activeColor;
  final Color backgroundColor;

  ProgressPainter(this.value, this.activeColor, this.backgroundColor);
  @override
  void paint(Canvas canvas, Size size) async {
	print("[DEBUG] >>> Entering paint(canvas=${canvas},size=${size})");
    var center1 = Offset(size.width / 2, size.height / 2);
    Paint active = new Paint()
      ..color = activeColor
	print("[DEBUG] paint(canvas=${canvas},size=${size}): center1 → ${center1}");
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7;

    Paint inActive = new Paint()
      ..color = backgroundColor
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8;
    canvas.drawArc(
        Rect.fromCircle(center: center1, radius: 40), 0, 180, false, inActive);

    canvas.drawArc(Rect.fromCircle(center: center1, radius: 40), -90 * pi / 180,
        value * pi / 180, false, active);
		print("[DEBUG] <<< Exiting paint(canvas=${canvas},size=${size})");
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
	print("[DEBUG] >>> Entering shouldRepaint(oldDelegate=${oldDelegate})");
	print("[DEBUG] <<< Exiting shouldRepaint(oldDelegate=${oldDelegate})");
    return true;
  }
}

class LinearPointCurve extends Curve {
  final double pIn;
  final double pOut;

  LinearPointCurve(this.pIn, this.pOut);

  @override
  double transform(double x) {
	print("[DEBUG] >>> Entering transform(x=${x})");
    // Just a simple bit of linear interpolation math
    final lowerScale = pOut / pIn;
    final upperScale = (1.0 - pOut) / (1.0 - pIn);
	print("[DEBUG] transform(x=${x}): upperScale → ${upperScale}");
    final upperOffset = 1.0 - upperScale;
	print("[DEBUG] <<< Exiting transform(x=${x})");
    return x < pIn ? x * lowerScale : x * upperScale + upperOffset;
  }
}
