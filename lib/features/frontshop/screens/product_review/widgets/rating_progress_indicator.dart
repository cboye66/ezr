import 'package:easyriz/features/frontshop/screens/product_review/widgets/progress_indicator_and_rating.dart';
import 'package:flutter/material.dart';

class EasyROverallProductRating extends StatelessWidget {
  const EasyROverallProductRating({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
            flex: 3,
            child: Text(
              '4.1',
              style: Theme.of(context).textTheme.displayLarge,
            )),
        const Expanded(
          flex: 7,
          child: Column(
            children: [
              EasyRRatingProgressIndicator(
                text: '5',
                value: 0.8,
              ),
              EasyRRatingProgressIndicator(
                text: '4',
                value: 0.6,
              ),
              EasyRRatingProgressIndicator(
                text: '3',
                value: 0.4,
              ),
              EasyRRatingProgressIndicator(
                text: '2',
                value: 0.3,
              ),
              EasyRRatingProgressIndicator(
                text: '1',
                value: 0.1,
              ),
    
            ],
          ),
        )
      ],
    );
  }
}

