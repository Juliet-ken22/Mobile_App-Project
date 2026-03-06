import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:go_router/go_router.dart';

// ── Theme Constants ──────────────────────────────────────────────────────────
const _kBg = Color(0xFF08090F);
const _kCardBg = Color(0xFF13141F);
const _kPurple = Color(0xFF5B4FE8);
const _kTextMuted = Color(0xFF8B8FA8);
const _kBorder = Color(0xFF2A2B3D);

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final TextEditingController _captionController = TextEditingController();
  final ImagePicker _picker = ImagePicker();

  File? _imageFile;
  bool _isPosting = false;

  final Map<String, _PlatformMeta> _platforms = {
    'Facebook': _PlatformMeta(
      icon: Icons.star_rounded,
      color: Color(0xFF1877F2),
      selected: true,
    ),
    'Instagram': _PlatformMeta(
      icon: Icons.camera_alt_rounded,
      color: Color(0xFFE1306C),
      selected: true,
    ),
    'TikTok': _PlatformMeta(
      icon: Icons.movie_filter_rounded,
      color: Colors.white,
      selected: false,
    ),
    'X': _PlatformMeta(
      icon: Icons.close_rounded,
      color: Colors.white,
      selected: false,
    ),
  };

  int get _selectedCount =>
      _platforms.values.where((p) => p.selected).length;

  Future<void> _pickImage() async {
    final XFile? file =
        await _picker.pickImage(source: ImageSource.gallery);
    if (!mounted) return;
    if (file != null) setState(() => _imageFile = File(file.path));
  }

  Future<void> _submitPost() async {
    if (_captionController.text.isEmpty && _imageFile == null) {
      _showSnack('Please add a caption or an image');
      return;
    }
    if (_selectedCount == 0) {
      _showSnack('Select at least one platform');
      return;
    }
    setState(() => _isPosting = true);
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() => _isPosting = false);
    final names = _platforms.entries
        .where((e) => e.value.selected)
        .map((e) => e.key)
        .join(', ');
    _showSnack('Scheduled to $names! 🚀', success: true);
    _captionController.clear();
    setState(() {
      _imageFile = null;
      for (final p in _platforms.values) {
        p.selected = false;
      }
    });
    if (!mounted) return;
    context.pop();
  }

  void _showSnack(String msg, {bool success = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: success ? _kPurple : _kCardBg,
        behavior: SnackBarBehavior.floating,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  @override
  void dispose() {
    _captionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBg,
      appBar: AppBar(
        backgroundColor: _kBg,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => context.pop(),
          child: Container(
            margin: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: _kCardBg,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: _kBorder),
            ),
            child: const Icon(Icons.arrow_back_rounded,
                color: Colors.white, size: 20),
          ),
        ),
        title: const Text(
          'Post Composer',
          style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: GestureDetector(
                onTap: () {},
                child: const Text(
                  'Drafts',
                  style: TextStyle(
                    color: _kPurple,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),

                  // POST TO PLATFORMS label
                  const Text(
                    'POST TO PLATFORMS',
                    style: TextStyle(
                      color: _kTextMuted,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Platform selector row
                  Row(
                    children: _platforms.entries.map((entry) {
                      final meta = entry.value;
                      return Padding(
                        padding: const EdgeInsets.only(right: 14),
                        child: GestureDetector(
                          onTap: () =>
                              setState(() => meta.selected = !meta.selected),
                          child: _PlatformSelector(
                            icon: meta.icon,
                            color: meta.color,
                            label: entry.key,
                            selected: meta.selected,
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 24),

                  // CAPTION label + counter
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'CAPTION',
                        style: TextStyle(
                          color: _kTextMuted,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1.5,
                        ),
                      ),
                      ValueListenableBuilder<TextEditingValue>(
                        valueListenable: _captionController,
                        builder: (_, val, __) => Text(
                          '${val.text.length} / 2200',
                          style: const TextStyle(
                              color: _kTextMuted, fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // Caption text area
                  Container(
                    decoration: BoxDecoration(
                      color: _kCardBg,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: _kBorder),
                    ),
                    child: Column(
                      children: [
                        TextField(
                          controller: _captionController,
                          maxLines: 6,
                          maxLength: 2200,
                          style: const TextStyle(
                              color: Colors.white, fontSize: 15, height: 1.5),
                          decoration: const InputDecoration(
                            hintText: "What's happening in Kampala?",
                            hintStyle:
                                TextStyle(color: _kTextMuted, fontSize: 15),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.all(16),
                            counterText: '',
                          ),
                        ),
                        // Toolbar row
                        Container(
                          decoration: BoxDecoration(
                            border: Border(
                                top: BorderSide(color: _kBorder, width: 1)),
                          ),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 10),
                          child: Row(
                            children: [
                              _ToolbarIcon(icon: Icons.alternate_email_rounded, onTap: () {}),
                              const SizedBox(width: 20),
                              _ToolbarIcon(icon: Icons.tag_rounded, onTap: () {}),
                              const SizedBox(width: 20),
                              _ToolbarIcon(icon: Icons.emoji_emotions_outlined, onTap: () {}),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Media area
                  if (_imageFile != null)
                    Stack(
                      alignment: Alignment.topRight,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.file(_imageFile!,
                              width: double.infinity,
                              height: 200,
                              fit: BoxFit.cover),
                        ),
                        GestureDetector(
                          onTap: () => setState(() => _imageFile = null),
                          child: Container(
                            margin: const EdgeInsets.all(8),
                            width: 28,
                            height: 28,
                            decoration: const BoxDecoration(
                              color: Colors.black54,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.close_rounded,
                                color: Colors.white, size: 16),
                          ),
                        ),
                      ],
                    )
                  else
                    GestureDetector(
                      onTap: _pickImage,
                      child: Container(
                        width: double.infinity,
                        height: 140,
                        decoration: BoxDecoration(
                          color: _kCardBg,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                              color: _kBorder,
                              style: BorderStyle.solid,
                              width: 1.5),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: _kPurple.withValues(alpha: 0.15),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.add_a_photo_rounded,
                                  color: _kPurple, size: 22),
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              'Add Images or Videos',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Drag and drop or tap to browse',
                              style: TextStyle(
                                  color: _kTextMuted, fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ),

                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),

          // Bottom sticky section
          Container(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            decoration: BoxDecoration(
              color: _kBg,
              border: Border(top: BorderSide(color: _kBorder, width: 1)),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  // Schedule Now button
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton.icon(
                      onPressed: _isPosting ? null : _submitPost,
                      icon: _isPosting
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                  color: Colors.white, strokeWidth: 2),
                            )
                          : const Icon(Icons.rocket_launch_rounded,
                              color: Colors.white, size: 20),
                      label: Text(
                        _isPosting ? 'Scheduling...' : 'Schedule Now',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _kPurple,
                        disabledBackgroundColor:
                            _kPurple.withValues(alpha: 0.5),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Best time to post hint
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: const TextStyle(
                          color: _kTextMuted, fontSize: 12, height: 1.5),
                      children: [
                        const TextSpan(
                          text: 'BEST TIME TO POST\n',
                          style: TextStyle(
                              color: _kPurple,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 1.0),
                        ),
                        TextSpan(
                          text: 'Post will be shared to $_selectedCount selected platform${_selectedCount == 1 ? '' : 's'}\n',
                        ),
                        const TextSpan(
                          text: 'Today, 7:30 PM ',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold),
                        ),
                        const TextSpan(
                          text: 'EAT (GMT+3)',
                          style: TextStyle(
                              color: _kTextMuted, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Platform Selector Widget ─────────────────────────────────────────────────
class _PlatformSelector extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final bool selected;

  const _PlatformSelector({
    required this.icon,
    required this.color,
    required this.label,
    required this.selected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 62,
              height: 62,
              decoration: BoxDecoration(
                color: selected
                    ? color.withValues(alpha: 0.15)
                    : _kCardBg,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: selected ? color : _kBorder,
                  width: selected ? 2 : 1,
                ),
              ),
              child: Icon(icon, color: selected ? color : _kTextMuted, size: 28),
            ),
            if (selected)
              Positioned(
                top: 4,
                right: 4,
                child: Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check_rounded,
                      color: Colors.white, size: 10),
                ),
              ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : _kTextMuted,
            fontSize: 11,
            fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}

// ── Toolbar Icon ─────────────────────────────────────────────────────────────
class _ToolbarIcon extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _ToolbarIcon({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Icon(icon, color: _kTextMuted, size: 20),
    );
  }
}

// ── Platform Meta ─────────────────────────────────────────────────────────────
class _PlatformMeta {
  final IconData icon;
  final Color color;
  bool selected;

  _PlatformMeta({
    required this.icon,
    required this.color,
    required this.selected,
  });
}