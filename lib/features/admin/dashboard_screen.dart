import 'package:flutter/material.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Console')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Card(
              child: ListTile(
                leading: Icon(Icons.analytics, color: Colors.blue),
                title: Text('System Analytics'),
                subtitle: Text('View platform growth and revenue'),
              ),
            ),
            const SizedBox(height: 16),
            _buildManagementCard(Icons.people, 'User Management', 'Manage tenants and landlords'),
            _buildManagementCard(Icons.verified_user, 'Approvals', '5 pending landlord applications'),
            _buildManagementCard(Icons.report, 'Complaints', '2 active disputes reported'),
            _buildManagementCard(Icons.settings, 'System Settings', 'Configure app parameters'),
          ],
        ),
      ),
    );
  }

  Widget _buildManagementCard(IconData icon, String title, String subtitle) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
