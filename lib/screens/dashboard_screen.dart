import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../constants.dart';
import 'add_action_screen.dart';
import 'chat_screen.dart';
import 'insights_screen.dart';
import 'login_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  Map<String, dynamic>? dashData;
  bool isLoading = true;
  String? error;
  String? nudgeMessage;
  bool loadingNudge = false;

  @override
  void initState() {
    super.initState();
    fetchDashboard();
  }

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  Future<void> fetchDashboard() async {
    setState(() {
      isLoading = true;
      error = null;
    });

    try {
      final token = await _getToken();

      final res = await http
          .get(
            Uri.parse('$baseUrl/dashboard'),
            headers: {'Authorization': 'Bearer $token'},
          )
          .timeout(const Duration(seconds: 10));

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        setState(() {
          dashData = data;
          isLoading = false;
        });

        // Fetch nudge if inactive for 1+ days
        final days = data['daysSinceLastAction'] ?? 0;
        if (days >= 1) {
          fetchNudge(days);
        }
      } else {
        setState(() {
          error = 'Failed to load dashboard';
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        error = 'Cannot connect to server';
        isLoading = false;
      });
    }
  }

  Future<void> fetchNudge(int days) async {
    setState(() => loadingNudge = true);
    try {
      final token = await _getToken();
      final res = await http
          .post(
            Uri.parse('$baseUrl/ai/nudge'),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
            body: jsonEncode({'daysSinceLastAction': days}),
          )
          .timeout(const Duration(seconds: 15));

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        setState(() {
          nudgeMessage = data['nudge'];
          loadingNudge = false;
        });
      }
    } catch (e) {
      setState(() => loadingNudge = false);
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    if (mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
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
          child: isLoading
              ? const Center(
                  child: CircularProgressIndicator(color: Color(0xFF2AFF7A)),
                )
              : error != null
              ? _buildError()
              : _buildContent(),
        ),
      ),
      floatingActionButton: isLoading || error != null
          ? null
          : FloatingActionButton.extended(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AddActionScreen()),
              ).then((_) => fetchDashboard()),
              backgroundColor: const Color(0xFF2AFF7A),
              foregroundColor: const Color(0xFF0A1F14),
              icon: const Icon(Icons.add),
              label: const Text(
                'Log Action',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
    );
  }

  Widget _buildError() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('⚠️', style: TextStyle(fontSize: 48)),
          const SizedBox(height: 12),
          Text(
            error!,
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: fetchDashboard,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2AFF7A),
              foregroundColor: const Color(0xFF0A1F14),
            ),
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    final points = dashData!['points'] ?? 0;
    final streak = dashData!['streak'] ?? 0;
    final totalActions = dashData!['totalActions'] ?? 0;
    final name = dashData!['name'] ?? 'Eco Warrior';
    final badges = List<String>.from(dashData!['badges'] ?? []);
    final recentActions = List<Map<String, dynamic>>.from(
      dashData!['recentActions'] ?? [],
    );

    return RefreshIndicator(
      onRefresh: fetchDashboard,
      color: const Color(0xFF2AFF7A),
      backgroundColor: const Color(0xFF0F2D1E),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header ──
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hey $name 👋',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                      ),
                    ),
                    const Text(
                      'Saving the world, one action at a time',
                      style: TextStyle(color: Color(0xFF6A9E7E), fontSize: 12),
                    ),
                  ],
                ),
                IconButton(
                  onPressed: logout,
                  icon: const Icon(
                    Icons.logout,
                    color: Color(0xFF6A9E7E),
                    size: 22,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            // ── AI Nudge (shows if inactive) ──
            if (nudgeMessage != null) ...[
              _buildNudgeCard(nudgeMessage!),
              const SizedBox(height: 14),
            ] else if (loadingNudge) ...[
              _buildNudgeLoading(),
              const SizedBox(height: 14),
            ],

            // ── Streak Card ──
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFFFF6B35).withOpacity(0.15),
                    const Color(0xFFFF6B35).withOpacity(0.03),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFFFF6B35).withOpacity(0.35),
                  width: 1.5,
                ),
              ),
              child: Row(
                children: [
                  const Text('🔥', style: TextStyle(fontSize: 32)),
                  const SizedBox(width: 14),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '$streak Day Streak!',
                        style: const TextStyle(
                          color: Color(0xFFFF6B35),
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const Text(
                        "Log daily to keep your streak alive 💪",
                        style: TextStyle(
                          color: Color(0xFF6A9E7E),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            // ── Points Card ──
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF2AFF7A).withOpacity(0.12),
                    const Color(0xFF00C87A).withOpacity(0.04),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFF2AFF7A).withOpacity(0.25),
                  width: 1.5,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'TOTAL POINTS',
                        style: TextStyle(
                          color: Color(0xFF6A9E7E),
                          fontSize: 11,
                          letterSpacing: 2,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '$points',
                        style: const TextStyle(
                          color: Color(0xFF2AFF7A),
                          fontSize: 48,
                          fontWeight: FontWeight.w900,
                          height: 1,
                        ),
                      ),
                      const Text(
                        'eco points',
                        style: TextStyle(
                          color: Color(0xFF6A9E7E),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFC93C).withOpacity(0.12),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: const Color(0xFFFFC93C).withOpacity(0.3),
                      ),
                    ),
                    child: Column(
                      children: [
                        const Text('⭐', style: TextStyle(fontSize: 20)),
                        const SizedBox(height: 2),
                        Text(
                          _getLevel(points),
                          style: const TextStyle(
                            color: Color(0xFFFFC93C),
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            // ── Stats Row ──
            Row(
              children: [
                Expanded(
                  child: _statCard('$totalActions', 'Actions Logged', '⚡'),
                ),
                const SizedBox(width: 12),
                Expanded(child: _statCard('$streak', 'Day Streak', '🔥')),
              ],
            ),

            const SizedBox(height: 16),

            // ── AI Features Row ──
            const Text(
              'AI FEATURES',
              style: TextStyle(
                color: Color(0xFF6A9E7E),
                fontSize: 11,
                letterSpacing: 2,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _aiFeatureCard(
                    icon: '🤖',
                    label: 'EcoBot Chat',
                    sub: 'Ask anything',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ChatScreen()),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _aiFeatureCard(
                    icon: '📊',
                    label: 'My Insights',
                    sub: 'AI analysis',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const InsightsScreen()),
                    ),
                  ),
                ),
              ],
            ),

            // ── Badges ──
            if (badges.isNotEmpty) ...[
              const SizedBox(height: 20),
              const Text(
                'YOUR BADGES',
                style: TextStyle(
                  color: Color(0xFF6A9E7E),
                  fontSize: 11,
                  letterSpacing: 2,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: badges
                    .map(
                      (b) => Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFC93C).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: const Color(0xFFFFC93C).withOpacity(0.35),
                          ),
                        ),
                        child: Text(
                          b,
                          style: const TextStyle(
                            color: Color(0xFFFFC93C),
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ],

            // ── Recent Actions ──
            if (recentActions.isNotEmpty) ...[
              const SizedBox(height: 20),
              const Text(
                'RECENT ACTIONS',
                style: TextStyle(
                  color: Color(0xFF6A9E7E),
                  fontSize: 11,
                  letterSpacing: 2,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              ...recentActions.map((a) => _recentActionTile(a)).toList(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildNudgeCard(String message) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF00C8FF).withOpacity(0.08),
            const Color(0xFF0077FF).withOpacity(0.04),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF00C8FF).withOpacity(0.25),
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          const Text('🤖', style: TextStyle(fontSize: 24)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                color: Color(0xFFD4F5E0),
                fontSize: 13,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNudgeLoading() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.03),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: const Row(
        children: [
          SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: Color(0xFF2AFF7A),
            ),
          ),
          SizedBox(width: 12),
          Text(
            'EcoBot is thinking...',
            style: TextStyle(color: Color(0xFF6A9E7E), fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _aiFeatureCard({
    required String icon,
    required String label,
    required String sub,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color(0xFF00C8FF).withOpacity(0.08),
              const Color(0xFF0077FF).withOpacity(0.03),
            ],
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color(0xFF00C8FF).withOpacity(0.2),
            width: 1.5,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(icon, style: const TextStyle(fontSize: 28)),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
            Text(
              sub,
              style: const TextStyle(color: Color(0xFF6A9E7E), fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statCard(String val, String label, String icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0F2D1E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.07)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(icon, style: const TextStyle(fontSize: 20)),
          const SizedBox(height: 8),
          Text(
            val,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            label,
            style: const TextStyle(color: Color(0xFF6A9E7E), fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _recentActionTile(Map<String, dynamic> action) {
    final actionIcons = {
      'cycling': '🚴',
      'recycling': '♻️',
      'planting': '🌱',
      'power_saving': '💡',
      'veg_meal': '🥗',
      'short_shower': '🚿',
    };
    final icon = actionIcons[action['actionType']] ?? '🌿';

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF0F2D1E),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Row(
        children: [
          Text(icon, style: const TextStyle(fontSize: 22)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              action['actionType']
                  .toString()
                  .replaceAll('_', ' ')
                  .toUpperCase(),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF2AFF7A).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '+${action['points']} pts',
              style: const TextStyle(
                color: Color(0xFF2AFF7A),
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getLevel(int points) {
    if (points < 100) return 'Seedling';
    if (points < 300) return 'Eco Beginner';
    if (points < 600) return 'Green Warrior';
    if (points < 1000) return 'Earth Guardian';
    return 'Planet Hero';
  }
}
