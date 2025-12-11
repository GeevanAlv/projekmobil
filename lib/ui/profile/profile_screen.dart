import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: CircleAvatar(
                radius: 50,
                backgroundColor: Colors.blue,
                child: Icon(Icons.person, size: 50, color: Colors.white),
              ),
            ),
            const SizedBox(height: 16),
            const Center(
              child: Text(
                'John Doe',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            const Center(
              child: Text(
                'john.doe@example.com',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ),
            const SizedBox(height: 32),
            
            _buildProfileSection(
              'Test Results',
              [
                _buildProfileItem('MBTI Test', 'Completed'),
                _buildProfileItem('RIASEC Test', 'Completed'),
                _buildProfileItem('Academic Scores', 'Submitted'),
              ],
            ),
            
            _buildProfileSection(
              'Career Recommendations',
              [
                _buildProfileItem('Computer Science', 'High Match'),
                _buildProfileItem('Business Admin', 'High Match'),
                _buildProfileItem('Psychology', 'Good Match'),
              ],
            ),
            
            _buildProfileSection(
              'Settings',
              [
                _buildProfileItem('Edit Profile', ''),
                _buildProfileItem('Privacy Settings', ''),
                _buildProfileItem('Sign Out', ''),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileSection(String title, List<Widget> items) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ...items,
          ],
        ),
      ),
    );
  }

  Widget _buildProfileItem(String title, String subtitle) {
    return ListTile(
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: () {
        // Navigate to respective screen
      },
    );
  }
}