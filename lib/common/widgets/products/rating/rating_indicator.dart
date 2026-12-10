import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../utils/constants/colors.dart';

class EasyRatingBarIndicator extends StatelessWidget {
  const EasyRatingBarIndicator({
    super.key,
    required this.rating,
  });

  final double rating;

  @override
  Widget build(BuildContext context) {
    return RatingBar(
      itemCount: 5,
      initialRating: rating,
      itemSize: 20,
      onRatingUpdate: null,
      items: RatingItems(
        full: const Icon(Iconsax.star, color: EasyRColors.primary),
        half: const Icon(Iconsax.star, color: EasyRColors.primary),
        empty: const Icon(Iconsax.star, color: EasyRColors.grey),
      ),
    );
  }
} 