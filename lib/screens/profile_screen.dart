import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_colors.dart';
import '../widgets/app_logo.dart';
import '../widgets/gradient_card.dart';
import '../widgets/stat_counter.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _open(BuildContext context, String url) async {
    final uri = Uri.parse(url);
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Unable to open link.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 10),
              Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.electricBlue.withValues(alpha: 0.3),
                          blurRadius: 30,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: const AppLogo(width: 170, height: 90),
                  )
                  .animate()
                  .fadeIn(duration: 500.ms)
                  .scale(
                    begin: const Offset(0.8, 0.8),
                    end: const Offset(1, 1),
                    curve: Curves.easeOutBack,
                  ),
              const SizedBox(height: 16),
              const Text(
                'Joyno Media',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                ),
              ).animate().fadeIn(delay: 200.ms, duration: 500.ms),
              const SizedBox(height: 4),
              const Text(
                'Creative Digital Marketing Agency',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
              ).animate().fadeIn(delay: 300.ms, duration: 500.ms),
              const SizedBox(height: 28),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  StatCounter(value: '10+', label: 'Years\nExperience'),
                  StatCounter(value: '200+', label: 'Happy\nClients'),
                  StatCounter(value: '500+', label: 'Projects\nDelivered'),
                  StatCounter(value: '98%', label: 'Success\nRate'),
                ],
              ).animate().fadeIn(delay: 400.ms, duration: 600.ms),
              const SizedBox(height: 32),
              _section(
                    'Our Mission',
                    'To empower businesses with innovative digital solutions that create meaningful connections between brands and their audiences.',
                    Icons.flag_outlined,
                    AppColors.electricBlue,
                  )
                  .animate()
                  .fadeIn(delay: 500.ms, duration: 500.ms)
                  .slideY(begin: 0.05, end: 0),
              const SizedBox(height: 14),
              _section(
                    'Our Vision',
                    'To be the most trusted digital partner for businesses seeking transformative growth through exceptional digital experiences.',
                    Icons.visibility_outlined,
                    AppColors.purple,
                  )
                  .animate()
                  .fadeIn(delay: 600.ms, duration: 500.ms)
                  .slideY(begin: 0.05, end: 0),
              const SizedBox(height: 32),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Connect With Us',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              _link(
                Icons.language,
                'Visit Website',
                'joynomedia.com',
                () => _open(context, 'https://joynomedia.com'),
              ).animate().fadeIn(delay: 700.ms, duration: 400.ms),
              const SizedBox(height: 10),
              _link(
                Icons.email_outlined,
                'Email',
                'gino@joynoinc.com',
                () => _open(context, 'mailto:gino@joynoinc.com'),
              ).animate().fadeIn(delay: 750.ms, duration: 400.ms),
              const SizedBox(height: 10),
              _link(
                Icons.phone_outlined,
                'Phone',
                '+63-909-810-9001',
                () => _open(context, 'tel:+639098109001'),
              ).animate().fadeIn(delay: 800.ms, duration: 400.ms),
              const SizedBox(height: 10),
              _link(
                Icons.location_on_outlined,
                'Location',
                'Tower 1 Plaza Magellan, Lapu-Lapu City, Cebu',
                () => _open(
                  context,
                  'https://www.google.com/maps/search/?api=1&query=Tower+1+Plaza+Magellan+Lapu-Lapu+City+Cebu',
                ),
              ).animate().fadeIn(delay: 850.ms, duration: 400.ms),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _socialBtn(
                    FontAwesomeIcons.facebook,
                    'https://www.facebook.com/joynomediainc',
                    context,
                  ),
                  _socialBtn(
                    FontAwesomeIcons.instagram,
                    'https://www.instagram.com/joynomediainc/',
                    context,
                  ),
                  _socialBtn(
                    FontAwesomeIcons.youtube,
                    'https://www.youtube.com/@JOYNOMEDIA',
                    context,
                  ),
                  _socialBtn(
                    FontAwesomeIcons.tiktok,
                    'https://www.tiktok.com/@joyno_media',
                    context,
                  ),
                  _socialBtn(
                    FontAwesomeIcons.linkedin,
                    'https://www.linkedin.com/company/joyno-media/',
                    context,
                  ),
                ],
              ).animate().fadeIn(delay: 900.ms, duration: 500.ms),
              const SizedBox(height: 32),
              const Text(
                '(c) 2026 Joyno Media. All rights reserved.',
                style: TextStyle(color: AppColors.textMuted, fontSize: 12),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _section(String title, String body, IconData icon, Color color) =>
      GlassCard(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: color.withValues(alpha: 0.15),
                  ),
                  child: Icon(icon, color: color, size: 20),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              body,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
                height: 1.6,
              ),
            ),
          ],
        ),
      );

  Widget _link(IconData icon, String title, String sub, VoidCallback? onTap) =>
      GlassCard(
        onTap: onTap,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: AppColors.electricBlue, size: 22),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    sub,
                    style: const TextStyle(
                      color: AppColors.textMuted,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            if (onTap != null)
              const Icon(
                Icons.arrow_forward_ios,
                color: AppColors.textMuted,
                size: 14,
              ),
          ],
        ),
      );

  Widget _socialBtn(IconData icon, String url, BuildContext context) =>
      GestureDetector(
    onTap: () => _open(context, url),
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
