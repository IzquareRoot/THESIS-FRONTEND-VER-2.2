import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import '../api_client.dart';
import '../models.dart';
import '../widgets/receipt_card.dart';
import '../neon_glass_widget.dart';

final apiProvider = Provider<ApiClient>((ref) => ApiClient());

class UploadPage extends ConsumerStatefulWidget {
  const UploadPage({super.key});
  @override
  ConsumerState<UploadPage> createState() => _UploadPageState();
}

class _UploadPageState extends ConsumerState<UploadPage> {
  final _picker = ImagePicker();
  UploadResult? result;
  bool loading = false;
  String? error;
  String? selectedLabel;

  Future<void> _pick(ImageSource source) async {
    setState(() {
      loading = true;
      error = null;
      result = null;
    });
    try {
      final picked = await _picker.pickImage(
        source: source,
        imageQuality: 82,
        maxWidth: 1600,
        maxHeight: 1600,
      );
      if (picked == null) {
        setState(() => loading = false);
        return;
      }
      final f = File(picked.path);
      final file = await http.MultipartFile.fromPath('file', picked.path,
          filename: picked.name);
      final api = ref.read(apiProvider);
      final res = await api.uploadReceipt(file);
      setState(() {
        result = res;
        selectedLabel = res.category;
      });
    } catch (e) {
      setState(() {
        error = e.toString();
      });
    } finally {
      setState(() {
        loading = false;
      });
    }
  }

  Future<void> _saveCorrection() async {
    if (result == null || selectedLabel == null) return;
    try {
      setState(() => loading = true);
      final api = ref.read(apiProvider);

      await api.updateReceipt(id: result!.id, category: selectedLabel);
      await api.sendFeedback(text: result!.text, trueLabel: selectedLabel!);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Saved and sent feedback.')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    // NO Scaffold or AppBar!
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
            colors: [Color(0xFF24243E), Color(0xFF16181E)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight),
      ),
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: NeonGlassCard(
          radius: 27,
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Custom header row instead of AppBar
              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: Row(
                  children: [
                    const Text('Upload Receipt',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 22,
                            color: Colors.white,
                            shadows: [
                              Shadow(
                                blurRadius: 12,
                                color: Colors.purpleAccent,
                                offset: Offset(1, 2),
                              )
                            ])),
                    const Spacer(),
                  ],
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed:
                          loading ? null : () => _pick(ImageSource.camera),
                      icon: Icon(Icons.photo_camera,
                          size: 26, color: Colors.white),
                      label: const Text('Camera'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        backgroundColor: Colors.deepPurpleAccent,
                        shadowColor: Colors.purpleAccent.withOpacity(0.5),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16)),
                        textStyle: const TextStyle(
                            fontSize: 19, fontWeight: FontWeight.w600),
                        elevation: 10,
                      ),
                    ),
                  ),
                  const SizedBox(width: 18),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed:
                          loading ? null : () => _pick(ImageSource.gallery),
                      icon: Icon(Icons.photo_library,
                          size: 26, color: Colors.cyanAccent),
                      label: const Text('Gallery'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16)),
                        textStyle: const TextStyle(
                            fontSize: 19, fontWeight: FontWeight.w600),
                        side: BorderSide(color: Colors.cyanAccent, width: 2.5),
                        foregroundColor: Colors.cyanAccent,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              if (loading)
                LinearProgressIndicator(
                  color: Colors.purpleAccent,
                  backgroundColor: Colors.purple.withOpacity(0.12),
                  minHeight: 6,
                ),
              if (error != null)
                Text(error!,
                    style: TextStyle(
                        color: cs.error, fontWeight: FontWeight.bold)),
              if (result != null)
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.only(top: 6, bottom: 6),
                    children: [
                      ReceiptCard(
                        res: result!,
                        selectedCategory: selectedLabel,
                        onCategoryChanged: (v) =>
                            setState(() => selectedLabel = v),
                      ),
                      const SizedBox(height: 18),
                      FilledButton.icon(
                        onPressed: loading ? null : _saveCorrection,
                        icon: const Icon(Icons.check_circle_outline_rounded,
                            color: Colors.white),
                        label: const Text('Save Correction / Confirm'),
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.cyan[700],
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          textStyle: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 18),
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
