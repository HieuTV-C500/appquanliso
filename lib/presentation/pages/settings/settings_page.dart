import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  String appVersion = '';

  @override
  void initState() {
    super.initState();
    _loadAppInfo();
  }

  Future<void> _loadAppInfo() async {
    try {
      // Note: package_info_plus might need to be added to pubspec.yaml
      // For now, we'll use a hardcoded version
      setState(() {
        appVersion = '1.0.0';
      });
    } catch (e) {
      setState(() {
        appVersion = '1.0.0';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cài đặt'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildProfileSection(),
          const SizedBox(height: 24),
          _buildGeneralSettings(),
          const SizedBox(height: 24),
          _buildDataManagement(),
          const SizedBox(height: 24),
          _buildAboutSection(),
        ],
      ),
    );
  }

  Widget _buildProfileSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              radius: 40,
              backgroundColor: Theme.of(context).colorScheme.primary,
              child: const Icon(
                Icons.person,
                size: 40,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Người dùng',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'user@example.com',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () {
                _showComingSoonDialog('Chỉnh sửa hồ sơ');
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGeneralSettings() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Cài đặt chung',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.language),
                title: const Text('Ngôn ngữ'),
                subtitle: const Text('Tiếng Việt'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  _showComingSoonDialog('Thay đổi ngôn ngữ');
                },
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.currency_exchange),
                title: const Text('Đơn vị tiền tệ'),
                subtitle: const Text('VNĐ - Việt Nam Đồng'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  _showComingSoonDialog('Thay đổi đơn vị tiền tệ');
                },
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.notifications),
                title: const Text('Thông báo'),
                trailing: Switch(
                  value: true,
                  onChanged: (value) {
                    _showComingSoonDialog('Cài đặt thông báo');
                  },
                ),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.dark_mode),
                title: const Text('Chủ đề'),
                subtitle: const Text('Theo hệ thống'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  _showComingSoonDialog('Thay đổi chủ đề');
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDataManagement() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quản lý dữ liệu',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.backup),
                title: const Text('Sao lưu dữ liệu'),
                subtitle: const Text('Lưu trữ dữ liệu của bạn'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  _showComingSoonDialog('Sao lưu dữ liệu');
                },
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.restore),
                title: const Text('Khôi phục dữ liệu'),
                subtitle: const Text('Khôi phục từ bản sao lưu'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  _showComingSoonDialog('Khôi phục dữ liệu');
                },
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.file_download),
                title: const Text('Xuất dữ liệu'),
                subtitle: const Text('Xuất ra file CSV'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  _showComingSoonDialog('Xuất dữ liệu');
                },
              ),
              const Divider(height: 1),
              ListTile(
                leading: Icon(
                  Icons.delete_forever,
                  color: Colors.red,
                ),
                title: const Text(
                  'Xóa tất cả dữ liệu',
                  style: TextStyle(color: Colors.red),
                ),
                subtitle: const Text('Hành động này không thể hoàn tác'),
                onTap: _confirmDeleteAllData,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAboutSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Về ứng dụng',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.info),
                title: const Text('Phiên bản'),
                subtitle: Text(appVersion),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.privacy_tip),
                title: const Text('Chính sách bảo mật'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  _showComingSoonDialog('Chính sách bảo mật');
                },
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.description),
                title: const Text('Điều khoản sử dụng'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  _showComingSoonDialog('Điều khoản sử dụng');
                },
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.contact_support),
                title: const Text('Hỗ trợ'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  _showComingSoonDialog('Hỗ trợ');
                },
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.rate_review),
                title: const Text('Đánh giá ứng dụng'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  _showComingSoonDialog('Đánh giá ứng dụng');
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _showComingSoonDialog(String feature) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(feature),
        content: const Text('Tính năng này sẽ sớm được triển khai!'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Đóng'),
          ),
        ],
      ),
    );
  }

  void _confirmDeleteAllData() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Xác nhận xóa dữ liệu'),
        content: const Text(
          'Bạn có chắc chắn muốn xóa tất cả dữ liệu? Hành động này không thể hoàn tác và sẽ xóa vĩnh viễn tất cả giao dịch, ngân sách và cài đặt của bạn.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Hủy'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _showComingSoonDialog('Xóa dữ liệu');
            },
            child: const Text('Xóa', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}