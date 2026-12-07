import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(const ReWindApp());
}

abstract class AppColors {
  static const background = Color(0xFF0B0E14);
  static const surface = Color(0xFF151A22);
  static const field = Color(0xFF252E3D);
  static const outline = Color(0xFF687C9D);
  static const accent = Color(0xFF56CCF2);
  static const accentDark = Color(0xFF2F80ED);
  static const mutedText = Color(0xFFB0BAC9);
  static const white = Color(0xFFFFFFFF);
  static const black = Color(0xFF000000);
  static const bookmarkStart = Color(0xFF55CAF1);
  static const bookmarkEnd = Color(0xFF2F81EC);
}

const accentGradient = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [AppColors.accent, AppColors.accentDark],
);

const bookmarkGradient = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [AppColors.bookmarkStart, AppColors.bookmarkEnd],
);

class ReWindApp extends StatelessWidget {
  const ReWindApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ReWind',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Inter',
        scaffoldBackgroundColor: AppColors.background,
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => const SignInPage(),
        '/login': (_) => const LoginPage(),
      },
    );
  }
}


class AppHeader extends StatelessWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 77,
      padding: const EdgeInsets.symmetric(horizontal: 30),
      color: AppColors.surface,
      alignment: Alignment.centerLeft,
      child: const MenuButton(),
    );
  }
}

class MenuButton extends StatelessWidget {
  const MenuButton({super.key});

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {},
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (index) {
            return Padding(
              padding: EdgeInsets.only(left: index == 0 ? 0 : 6),
              child: const CircleDot(),
            );
          }),
        ),
      ),
    );
  }
}

class CircleDot extends StatelessWidget {
  const CircleDot({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 10,
      height: 10,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: accentGradient,
      ),
    );
  }
}


String? requiredValidator(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Campo obrigatório';
  }
  return null;
}

String? emailValidator(String? value) {
  final requiredError = requiredValidator(value);
  if (requiredError != null) return requiredError;
  final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  return emailRegex.hasMatch(value!.trim()) ? null : 'Email inválido';
}


class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  Uint8List? _avatarBytes;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _pickAvatar() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked == null) return;
    final bytes = await picked.readAsBytes();
    if (!mounted) return;
    setState(() => _avatarBytes = bytes);
  }

  void _createAccount() {
    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Conta criada com sucesso!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(top: 130, bottom: 100),
              child: Center(
                child: Container(
                  width: 1200,
                  height: 725,
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: DefaultTextStyle(
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      color: AppColors.white,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _buildLeftSide(),
                        Expanded(child: _buildRightSide()),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: AppHeader(),
          ),
        ],
      ),
    );
  }

  Widget _buildLeftSide() {
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 25),
            width: 168,
            height: 70,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              gradient: bookmarkGradient,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(10),
                bottomRight: Radius.circular(10),
              ),
            ),
            child: const Text(
              'Sign In',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(left: 47),
            child: _buildForm(),
          ),
        ],
      ),
    );
  }

  Widget _buildForm() {
    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildLabel('Display name *'),
          _buildInput(
            controller: _nameController,
            hint: 'Como se chama mestre?',
            validator: requiredValidator,
          ),
          _buildLabel('Email *'),
          _buildInput(
            controller: _emailController,
            hint: 'Digite seu email mestre',
            keyboardType: TextInputType.emailAddress,
            validator: emailValidator,
          ),
          _buildLabel('Password *'),
          _buildInput(
            controller: _passwordController,
            hint: 'Digite sua senha mestre',
            obscureText: true,
            validator: requiredValidator,
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 22, bottom: 10),
      child: Text(
        text,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
      ),
    );
  }

  Widget _buildInput({
    required TextEditingController controller,
    required String hint,
    required String? Function(String?) validator,
    TextInputType? keyboardType,
    bool obscureText = false,
  }) {
    OutlineInputBorder border(Color color) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: color, width: 1),
        );

    return SizedBox(
      width: 601,
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscureText,
        validator: validator,
        style: const TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: 18,
          color: AppColors.white,
        ),
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: AppColors.field,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
          border: border(AppColors.outline),
          enabledBorder: border(AppColors.outline),
          focusedBorder: border(AppColors.accent),
          errorBorder: border(Colors.redAccent),
          focusedErrorBorder: border(Colors.redAccent),
        ),
      ),
    );
  }

  Widget _buildRightSide() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(40, 80, 40, 60),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // .UploadArea
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // .AvatarCircle
              Container(
                width: 280,
                height: 280,
                clipBehavior: Clip.antiAlias,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: accentGradient,
                ),
                child: _avatarBytes == null
                    ? null
                    : Image.memory(
                        _avatarBytes!,
                        width: 280,
                        height: 280,
                        fit: BoxFit.cover,
                      ),
              ),
              const SizedBox(height: 20),
              // .BtnCarregar
              _UploadButton(onPressed: _pickAvatar),
            ],
          ),

          // .SubmitArea
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // .CriarConta
              _CreateAccountButton(onPressed: _createAccount),
              // .JaTemConta
              const Padding(
                padding: EdgeInsets.only(top: 12),
                child: _LoginLink(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}


class _UploadButton extends StatefulWidget {
  const _UploadButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  State<_UploadButton> createState() => _UploadButtonState();
}

class _UploadButtonState extends State<_UploadButton> {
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
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.field,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(
              color: _hovered ? AppColors.white : AppColors.outline,
            ),
          ),
          child: Text(
            'Carregar imagem do computador',
            style: TextStyle(
              fontSize: 13,
              color: _hovered ? AppColors.white : AppColors.mutedText,
            ),
          ),
        ),
      ),
    );
  }
}


class _CreateAccountButton extends StatefulWidget {
  const _CreateAccountButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  State<_CreateAccountButton> createState() => _CreateAccountButtonState();
}

class _CreateAccountButtonState extends State<_CreateAccountButton> {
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
          padding: const EdgeInsets.all(2), // 2px border
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: _hovered
                ? accentGradient
                : const LinearGradient(
                    colors: [AppColors.black, AppColors.black],
                  ),
          ),
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.surface, // padding-box background
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              'Criar Conta',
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


class _LoginLink extends StatefulWidget {
  const _LoginLink();

  @override
  State<_LoginLink> createState() => _LoginLinkState();
}

class _LoginLinkState extends State<_LoginLink> {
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
        onTap: () => Navigator.of(context).pushNamed('/login'),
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


class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: const [
          Positioned.fill(
            child: Center(
              child: Text(
                'Login',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: AppColors.white,
                ),
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: AppHeader(),
          ),
        ],
      ),
    );
  }
}
