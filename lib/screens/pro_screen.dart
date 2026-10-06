import 'package:flutter/material.dart';

import 'subscription_screen.dart';

/// The Pro tab uses the same verified Google Play subscription flow as Settings.
class ProScreen extends StatelessWidget {
  const ProScreen({super.key});

  @override
  Widget build(BuildContext context) => const SubscriptionScreen();
}
