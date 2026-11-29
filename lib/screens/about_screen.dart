import 'package:flutter/material.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  final List _storySteps = const [
    {
      'year': 'THE BEGINNING',
      'title': 'THE SPARK',
      'subtitle': 'A Wish Said in Frustration',
      'text':
          'FARHETNA IS AN IDEA, IT COME FROM A COUPLE WHO DID SUFFER BY PLANNING TO THEIR ENGAGEMENT CEREMONY, AND THE BRIDE JUST SAID "WISH THERE\'S SOMETHING GATHERS EVERYTHING I WANT" AND SADLY THE GROOM SAID "HADER"',
    },
    {
      'year': 'OUR MISSION',
      'title': 'THE VISION',
      'subtitle': 'Everything At One Place',
      'text':
          'We realized that planning your happiest day shouldn\'t be stressful. We built Farhetna to connect brides and grooms with the finest venues, boutiques, and artists seamlessly.',
    },
    {
      'year': 'TODAY',
      'title': 'YOUR FARHA',
      'subtitle': 'Crafting Timeless Memories',
      'text':
          'Today, Farhetna stands as your premier destination to bring your dream wedding to life with luxury, clarity, and perfection.',
    },
  ];

  int _currentSlide = 0;

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _dateController = TextEditingController();

  String _selectedCategory = 'Venues';
  String _preferredContact = 'WhatsApp';
  bool _includeTrial = true;
  bool _confirmTerms = false;
  String? _submittedSummary;

  final List _categories = const [
    'Makeup',
    'Hair',
    'Venues',
    'Haute Couture',
  ];

  final List _contactOptions = const [
    'WhatsApp',
    'Phone Call',
    'Email',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  void _prevSlide() {
    setState(() {
      _currentSlide =
          _currentSlide == 0 ? _storySteps.length - 1 : _currentSlide - 1;
    });
  }

  void _nextSlide() {
    setState(() {
      _currentSlide =
          _currentSlide == _storySteps.length - 1 ? 0 : _currentSlide + 1;
    });
  }

  Future<void> _pickEventDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now.add(const Duration(days: 30)),
      firstDate: now,
      lastDate: DateTime(now.year + 3),
    );
    if (picked != null) {
      final m = picked.month.toString().padLeft(2, '0');
      final d = picked.day.toString().padLeft(2, '0');
      _dateController.text = '${picked.year}-$m-$d';
    }
  }

  void _handleSubmit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (!_confirmTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please confirm the inquiry checkbox before sending.'),
        ),
      );
      return;
    }

    setState(() {
      final trialStatus = _includeTrial ? 'Yes' : 'No';
      _submittedSummary =
          'Thank you, ${_nameController.text.trim()}! Inquiry logged for ${_dateController.text.trim()} • Category: $_selectedCategory • Contact: $_preferredContact • Trial: $trialStatus.';
    });
  }

  InputDecoration _fieldDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Color(0xFFBBBBBB)),
      prefixIcon: Icon(icon, color: const Color(0xFFB56E03)),
      filled: true,
      fillColor: const Color(0xFF222222),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFF444444)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFFB56E03), width: 1.5),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final step = _storySteps[_currentSlide] as Map;

    return Container(
      color: const Color(0xFF121212),
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // --- ABOUT HERO PHOTO ---
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Container(
              height: 205,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: const Color(0xFFB56E03),
                  width: 1.1,
                ),
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    // غيّرها إلى lib/assets/about.png إذا عدّلت اسم المجلد
                    'lib/assests/about.png',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: const Color(0xFF191919),
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.auto_awesome,
                          color: Color(0xFFB56E03),
                          size: 36,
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
                          Color.fromRGBO(0, 0, 0, 0.15),
                          Color.fromRGBO(0, 0, 0, 0.70),
                        ],
                      ),
                    ),
                  ),
                  const Positioned(
                    left: 16,
                    right: 16,
                    bottom: 14,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'FARHETNA ATELIER',
                          style: TextStyle(
                            color: Color(0xFFB56E03),
                            fontSize: 11,
                            letterSpacing: 2.2,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Where Every Bridal Detail Comes Together',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 18),

          // --- STORY SECTION ---
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF191919),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFF3D3424)),
            ),
            child: Column(
              children: [
                Text(
                  step['year'].toString(),
                  style: const TextStyle(
                    fontSize: 12,
                    letterSpacing: 3.5,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  step['title'].toString(),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2.5,
                    color: Color(0xFFB56E03),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  step['subtitle'].toString(),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    fontStyle: FontStyle.italic,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  step['text'].toString(),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.65,
                    color: Color(0xFFE5E5E5),
                  ),
                ),
                const SizedBox(height: 22),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed: _prevSlide,
                      icon: const Icon(
                        Icons.arrow_back,
                        color: Color(0xFFB56E03),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Row(
                      children: List.generate(_storySteps.length, (i) {
                        final active = i == _currentSlide;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _currentSlide = i;
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            width: active ? 22 : 9,
                            height: 9,
                            decoration: BoxDecoration(
                              color: active
                                  ? const Color(0xFFB56E03)
                                  : Colors.white24,
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(width: 12),
                    IconButton(
                      onPressed: _nextSlide,
                      icon: const Icon(
                        Icons.arrow_forward,
                        color: Color(0xFFB56E03),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          // --- CONTACT DETAILS ---
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF191919),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFF3D3424)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Contact Us',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFB56E03),
                  ),
                ),
                SizedBox(height: 14),
                Text(
                  'Phone: 81260084',
                  style: TextStyle(fontSize: 15, color: Colors.white),
                ),
                SizedBox(height: 8),
                Text(
                  'Email: info@farhetna.com',
                  style: TextStyle(fontSize: 15, color: Colors.white),
                ),
                SizedBox(height: 8),
                Text(
                  'Location: Tripoli-Lebanon',
                  style: TextStyle(fontSize: 15, color: Colors.white),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          // --- INQUIRY FORM ---
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF191919),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFF3D3424)),
            ),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Send an Inquiry',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 14),

                  TextFormField(
                    controller: _nameController,
                    style: const TextStyle(color: Colors.white),
                    decoration: _fieldDecoration('Full Name', Icons.person),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter your name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),

                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    style: const TextStyle(color: Colors.white),
                    decoration: _fieldDecoration('Email Address', Icons.email),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter your email';
                      }
                      if (!value.contains('@')) {
                        return 'Please enter a valid email';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),

                  TextFormField(
                    controller: _dateController,
                    readOnly: true,
                    onTap: _pickEventDate,
                    style: const TextStyle(color: Colors.white),
                    decoration: _fieldDecoration(
                      'Event Date (YYYY-MM-DD)',
                      Icons.calendar_today,
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please choose an event date';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Category Selection
                  const Text(
                    'Service Category',
                    style: TextStyle(
                      color: Color(0xFFB56E03),
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _categories.map((cat) {
                      final label = cat.toString();
                      final isSelected = _selectedCategory == label;
                      return ChoiceChip(
                        label: Text(label),
                        selected: isSelected,
                        selectedColor: const Color(0xFFB56E03),
                        backgroundColor: const Color(0xFF222222),
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.black : Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                        onSelected: (_) {
                          setState(() {
                            _selectedCategory = label;
                          });
                        },
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 16),

                  // Preferred Contact Selection
                  const Text(
                    'Preferred Contact Method',
                    style: TextStyle(
                      color: Color(0xFFB56E03),
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _contactOptions.map((option) {
                      final label = option.toString();
                      final isSelected = _preferredContact == label;
                      return ChoiceChip(
                        label: Text(label),
                        selected: isSelected,
                        selectedColor: const Color(0xFFB56E03),
                        backgroundColor: const Color(0xFF222222),
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.black : Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                        onSelected: (_) {
                          setState(() {
                            _preferredContact = label;
                          });
                        },
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 12),

                  // Checkboxes
                  CheckboxListTile(
                    value: _includeTrial,
                    activeColor: const Color(0xFFB56E03),
                    checkColor: Colors.black,
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                    title: const Text(
                      'Include bridal trial or consultation',
                      style: TextStyle(color: Colors.white, fontSize: 13.5),
                    ),
                    onChanged: (val) {
                      setState(() {
                        _includeTrial = val ?? false;
                      });
                    },
                  ),
                  CheckboxListTile(
                    value: _confirmTerms,
                    activeColor: const Color(0xFFB56E03),
                    checkColor: Colors.black,
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                    title: const Text(
                      'I agree to be contacted regarding my inquiry',
                      style: TextStyle(color: Colors.white, fontSize: 13.5),
                    ),
                    onChanged: (val) {
                      setState(() {
                        _confirmTerms = val ?? false;
                      });
                    },
                  ),

                  const SizedBox(height: 14),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _handleSubmit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFB56E03),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text(
                        'SEND INQUIRY',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),

                  if (_submittedSummary != null) ...[
                    const SizedBox(height: 14),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF262118),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFFB56E03)),
                      ),
                      child: Text(
                        _submittedSummary!,
                        style: const TextStyle(color: Color(0xFFE7C888)),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}