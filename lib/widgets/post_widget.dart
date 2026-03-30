import 'package:flutter/material.dart';
import '../models/post_model.dart';

class PostWidget extends StatefulWidget {
  final PostModel post;

  const PostWidget({super.key, required this.post});

  @override
  State<PostWidget> createState() => _PostWidgetState();
}

class _PostWidgetState extends State<PostWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _heartController;
  late Animation<double> _heartAnimation;

  @override
  void initState() {
    super.initState();
    _heartController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
    );
    _heartAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.35), weight: 1),
      TweenSequenceItem(tween: Tween(begin: 1.35, end: 1.0), weight: 1),
    ]).animate(
      CurvedAnimation(parent: _heartController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _heartController.dispose();
    super.dispose();
  }

  void _toggleLike() {
    setState(() {
      widget.post.isLiked = !widget.post.isLiked;
    });
    if (widget.post.isLiked) {
      _heartController.forward(from: 0.0);
    }
  }

  void _toggleSave() {
    setState(() {
      widget.post.isSaved = !widget.post.isSaved;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundImage: NetworkImage(widget.post.profileImageUrl),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  widget.post.username,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: textColor,
                  ),
                ),
              ),
              IconButton(
                icon: Icon(Icons.more_vert, color: textColor),
                onPressed: () {},
              ),
            ],
          ),
        ),

        // Image
        GestureDetector(
          onDoubleTap: _toggleLike,
          child: Image.network(
            widget.post.postImageUrl,
            width: double.infinity,
            height: 420,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Container(
                height: 420,
                color: isDark ? Colors.grey[900] : Colors.grey[200],
                child: const Center(child: CircularProgressIndicator()),
              );
            },
          ),
        ),

        // Actions
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            children: [
              ScaleTransition(
                scale: _heartAnimation,
                child: IconButton(
                  icon: Icon(
                    widget.post.isLiked ? Icons.favorite : Icons.favorite_border,
                    color: widget.post.isLiked ? Colors.red : textColor,
                    size: 28,
                  ),
                  onPressed: _toggleLike,
                ),
              ),
              IconButton(
                icon: Icon(Icons.chat_bubble_outline, color: textColor, size: 26),
                onPressed: () {},
              ),
              IconButton(
                icon: Icon(Icons.send_outlined, color: textColor, size: 26),
                onPressed: () {},
              ),
              const Spacer(),
              IconButton(
                icon: Icon(
                  widget.post.isSaved ? Icons.bookmark : Icons.bookmark_border,
                  color: textColor,
                  size: 26,
                ),
                onPressed: _toggleSave,
              ),
            ],
          ),
        ),

        // Likes
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            '${widget.post.isLiked ? widget.post.likesCount + 1 : widget.post.likesCount} likes',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: textColor,
            ),
          ),
        ),
        const SizedBox(height: 6),

        // Caption
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: '${widget.post.username} ',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: textColor,
                    fontSize: 14,
                  ),
                ),
                TextSpan(
                  text: widget.post.caption,
                  style: TextStyle(color: textColor, fontSize: 14),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 6),

        // Comments preview
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            widget.post.commentsPreview,
            style: TextStyle(
              color: isDark ? Colors.grey[400] : Colors.grey[700],
              fontSize: 13,
            ),
          ),
        ),
        const SizedBox(height: 16),

        Divider(
          height: 1,
          color: isDark ? Colors.grey[850] : Colors.grey[200],
        ),
      ],
    );
  }
}