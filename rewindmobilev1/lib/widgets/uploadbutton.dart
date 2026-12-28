
import 'package:flutter/material.dart';
import '../appcolors.dart';

class UploadButton extends StatefulWidget {
  const UploadButton({
    super.key,
    required this.onPressed,
  });

  final VoidCallback onPressed;

  @override
  State<UploadButton> createState() => _UploadButtonState();
}

class _UploadButtonState extends State<UploadButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onPressed,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 30,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            color: AppColors.field,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(
              color: _hovered
                  ? AppColors.white
                  : AppColors.outline,
            ),
          ),
          child: Text(
            'Carregar imagem do computador',
            style: TextStyle(
              fontSize: 13,
              color: _hovered
                  ? AppColors.white
                  : AppColors.mutedText,
            ),
          ),
        ),
      ),
    );
  }
}
