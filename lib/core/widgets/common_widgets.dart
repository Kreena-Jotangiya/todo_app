import 'package:flutter/material.dart';

import '../constants/app_colors.dart'
as backgroundColor;

class CustomTextField extends StatelessWidget {

  final TextEditingController controller;
  final String hintText;
  final bool obscureText;
  final String? errorText;
  final IconData? prefixIcon;
  final VoidCallback? onToggle;
  final TextInputAction? textInputAction;
  final VoidCallback? onSubmitted;
  final FocusNode? focusNode;
  final int? maxLines;


  const CustomTextField({
    super.key,

    required this.controller,
    required this.hintText,
    this.obscureText = false,
    this.errorText,
    this.prefixIcon,
    this.onToggle,
    this.textInputAction,
    this.onSubmitted,
    this.focusNode,
    this.maxLines,
  });

  @override
  Widget build(
      BuildContext context) {
    final bool hasError = errorText != null;

    return TextField(
      focusNode: focusNode,
      autofocus: true,
      controller: controller,
      maxLines: obscureText ? 1
          : maxLines ?? 1,
      obscureText: obscureText,
      textInputAction: textInputAction,
      onSubmitted: (_) {
        if (onSubmitted != null) {
          onSubmitted!();
        }
      },

      decoration: InputDecoration(
        hintText: hasError
            ? errorText
            : hintText,

        hintStyle: TextStyle(
          color: hasError
              ? backgroundColor
              .AppColors
              .secondary
              : Colors.grey,
        ),

        errorStyle: const TextStyle(
          height: 0,
          fontSize: 0,
        ),

        errorText:
        hasError ? "" : null,

        prefixIcon: prefixIcon != null
            ? Icon(
          prefixIcon,
          color: hasError
              ? backgroundColor
              .AppColors
              .secondary
              : Colors
              .grey,
        )
            : null,

        suffixIcon: onToggle != null
            ? IconButton(
          onPressed: onToggle,
          icon: Icon(obscureText
                ? Icons
                .visibility_off
                : Icons
                .visibility,

            color: hasError
                ? backgroundColor
                .AppColors
                .secondary
                : Colors
                .grey,
          ),
        )
            : null,

        filled: true,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 18,
          horizontal: 16,
        ),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: hasError
                ? backgroundColor
                .AppColors
                .secondary
                : Colors
                .transparent,
            width: 1.5,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color:
            hasError
                ? backgroundColor
                .AppColors
                .secondary
                : backgroundColor
                .AppColors
                .primary,
            width: 2),
        ),
      ),
    );
  }
}

class CustomButton extends StatelessWidget {

  final String text;
  final VoidCallback
  onPressed;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(
      BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),

        child: Text(
          text,
          style: const TextStyle(
            fontSize: 16,
            fontWeight:
            FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class CustomLoader extends StatelessWidget {
  const CustomLoader({
    super.key,
  });

  @override
  Widget build(
      BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }
}

class EmptyWidget extends StatelessWidget {
  final String title;
  const EmptyWidget({
    super.key,
    required this.title,
  });

  @override
  Widget build(
      BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.inbox, size: 80),

          const SizedBox(height: 20),
          Text(
            title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class CustomSnackbar {
  static void show(
      BuildContext context,
      String message,
      ) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(
      SnackBar(
        content: Text(
          message,
        ),
      ),
    );
  }
}