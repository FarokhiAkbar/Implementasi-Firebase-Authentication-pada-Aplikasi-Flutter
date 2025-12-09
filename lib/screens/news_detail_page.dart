import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_textstyle.dart';

class NewsDetailPage extends StatelessWidget {
  final Map<String, dynamic> news;

  const NewsDetailPage({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          news['title'] ?? 'Detail Berita',
          style: AppTextStyle.bodyLarge.copyWith(fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // IMAGE
            Container(
              height: 220,
              width: double.infinity,
              decoration: BoxDecoration(
                image: news['imageUrl'] != null
                    ? DecorationImage(
                        image: NetworkImage(news['imageUrl']),
                        fit: BoxFit.cover,
                      )
                    : null,
                gradient: news['imageUrl'] == null
                    ? LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppColors.primary,
                          AppColors.primary.withOpacity(0.7),
                        ],
                      )
                    : null,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // CATEGORY
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      news['category'] ?? 'Kategori',
                      style: AppTextStyle.bodyMedium.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // TITLE
                  Text(
                    news['title'] ?? 'No Title',
                    style: AppTextStyle.heading3.copyWith(
                      fontWeight: FontWeight.bold,
                      height: 1.3,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // DATE
                  Row(
                    children: [
                      const Icon(Icons.access_time,
                          size: 16, color: AppColors.grey),
                      const SizedBox(width: 4),
                      Text(
                        news['date'] ?? '',
                        style: AppTextStyle.bodyMedium.copyWith(
                          color: AppColors.grey,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // CONTENT
                  Text(
                    news['content'] ??
                        "Konten berita belum tersedia. Pastikan API/Firebase menyediakan field 'content'.",
                    style: AppTextStyle.bodyLarge.copyWith(height: 1.5),
                    textAlign: TextAlign.justify,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
