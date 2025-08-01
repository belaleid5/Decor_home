import 'package:decor_app/features/mobile/special_offers/presentaion/widgets/special_offers_body.dart';
import 'package:flutter/material.dart';

class SpecialOffersScreen extends StatelessWidget {
  const SpecialOffersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: 
              SpecialOffersBody(),


      ),
    );
  }
}
