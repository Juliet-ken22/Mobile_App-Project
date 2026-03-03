import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'dart:io';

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

  // Scheduling
  bool _isScheduled = false;
  DateTime? _scheduledDate;
  TimeOfDay? _scheduledTime;

  final Map<String, bool> _selectedPlatforms = {
    "Facebook": false,
    "Instagram": false,
    "TikTok": false,
    "X": false,
    "YouTube": false,
  };

  final Map<String, IconData> _platformIcons = {
    "Facebook": Icons.facebook,
    "Instagram": Icons.camera_alt,
    "TikTok": Icons.music_note,
    "X": Icons.close,
    "YouTube": Icons.play_circle_outline,
  };

  // Pick date
  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(hours: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      helpText: "Select Post Date",
    );

    if (picked != null) {
      setState(() => _scheduledDate = picked);
      // Auto open time picker after date selected
      await _pickTime();
    }
  }

  // Pick time
  Future<void> _pickTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      helpText: "Select Post Time",
    );

    if (picked != null) {
      setState(() => _scheduledTime = picked);
    }
  }

  // Get formatted schedule string
  String get _formattedSchedule {
    if (_scheduledDate == null || _scheduledTime == null) {
      return "Tap to set date & time";
    }

    final date = DateFormat('EEE, MMM d yyyy').format(_scheduledDate!);
    final time = _scheduledTime!.format(context);
    return "$date at $time";
  }

  // Check if schedule is fully set
  bool get _scheduleIsSet =>
      _scheduledDate != null && _scheduledTime != null;

  void _showImageSourceSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Add Photo",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _imageSourceOption(
                  icon: Icons.photo_library_outlined,
                  label: "Gallery",
                  onTap: () {
                    Navigator.pop(context);
                    _pickImage(ImageSource.gallery);
                  },
                ),
                _imageSourceOption(
                  icon: Icons.camera_alt_outlined,
                  label: "Camera",
                  onTap: () {
                    Navigator.pop(context);
                    _pickImage(ImageSource.camera);
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _imageSourceOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          CircleAvatar(
            radius: 32,
            backgroundColor: Colors.blue.shade50,
            child: Icon(icon, size: 30, color: Colors.blue),
          ),
          const SizedBox(height: 8),
          Text(label),
        ],
      ),
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    final XFile? pickedFile = await _picker.pickImage(
      source: source,
      imageQuality: 80,
    );
    if (!mounted) return;
    if (pickedFile != null) {
      setState(() => _imageFile = File(pickedFile.path));
    }
  }

  Future<void> _submitPost() async {
    if (_captionController.text.isEmpty && _imageFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please add a caption or an image")),
      );
      return;
    }

    final selected =
        _selectedPlatforms.entries.where((e) => e.value).toList();
    if (selected.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Select at least one platform")),
      );
      return;
    }

    // Check schedule is set if scheduling is toggled on
    if (_isScheduled && !_scheduleIsSet) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please set a date and time for scheduling")),
      );
      return;
    }

    setState(() => _isPosting = true);
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() => _isPosting = false);

    final platforms = selected.map((e) => e.key).join(', ');

    final message = _isScheduled
        ? "⏰ Scheduled for $_formattedSchedule on $platforms"
        : "✅ Posted to $platforms";

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: _isScheduled ? Colors.blue : Colors.green,
        duration: const Duration(seconds: 4),
      ),
    );

    // Reset form
    _captionController.clear();
    setState(() {
      _imageFile = null;
      _isScheduled = false;
      _scheduledDate = null;
      _scheduledTime = null;
      _selectedPlatforms.updateAll((key, value) => false);
    });

    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _captionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Create Post"),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: TextButton(
              onPressed: _isPosting ? null : _submitPost,
              child: _isPosting
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(
                      _isScheduled ? "Schedule" : "Post",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Profile Row
            Row(
              children: const [
                CircleAvatar(
                  radius: 22,
                  child: Icon(Icons.person),
                ),
                SizedBox(width: 12),
                Text(
                  "Creator Name",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Caption
            TextField(
              controller: _captionController,
              maxLines: 5,
              maxLength: 500,
              decoration: const InputDecoration(
                hintText: "What's on your mind?",
                border: InputBorder.none,
                counterText: "",
              ),
              style: const TextStyle(fontSize: 17),
              onChanged: (_) => setState(() {}),
            ),

            // Character counter
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                "${_captionController.text.length}/500",
                style: TextStyle(
                  color: _captionController.text.length > 450
                      ? Colors.red
                      : Colors.grey,
                  fontSize: 12,
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Image Preview
            if (_imageFile != null) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Stack(
                  alignment: Alignment.topRight,
                  children: [
                    Image.file(
                      _imageFile!,
                      width: double.infinity,
                      height: 220,
                      fit: BoxFit.cover,
                    ),
                    GestureDetector(
                      onTap: () => setState(() => _imageFile = null),
                      child: Container(
                        margin: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(
                          color: Colors.black54,
                          shape: BoxShape.circle,
                        ),
                        padding: const EdgeInsets.all(4),
                        child: const Icon(
                          Icons.close,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
            ],

            // Add Photo Button
            OutlinedButton.icon(
              onPressed: _showImageSourceSheet,
              icon: const Icon(Icons.add_photo_alternate_outlined),
              label: Text(
                  _imageFile == null ? "Add Photo" : "Change Photo"),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                    horizontal: 20, vertical: 12),
              ),
            ),

            const Divider(height: 40),

            // ── SCHEDULING SECTION ──
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Schedule Post",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Switch(
                  value: _isScheduled,
                  onChanged: (val) {
                    setState(() {
                      _isScheduled = val;
                      // Clear schedule if toggled off
                      if (!val) {
                        _scheduledDate = null;
                        _scheduledTime = null;
                      }
                    });
                  },
                ),
              ],
            ),

            // Date & Time Picker (shows only when scheduling is ON)
            if (_isScheduled) ...[
              const SizedBox(height: 8),
              GestureDetector(
                onTap: _pickDate,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: _scheduleIsSet
                          ? Colors.blue
                          : Colors.grey.shade300,
                    ),
                    borderRadius: BorderRadius.circular(12),
                    color: _scheduleIsSet
                        ? Colors.blue.shade50
                        : Colors.grey.shade50,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.schedule,
                        color:
                            _scheduleIsSet ? Colors.blue : Colors.grey,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _formattedSchedule,
                          style: TextStyle(
                            color: _scheduleIsSet
                                ? Colors.blue.shade700
                                : Colors.grey,
                            fontWeight: _scheduleIsSet
                                ? FontWeight.w600
                                : FontWeight.normal,
                          ),
                        ),
                      ),
                      if (_scheduleIsSet)
                        GestureDetector(
                          onTap: () => setState(() {
                            _scheduledDate = null;
                            _scheduledTime = null;
                          }),
                          child: const Icon(
                            Icons.close,
                            size: 18,
                            color: Colors.grey,
                          ),
                        ),
                    ],
                  ),
                ),
              ),

              // Quick schedule buttons
              const SizedBox(height: 12),
              const Text(
                "Quick Schedule:",
                style: TextStyle(color: Colors.grey, fontSize: 13),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  _quickScheduleChip("In 1 hour",
                      Duration(hours: 1)),
                  _quickScheduleChip("Tomorrow 9am",
                      Duration(days: 1)),
                  _quickScheduleChip("In 3 days",
                      Duration(days: 3)),
                  _quickScheduleChip("Next week",
                      Duration(days: 7)),
                ],
              ),
            ],

            const Divider(height: 40),

            // Platform Selection
            const Text(
              "Post to:",
              style: TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 10),

            ..._selectedPlatforms.keys.map((platform) {
              return CheckboxListTile(
                title: Text(platform),
                secondary: Icon(_platformIcons[platform]),
                value: _selectedPlatforms[platform],
                onChanged: (val) {
                  setState(() => _selectedPlatforms[platform] = val!);
                },
                contentPadding: EdgeInsets.zero,
              );
            }),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // Quick schedule chip builder
  Widget _quickScheduleChip(String label, Duration offset) {
    final target = DateTime.now().add(offset);
    // For "Tomorrow 9am" fix the time
    final adjustedTarget = label == "Tomorrow 9am"
        ? DateTime(target.year, target.month, target.day, 9, 0)
        : target;

    return ActionChip(
      label: Text(label, style: const TextStyle(fontSize: 12)),
      backgroundColor: Colors.blue.shade50,
      onPressed: () {
        setState(() {
          _scheduledDate = adjustedTarget;
          _scheduledTime = TimeOfDay(
            hour: adjustedTarget.hour,
            minute: adjustedTarget.minute,
          );
        });
      },
    );
  }
}
