// lib/screens/home_page.dart
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/news_service.dart';
import '../theme/app_colors.dart';
import '../theme/app_textstyle.dart';
import 'login_page.dart';
import 'profile_page.dart';
import 'list_data_page.dart';
import 'news_detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  bool _isGridView = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: _selectedIndex == 0
          ? _homeContent()
          : _selectedIndex == 1
              ? const ListDataPage()
              : const ProfilePage(),
      bottomNavigationBar: _bottomNav(),
    );
  }

  Widget _bottomNav() {
    return BottomNavigationBar(
      currentIndex: _selectedIndex,
      onTap: (i) => setState(() => _selectedIndex = i),
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.grey,
      backgroundColor: Colors.white,
      type: BottomNavigationBarType.fixed,
      elevation: 10,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: "Data"),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
      ],
    );
  }

  Widget _homeContent() {
    final user = AuthService().currentUser;

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          elevation: 0,
          backgroundColor: AppColors.primary,
          expandedHeight: 110,
          flexibleSpace: FlexibleSpaceBar(
            titlePadding: const EdgeInsets.only(left: 16, bottom: 12),
            title: Text(
              'Welcome, ${user?.email?.split('@')[0] ?? 'User'} 👋',
              style: AppTextStyle.heading4.copyWith(color: Colors.white),
            ),
          ),
          actions: [
            IconButton(
              icon: Icon(
                _isGridView ? Icons.view_list : Icons.grid_view,
                color: Colors.white,
              ),
              onPressed: () => setState(() => _isGridView = !_isGridView),
            ),
            IconButton(
              icon: const Icon(Icons.logout, color: Colors.white),
              onPressed: () async {
                await AuthService().signOut();
                if (context.mounted) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginPage()),
                  );
                }
              },
            )
          ],
        ),

        // NEWS STREAM FIREBASE
        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: StreamBuilder<List<Map<String, dynamic>>>(
            stream: NewsService().getNews(),
            builder: (_, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const SliverToBoxAdapter(
                  child: Center(child: CircularProgressIndicator()),
                );
              }

              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const SliverToBoxAdapter(
                  child: Center(child: Text("Belum ada berita")),
                );
              }

              final data = snapshot.data!;

              return _isGridView
                  ? _gridNews(data)
                  : _listNews(data);
            },
          ),
        ),
      ],
    );
  }

  SliverGrid _gridNews(List<Map<String, dynamic>> news) {
    return SliverGrid(
      delegate: SliverChildBuilderDelegate(
        (_, i) => _cardGrid(news[i]),
        childCount: news.length,
      ),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.65, // ubah dari 0.80 → lebih tinggi
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
    );
  }

  SliverList _listNews(List<Map<String, dynamic>> news) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (_, i) => _cardList(news[i]),
        childCount: news.length,
      ),
    );
  }

  Widget _cardGrid(Map<String, dynamic> news) {
    return InkWell(
      onTap: () => _openDetail(news),
      borderRadius: BorderRadius.circular(14),
      child: Container(
        decoration: _boxStyle(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _image(news['imageUrl'], h: 125),
            Padding(
              padding: const EdgeInsets.all(10),
              child: _textContent(news),
            )
          ],
        ),
      ),
    );
  }

  Widget _cardList(Map<String, dynamic> news) {
    return InkWell(
      onTap: () => _openDetail(news),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(12),
        decoration: _boxStyle(),
        child: Row(
          children: [
            _image(news['imageUrl'], w: 120, h: 95),
            const SizedBox(width: 10),
            Expanded(child: _textContent(news)),
          ],
        ),
      ),
    );
  }

  BoxDecoration _boxStyle() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.08),
          blurRadius: 7,
          offset: const Offset(0, 2),
        )
      ],
    );
  }

  Widget _textContent(Map<String, dynamic> news) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _category(news['category']),
        const SizedBox(height: 6),
        Text(
          news['title'] ?? "No Title",
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyle.bodyMedium.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            const Icon(Icons.access_time, size: 14, color: AppColors.grey),
            const SizedBox(width: 4),
            Text(
              news['date'] ?? '',
              style: AppTextStyle.bodySmall.copyWith(color: AppColors.grey),
            ),
          ],
        ),
      ],
    );
  }

  Widget _image(String? url, {double w = double.infinity, double h = 120}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: w,
        height: h,
        color: AppColors.primary.withOpacity(0.15),
        child: url != null
            ? Image.network(url, fit: BoxFit.cover)
            : const Icon(Icons.image_not_supported),
      ),
    );
  }

  Widget _category(String? category) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.10),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        category ?? "General",
        style: AppTextStyle.bodySmall.copyWith(
          fontSize: 10, fontWeight: FontWeight.w700,
          color: AppColors.primary,
        ),
      ),
    );
  }

  void _openDetail(Map<String, dynamic> news) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => NewsDetailPage(news: news)),
    );
  }
}
