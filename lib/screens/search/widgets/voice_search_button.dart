import 'package:flutter/material.dart';

class VoiceSearchButton extends StatelessWidget {
  final VoidCallback onPressed;

  const VoiceSearchButton({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      heroTag: "voice_search",
      onPressed: onPressed,
      child: const Icon(Icons.mic),
    );
  }
}
