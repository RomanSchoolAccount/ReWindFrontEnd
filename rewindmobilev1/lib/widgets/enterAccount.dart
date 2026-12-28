
import 'package:flutter/material.dart';
import '../appcolors.dart';

class CreateAccountButton extends StatefulWidget {
  const CreateAccountButton({
    super.key,
    required this.onPressed,
  });

  final VoidCallback onPressed;

  @override
  State<CreateAccountButton> createState() =>
      _CreateAccountButtonState();
}

class _CreateAccountButtonState
    extends State<CreateAccountButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.ease,
          width: 185,
          height: 44,
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: _hovered
                ? accentGradient
                : const LinearGradient(
                    colors: [
                      AppColors.black,
                      AppColors.black,
                    ],
                  ),
          ),
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              'Entrar na conta',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppColors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
