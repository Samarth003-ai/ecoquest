import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../constants.dart';

class AddActionScreen extends StatefulWidget {
  const AddActionScreen({super.key});

  @override
  State<AddActionScreen> createState() => _AddActionScreenState();
}

class _AddActionScreenState extends State<AddActionScreen> {
  String? selectedAction;
  bool isLoading = false;

  final List<Map<String, dynamic>> actions = [
    {
      'id': 'cycling',
      'label': 'Cycled to Work',
      'icon': '🚴',
      'pts': 30,
      'desc': 'Zero emissions commute',
    },
    {
      'id': 'recycling',
      'label': 'Recycled Waste',
      'icon': '♻️',
      'pts': 20,
      'desc': 'Sorted and recycled',
    },
    {
      'id': 'planting',
      'label': 'Planted a Tree',
      'icon': '🌱',
      'pts': 50,
      'desc': 'Added green to earth',
    },
    {
      'id': 'power_saving',
      'label': 'Saved Energy',
      'icon': '💡',
      'pts': 15,
      'desc': 'Reduced electricity use',
    },
    {
      'id': 'veg_meal',
      'label': 'Ate Veg Meal',
      'icon': '🥗',
      'pts': 25,
      'desc': 'Low carbon food choice',
    },
    {
      'id': 'short_shower',
      'label': 'Short Shower',
      'icon': '🚿',
      'pts': 10,
      'desc': 'Saved water today',
    },
  ];
  Future<void> logAction() async {
    if (selectedAction == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select an action first')),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token') ?? '';

      final res = await http
          .post(
            Uri.parse('$baseUrl/action'),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
            body: jsonEncode({'actionType': selectedAction}),
          )
          .timeout(const Duration(seconds: 10));

      final data = jsonDecode(res.body);

      if (res.statusCode == 200) {
        final newlyUnlocked = List<String>.from(data['newlyUnlocked'] ?? []);

        if (mounted) {
          if (newlyUnlocked.isNotEmpty) {
            // 🏆 Badge celebration dialog
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (_) => AlertDialog(
                backgroundColor: const Color(0xFF0F2D1E),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 8),
                    const Text('🏆', style: TextStyle(fontSize: 64)),
                    const SizedBox(height: 12),
                    const Text(
                      'Badge Unlocked!',
                      style: TextStyle(
                        color: Color(0xFFFFC93C),
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '+${data['pointsEarned']} pts earned',
                      style: const TextStyle(
                        color: Color(0xFF2AFF7A),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(1.5),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFFC93C), Color(0xFFFF9500)],
                        ),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0F2D1E),
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: Column(
                          children: newlyUnlocked
                              .map(
                                (b) => Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 4,
                                  ),
                                  child: Text(
                                    b,
                                    style: const TextStyle(
                                      color: Color(0xFFD4F5E0),
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context); // close dialog
                          Navigator.pop(context); // go back to dashboard
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2AFF7A),
                          foregroundColor: const Color(0xFF0A1F14),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          'Awesome! 🎉',
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          } else {
            // Normal points snackbar
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Row(
                  children: [
                    const Text('🎉  ', style: TextStyle(fontSize: 18)),
                    Text(
                      '+${data['pointsEarned']} pts earned!  Total: ${data['totalPoints']}',
                      style: const TextStyle(
                        color: Color(0xFFD4F5E0),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                backgroundColor: const Color(0xFF0F2D1E),
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: const Color(0xFF2AFF7A).withOpacity(0.3),
                  ),
                ),
                margin: const EdgeInsets.all(16),
              ),
            );
            Navigator.pop(context);
          }
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(data['error'] ?? 'Failed to log action'),
              backgroundColor: const Color(0xFF0F2D1E),
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Connection error. Is the server running?'),
            backgroundColor: Color(0xFF0F2D1E),
          ),
        );
      }
    }

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final sel = selectedAction != null
        ? actions.firstWhere((a) => a['id'] == selectedAction)
        : null;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0A1F14), Color(0xFF0D3D26)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 12, 20, 0),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const Text(
                      'Log Eco Action',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                      ),
                    ),
                    const Spacer(),
                    const Text('⚡', style: TextStyle(fontSize: 24)),
                  ],
                ),
              ),

              const Padding(
                padding: EdgeInsets.fromLTRB(20, 4, 20, 0),
                child: Text(
                  'What eco-friendly thing did you do today?',
                  style: TextStyle(color: Color(0xFF6A9E7E), fontSize: 13),
                ),
              ),

              const SizedBox(height: 16),

              // Action Grid
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 10,
                          crossAxisSpacing: 10,
                          childAspectRatio: 1.3,
                        ),
                    itemCount: actions.length,
                    itemBuilder: (context, i) {
                      final a = actions[i];
                      final isSelected = selectedAction == a['id'];
                      return GestureDetector(
                        onTap: () =>
                            setState(() => selectedAction = a['id'] as String),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFF2AFF7A).withOpacity(0.1)
                                : const Color(0xFF0F2D1E),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: isSelected
                                  ? const Color(0xFF2AFF7A).withOpacity(0.6)
                                  : Colors.white.withOpacity(0.07),
                              width: isSelected ? 2 : 1,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                a['icon'] as String,
                                style: const TextStyle(fontSize: 30),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                a['label'] as String,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '+${a['pts']} pts',
                                style: const TextStyle(
                                  color: Color(0xFF2AFF7A),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),

              // Points preview + button
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                child: Column(
                  children: [
                    if (sel != null) ...[
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              const Color(0xFF2AFF7A).withOpacity(0.08),
                              const Color(0xFF00E5AA).withOpacity(0.04),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: const Color(0xFF2AFF7A).withOpacity(0.25),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              '🎉 You will earn  ',
                              style: TextStyle(
                                color: Color(0xFF6A9E7E),
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              '+${sel['pts']} pts',
                              style: const TextStyle(
                                color: Color(0xFF2AFF7A),
                                fontSize: 22,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: (selectedAction == null || isLoading)
                            ? null
                            : logAction,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2AFF7A),
                          foregroundColor: const Color(0xFF0A1F14),
                          disabledBackgroundColor: const Color(
                            0xFF2AFF7A,
                          ).withOpacity(0.25),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 0,
                        ),
                        child: isLoading
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  color: Color(0xFF0A1F14),
                                ),
                              )
                            : const Text(
                                'Log Action & Earn Points →',
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 16,
                                ),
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
    );
  }
}
