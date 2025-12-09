// lib/screens/list_data_page.dart
import 'package:flutter/material.dart';
import '../services/profile_service.dart';
import '../models/user_model.dart';
import '../theme/app_colors.dart';
import '../theme/app_textstyle.dart';

class ListDataPage extends StatelessWidget {
  const ListDataPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final profileService = ProfileService();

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
          'Daftar Data',
          style: AppTextStyle.heading3.copyWith(color: AppColors.white),
        ),
      ),
      body: StreamBuilder<List<UserModel>>(
        stream: profileService.getAllProfiles(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error: ${snapshot.error}',
                style: AppTextStyle.bodyMedium,
              ),
            );
          }

          final profiles = snapshot.data ?? [];

          if (profiles.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.inbox, size: 64, color: AppColors.grey),
                  const SizedBox(height: 16),
                  Text(
                    'Belum ada data',
                    style: AppTextStyle.bodyLarge.copyWith(color: AppColors.grey),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: profiles.length,
            itemBuilder: (context, index) {
              final profile = profiles[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
                color: AppColors.white,
                child: ListTile(
                  contentPadding: const EdgeInsets.all(16),
                  leading: CircleAvatar(
                    backgroundColor: AppColors.primary,
                    child: Text(
                      profile.displayName?.substring(0, 1).toUpperCase() ?? 
                      profile.email.substring(0, 1).toUpperCase(),
                      style: AppTextStyle.heading3.copyWith(color: AppColors.white),
                    ),
                  ),
                  title: Text(
                    profile.displayName ?? 'No Name',
                    style: AppTextStyle.heading3,
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      Text(profile.email, style: AppTextStyle.bodyMedium),
                      if (profile.bio != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          profile.bio!,
                          style: AppTextStyle.bodyMedium.copyWith(color: AppColors.grey),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}