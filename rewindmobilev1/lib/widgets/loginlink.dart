
import 'package:flutter/material.dart';
import '../appcolors.dart';

class LoginLink extends StatefulWidget {
  const LoginLink({super.key});

  @override
  State<LoginLink> createState() => _LoginLinkState();
}

class _LoginLinkState extends State<LoginLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    const label = Text(
      'Já tem a conta?',
      style: TextStyle(
        fontSize: 14,
        color: AppColors.white,
        decoration: TextDecoration.none,
      ),
    );

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () {
          Navigator.pushNamed(context, '/login');
        },
        child: _hovered
            ? ShaderMask(
                shaderCallback: (bounds) =>
                    accentGradient.createShader(bounds),
                blendMode: BlendMode.srcIn,
                child: label,
              )
            : label,
      ),
    );
  }
}
