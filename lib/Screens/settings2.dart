import 'package:flutter/material.dart';

class GorgeousSettingsScreen extends StatefulWidget {
  const GorgeousSettingsScreen({Key? key}) : super(key: key);

  @override
  State<GorgeousSettingsScreen> createState() => _GorgeousSettingsScreenState();
}

class _GorgeousSettingsScreenState extends State<GorgeousSettingsScreen> with SingleTickerProviderStateMixin {
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;
  bool _biometricsEnabled = true;
  double _fontSize = 16.0;
  late AnimationController _animController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animController,
      curve: Curves.easeInOut,
    );
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF667eea),
              Color(0xFF764ba2),
              Color(0xFFf093fb),
            ],
          ),
        ),
        child: SafeArea(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Column(
              children: [
                _buildHeader(),
                Expanded(
                  child: Container(
                    margin: EdgeInsets.only(top: 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(40),
                        topRight: Radius.circular(40),
                      ),
                    ),
                    child: ListView(
                      padding: EdgeInsets.all(24),
                      children: [
                        _buildProfileSection(),
                        SizedBox(height: 32),
                        _buildSectionTitle('Preferences'),
                        SizedBox(height: 16),
                        _buildSettingCard(
                          icon: Icons.notifications_active,
                          title: 'Notifications',
                          subtitle: 'Receive push notifications',
                          iconColor: Color(0xFF667eea),
                          trailing: Switch(
                            value: _notificationsEnabled,
                            onChanged: (val) {
                              setState(() => _notificationsEnabled = val);
                            },
                            activeColor: Color(0xFF667eea),
                          ),
                        ),
                        SizedBox(height: 12),
                        _buildSettingCard(
                          icon: Icons.dark_mode,
                          title: 'Dark Mode',
                          subtitle: 'Toggle dark theme',
                          iconColor: Color(0xFF764ba2),
                          trailing: Switch(
                            value: _darkModeEnabled,
                            onChanged: (val) {
                              setState(() => _darkModeEnabled = val);
                            },
                            activeColor: Color(0xFF764ba2),
                          ),
                        ),
                        SizedBox(height: 12),
                        _buildSettingCard(
                          icon: Icons.fingerprint,
                          title: 'Biometric Login',
                          subtitle: 'Use fingerprint or face ID',
                          iconColor: Color(0xFFf093fb),
                          trailing: Switch(
                            value: _biometricsEnabled,
                            onChanged: (val) {
                              setState(() => _biometricsEnabled = val);
                            },
                            activeColor: Color(0xFFf093fb),
                          ),
                        ),
                        SizedBox(height: 12),
                        _buildFontSizeCard(),
                        SizedBox(height: 32),
                        _buildSectionTitle('Account'),
                        SizedBox(height: 16),
                        _buildSettingCard(
                          icon: Icons.person,
                          title: 'Edit Profile',
                          subtitle: 'Update your information',
                          iconColor: Color(0xFF667eea),
                          trailing: Icon(Icons.chevron_right, color: Colors.grey),
                          onTap: () {},
                        ),
                        SizedBox(height: 12),
                        _buildSettingCard(
                          icon: Icons.lock,
                          title: 'Privacy & Security',
                          subtitle: 'Manage your privacy settings',
                          iconColor: Color(0xFF764ba2),
                          trailing: Icon(Icons.chevron_right, color: Colors.grey),
                          onTap: () {},
                        ),
                        SizedBox(height: 12),
                        _buildSettingCard(
                          icon: Icons.language,
                          title: 'Language',
                          subtitle: 'English (US)',
                          iconColor: Color(0xFFf093fb),
                          trailing: Icon(Icons.chevron_right, color: Colors.grey),
                          onTap: () {},
                        ),
                        SizedBox(height: 32),
                        _buildSectionTitle('Support'),
                        SizedBox(height: 16),
                        _buildSettingCard(
                          icon: Icons.help_outline,
                          title: 'Help Center',
                          subtitle: 'Get help and support',
                          iconColor: Color(0xFF667eea),
                          trailing: Icon(Icons.chevron_right, color: Colors.grey),
                          onTap: () {},
                        ),
                        SizedBox(height: 12),
                        _buildSettingCard(
                          icon: Icons.info_outline,
                          title: 'About',
                          subtitle: 'Version 1.0.0',
                          iconColor: Color(0xFF764ba2),
                          trailing: Icon(Icons.chevron_right, color: Colors.grey),
                          onTap: () {},
                        ),
                        SizedBox(height: 32),
                        _buildLogoutButton(),
                        SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.all(24),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          SizedBox(width: 16),
          Text(
            'Settings',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileSection() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF667eea), Color(0xFF764ba2)],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Color(0xFF667eea).withOpacity(0.3),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 3),
              image: DecorationImage(
                image: NetworkImage('https://ui-avatars.com/api/?name=John+Doe&size=200&background=f093fb&color=fff'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'John Doe',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'john.doe@example.com',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.edit, color: Colors.white),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.grey[800],
      ),
    );
  }

  Widget _buildSettingCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color iconColor,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: iconColor, size: 24),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[800],
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            if (trailing != null) trailing,
          ],
        ),
      ),
    );
  }

  Widget _buildFontSizeCard() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Color(0xFF667eea).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.text_fields, color: Color(0xFF667eea), size: 24),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Font Size',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[800],
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Adjust text size',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '${_fontSize.round()}px',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF667eea),
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          SliderTheme(
            data: SliderThemeData(
              activeTrackColor: Color(0xFF667eea),
              inactiveTrackColor: Color(0xFF667eea).withOpacity(0.2),
              thumbColor: Color(0xFF667eea),
              overlayColor: Color(0xFF667eea).withOpacity(0.2),
            ),
            child: Slider(
              value: _fontSize,
              min: 12.0,
              max: 24.0,
              onChanged: (val) {
                setState(() => _fontSize = val);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLogoutButton() {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFf093fb), Color(0xFFf5576c)],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Color(0xFFf093fb).withOpacity(0.3),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: Text('Logout'),
                content: Text('Are you sure you want to logout?'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text('Cancel'),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text('Logout', style: TextStyle(color: Colors.red)),
                  ),
                ],
              ),
            );
          },
          child: Center(
            child: Text(
              'Logout',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}