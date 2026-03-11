import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_colors.dart';
import '../widgets/service_card.dart';
import '../widgets/gradient_button.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  void _showServiceModal(BuildContext context, _ServiceDetails service) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      isScrollControlled: true,
      builder: (context) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                service.title,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                service.summary,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 14),
              ...service.highlights.map(
                (item) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(top: 4),
                        child: Icon(
                          Icons.check_circle,
                          size: 16,
                          color: AppColors.electricBlue,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          item,
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 13,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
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
              // Header
              ShaderMask(
                shaderCallback: (bounds) =>
                    AppColors.primaryGradient.createShader(bounds),
                child: const Text(
                  'Our Services',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ).animate().fadeIn(duration: 500.ms),

              const SizedBox(height: 8),
              const Text(
                'Digital marketing and creative services built to grow your brand with measurable results.',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                  height: 1.5,
                ),
              ).animate().fadeIn(delay: 200.ms, duration: 500.ms),

              const SizedBox(height: 28),

              // Service Grid
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 0.72,
                children: [
                  ServiceCard(
                    icon: Icons.language,
                    title: 'Website Design & Development',
                    description:
                        'Custom, responsive websites engineered for performance, conversions, and growth.',
                    onTap: () => _showServiceModal(
                      context,
                      const _ServiceDetails(
                        title: 'Website Design & Development',
                        summary:
                            'Full-service web design and development focused on conversions, speed, and brand authority.',
                        highlights: [
                          'Custom UI/UX design tailored to your brand.',
                          'Responsive performance across mobile, tablet, and desktop.',
                          'SEO-ready architecture and conversion-focused pages.',
                        ],
                      ),
                    ),
                  ),
                  ServiceCard(
                    icon: Icons.campaign,
                    title: 'Digital Marketing',
                    description:
                        'Performance-focused campaigns across SEO, ads, and social platforms.',
                    onTap: () => _showServiceModal(
                      context,
                      const _ServiceDetails(
                        title: 'Digital Marketing',
                        summary:
                            'Strategic and performance-driven campaigns built to generate leads and measurable growth.',
                        highlights: [
                          'Paid ads strategy across Meta and Google.',
                          'Content and social campaign planning.',
                          'KPI tracking with optimization loops.',
                        ],
                      ),
                    ),
                  ),
                  ServiceCard(
                    icon: Icons.palette,
                    title: 'Logo Design',
                    description:
                        'Distinctive logo systems and brand visuals designed for strong recall.',
                    onTap: () => _showServiceModal(
                      context,
                      const _ServiceDetails(
                        title: 'Logo Design',
                        summary:
                            'Professional brand identity development that improves recall, consistency, and trust.',
                        highlights: [
                          'Custom logo concepts and revisions.',
                          'Color, typography, and usage guidelines.',
                          'Social and digital-ready brand assets.',
                        ],
                      ),
                    ),
                  ),
                  ServiceCard(
                    icon: Icons.phone_android,
                    title: 'Mobile App Development',
                    description:
                        'User-first mobile apps for iOS and Android that extend your digital reach.',
                    onTap: () => _showServiceModal(
                      context,
                      const _ServiceDetails(
                        title: 'Mobile App Development',
                        summary:
                            'Native-feel cross-platform app experiences engineered for stability and growth.',
                        highlights: [
                          'Feature planning, flows, and UI system design.',
                          'Scalable Flutter architecture and API integration.',
                          'Post-launch support and iteration.',
                        ],
                      ),
                    ),
                  ),
                  ServiceCard(
                    icon: Icons.hub,
                    title: 'CRM System',
                    description:
                        'CRM implementation and automation to streamline leads and customer workflows.',
                    onTap: () => _showServiceModal(
                      context,
                      const _ServiceDetails(
                        title: 'CRM System',
                        summary:
                            'Lead and customer management systems that improve conversion and retention workflows.',
                        highlights: [
                          'Pipeline setup and process mapping.',
                          'Automation for follow-ups and reminders.',
                          'Dashboard visibility for sales and service teams.',
                        ],
                      ),
                    ),
                  ),
                  ServiceCard(
                    icon: Icons.smart_toy,
                    title: 'AI Chatbot',
                    description:
                        'Smart chatbot experiences that improve response time and conversion.',
                    onTap: () => _showServiceModal(
                      context,
                      const _ServiceDetails(
                        title: 'AI Chatbot',
                        summary:
                            'Conversational AI assistants that qualify leads, answer FAQs, and reduce response delays.',
                        highlights: [
                          'Website and social platform chatbot deployment.',
                          'Prompt tuning aligned with brand voice.',
                          'Conversation logs and performance insights.',
                        ],
                      ),
                    ),
                  ),
                ],
              ).animate().fadeIn(delay: 400.ms, duration: 600.ms).slideY(begin: 0.05, end: 0),

              const SizedBox(height: 32),

              // Additional Services
              Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: LinearGradient(
                        colors: [
                          AppColors.electricBlue.withValues(alpha: 0.1),
                          AppColors.purple.withValues(alpha: 0.1),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      border: Border.all(
                        color: AppColors.electricBlue.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'Commercial Video & Animation',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Creative video production and animation services for higher engagement and stronger storytelling.',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 14,
                            height: 1.5,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),
                        GradientButton(
                          text: 'Learn More',
                          icon: Icons.arrow_forward,
                          onPressed: () => _showServiceModal(
                            context,
                            const _ServiceDetails(
                              title: 'Commercial Video & Animation',
                              summary:
                                  'Creative media production that translates your story into high-impact visual campaigns.',
                              highlights: [
                                'Storyboarding, scripting, and scene planning.',
                                'Editing, animation, and platform-first exports.',
                                'Short-form and long-form marketing video assets.',
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                  .animate()
                  .fadeIn(delay: 600.ms, duration: 600.ms)
                  .scale(
                    begin: const Offset(0.95, 0.95),
                    end: const Offset(1.0, 1.0),
                  ),

              const SizedBox(height: 32),

              // CTA
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: AppColors.primaryGradient,
                ),
                child: Column(
                  children: [
                    const Text(
                      'Need a Custom Solution?',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Let\'s discuss your unique project requirements and create something amazing together.',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () => showDialog<void>(
                          context: context,
                          builder: (context) => AlertDialog(
                            backgroundColor: AppColors.surface,
                            title: const Text(
                              'Get In Touch',
                              style: TextStyle(color: AppColors.textPrimary),
                            ),
                            content: const Text(
                              'Email: gino@joynoinc.com\nPhone: +63-909-810-9001',
                              style: TextStyle(color: AppColors.textSecondary),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text('Close'),
                              ),
                            ],
                          ),
                        ),
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          width: double.infinity,
                          height: 48,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Center(
                            child: Text(
                              'Get In Touch',
                              style: TextStyle(
                                color: AppColors.background,
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 800.ms, duration: 600.ms),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _ServiceDetails {
  final String title;
  final String summary;
  final List<String> highlights;

  const _ServiceDetails({
    required this.title,
    required this.summary,
    required this.highlights,
  });
}
