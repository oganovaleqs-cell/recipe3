import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/favorites_provider.dart';

class FavoriteButton extends StatefulWidget {
  final int recipeId;
  final Color inactiveColor;
  final Color? backgroundColor;
  final double iconSize;

  const FavoriteButton({
    super.key,
    required this.recipeId,
    this.inactiveColor = Colors.white,
    this.backgroundColor,
    this.iconSize = 22,
  });

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton> {
  double _scale = 1.0;

  Future<void> _handleTap() async {
    setState(() => _scale = 1.32);
    context.read<FavoritesProvider>().toggle(widget.recipeId);
    await Future<void>.delayed(const Duration(milliseconds: 140));
    if (mounted) {
      setState(() => _scale = 1.0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isFav = context.select<FavoritesProvider, bool>(
      (provider) => provider.isFavorite(widget.recipeId),
    );

    return AnimatedScale(
      scale: _scale,
      duration: const Duration(milliseconds: 140),
      curve: Curves.easeOutBack,
      child: Material(
        color: widget.backgroundColor ?? Colors.black.withValues(alpha: 0.35),
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: _handleTap,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: isFav ? Colors.redAccent : widget.inactiveColor,
              size: widget.iconSize,
            ),
          ),
        ),
      ),
    );
  }
}
