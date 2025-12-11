import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:career_path_planner/providers/auth_provider.dart';
import 'package:career_path_planner/ui/auth/login_screen.dart';
import 'package:career_path_planner/ui/tests/mbti_test_screen.dart';
import 'package:career_path_planner/ui/tests/riasec_test_screen.dart';
import 'package:career_path_planner/ui/results/results_screen.dart';
import 'package:career_path_planner/ui/ai/ai_consultation_screen.dart';
import 'package:career_path_planner/ui/visualizations/data_visualization.dart';
import 'package:career_path_planner/ui/profile/profile_screen.dart';
import 'package:career_path_planner/widgets/custom_widgets.dart';

class MainScreen extends ConsumerWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);

    return authState.when(
      data: (user) {
        if (user != null) {
          return _buildMainContent(context);
        }
        return const LoginScreen();
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => _buildErrorWidget(error),
    );
  }

  Widget _buildMainContent(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CareerPath Planner'),
        backgroundColor: Theme.of(context).primaryColor,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              // Navigate to settings
            },
          ),
        ],
      ),
      body: _buildHomeContent(context),
      bottomNavigationBar: const BottomNavigation(),
    );
  }

  Widget _buildHomeContent(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildWelcomeSection(context),
          const SizedBox(height: 24),
          _buildQuickActions(context),
          const SizedBox(height: 24),
          _buildRecentActivity(context),
        ],
      ),
    );
  }

  Widget _buildWelcomeSection(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Selamat Datang, Pengguna!',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Siapkan masa depan karirmu dengan rekomendasi jurusan terbaik',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                // Navigate to tests
              },
              child: const Text('Mulai Tes'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Aksi Cepat',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 12),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 3 / 2,
          children: [
            _buildActionCard(
              context,
              icon: Icons.quiz,
              title: 'Tes MBTI',
              subtitle: 'Uji kepribadianmu',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const MBTITestScreen(),
                  ),
                );
              },
            ),
            _buildActionCard(
              context,
              icon: Icons.work,
              title: 'Tes RIASEC',
              subtitle: 'Uji minat kerja',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const RIASECTestScreen(),
                  ),
                );
              },
            ),
            _buildActionCard(
              context,
              icon: Icons.bar_chart,
              title: 'Hasil Tes',
              subtitle: 'Lihat rekomendasi',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ResultsScreen(),
                  ),
                );
              },
            ),
            _buildActionCard(
              context,
              icon: Icons.chat,
              title: 'AI Mentor',
              subtitle: 'Konsultasi karir',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AIConsultationScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 32,
                color: Theme.of(context).primaryColor,
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecentActivity(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Aktivitas Terkini',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            ListTile(
              leading: const Icon(Icons.history),
              title: const Text('Tes MBTI Selesai'),
              subtitle: const Text('2 hari yang lalu'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                // Navigate to test history
              },
            ),
            ListTile(
              leading: const Icon(Icons.history),
              title: const Text('Tes RIASEC Selesai'),
              subtitle: const Text('3 hari yang lalu'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                // Navigate to test history
              },
            ),
            ListTile(
              leading: const Icon(Icons.history),
              title: const Text('Rekomendasi Diperbarui'),
              subtitle: const Text('5 hari yang lalu'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                // Navigate to recommendations
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorWidget(Object error) {
    return Center(
      child: Text('Error: $error'),
    );
  }
}

class BottomNavigation extends StatelessWidget {
  const BottomNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.quiz),
          label: 'Tests',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.bar_chart),
          label: 'Results',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.chat),
          label: 'AI Mentor',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
      selectedItemColor: Theme.of(context).primaryColor,
      unselectedItemColor: Colors.grey,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,
    );
  }
}

void main() {
  runApp(const ProviderScope(child: CareerPathPlannerApp()));
}