import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../models/vendor_model.dart';

class HomeScreen extends StatefulWidget {
  final void Function(ServiceCategory category) onSelectCategory;
  final VoidCallback? onGoToAbout;

  const HomeScreen({
    super.key,
    required this.onSelectCategory,
    this.onGoToAbout,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _zoomController;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _zoomController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.08).animate(
      CurvedAnimation(parent: _zoomController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _zoomController.dispose();
    super.dispose();
  }

  void _handleWhoIsFarhetna() {
    if (widget.onGoToAbout != null) {
      widget.onGoToAbout!();
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Switch to the About tab to read about FARHETNA.'),
      ),
    );
  }

  VendorModel _firstVendorForCategory(ServiceCategory category) {
    for (final vendor in kVendors) {
      if (vendor.category == category) {
        return vendor;
      }
    }
    return kVendors.first;
  }

  @override
  Widget build(BuildContext context) {
    final featuredVenue = _firstVendorForCategory(ServiceCategory.venues);
    final featuredCouture = _firstVendorForCategory(
      ServiceCategory.hauteCouture,
    );
    final fullScreenHeight = MediaQuery.sizeOf(context).height;

    return Container(
      color: const Color(0xFF121212),
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Luxury Hero Section (Full Screen Height)
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Container(
              height: fullScreenHeight,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFF0C0C0C),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFB8924A), width: 1.1),
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Animated Luxury Background Layer
                  AnimatedBuilder(
                    animation: _scaleAnimation,
                    builder: (context, child) {
                      return Transform.scale(
                        scale: _scaleAnimation.value,
                        child: Image.asset(
                          'lib/assests/home.png',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Color(0xFF14110F),
                                    Color(0xFF2C2118),
                                    Color(0xFF120F0D),
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                    child: Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Color(0xFF14110F),
                            Color(0xFF2C2118),
                            Color(0xFF120F0D),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                    ),
                  ),

                  // Dark Overlay
                  Container(color: const Color.fromRGBO(0, 0, 0, 0.45)),

                  // Hero Content Overlay
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 28,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'EVERYTHING AT ONE PLACE',
                          style: TextStyle(
                            fontSize: 12,
                            letterSpacing: 3.5,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFFD9D9D9),
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Your Perfect Way\nTo Plan Your Farha',
                          style: TextStyle(
                            fontSize: 30,
                            height: 1.18,
                            fontWeight: FontWeight.w300,
                            color: Colors.white,
                            shadows: [
                              Shadow(
                                color: Colors.black54,
                                blurRadius: 18,
                                offset: Offset(0, 6),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 28),
                        OutlinedButton(
                          onPressed: _handleWhoIsFarhetna,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: const BorderSide(
                              color: Color.fromRGBO(255, 255, 255, 0.8),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 28,
                              vertical: 13,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(40),
                            ),
                          ),
                          child: const Text(
                            'WHO IS FARHETNA',
                            style: TextStyle(
                              fontSize: 12,
                              letterSpacing: 2.5,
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
          ),

          const SizedBox(height: 22),

          const Text(
            'Quick Categories',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),

          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.35,
            children: [
              _CategoryButton(
                title: 'Makeup',
                subtitle: 'Bridal Glam',
                icon: Icons.brush_outlined,
                onTap: () => widget.onSelectCategory(ServiceCategory.makeup),
              ),
              _CategoryButton(
                title: 'Hair',
                subtitle: 'Styling & Updos',
                icon: Icons.content_cut,
                onTap: () => widget.onSelectCategory(ServiceCategory.hair),
              ),
              _CategoryButton(
                title: 'Venues',
                subtitle: 'Halls & Estates',
                icon: Icons.account_balance_outlined,
                onTap: () => widget.onSelectCategory(ServiceCategory.venues),
              ),
              _CategoryButton(
                title: 'Haute Couture',
                subtitle: 'Bespoke Gowns',
                icon: Icons.checkroom_outlined,
                onTap: () =>
                    widget.onSelectCategory(ServiceCategory.hauteCouture),
              ),
            ],
          ),

          const SizedBox(height: 24),

          const Text(
            'Featured Highlights',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),

          _HighlightTile(
            tag: 'FEATURED VENUE',
            title: featuredVenue.name,
            subtitle:
                '${featuredVenue.location} • ${featuredVenue.description}',
            badgeText: featuredVenue.phone,
            onTap: () => widget.onSelectCategory(ServiceCategory.venues),
          ),
          const SizedBox(height: 10),
          _HighlightTile(
            tag: 'FEATURED COUTURE',
            title: featuredCouture.name,
            subtitle:
                '${featuredCouture.location} • ${featuredCouture.description}',
            badgeText: featuredCouture.phone,
            onTap: () => widget.onSelectCategory(ServiceCategory.hauteCouture),
          ),
        ],
      ),
    );
  }
}

class _CategoryButton extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const _CategoryButton({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFF191919),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFF3D3424)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: const Color(0xFF2B2316),
              foregroundColor: const Color(0xFFD4AF37),
              child: Icon(icon, size: 19),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            Text(
              subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12, color: Color(0xFFBBBBBB)),
            ),
          ],
        ),
      ),
    );
  }
}

class _HighlightTile extends StatelessWidget {
  final String tag;
  final String title;
  final String subtitle;
  final String badgeText;
  final VoidCallback onTap;

  const _HighlightTile({
    required this.tag,
    required this.title,
    required this.subtitle,
    required this.badgeText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF191919),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFF3D3424)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        title: Text(
          tag,
          style: const TextStyle(
            fontSize: 11,
            letterSpacing: 1.2,
            fontWeight: FontWeight.w600,
            color: Color(0xFFD4AF37),
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 13, color: Color(0xFFBBBBBB)),
            ),
          ],
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFF2B2316),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            badgeText,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: Color(0xFFE7C888),
            ),
          ),
        ),
        onTap: onTap,
      ),
    );
  }
}
