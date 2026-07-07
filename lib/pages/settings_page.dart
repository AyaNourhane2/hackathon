import 'package:flutter/material.dart';
import 'package:hackathon_app/theme/app_theme.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool sombre = false;
  String langue = 'English';

  // ============================================================
  // DICTIONNAIRE DE TRADUCTION - Simple et Propre
  // ============================================================
  Map<String, String> get _trad => {
    'Settings': 'Paramètres',
    'Preferences': 'Préférences',
    'Dark Mode': 'Mode Sombre',
    'Language': 'Langue',
    'Notifications': 'Notifications',
    'Push, Email': 'Push, Email',
    'Account': 'Compte',
    'Edit Profile': 'Modifier le Profil',
    'Security': 'Sécurité',
    'Privacy': 'Confidentialité',
    'Payment Methods': 'Moyens de Paiement',
    'saved': 'enregistrés',
    'About': 'À Propos',
    'App Version': 'Version',
    'Terms of Service': 'Conditions',
    'Privacy Policy': 'Confidentialité',
    'Select Language': 'Choisir la Langue',
    'Save': 'Enregistrer',
    'Cancel': 'Annuler',
    'Close': 'Fermer',
    'Log Out': 'Déconnexion',
    'Change Password': 'Changer Mot de Passe',
    'Two-Factor Authentication': 'Authentification 2FA',
    'Data Collection': 'Collecte Données',
    'We collect minimal data': 'Données minimales',
    'Permissions': 'Permissions',
    'Camera, Storage': 'Caméra, Stockage',
    'Help & Support': 'Aide & Support',
    'FAQ': 'FAQ',
    'Live Chat': 'Chat en Direct',
    'Email Support': 'Support Email',
    'Response within 5 min': 'Réponse 5 min',
    'Response within 24h': 'Réponse 24h',
    'Full Name': 'Nom Complet',
    'Email': 'Email',
    'Hello, User': 'Bonjour',
    'Welcome back!': 'Bienvenue',
    'Total Tasks': 'Total Tâches',
    'In Progress': 'En Cours',
    'Completed': 'Terminé',
    'Recent Activity': 'Activité Récente',
    'See All': 'Voir Tout',
    'Are you sure you want to log out?': 'Déconnexion ?',
  };

  // ============================================================
  // FONCTION DE TRADUCTION - 1 LIGNE
  // ============================================================
  String tr(String texte) {
    if (langue == 'English') return texte;
    return _trad[texte] ?? texte;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: sombre ? Colors.grey[900] : AppTheme.background,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: sombre ? Colors.white : AppTheme.textPrimary,
          ),
        ),
        title: Text(
          tr('Settings'),
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: sombre ? Colors.white : AppTheme.textPrimary,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _section(tr('Preferences'), [
              _tile(
                Icons.dark_mode_outlined,
                tr('Dark Mode'),
                sw: Switch(
                  value: sombre,
                  onChanged: (v) => setState(() => sombre = v),
                  activeColor: AppTheme.primary,
                ),
              ),
              _tile(
                Icons.language_outlined,
                tr('Language'),
                sub: langue,
                onTap: () => _showLang(context),
              ),
              _tile(
                Icons.notifications_outlined,
                tr('Notifications'),
                sub: tr('Push, Email'),
                onTap: () => Navigator.pushNamed(context, '/notifications'),
              ),
            ]),
            const SizedBox(height: 14),
            _section(tr('Account'), [
              _tile(
                Icons.person_outline,
                tr('Edit Profile'),
                onTap: () => _showEdit(context),
              ),
              _tile(
                Icons.security_outlined,
                tr('Security'),
                onTap: () => _showSecurity(context),
              ),
              _tile(
                Icons.privacy_tip_outlined,
                tr('Privacy'),
                onTap: () => _showPrivacy(context),
              ),
              _tile(
                Icons.payment_outlined,
                tr('Payment Methods'),
                sub: '2 ${tr('saved')}',
              ),
            ]),
            const SizedBox(height: 14),
            _section(tr('About'), [
              _tile(
                Icons.info_outline,
                tr('App Version'),
                sub: 'v1.0.0',
                onTap: () => _showAbout(context),
              ),
              _tile(
                Icons.description_outlined,
                tr('Terms of Service'),
              ),
              _tile(
                Icons.privacy_tip_outlined,
                tr('Privacy Policy'),
              ),
            ]),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // WIDGETS
  // ============================================================

  Widget _section(String t, List<Widget> enfants) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          t,
          style: TextStyle(
            color: sombre ? Colors.grey[400] : AppTheme.textSecondary,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            color: sombre ? Colors.grey[850] : Colors.white,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(children: enfants),
        ),
      ],
    );
  }

  Widget _tile(
      IconData icone,
      String texte, {
        String? sub,
        Widget? sw,
        VoidCallback? onTap,
      }) {
    bool d = sombre;
    return InkWell(
      onTap: onTap ?? () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: (d ? Colors.grey[700]! : AppTheme.primary).withOpacity(0.08),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icone, size: 18, color: d ? Colors.grey[300] : AppTheme.primary),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(texte, style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: d ? Colors.grey[300] : AppTheme.textPrimary,
                  )),
                  if (sub != null) Text(sub, style: TextStyle(
                    fontSize: 11,
                    color: d ? Colors.grey[500] : AppTheme.textSecondary,
                  )),
                ],
              ),
            ),
            if (sw != null) sw else Icon(
              Icons.arrow_forward_ios_rounded,
              size: 14,
              color: d ? Colors.grey[600] : AppTheme.textLight,
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // DIALOGUES
  // ============================================================

  void _showLang(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(tr('Select Language'), style: TextStyle(
          color: sombre ? Colors.white : AppTheme.textPrimary,
        )),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _langItem('English', '🇬🇧'),
            _langItem('Français', '🇫🇷'),
            _langItem('العربية', '🇩🇿'),
          ],
        ),
      ),
    );
  }

  Widget _langItem(String nom, String flag) {
    return ListTile(
      leading: Text(flag, style: const TextStyle(fontSize: 28)),
      title: Text(nom),
      trailing: langue == nom ? Icon(Icons.check_circle_rounded, color: AppTheme.primary) : null,
      onTap: () {
        setState(() => langue = nom);
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${tr('Language')}: $nom'), backgroundColor: AppTheme.primary),
        );
      },
    );
  }

  void _showEdit(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(tr('Edit Profile'), style: TextStyle(
          color: sombre ? Colors.white : AppTheme.textPrimary,
        )),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(decoration: InputDecoration(
              labelText: tr('Full Name'),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            )),
            const SizedBox(height: 12),
            TextField(decoration: InputDecoration(
              labelText: tr('Email'),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            )),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(tr('Cancel'), style: TextStyle(
              color: sombre ? Colors.grey[400] : AppTheme.textSecondary,
            )),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primary,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: Text(tr('Save')),
          ),
        ],
      ),
    );
  }

  void _showSecurity(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(tr('Security'), style: TextStyle(
          color: sombre ? Colors.white : AppTheme.textPrimary,
        )),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.lock_outline, color: AppTheme.primary),
              title: Text(tr('Change Password')),
              trailing: Icon(Icons.arrow_forward_ios_rounded, size: 16),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: Icon(Icons.verified_user_outlined, color: AppTheme.primary),
              title: Text(tr('Two-Factor Authentication')),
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

  void _showPrivacy(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(tr('Privacy'), style: TextStyle(
          color: sombre ? Colors.white : AppTheme.textPrimary,
        )),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.circle_rounded, size: 10, color: AppTheme.primary),
              title: Text(tr('Data Collection')),
              subtitle: Text(tr('We collect minimal data')),
            ),
            ListTile(
              leading: Icon(Icons.circle_rounded, size: 10, color: AppTheme.primary),
              title: Text(tr('Permissions')),
              subtitle: Text(tr('Camera, Storage')),
            ),
          ],
        ),
      ),
    );
  }

  void _showAbout(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(tr('About'), style: TextStyle(
          color: sombre ? Colors.white : AppTheme.textPrimary,
        )),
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
            Text('My App', style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: sombre ? Colors.white : AppTheme.textPrimary,
            )),
            Text('${tr('App Version')} v1.0.0', style: TextStyle(
              color: sombre ? Colors.grey[400] : AppTheme.textSecondary,
            )),
            const SizedBox(height: 8),
            Text('A beautiful cross-platform app',
              textAlign: TextAlign.center,
              style: TextStyle(color: sombre ? Colors.grey[400] : AppTheme.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}