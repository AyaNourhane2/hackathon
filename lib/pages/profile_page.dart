import 'package:flutter/material.dart';
import 'package:hackathon_app/widgets/bottom_nav_bar.dart';
import 'package:hackathon_app/theme/app_theme.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  int _selectedIndex = 3;
  String _userName = 'John Doe';
  String _userEmail = 'john@email.com';
  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _isDarkMode ? Colors.grey[900] : AppTheme.background,
      appBar: AppBar(
        title: Text(
          'Profile',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: _isDarkMode ? Colors.white : AppTheme.textPrimary,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => Navigator.pushNamed(context, '/settings'),
            icon: Icon(Icons.settings_outlined,
                color: _isDarkMode ? Colors.white : AppTheme.primary),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ===== HEADER =====
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppTheme.primary, AppTheme.primaryLight],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: AppTheme.elegantShadow,
              ),
              child: Row(
                children: [
                  Container(
                    width: 65,
                    height: 65,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3),
                    ),
                    child: Center(
                      child: Text(
                        _userName.split(' ').map((e) => e[0]).join(''),
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _userName,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          _userEmail,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.white.withOpacity(0.8),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Text(
                            '⭐ Pro Member',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // ===== STATS =====
            Row(
              children: [
                _statItem('24', 'Total', Icons.task_rounded, AppTheme.primary),
                _statItem('12', 'Active', Icons.timeline_rounded, AppTheme.secondary),
                _statItem('8', 'Done', Icons.check_circle_rounded, AppTheme.success),
              ],
            ),
            const SizedBox(height: 14),

            // ===== MENU =====
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  // Edit Profile
                  _menuItem(
                    Icons.person_outline,
                    'Edit Profile',
                    subtitle: 'Name, Email, Photo',
                    onTap: () => _showEditProfileDialog(context),
                  ),

                  // Security
                  _menuItem(
                    Icons.security_outlined,
                    'Security',
                    subtitle: 'Password, 2FA',
                    onTap: () => _showSecurityDialog(context),
                  ),

                  // Privacy
                  _menuItem(
                    Icons.privacy_tip_outlined,
                    'Privacy',
                    subtitle: 'Data, Permissions',
                    onTap: () => _showPrivacyDialog(context),
                  ),

                  // Language
                  _menuItem(
                    Icons.language_outlined,
                    'Language',
                    subtitle: 'Change app language',
                    onTap: () => _showLanguageDialog(context),
                  ),

                  // Dark Mode
                  _menuItem(
                    Icons.dark_mode_outlined,
                    'Dark Mode',
                    subtitle: _isDarkMode ? 'On' : 'Off',
                    trailing: Switch(
                      value: _isDarkMode,
                      onChanged: (value) {
                        setState(() {
                          _isDarkMode = value;
                        });
                      },
                      activeColor: AppTheme.primary,
                      activeTrackColor: AppTheme.primaryLight,
                    ),
                  ),

                  // Notifications
                  _menuItem(
                    Icons.notifications_outlined,
                    'Notifications',
                    subtitle: 'Push, Email',
                    onTap: () {
                      Navigator.pushNamed(context, '/notifications');
                    },
                  ),

                  // Help & Support
                  _menuItem(
                    Icons.help_outline_rounded,
                    'Help & Support',
                    subtitle: 'FAQ, Contact',
                    onTap: () => _showHelpDialog(context),
                  ),

                  // About
                  _menuItem(
                    Icons.info_outline,
                    'About',
                    subtitle: 'Version 1.0.0',
                    onTap: () => _showAboutDialog(context),
                  ),

                  const SizedBox(height: 8),

                  // Logout
                  _menuItem(
                    Icons.logout_rounded,
                    'Log Out',
                    isLogout: true,
                    onTap: () => _showLogoutDialog(context),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        selectedIndex: _selectedIndex,
        onTap: (index) {
          if (index == 0) Navigator.pushReplacementNamed(context, '/home');
          if (index == 1) Navigator.pushNamed(context, '/search');
          if (index == 2) Navigator.pushNamed(context, '/notifications');
          setState(() => _selectedIndex = index);
        },
      ),
    );
  }

  // ===== WIDGETS =====

  Widget _statItem(String value, String label, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: _isDarkMode ? Colors.grey[850] : Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: _isDarkMode ? Colors.white : AppTheme.textPrimary,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                color: _isDarkMode ? Colors.grey[400] : AppTheme.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuItem(IconData icon, String title,
      {String? subtitle, bool isLogout = false, VoidCallback? onTap, Widget? trailing}) {
    return GestureDetector(
      onTap: onTap ?? () {},
      child: Container(
        margin: const EdgeInsets.only(bottom: 4),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: _isDarkMode ? Colors.grey[850] : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isLogout
                ? Colors.red.withOpacity(0.1)
                : (_isDarkMode ? Colors.grey[800]! : Colors.grey.shade100),
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isLogout ? Colors.red : AppTheme.primary,
              size: 20,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: isLogout
                          ? Colors.red
                          : (_isDarkMode ? Colors.white : AppTheme.textPrimary),
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 11,
                        color: _isDarkMode ? Colors.grey[400] : AppTheme.textSecondary,
                      ),
                    ),
                ],
              ),
            ),
            if (trailing != null)
              trailing
            else
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 14,
                color: isLogout
                    ? Colors.red
                    : (_isDarkMode ? Colors.grey[600] : AppTheme.textLight),
              ),
          ],
        ),
      ),
    );
  }

  // ===== DIALOGS =====

  void _showEditProfileDialog(BuildContext context) {
    final nameController = TextEditingController(text: _userName);
    final emailController = TextEditingController(text: _userEmail);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Edit Profile',
            style: TextStyle(color: _isDarkMode ? Colors.white : AppTheme.textPrimary)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: 'Full Name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel',
                style: TextStyle(color: _isDarkMode ? Colors.grey[400] : AppTheme.textSecondary)),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _userName = nameController.text;
                _userEmail = emailController.text;
              });
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showSecurityDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Security',
            style: TextStyle(color: _isDarkMode ? Colors.white : AppTheme.textPrimary)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.lock_outline, color: AppTheme.primary),
              title: Text('Change Password'),
              trailing: Icon(Icons.arrow_forward_ios_rounded, size: 16),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: Icon(Icons.verified_user_outlined, color: AppTheme.primary),
              title: Text('Two-Factor Authentication'),
              trailing: Switch(
                value: false,
                onChanged: (_) {},
                activeColor: AppTheme.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showPrivacyDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Privacy',
            style: TextStyle(color: _isDarkMode ? Colors.white : AppTheme.textPrimary)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _privacyTile('Data Collection', 'We collect minimal data'),
            _privacyTile('Permissions', 'Camera, Storage'),
            _privacyTile('Ad Tracking', 'Personalized ads'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close',
                style: TextStyle(color: _isDarkMode ? Colors.grey[400] : AppTheme.textSecondary)),
          ),
        ],
      ),
    );
  }

  Widget _privacyTile(String title, String subtitle) {
    return ListTile(
      leading: Icon(Icons.circle_rounded, size: 10, color: AppTheme.primary),
      title: Text(title,
          style: TextStyle(color: _isDarkMode ? Colors.white : AppTheme.textPrimary)),
      subtitle: Text(subtitle,
          style: TextStyle(color: _isDarkMode ? Colors.grey[400] : AppTheme.textSecondary, fontSize: 12)),
    );
  }

  void _showLanguageDialog(BuildContext context) {
    final languages = [
      {'name': 'English', 'flag': '🇬🇧'},
      {'name': 'Français', 'flag': '🇫🇷'},
      {'name': 'Español', 'flag': '🇪🇸'},
      {'name': 'العربية', 'flag': '🇩🇿'},
      {'name': 'Deutsch', 'flag': '🇩🇪'},
    ];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Select Language',
            style: TextStyle(color: _isDarkMode ? Colors.white : AppTheme.textPrimary)),
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: languages.map((lang) {
              return ListTile(
                leading: Text(lang['flag']!, style: const TextStyle(fontSize: 28)),
                title: Text(lang['name']!,
                    style: TextStyle(color: _isDarkMode ? Colors.white : AppTheme.textPrimary)),
                trailing: lang['name'] == 'English'
                    ? Icon(Icons.check_circle_rounded, color: AppTheme.primary)
                    : null,
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Language changed to ${lang['name']}'),
                      backgroundColor: AppTheme.primary,
                    ),
                  );
                },
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  void _showHelpDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Help & Support',
            style: TextStyle(color: _isDarkMode ? Colors.white : AppTheme.textPrimary)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _helpTile('📖', 'FAQ', 'Frequently asked questions'),
            _helpTile('💬', 'Live Chat', 'Response within 5 min'),
            _helpTile('📧', 'Email Support', 'Response within 24h'),
          ],
        ),
      ),
    );
  }

  Widget _helpTile(String icon, String title, String subtitle) {
    return ListTile(
      leading: Text(icon, style: const TextStyle(fontSize: 24)),
      title: Text(title,
          style: TextStyle(color: _isDarkMode ? Colors.white : AppTheme.textPrimary)),
      subtitle: Text(subtitle,
          style: TextStyle(color: _isDarkMode ? Colors.grey[400] : AppTheme.textSecondary, fontSize: 12)),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('About',
            style: TextStyle(color: _isDarkMode ? Colors.white : AppTheme.textPrimary)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppTheme.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.star_rounded, size: 40, color: AppTheme.primary),
            ),
            const SizedBox(height: 12),
            Text('My App',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: _isDarkMode ? Colors.white : AppTheme.textPrimary,
                )),
            Text('Version 1.0.0',
                style: TextStyle(color: _isDarkMode ? Colors.grey[400] : AppTheme.textSecondary)),
            const SizedBox(height: 8),
            Text('A beautiful cross-platform app',
                textAlign: TextAlign.center,
                style: TextStyle(color: _isDarkMode ? Colors.grey[400] : AppTheme.textSecondary)),
            const SizedBox(height: 8),
            Text('© 2026 All rights reserved',
                style: TextStyle(
                  fontSize: 11,
                  color: _isDarkMode ? Colors.grey[600] : AppTheme.textLight,
                )),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close',
                style: TextStyle(color: _isDarkMode ? Colors.grey[400] : AppTheme.textSecondary)),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Log Out',
            style: TextStyle(color: _isDarkMode ? Colors.white : AppTheme.textPrimary)),
        content: Text(
          'Are you sure you want to log out?',
          style: TextStyle(color: _isDarkMode ? Colors.grey[400] : AppTheme.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel',
                style: TextStyle(color: _isDarkMode ? Colors.grey[400] : AppTheme.textSecondary)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/auth');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Log Out'),
          ),
        ],
      ),
    );
  }
}