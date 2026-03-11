import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_colors.dart';
import '../widgets/gradient_button.dart';
import '../widgets/gradient_card.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _msgCtrl = TextEditingController();
  String _subject = 'Web Design';

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _msgCtrl.dispose();
    super.dispose();
  }

  Future<void> _open(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _sendMessage() async {
    final name = _nameCtrl.text.trim();
    final email = _emailCtrl.text.trim();
    final phone = _phoneCtrl.text.trim();
    final message = _msgCtrl.text.trim();
    final user = FirebaseAuth.instance.currentUser;

    try {
      await FirebaseFirestore.instance.collection('contact_messages').add({
        'name': name,
        'email': email,
        'phone': phone,
        'subject': _subject,
        'message': message,
        'userId': user?.uid,
        'createdAt': FieldValue.serverTimestamp(),
        'source': 'mobile_app',
      });
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Save failed: unable to write to Firestore.')),
      );
    }

    final body = StringBuffer()
      ..writeln('Name: ${name.isEmpty ? 'N/A' : name}')
      ..writeln('Email: ${email.isEmpty ? 'N/A' : email}')
      ..writeln('Phone: ${phone.isEmpty ? 'N/A' : phone}')
      ..writeln('Subject: $_subject')
      ..writeln()
      ..writeln(message.isEmpty ? 'Hi Joyno Media team,' : message);

    final uri = Uri(
      scheme: 'mailto',
      path: 'gino@joynoinc.com',
      queryParameters: {'subject': 'App Inquiry: $_subject', 'body': '$body'},
    );
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Message saved to Firestore.')),
      );
      return;
    }
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Unable to open mail app.')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ShaderMask(
                shaderCallback: (b) =>
                    AppColors.primaryGradient.createShader(b),
                child: const Text(
                  'Get In Touch',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ).animate().fadeIn(duration: 500.ms),
              const SizedBox(height: 8),
              const Text(
                'Have a project in mind? Let\'s bring your vision to life.',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                  height: 1.5,
                ),
              ).animate().fadeIn(delay: 200.ms, duration: 500.ms),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: AppColors.primaryGradient,
                ),
                child: const Row(
                  children: [
                    Icon(Icons.bolt, color: Colors.black),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Fast turnaround and premium campaign execution.',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 260.ms, duration: 500.ms),
              const SizedBox(height: 24),
              _contactCard(
                Icons.location_on_outlined,
                'Visit Us',
                'Tower 1 Plaza Magellan,\nLapu-Lapu City, Cebu, Philippines',
                AppColors.electricBlue,
              ).animate().fadeIn(delay: 300.ms, duration: 500.ms),
              const SizedBox(height: 12),
              _contactCard(
                Icons.email_outlined,
                'Email Us',
                'gino@joynoinc.com',
                AppColors.purple,
                onTap: () => _open('mailto:gino@joynoinc.com'),
              ).animate().fadeIn(delay: 400.ms, duration: 500.ms),
              const SizedBox(height: 12),
              _contactCard(
                Icons.phone_outlined,
                'Call Us',
                '+63-909-810-9001',
                AppColors.magenta,
                onTap: () => _open('tel:+639098109001'),
              ).animate().fadeIn(delay: 500.ms, duration: 500.ms),
              const SizedBox(height: 32),
              const Text(
                'Send us a message',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ).animate().fadeIn(delay: 600.ms, duration: 500.ms),
              const SizedBox(height: 16),
              _field(
                _nameCtrl,
                'Your Name',
                Icons.person_outline,
              ).animate().fadeIn(delay: 650.ms),
              const SizedBox(height: 14),
              _field(
                _emailCtrl,
                'Your Email',
                Icons.email_outlined,
                type: TextInputType.emailAddress,
              ).animate().fadeIn(delay: 700.ms),
              const SizedBox(height: 14),
              _field(
                _phoneCtrl,
                'Your Phone',
                Icons.phone_outlined,
                type: TextInputType.phone,
              ).animate().fadeIn(delay: 750.ms),
              const SizedBox(height: 14),
              _dropdown().animate().fadeIn(delay: 800.ms),
              const SizedBox(height: 14),
              TextField(
                controller: _msgCtrl,
                maxLines: 4,
                style: const TextStyle(color: AppColors.textPrimary),
                decoration: const InputDecoration(hintText: 'Your Message'),
              ).animate().fadeIn(delay: 850.ms),
              const SizedBox(height: 24),
              GradientButton(
                text: 'Send Message',
                width: double.infinity,
                icon: Icons.send,
                onPressed: _sendMessage,
              ).animate().fadeIn(delay: 900.ms, duration: 500.ms),
              const SizedBox(height: 32),
              const Center(
                child: Text(
                  'Follow Us',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ).animate().fadeIn(delay: 1000.ms),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _social(
                    FontAwesomeIcons.facebook,
                    'https://www.facebook.com/joynomediainc',
                  ),
                  _social(
                    FontAwesomeIcons.instagram,
                    'https://www.instagram.com/joynomediainc/',
                  ),
                  _social(
                    FontAwesomeIcons.youtube,
                    'https://www.youtube.com/@JOYNOMEDIA',
                  ),
                  _social(
                    FontAwesomeIcons.tiktok,
                    'https://www.tiktok.com/@joyno_media',
                  ),
                  _social(
                    FontAwesomeIcons.linkedin,
                    'https://www.linkedin.com/company/joyno-media/',
                  ),
                  _social(FontAwesomeIcons.xTwitter, 'https://x.com/joynoinc'),
                ],
              ).animate().fadeIn(delay: 1100.ms, duration: 500.ms),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _field(
    TextEditingController c,
    String hint,
    IconData icon, {
    TextInputType? type,
  }) => TextField(
    controller: c,
    style: const TextStyle(color: AppColors.textPrimary),
    keyboardType: type,
    decoration: InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon, color: AppColors.textMuted),
    ),
  );

  Widget _dropdown() => Container(
    padding: const EdgeInsets.symmetric(horizontal: 16),
    decoration: BoxDecoration(
      color: AppColors.surfaceLight,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: AppColors.glassBorder),
    ),
    child: DropdownButtonHideUnderline(
      child: DropdownButton<String>(
        value: _subject,
        isExpanded: true,
        dropdownColor: AppColors.surface,
        style: const TextStyle(color: AppColors.textPrimary, fontSize: 16),
        icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.textMuted),
        items: [
          'Web Design',
          'Digital Marketing',
          'Brand Identity',
          'Social Media',
          'SEO',
          'Other',
        ].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
        onChanged: (v) => setState(() => _subject = v!),
      ),
    ),
  );

  Widget _contactCard(
    IconData icon,
    String title,
    String info,
    Color color, {
    VoidCallback? onTap,
  }) => GlassCard(
    onTap: onTap,
    padding: const EdgeInsets.all(16),
    child: Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: color.withValues(alpha: 0.15),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                info,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 13,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
        if (onTap != null)
          const Icon(
            Icons.arrow_forward_ios,
            color: AppColors.textMuted,
            size: 16,
          ),
      ],
    ),
  );

  Widget _social(IconData icon, String url) => GestureDetector(
    onTap: () => _open(url),
    child: Container(
      width: 44,
      height: 44,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.surface,
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: Center(
        child: FaIcon(icon, color: AppColors.textSecondary, size: 18),
      ),
    ),
  );
}
