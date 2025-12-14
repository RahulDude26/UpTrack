import 'package:flutter/material.dart';
import 'package:chewie/chewie.dart';
import 'package:video_player/video_player.dart';
import 'diet.dart';

class RecipeDetailPage extends StatefulWidget {
  final Recipe recipe;

  const RecipeDetailPage({super.key, required this.recipe});

  @override
  State<RecipeDetailPage> createState() => _RecipeDetailPageState();
}

class _RecipeDetailPageState extends State<RecipeDetailPage> {
  late VideoPlayerController _videoController;
  ChewieController? _chewieController;

  @override
  void initState() {
    super.initState();

    // Convert Google Drive share link to direct download URL
    final videoUrl = _convertDriveLink(widget.recipe.videoUrl);

    _videoController = VideoPlayerController.network(videoUrl)
      ..initialize().then((_) {
        _videoController.setVolume(0.0);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          setState(() {
            _chewieController = ChewieController(
              videoPlayerController: _videoController,
              autoPlay: false,
              looping: false,
              allowMuting: false, // Prevent user from unmuting
              allowPlaybackSpeedChanging: false,
              materialProgressColors: ChewieProgressColors(
                playedColor: Colors.blue,
                handleColor: Colors.blueAccent,
                backgroundColor: Colors.grey,
                bufferedColor: Colors.lightBlue,
              ),
              placeholder: const Center(
                child: CircularProgressIndicator(
                  color: Color(0xFFFF8A00),
                ),
              ),
            );
          });
        });
      });
  }

  @override
  void dispose() {
    _chewieController?.dispose();
    _videoController.dispose();
    super.dispose();
  }

  String _convertDriveLink(String url) {
    if (url.contains("drive.google.com")) {
      final idRegExp = RegExp(r'/d/([a-zA-Z0-9_-]+)');
      final match = idRegExp.firstMatch(url);
      if (match != null && match.groupCount >= 1) {
        final id = match.group(1);
        return "https://drive.google.com/uc?export=download&id=$id";
      }
    }
    return url;
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.recipe;

    return Scaffold(
      backgroundColor: const Color(0xff0F0F0F),
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      r.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Recipe image
                    ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: Image.asset(
                        r.image,
                        height: 220,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Nutrient Boxes (Protein, Carbs, Fat)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _nutrientBox("Protein", r.protein, Colors.white),
                        _nutrientBox("Carbs", r.carbs, Colors.white),
                        _nutrientBox("Fat", r.fat, Colors.white),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Ingredients
                    const Text(
                      "Ingredients",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ...r.ingredients.map(
                          (ing) => Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Text(
                          "• $ing",
                          style: const TextStyle(color: Colors.white70, fontSize: 16),
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Preparation steps
                    const Text(
                      "Preparation",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ...r.steps.asMap().entries.map(
                          (e) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Text(
                          "${e.key + 1}. ${e.value}",
                          style: const TextStyle(color: Colors.white70, fontSize: 16),
                        ),
                      ),
                    ),

                    if (widget.recipe.videoUrl.isNotEmpty) ...[
                      const SizedBox(height: 24),
                      const Text(
                        "Watch & follow",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),

                      _chewieController != null &&
                          _chewieController!
                              .videoPlayerController
                              .value
                              .isInitialized
                          ? AspectRatio(
                        aspectRatio: _chewieController!
                            .videoPlayerController
                            .value
                            .aspectRatio,
                        child: Chewie(controller: _chewieController!),
                      )
                          : const SizedBox(
                        height: 220,
                        child: Center(
                          child: CircularProgressIndicator(
                            color: Color(0xFFFF8A00),
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Nutrient Box Widget
  Widget _nutrientBox(String label, String value, Color color) {
    return Container(
      width: 90,
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xff2A2A2A),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ],
      ),
    );
  }
}