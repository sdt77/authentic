import 'package:flutter/material.dart';

class ConnectButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final Color? backgroundColor;
  final Color? textColor;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final double? borderRadius;
  final TextStyle? textStyle;
  final MaterialTapTargetSize? tapTargetSize;

  const ConnectButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.backgroundColor,
    this.textColor,
    this.height,
    this.padding,
    this.borderRadius,
    this.textStyle,
    this.tapTargetSize,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      height: height ?? 45, // Valeur par défaut comme dans l'original
      padding: padding ?? const EdgeInsets.symmetric(vertical: 10, horizontal: 50),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius ?? 10),
      ),
      color: backgroundColor ?? Color(0xFF4C6C49),
      textColor: textColor ?? Colors.white,
      materialTapTargetSize: tapTargetSize,
      child: Text(
        text,
        style: textStyle ?? const TextStyle(), // Style personnalisable
      ),
    );
  }
}

class Textbuttonbuild extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const Textbuttonbuild({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Text(text, style: TextStyle(color: Colors.white, fontSize: 20) ,), // Conserve le style d'origine
    );
  }
}

class TextFieldPersonnalise extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final String hintText;
  final IconData prefixIcon;
  final bool obscureText;
  final TextStyle? hintStyle;
  final TextStyle? labelStyle;
  final TextStyle? floatingLabelStyle;
  final Color? prefixIconColor;
  final Color? borderColor;
  final double? borderWidth;
  final double? borderRadius;

  const TextFieldPersonnalise({
    super.key,
    required this.controller,
    required this.labelText,
    required this.hintText,
    required this.prefixIcon,
    this.obscureText = false,
    this.hintStyle,
    this.labelStyle,
    this.floatingLabelStyle,
    this.prefixIconColor,
    this.borderColor,
    this.borderWidth,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        hintStyle: hintStyle ?? const TextStyle(
          color: Colors.white,
          fontSize: 14,
        ),
        labelStyle: labelStyle ?? const TextStyle(
          color: Colors.black,
          fontSize: 18,
          fontWeight: FontWeight.w400,
        ),
        prefixIcon: Icon(
          prefixIcon,
          color: prefixIconColor ?? Colors.white,
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: borderColor ?? Colors.white,
            width: borderWidth ?? 2,
          ),
          borderRadius: BorderRadius.circular(borderRadius ?? 10),
        ),
        floatingLabelStyle: floatingLabelStyle ?? const TextStyle(
          color: Colors.white,
          fontSize: 18,
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: borderColor ?? Colors.white,
            width: borderWidth ?? 2,
          ),
          borderRadius: BorderRadius.circular(borderRadius ?? 10),
        ),
      ),
    );
  }
}

class CustomIconButton extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback onPressed;
  final double width;
  final double height;
  final Color backgroundColor;
  final Color iconColor;
  final Color textColor;
  final Color borderColor;
  final double iconSize;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final double spacing;
  final TextStyle? textStyle;

  const CustomIconButton({
    Key? key,
    required this.icon,
    required this.text,
    required this.onPressed,
    this.width = 120,
    this.height = 70,
    this.backgroundColor = const Color(0xFF121212),
    this.iconColor = const Color(0xFF4C6C49),
    this.textColor = Colors.white,
    this.borderColor = Colors.grey,
    this.iconSize = 20,
    this.borderRadius = 12,
    this.padding = const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
    this.spacing = 8,
    this.textStyle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: SizedBox(
        width: width,
        height: height,
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(color: borderColor),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: iconColor, size: iconSize),
              SizedBox(width: spacing),
              Text(
                text,
                style: textStyle ?? TextStyle(
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class InteractiveActionButton extends StatefulWidget {
  final IconData icon;
  final int count;
  final Color defaultColor;
  final Color activeColor;
  final VoidCallback? onPressed;

  const InteractiveActionButton({
    Key? key,
    required this.icon,
    this.count = 0,
    this.defaultColor = Colors.grey,
    this.activeColor = Colors.red, // Rouge pour les likes, bleu pour les retweets, etc.
    this.onPressed,
  }) : super(key: key);

  @override
  _InteractiveActionButtonState createState() => _InteractiveActionButtonState();
}

class _InteractiveActionButtonState extends State<InteractiveActionButton> {
  bool _isActive = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _isActive = !_isActive;
        });
        widget.onPressed?.call();
      },
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            widget.icon,
            size: 18,
            color: _isActive ? widget.activeColor : widget.defaultColor,
          ),
          if (widget.count > 0) ...[
            const SizedBox(width: 4),
            Text(
              (_isActive ? widget.count + 1 : widget.count).toString(),
              style: TextStyle(
                color: _isActive ? widget.activeColor : widget.defaultColor,
              ),
            ),
          ],
        ],
      ),
    );
  }
}