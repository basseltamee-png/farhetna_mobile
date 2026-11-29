import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../models/vendor_model.dart';

class ServicesScreen extends StatefulWidget {
  final ServiceCategory initialCategory;

  const ServicesScreen({
    super.key,
    this.initialCategory = ServiceCategory.hauteCouture,
  });

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  late ServiceCategory _selectedCategory;
  bool _isGridView = false;

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategory;
  }

  @override
  void didUpdateWidget(covariant ServicesScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialCategory != widget.initialCategory) {
      _selectedCategory = widget.initialCategory;
    }
  }

  String _categoryLabel(ServiceCategory category) {
    switch (category) {
      case ServiceCategory.makeup:
        return 'Makeup';
      case ServiceCategory.hair:
        return 'Hair';
      case ServiceCategory.venues:
        return 'Venues';
      case ServiceCategory.hauteCouture:
        return 'Haute Couture';
    }
  }

  String _categoryHeaderTitle(ServiceCategory category) {
    switch (category) {
      case ServiceCategory.makeup:
        return 'MAKEUP ARTISTS';
      case ServiceCategory.hair:
        return 'BRIDAL HAIRSTYLISTS';
      case ServiceCategory.venues:
        return 'WEDDING VENUES';
      case ServiceCategory.hauteCouture:
        return 'COUTURE HOUSES';
    }
  }

  String _categorySubtitle(ServiceCategory category) {
    switch (category) {
      case ServiceCategory.makeup:
        return 'RADIANT PERFECTION';
      case ServiceCategory.hair:
        return 'CROWNED IN GRACE';
      case ServiceCategory.venues:
        return 'ROYAL DESTINATIONS';
      case ServiceCategory.hauteCouture:
        return 'TIMELESS ELEGANCE';
    }
  }

  @override
  Widget build(BuildContext context) {
    final items = kVendors
        .where((v) => v.category == _selectedCategory)
        .toList();

    return Container(
      color: const Color(0xFF121212),
      child: Column(
        children: [
          // Category Tabs
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
            child: Row(
              children: ServiceCategory.values.map((cat) {
                final isSelected = cat == _selectedCategory;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(
                      _categoryLabel(cat),
                      style: TextStyle(
                        color: isSelected ? Colors.black : Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    selected: isSelected,
                    selectedColor: const Color(0xFFD4AF37),
                    backgroundColor: const Color(0xFF1E1E1E),
                    side: BorderSide(
                      color: isSelected
                          ? const Color(0xFFD4AF37)
                          : const Color.fromRGBO(212, 175, 55, 0.3),
                    ),
                    onSelected: (_) {
                      setState(() {
                        _selectedCategory = cat;
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          ),

          // Centered Luxury Header + Banner Image + List/Grid Toggle
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
            child: Column(
              children: [
                Text(
                  _categorySubtitle(_selectedCategory),
                  style: const TextStyle(
                    color: Color(0xFFD6836C),
                    letterSpacing: 3.0,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  _categoryHeaderTitle(_selectedCategory),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    height: 135,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: const Color.fromRGBO(212, 175, 55, 0.45),
                        width: 1.2,
                      ),
                    ),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          'lib/assests/services.png',
                          height: 500,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              height: 500,
                              color: const Color(0xFF1B1612),
                              padding: const EdgeInsets.all(12),
                              alignment: Alignment.center,
                              child: Text(
                                'Asset Error: $error',
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: Color(0xFFD4AF37),
                                  fontSize: 12,
                                ),
                              ),
                            );
                          },
                        ),
                        Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Color.fromRGBO(0, 0, 0, 0.20),
                                Color.fromRGBO(0, 0, 0, 0.65),
                              ],
                            ),
                          ),
                        ),
                        const Positioned(
                          left: 14,
                          right: 14,
                          bottom: 10,
                          child: Text(
                            'FARHETNA CURATED COLLECTION',
                            style: TextStyle(
                              color: Color(0xFFD4AF37),
                              fontSize: 11,
                              letterSpacing: 1.8,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    _ViewModeButton(
                      label: 'List',
                      icon: Icons.view_list,
                      selected: !_isGridView,
                      onTap: () => setState(() => _isGridView = false),
                    ),
                    const SizedBox(width: 8),
                    _ViewModeButton(
                      label: 'Grid',
                      icon: Icons.grid_view,
                      selected: _isGridView,
                      onTap: () => setState(() => _isGridView = true),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Cards ListView / GridView
          Expanded(
            child: items.isEmpty
                ? const Center(
                    child: Text(
                      'No vendors available in this category.',
                      style: TextStyle(color: Colors.white70),
                    ),
                  )
                : _isGridView
                ? GridView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                    itemCount: items.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.68,
                        ),
                    itemBuilder: (context, index) =>
                        _LuxuryVendorCard(vendor: items[index], compact: true),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                    itemCount: items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 16),
                    itemBuilder: (context, index) =>
                        _LuxuryVendorCard(vendor: items[index], compact: false),
                  ),
          ),
        ],
      ),
    );
  }
}

class _ViewModeButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _ViewModeButton({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFD4AF37) : const Color(0xFF1E1E1E),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected
                ? const Color(0xFFD4AF37)
                : const Color.fromRGBO(212, 175, 55, 0.35),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 16,
              color: selected ? Colors.black : Colors.white70,
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: selected ? Colors.black : Colors.white70,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LuxuryVendorCard extends StatelessWidget {
  final VendorModel vendor;
  final bool compact;

  const _LuxuryVendorCard({required this.vendor, required this.compact});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(compact ? 14 : 22),
      decoration: BoxDecoration(
        color: const Color.fromRGBO(25, 25, 25, 0.92),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color.fromRGBO(212, 175, 55, 0.25)),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.55),
            blurRadius: 16,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            vendor.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: const Color(0xFFD6836C),
              fontSize: compact ? 15 : 19,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            vendor.description,
            maxLines: compact ? 3 : 5,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: const Color(0xFFDDDDDD),
              fontSize: compact ? 12 : 14,
              height: 1.5,
            ),
          ),
          if (compact) const Spacer() else const SizedBox(height: 16),
          const Divider(color: Color.fromRGBO(255, 255, 255, 0.1), height: 16),
          _InfoRow(icon: Icons.phone, text: vendor.phone, compact: compact),
          const SizedBox(height: 5),
          _InfoRow(icon: Icons.email, text: vendor.email, compact: compact),
          const SizedBox(height: 5),
          _InfoRow(
            icon: Icons.location_on,
            text: vendor.location,
            compact: compact,
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;
  final bool compact;

  const _InfoRow({
    required this.icon,
    required this.text,
    required this.compact,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: compact ? 13 : 15, color: const Color(0xFFD4AF37)),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: const Color(0xFFBBBBBB),
              fontSize: compact ? 11 : 13,
            ),
          ),
        ),
      ],
    );
  }
}
