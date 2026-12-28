
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'appcolors.dart';
import 'appheader.dart';
import 'widgets/uploadbutton.dart';
import 'widgets/createaccountbutton.dart';
import 'widgets/loginlink.dart';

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

  return emailRegex.hasMatch(value!.trim())
      ? null
      : 'Email inválido';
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
    final picked = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );

    if (picked == null) return;

    final bytes = await picked.readAsBytes();

    if (!mounted) return;

    setState(() {
      _avatarBytes = bytes;
    });
  }

  void _createAccount() {
    final isValid = _formKey.currentState?.validate() ?? false;

    if (!isValid) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Conta criada com sucesso!'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0E14),
      body: Stack(
        children: [
          Positioned.fill(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(
                top: 130,
                bottom: 100,
              ),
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
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      crossAxisAlignment:
                          CrossAxisAlignment.stretch,
                      children: [
                        _buildLeftSide(),
                        Expanded(
                          child: _buildRightSide(),
                        ),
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
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w700,
              ),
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

          _buildLabel('Palavra-passe *'),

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
      padding: const EdgeInsets.only(
        top: 22,
        bottom: 10,
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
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
    OutlineInputBorder border(Color color) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(
          color: color,
          width: 1,
        ),
      );
    }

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
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 25,
          ),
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
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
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

              UploadButton(
                onPressed: _pickAvatar,
              ),
            ],
          ),

          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CreateAccountButton(
                onPressed: _createAccount,
              ),

              const Padding(
                padding: EdgeInsets.only(top: 12),
                child: LoginLink(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
