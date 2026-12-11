
import 'package:flutter/material.dart';
import 'main.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController urlController =
      TextEditingController();

  bool isValid = false;
  String status = 'Waiting for a link';

  void validateUrl() {
    final value = urlController.text.trim();
    final uri = Uri.tryParse(value);

    final valid = uri != null &&
        (uri.scheme == 'https' || uri.scheme == 'http') &&
        uri.host.isNotEmpty &&
        uri.host.contains('.') &&
        uri.userInfo.isEmpty;

    setState(() {
      isValid = valid;
      status = valid
          ? 'Link accepted! Ready for inspection.'
          : 'Please enter a valid HTTP or HTTPS URL.';
    });
  }

  @override
  void dispose() {
    urlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),

            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.play_circle_fill_rounded,
                    color: AppColors.primary,
                    size: 30,
                  ),
                ),
                const SizedBox(width: 12),
                const Text(
                  'VidLink',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Settings are in the bottom menu.',
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.notifications_none),
                ),
              ],
            ),

            const SizedBox(height: 42),

            const Text(
              'Your media.',
              style: TextStyle(
                fontSize: 35,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text(
              'Your control.',
              style: TextStyle(
                fontSize: 35,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              'Paste a supported media link to get started.',
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey.shade400,
              ),
            ),

            const SizedBox(height: 32),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: Colors.white10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.link, color: AppColors.primary),
                      SizedBox(width: 9),
                      Text(
                        'Enter media URL',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  TextField(
                    controller: urlController,
                    keyboardType: TextInputType.url,
                    onChanged: (_) {
                      setState(() {
                        isValid = false;
                        status = 'Waiting for a link';
                      });
                    },
                    decoration: InputDecoration(
                      hintText: 'https://example.com/video',
                      filled: true,
                      fillColor: AppColors.background,
                      prefixIcon: const Icon(
                        Icons.language,
                        color: Colors.grey,
                      ),
                      suffixIcon: IconButton(
                        onPressed: () {
                          urlController.clear();
                          setState(() {
                            isValid = false;
                            status = 'Waiting for a link';
                          });
                        },
                        icon: const Icon(Icons.close),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton.icon(
                      onPressed: validateUrl,
                      icon: const Icon(Icons.search),
                      label: const Text(
                        'Inspect link',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),

                  Row(
                    children: [
                      Icon(
                        isValid
                            ? Icons.check_circle
                            : Icons.info_outline,
                        color: isValid
                            ? AppColors.success
                            : Colors.grey,
                        size: 17,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          status,
                          style: TextStyle(
                            fontSize: 12,
                            color: isValid
                                ? AppColors.success
                                : Colors.grey,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            const Text(
              'Quick features',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            const FeatureCard(
              icon: Icons.video_library_outlined,
              title: 'Video downloads',
              subtitle: 'Manage supported video formats.',
            ),

            const FeatureCard(
              icon: Icons.music_note_outlined,
              title: 'Audio downloads',
              subtitle: 'Explore available audio formats.',
            ),

            const FeatureCard(
              icon: Icons.history,
              title: 'Download history',
              subtitle: 'Keep track of previous downloads.',
            ),

            const SizedBox(height: 24),

            Center(
              child: Text(
                'VIDLINK • VERSION 1.0',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 11,
                  letterSpacing: 2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
