import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_colors.dart';
import '../widgets/project_card.dart';

class PortfolioScreen extends StatefulWidget {
  const PortfolioScreen({super.key});

  @override
  State<PortfolioScreen> createState() => _PortfolioScreenState();
}

class _PortfolioScreenState extends State<PortfolioScreen> {
  String _selectedFilter = 'All';
  final List<String> _filters = [
    'All',
    'Web Design',
    'Branding',
    'Social Media',
    'E-Commerce',
  ];

  final List<Map<String, String>> _projects = [
    {
      'title': 'Modern E-Commerce Platform',
      'category': 'E-Commerce',
      'url': 'https://joynomedia.com/projects/',
      'imageUrl':
          'https://lh3.googleusercontent.com/aida-public/AB6AXuBli4qyu_CN6L69nsy9Puka-fNGyWziSdS7ZgeZcpfxdXN_kDCocy2UB0kRqRUD9U9zhI_DodNuj1iq6xhvOyN4mqx-e7mLY0sYb7_RafwqWA8eb321CaKBxpXcbn-TdgHUpT7dIr4sqxc7K72YsTsiVYXMohzPhDJhIPc-b26PQtli3lrRTFf73FVo0Kz4wHzEamM8iVMKVdlmyqjyS8rEz1bc9bMyVOi08X_lxV23-BvsO3pOOHxZELYKS-AdyRQLRtq8TA6KiP8M',
      'description':
          'Full-stack e-commerce solution with custom checkout flow and inventory management.',
    },
    {
      'title': 'Tech Startup Brand Refresh',
      'category': 'Branding',
      'url': 'https://joynomedia.com/logo-design/',
      'imageUrl':
          'https://lh3.googleusercontent.com/aida-public/AB6AXuA17xE0j6BaQ0-VPJd9Ua8zuUUMwwEAgBLphWrwsLd_eIVKJ2H-l-guow5UXtEsMWuGSiwFJiE1KkjoqK_63nbQg_cB9Ytx2ZXwygwiKwLtFUDXIBJimXoWOIfaCEMUUKIzjqgLLQBoNvSYmJDSyh9TwdBoRoZrp2M7Qy_jW2hmylmDWW1FY_vcMuhKW5vYNmMFIljRPkcueiy8GaS6aUgqNBKWZbbChyndFh0NgL_Agm-iQeCie-2mtbwCJVyoLkMu9mltQrs-FRsS',
      'description':
          'Complete brand identity overhaul including logo, typography, and brand guidelines.',
    },
    {
      'title': 'Restaurant Website',
      'category': 'Web Design',
      'url': 'https://joynomedia.com/digital-marketing-website-design/',
      'imageUrl':
          'https://lh3.googleusercontent.com/aida-public/AB6AXuCgDcc0E0o8RGRuu-1NCYDpq77goGN_ThpxeiODKuPFEzBfFSfpNzQiE8sF2c8jAAJJZ_SGMaHiAxm8CihyIJQ-m8wxaMyrclCfLk_0Xk0fxTb9S0m_Wa64w_AxZ6RFpYahirmj7JfnXwbhNAorbrPn0xU6j00QKONdVWS2F2VZRNPT3XLmL7bujPIr_YS-FtzTlEMIULbizIufa5J8Z_e5UlEdvTe2ifGfeeCaWxkUvaaUSoajzrUPrKUoj6BKfLVNAbyZUaSa1BiQ',
      'description':
          'Interactive restaurant website with online ordering and reservation system.',
    },
    {
      'title': 'Viral Social Campaign',
      'category': 'Social Media',
      'url': 'https://joynomedia.com/omni-channel-marketing/',
      'imageUrl':
          'https://lh3.googleusercontent.com/aida-public/AB6AXuDAv2ZNLiKMUlM0iLMQjRddKmbDPp4zPsEEtHWr72R9BZhgROBV4L2UOrWFBZPDX_nJVyCFvcLi6vPoSYoSMQr6o2BWpd9DqqUZOp3IOOcZjyzeaF6KjWRcLOiFsJ864M61Boygs1vxNrp3Up9ZIyCvRFslClHIgIG_gs92Z36ua88NdFZcIK3KFqKqn7Sth4Zj-SG1AhAMzpHSql3bR_pF2EoNsxvH_max0syYa3GTD90MNmssB5mZxrpfhaFXktBNk30RukFcfUo0',
      'description':
          'Multi-platform social campaign that increased engagement by 340%.',
    },
    {
      'title': 'Fashion Store Online',
      'category': 'E-Commerce',
      'url': 'https://joynomedia.com/projects/',
      'imageUrl':
          'https://lh3.googleusercontent.com/aida-public/AB6AXuC3nSiGhfOjg5bALF6HenLroPvXmHSR0RiDi70eeIzsA0YK0Pz5JckgWvL0Fe08ulK3ivz6rYAgcfKcM_qHxqpKX5EZybemssfGbsoUqH5tGXbwsT0iPvNn4Hoaxni0aSQidtDIqnwMl9-f-3irNMZ-PdTwi2DzvIh9cD-H0Z4cyy5EQ4kzd3oSkNumuwNgsGn-1lDmuLOW_KDDHmCB8hxIGoQaqk3vJhiiIaxcnP8weUSlJ7toWQnaXQMUvV_D09JehOSIJjVExPxe',
      'description':
          'Luxury fashion e-commerce with AR try-on and personalized recommendations.',
    },
    {
      'title': 'SaaS Dashboard Design',
      'category': 'Web Design',
      'url': 'https://joynomedia.com/digital-marketing-website-design/',
      'imageUrl':
          'https://lh3.googleusercontent.com/aida-public/AB6AXuDbJAMm_blVMsu4lse2yfmTTwSM49UVIZW4dYY-BqXnmDxeybneWthRHtylpPdqQHhbeot6UZYNziQCE0kZr_mQWUVUEHDFNbNAy-lF-S3D7nNivbx3rbIX0zJ9fOrUCl3SERhCAyJu2V8hqe8z0HiCA83aKoPqnBUvVzhC_EKFk43tQ1bLT3LRwHhZ2eELQt7-hcVJYcwdkDorH5EMw8kht6YgwhuIEsCFpyNwnNUMVwmRAWrqTjAh7AFhXsQ51kYj_k0yhQ-Ncd_B',
      'description':
          'Clean, data-rich dashboard UI for a B2B analytics platform.',
    },
  ];

  List<Map<String, String>> get _filteredProjects {
    if (_selectedFilter == 'All') return _projects;
    return _projects.where((p) => p['category'] == _selectedFilter).toList();
  }

  Future<void> _openProjectUrl(String url) async {
    final uri = Uri.parse(url);
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Unable to open project link.')));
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ShaderMask(
                shaderCallback: (bounds) =>
                    AppColors.primaryGradient.createShader(bounds),
                child: const Text(
                  'Our Work',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ).animate().fadeIn(duration: 500.ms),

              const SizedBox(height: 8),
              const Text(
                'Discover what we\'ve created for brands just like yours.',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                  height: 1.5,
                ),
              ).animate().fadeIn(delay: 200.ms, duration: 500.ms),

              const SizedBox(height: 20),

              // Filter chips
              SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: _filters.map((filter) {
                        final isSelected = filter == _selectedFilter;
                        return Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: GestureDetector(
                            onTap: () {
                              setState(() => _selectedFilter = filter);
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(24),
                                gradient: isSelected
                                    ? AppColors.blueToPurple
                                    : null,
                                color: isSelected ? null : AppColors.surface,
                                border: isSelected
                                    ? null
                                    : Border.all(color: AppColors.glassBorder),
                              ),
                              child: Text(
                                filter,
                                style: TextStyle(
                                  color: isSelected
                                      ? Colors.white
                                      : AppColors.textSecondary,
                                  fontSize: 13,
                                  fontWeight: isSelected
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  )
                  .animate()
                  .fadeIn(delay: 300.ms, duration: 500.ms)
                  .slideX(begin: 0.05, end: 0),

              const SizedBox(height: 24),

              // Portfolio grid
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio: 0.58,
                ),
                itemCount: _filteredProjects.length,
                itemBuilder: (context, index) {
                  final project = _filteredProjects[index];
                  return Padding(
                        padding: EdgeInsets.only(top: index.isOdd ? 26 : 0),
                        child: ProjectCard(
                          title: project['title']!,
                          category: project['category']!,
                          imageUrl: project['imageUrl'],
                          description: project['description']!,
                          onTap: () => _openProjectUrl(
                            project['url'] ?? 'https://joynomedia.com/projects/',
                          ),
                        ),
                      )
                      .animate()
                      .fadeIn(delay: (400 + index * 100).ms, duration: 500.ms)
                      .slideY(begin: 0.1, end: 0);
                },
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
