// lib/screens/profile_page.dart
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/profile_service.dart';
import '../models/user_model.dart';
import '../theme/app_colors.dart';
import '../theme/app_textstyle.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_textfield.dart';
import 'login_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _bioController = TextEditingController();
  final _authService = AuthService();
  final _profileService = ProfileService();
  
  bool _isLoading = false;
  bool _isEditing = false;
  UserModel? _currentProfile;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  Future<void> _loadProfile() async {
    final user = _authService.currentUser;
    if (user == null) return;

    setState(() => _isLoading = true);

    try {
      final profile = await _profileService.getProfile(user.uid);
      if (profile != null && mounted) {
        setState(() {
          _currentProfile = profile;
          _nameController.text = profile.displayName ?? '';
          _bioController.text = profile.bio ?? '';
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString()), backgroundColor: AppColors.error),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    final user = _authService.currentUser;
    if (user == null) return;

    setState(() => _isLoading = true);

    try {
      final profileData = {
        'email': user.email,
        'displayName': _nameController.text.trim(),
        'bio': _bioController.text.trim(),
      };

      if (_currentProfile == null) {
        await _profileService.createProfile(
          UserModel.fromMap(profileData, user.uid),
        );
      } else {
        await _profileService.updateProfile(user.uid, profileData);
      }

      await _loadProfile();
      
      if (mounted) {
        setState(() => _isEditing = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Profil berhasil disimpan'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString()), backgroundColor: AppColors.error),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _deleteProfile() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Hapus Profil', style: AppTextStyle.heading3),
        content: Text(
          'Apakah Anda yakin ingin menghapus profil?',
          style: AppTextStyle.bodyMedium,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Batal', style: AppTextStyle.bodyMedium),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(
              'Hapus',
              style: AppTextStyle.bodyMedium.copyWith(color: AppColors.error),
            ),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    final user = _authService.currentUser;
    if (user == null) return;

    setState(() => _isLoading = true);

    try {
      await _profileService.deleteProfile(user.uid);
      await _authService.signOut();
      
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginPage()),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString()), backgroundColor: AppColors.error),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = _authService.currentUser;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Profil',
          style: AppTextStyle.heading3.copyWith(color: AppColors.white),
        ),
        actions: [
          if (_currentProfile != null && !_isEditing)
            IconButton(
              icon: const Icon(Icons.edit, color: AppColors.white),
              onPressed: () => setState(() => _isEditing = true),
            ),
        ],
      ),
      body: _isLoading && _currentProfile == null
          ? const Center(child: CircularProgressIndicator(color: AppColors.primary))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundColor: AppColors.primary,
                      child: Text(
                        _currentProfile?.displayName?.substring(0, 1).toUpperCase() ?? 
                        user?.email?.substring(0, 1).toUpperCase() ?? 'U',
                        style: AppTextStyle.heading1.copyWith(color: AppColors.white),
                      ),
                    ),
                    const SizedBox(height: 24),
                    if (_currentProfile == null || _isEditing) ...[
                      CustomTextField(
                        controller: _nameController,
                        hintText: 'Nama Lengkap',
                        prefixIcon: const Icon(Icons.person_outline),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Nama tidak boleh kosong';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      CustomTextField(
                        controller: _bioController,
                        hintText: 'Bio',
                        prefixIcon: const Icon(Icons.info_outline),
                        maxLines: 3,
                      ),
                      const SizedBox(height: 24),
                      CustomButton(
                        text: _currentProfile == null ? 'Buat Profil' : 'Simpan',
                        onPressed: _saveProfile,
                        isLoading: _isLoading,
                      ),
                      if (_isEditing) ...[
                        const SizedBox(height: 12),
                        CustomButton(
                          text: 'Batal',
                          onPressed: () {
                            setState(() {
                              _isEditing = false;
                              _nameController.text = _currentProfile?.displayName ?? '';
                              _bioController.text = _currentProfile?.bio ?? '';
                            });
                          },
                          backgroundColor: AppColors.grey,
                        ),
                      ],
                    ] else ...[
                      _ProfileInfoCard(
                        icon: Icons.person,
                        label: 'Nama',
                        value: _currentProfile!.displayName ?? '-',
                      ),
                      const SizedBox(height: 12),
                      _ProfileInfoCard(
                        icon: Icons.email,
                        label: 'Email',
                        value: _currentProfile!.email,
                      ),
                      const SizedBox(height: 12),
                      _ProfileInfoCard(
                        icon: Icons.info,
                        label: 'Bio',
                        value: _currentProfile!.bio ?? '-',
                      ),
                      const SizedBox(height: 24),
                      CustomButton(
                        text: 'Hapus Profil',
                        onPressed: _deleteProfile,
                        backgroundColor: AppColors.error,
                        isLoading: _isLoading,
                      ),
                    ],
                  ],
                ),
              ),
            ),
    );
  }
}

class _ProfileInfoCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _ProfileInfoCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTextStyle.bodyMedium.copyWith(color: AppColors.grey),
                ),
                const SizedBox(height: 4),
                Text(value, style: AppTextStyle.bodyLarge),
              ],
            ),
          ),
        ],
      ),
    );
  }
}