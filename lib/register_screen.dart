import 'package:flutter/material.dart';

import 'login_screen.dart';
import 'utils/colors.dart';
import 'utils/sizes.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  String? _selectedAge;
  String? _country;
  List<String> _countries = [];
  final List<String> _ageOptions = [
    '18 - 24',
    '25 - 34',
    '35 - 44',
    '45 - 54',
    '55+',
  ];

  @override
  void initState() {
    super.initState();
    _fetchCountries();
  }

  Future<void> _fetchCountries() async {
    List<String> subsetCountries = [
      'United States',
      'Canada',
      'United Kingdom',
      'Australia',
      'India',
      'Germany',
      'France',
      'Japan',
      'China',
      'Brazil',
      'South Africa',
    ];

    setState(() {
      _countries = subsetCountries;
      _countries.sort();
    });
  }

  void _register() async {
    print("registration logic here");
  }

  @override
  void dispose() {
    _nameController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.horizontalPadding,
            vertical: 20,
          ),
          child: Column(
            children: [
              const SizedBox(height: AppSizes.screenTopSpacing),
              Image.asset('images/logo.png', height: AppSizes.logoHeight),
              const SizedBox(height: 14),
              const Text(
                'Create an account',
                style: TextStyle(
                  fontSize: AppSizes.titleSize,
                  fontWeight: FontWeight.w700,
                  color: AppColors.onBackground,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              _buildTextField(controller: _nameController, hint: 'Name'),
              const SizedBox(height: 14),
              _buildTextField(
                controller: _usernameController,
                hint: 'Username',
              ),
              const SizedBox(height: 14),
              _buildDropdownField(
                hint: 'Age',
                value: _selectedAge,
                items: _ageOptions,
                onChanged: (value) {
                  setState(() {
                    _selectedAge = value;
                  });
                },
              ),
              const SizedBox(height: 14),
              _buildDropdownField(
                hint: 'Country',
                value: _country,
                items: _countries,
                onChanged: (value) {
                  setState(() {
                    _country = value;
                  });
                },
              ),
              const SizedBox(height: 14),
              _buildTextField(
                controller: _passwordController,
                hint: 'password',
                obscureText: true,
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: AppSizes.ctaHeight,
                child: ElevatedButton(
                  onPressed: _register,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.highlight,
                    foregroundColor: AppColors.onHighlight,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    'Continue',
                    style: const TextStyle(
                      fontSize: AppSizes.buttonTextSize,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: const [
                  Expanded(child: Divider(color: Colors.black12)),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text('or', style: TextStyle(color: Colors.black45)),
                  ),
                  Expanded(child: Divider(color: Colors.black12)),
                ],
              ),
              const SizedBox(height: 18),
              _buildSocialButton(
                label: 'Continue with Google',
                assetPath: 'images/google_icon.png',
              ),
              const SizedBox(height: 10),
              _buildSocialButton(
                label: 'Continue with Apple',
                assetPath: 'images/apple_icon.png',
              ),
              const SizedBox(height: 18),
              const Text.rich(
                TextSpan(
                  text: 'By clicking continue, you agree to our ',
                  style: TextStyle(color: Colors.black45, fontSize: 12),
                  children: [
                    TextSpan(
                      text: 'Terms of Service',
                      style: TextStyle(
                        color: Colors.black87,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    TextSpan(text: ' and '),
                    TextSpan(
                      text: 'Privacy Policy',
                      style: TextStyle(
                        color: Colors.black87,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LoginScreen(),
                    ),
                  );
                },
                child: const Text(
                  'Back to Login',
                  style: TextStyle(fontSize: 15),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    bool obscureText = false,
  }) {
    return SizedBox(
      height: AppSizes.fieldHeight,
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(
            color: Colors.black45,
            fontSize: AppSizes.fieldTextSize,
          ),
          filled: true,
          fillColor: AppColors.background,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Colors.black12),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
          ),
        ),
        style: const TextStyle(fontSize: AppSizes.fieldTextSize),
      ),
    );
  }

  Widget _buildDropdownField({
    required String hint,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      height: AppSizes.fieldHeight,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.black12),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          hint: Text(
            hint,
            style: const TextStyle(
              color: Colors.black45,
              fontSize: AppSizes.fieldTextSize,
            ),
          ),
          icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black45),
          style: const TextStyle(
            color: Colors.black87,
            fontSize: AppSizes.fieldTextSize,
          ),
          items: items
              .map(
                (item) =>
                    DropdownMenuItem<String>(value: item, child: Text(item)),
              )
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildSocialButton({
    required String label,
    required String assetPath,
  }) {
    return SizedBox(
      width: double.infinity,
      height: AppSizes.socialButtonHeight,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFE2E2E2),
          foregroundColor: Colors.black,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(assetPath, height: 26),
            const SizedBox(width: 10),
            Text(
              label,
              style: const TextStyle(fontSize: AppSizes.socialTextSize),
            ),
          ],
        ),
      ),
    );
  }
}
