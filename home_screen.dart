
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'main.dart';
import 'link_inspection_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController urlController = TextEditingController();

  bool isValid = false;
  String status = 'Enter a Valid link';
  String? _clipboardUrl;

  Future<void> checkClipboard() async {
    try {
      final data = await Clipboard.getData(Clipboard.kTextPlain);

      if (!mounted || data?.text == null) return;

      final copiedText = data!.text!.trim();
      final uri = Uri.tryParse(copiedText);

      final valid = uri != null &&
          (uri.scheme == 'http' || uri.scheme == 'https') &&
          uri.host.contains('.') &&
          uri.userInfo.isEmpty;

      if (valid) {
        setState(() {
          _clipboardUrl = copiedText;
        });
      }
    } catch (e) {
      debugPrint('Clipboard check failed: $e');
    }
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      checkClipboard();
    });
  }

  void validateUrl() {
    final value = urlController.text.trim();
    final uri = Uri.tryParse(value);

    final valid = uri != null &&
        (uri.scheme == 'https' || uri.scheme == 'http') &&
        uri.host.isNotEmpty &&
        uri.host.contains('.') &&
        uri.userInfo.isEmpty;

    if (!valid) {
      setState(() {
        isValid = false;
        status = 'Please enter a valid HTTP or HTTPS URL.';
      });
      return;
    }

    setState(() {
      isValid = true;
      status = 'Link accepted! Opening inspection...';
    });

    AppStateScope.of(context).addHistory(value);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => LinkInspectionScreen(url: value),
      ),
    );
  }

  Widget clipboardPrompt() {
    if (_clipboardUrl == null) {
      return const SizedBox.shrink();
    }

    return Container(
      margin: const EdgeInsets.only(top: 18),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.45),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.content_paste_rounded,
                color: AppColors.primary,
              ),
              const SizedBox(width: 9),
              const Expanded(
                child: Text(
                  'Copied link detected',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
              IconButton(
                visualDensity: VisualDensity.compact,
                onPressed: () {
                  setState(() {
                    _clipboardUrl = null;
                  });
                },
                icon: const Icon(Icons.close, size: 19),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text(
            _clipboardUrl!,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.secondaryText,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    urlController.text = _clipboardUrl!;
                    validateUrl();

                    setState(() {
                      _clipboardUrl = null;
                    });
                  },
                  child: const Text('Use this link'),
                ),
              ),
              const SizedBox(width: 10),
              TextButton(
                onPressed: () {
                  setState(() {
                    _clipboardUrl = null;
                  });
                },
                child: const Text('Dismiss'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _sectionLabel(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          subtitle,
          style: const TextStyle(
            fontSize: 13,
            color: AppColors.secondaryText,
          ),
        ),
      ],
    );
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
        padding: const EdgeInsets.fromLTRB(22, 18, 22, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER
            Row(
              children: [
                Container(
                  height: 46,
                  width: 46,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Icon(
                    Icons.play_arrow_rounded,
                    color: Colors.white,
                    size: 32,
                  ),
                ),
                const SizedBox(width: 12),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'VIDLINK',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 2,
                      ),
                    ),
                    Text(
                      'MEDIA MANAGER',
                      style: TextStyle(
                        fontSize: 9,
                        letterSpacing: 2,
                        color: AppColors.secondaryText,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: IconButton(
                    tooltip: 'Settings',
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Settings are in the bottom menu.',
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.tune_rounded),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 42),

            // HERO SECTION
            const Text(
              'YOUR MEDIA.',
              style: TextStyle(
                fontSize: 34,
                height: 1.15,
                fontWeight: FontWeight.w900,
                letterSpacing: -1,
              ),
            ),
            const Text(
              'YOUR CONTROL.',
              style: TextStyle(
                fontSize: 34,
                height: 1.15,
                fontWeight: FontWeight.w900,
                letterSpacing: -1,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 13),
            const Text(
              'One place to inspect and manage your media links.',
              style: TextStyle(
                fontSize: 14,
                height: 1.5,
                color: AppColors.secondaryText,
              ),
            ),

            const SizedBox(height: 30),

            // URL INSPECTION CARD
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(23),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.07),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        height: 38,
                        width: 38,
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.13),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.link_rounded,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(width: 11),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Inspect a link',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'Paste your media URL below',
                            style: TextStyle(
                              fontSize: 11,
                              color: AppColors.secondaryText,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 22),

                  TextField(
                    controller: urlController,
                    keyboardType: TextInputType.url,
                    textInputAction: TextInputAction.go,
                    onSubmitted: (_) => validateUrl(),
                    onChanged: (_) {
                      setState(() {
                        isValid = false;
                        status = 'Waiting for a link';
                      });
                    },
                    decoration: InputDecoration(
                      hintText: ' www,link.com',
                      hintStyle: const TextStyle(
                        color: Colors.white38,
                        fontSize: 13,
                      ),
                      filled: true,
                      fillColor: AppColors.background,
                      prefixIcon: const Icon(
                        Icons.language_rounded,
                        color: AppColors.secondaryText,
                      ),
                      suffixIcon: IconButton(
                        onPressed: () {
                          urlController.clear();
                          setState(() {
                            isValid = false;
                            status = 'Waiting for a link';
                          });
                        },
                        icon: const Icon(Icons.close_rounded),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 18,
                        horizontal: 15,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 17),

                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton.icon(
                      onPressed: validateUrl,
                      icon: const Icon(Icons.manage_search_rounded),
                      label: const Text(
                        'Inspect link',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    padding: const EdgeInsets.all(11),
                    decoration: BoxDecoration(
                      color: isValid
                          ? AppColors.success.withValues(alpha: 0.08)
                          : Colors.white.withValues(alpha: 0.035),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          isValid
                              ? Icons.check_circle_rounded
                              : Icons.info_outline_rounded,
                          color: isValid
                              ? AppColors.success
                              : AppColors.secondaryText,
                          size: 17,
                        ),
                        const SizedBox(width: 9),
                        Expanded(
                          child: Text(
                            status,
                            style: TextStyle(
                              fontSize: 11,
                              color: isValid
                                  ? AppColors.success
                                  : AppColors.secondaryText,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // CLIPBOARD PROMPT
            clipboardPrompt(),

            const SizedBox(height: 34),

            // QUICK FEATURES
            _sectionLabel(
              'Hii From VidLink',
              'Everything you wanna download, All in one place.',
            ),

            const SizedBox(height: 16),

            const FeatureCard(
              icon: Icons.video_library_outlined,
              title: 'Video downloads',
              subtitle: 'Manage supported video formats.',
            ),

            const FeatureCard(
              icon: Icons.music_note_rounded,
              title: 'Audio downloads',
              subtitle: 'Explore available audio formats.',
            ),

            const FeatureCard(
              icon: Icons.history_rounded,
              title: 'Download history',
              subtitle: 'Keep track of previous downloads.',
            ),

            const SizedBox(height: 28),

            Center(
              child: Column(
                children: [
                  Container(
                    height: 3,
                    width: 35,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'VIDLINK  •  VERSION 1.0',
                    style: TextStyle(
                      color: AppColors.secondaryText,
                      fontSize: 10,
                      letterSpacing: 2,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
