import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tumako/constants/app_colors.dart';
import 'package:tumako/screens/auth/login.dart';
import 'package:tumako/widgets/delivery_query.dart';

class Profilepage extends StatefulWidget {
  const Profilepage({super.key});

  @override
  State<Profilepage> createState() => _ProfilepageState();
}

class _ProfilepageState extends State<Profilepage> {
  final _formKey = GlobalKey<FormState>();

  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _companyController = TextEditingController();
  final _websiteController = TextEditingController();
  final _dropOffController = TextEditingController();

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _companyController.dispose();
    _websiteController.dispose();
    _dropOffController.dispose();
    super.dispose();
  }

  String? _required(String? value, String field) {
    if (value == null || value.trim().isEmpty) return "Please enter $field";
    return null;
  }

  String? _validateEmail(String? value) {
    final empty = _required(value, "your email");
    if (empty != null) return empty;
    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!emailRegex.hasMatch(value!.trim()))
      return "Please enter a valid email";
    return null;
  }

  String? _validatePhone(String? value) {
    final empty = _required(value, "your phone number");
    if (empty != null) return empty;
    final phoneRegex = RegExp(r'^\+?[0-9]{9,15}$');
    if (!phoneRegex.hasMatch(value!.replaceAll(' ', ''))) {
      return "Please enter a valid phone number";
    }
    return null;
  }

  // Website is optional, but must look like a URL if filled in.
  String? _validateWebsite(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    final uri = Uri.tryParse(
      value.startsWith("http") ? value.trim() : "https://${value.trim()}",
    );
    if (uri == null || !uri.host.contains('.')) {
      return "Please enter a valid website";
    }
    return null;
  }

  void _saveProfile() {
    if (!_formKey.currentState!.validate()) return;

    final profile = {
      "first_name": _firstNameController.text.trim(),
      "last_name": _lastNameController.text.trim(),
      "email": _emailController.text.trim(),
      "phone": _phoneController.text.trim(),
      "company": _companyController.text.trim(),
      "website": _websiteController.text.trim(),
      "drop_off_location": _dropOffController.text.trim(),
    };
    debugPrint("Profile data: $profile");
    // TODO: send `profile` to the API.

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Profile updated")));
  }

  Future<void> _logout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Log out"),
        content: const Text("Are you sure you want to log out?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text("Log out", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    if (!mounted) return;

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const Login()),
      (route) => false,
    );
  }

  Widget _field({
    required String label,
    required TextEditingController controller,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DeliveryQuery(query: label),
          const SizedBox(height: 8.0),
          TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            validator: validator,
            decoration: InputDecoration(
              hintText: hint,
              fillColor: Colors.white,
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        title: const Text("Edit Profile"),
        backgroundColor: AppColors.backgroundColor,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 15.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _field(
                        label: "First Name",
                        controller: _firstNameController,
                        hint: "First name",
                        validator: (v) => _required(v, "your first name"),
                      ),
                    ),
                    const SizedBox(width: 12.0),
                    Expanded(
                      child: _field(
                        label: "Last Name",
                        controller: _lastNameController,
                        hint: "Last name",
                        validator: (v) => _required(v, "your last name"),
                      ),
                    ),
                  ],
                ),
                _field(
                  label: "Email",
                  controller: _emailController,
                  hint: "you@example.com",
                  keyboardType: TextInputType.emailAddress,
                  validator: _validateEmail,
                ),
                _field(
                  label: "Phone Number",
                  controller: _phoneController,
                  hint: "+254 712 345 678",
                  keyboardType: TextInputType.phone,
                  validator: _validatePhone,
                ),
                _field(
                  label: "Company Name",
                  controller: _companyController,
                  hint: "Company name",
                  validator: (v) => _required(v, "your company name"),
                ),
                _field(
                  label: "Website",
                  controller: _websiteController,
                  hint: "www.example.com (optional)",
                  keyboardType: TextInputType.url,
                  validator: _validateWebsite,
                ),
                _field(
                  label: "Drop-off Location",
                  controller: _dropOffController,
                  hint: "e.g. Westlands, Nairobi",
                  keyboardType: TextInputType.streetAddress,
                  validator: (v) => _required(v, "your drop-off location"),
                ),
                SizedBox(
                  width: double.infinity,
                  height: 52.0,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryColor,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                    ),
                    onPressed: _saveProfile,
                    child: const Text(
                      "Save Changes",
                      style: TextStyle(
                        fontSize: 18.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12.0),
                SizedBox(
                  width: double.infinity,
                  height: 52.0,
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red,
                      side: const BorderSide(color: Colors.red, width: 3.0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                    ),
                    onPressed: _logout,
                    icon: const Icon(Icons.logout),
                    label: const Text(
                      "Log Out",
                      style: TextStyle(
                        fontSize: 18.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20.0),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
