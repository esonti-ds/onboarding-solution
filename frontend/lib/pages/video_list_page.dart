import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/video_provider_simple.dart';
import '../widgets/video_card.dart';
import '../widgets/loading_widget.dart';
import '../widgets/error_widget.dart' as custom;
import 'video_player_page.dart';

class VideoListPage extends StatefulWidget {
  const VideoListPage({Key? key}) : super(key: key);

  @override
  State<VideoListPage> createState() => _VideoListPageState();
}

class _VideoListPageState extends State<VideoListPage> {
  @override
  void initState() {
    super.initState();
    // Load videos when page initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<VideoProvider>().loadVideos();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Video Streaming App'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<VideoProvider>().loadVideos();
            },
          ),
        ],
      ),
      body: Consumer<VideoProvider>(
        builder: (context, videoProvider, child) {
          switch (videoProvider.state) {
            case VideoListState.initial:
            case VideoListState.loading:
              return const LoadingWidget();
              
            case VideoListState.error:
              return custom.CustomErrorWidget(
                message: videoProvider.errorMessage,
                onRetry: () => videoProvider.loadVideos(),
              );
              
            case VideoListState.loaded:
              if (videoProvider.videos.isEmpty) {
                return const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.video_library_outlined, size: 64),
                      SizedBox(height: 16),
                      Text(
                        'No videos available',
                        style: TextStyle(fontSize: 18),
                      ),
                    ],
                  ),
                );
              }
              
              return _buildVideoGrid(videoProvider);
          }
        },
      ),
    );
  }

  Widget _buildVideoGrid(VideoProvider videoProvider) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Responsive grid columns
        int crossAxisCount;
        if (constraints.maxWidth > 1200) {
          crossAxisCount = 4;
        } else if (constraints.maxWidth > 800) {
          crossAxisCount = 3;
        } else if (constraints.maxWidth > 600) {
          crossAxisCount = 2;
        } else {
          crossAxisCount = 1;
        }

        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 16 / 12, // Adjust based on your card design
            ),
            itemCount: videoProvider.videos.length,
            itemBuilder: (context, index) {
              final video = videoProvider.videos[index];
              return VideoCard(
                video: video,
                onTap: () {
                  videoProvider.selectVideo(video);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => VideoPlayerPage(video: video),
                    ),
                  );
                },
              );
            },
          ),
        );
      },
    );
  }
}
