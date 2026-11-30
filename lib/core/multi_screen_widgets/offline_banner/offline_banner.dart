import 'package:flutter/material.dart';

import 'package:template/core/di/service_locator.dart';
import 'package:template/core/network/connectivity_probe.dart';
import 'package:template/core/theme/theme_x.dart';

/// Wrapped around the whole app once, in `MaterialApp.builder`.
class OfflineBanner extends StatefulWidget {
  final Widget child;

  const OfflineBanner({super.key, required this.child});

  @override
  State<OfflineBanner> createState() => _OfflineBannerState();
}

class _OfflineBannerState extends State<OfflineBanner> {
  late final ConnectivityProbe _probe = sl<ConnectivityProbe>();
  bool _online = true;

  @override
  void initState() {
    super.initState();
    _probe.isConnected.then((value) {
      if (mounted) setState(() => _online = value);
    });
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<bool>(
      stream: _probe.onStatusChange,
      builder: (context, snapshot) {
        final online = snapshot.data ?? _online;
        return Column(
          children: [
            AnimatedSize(
              duration: context.dimens.durationNormal,
              curve: Curves.easeOut,
              child: online ? const SizedBox.shrink() : const _OfflineBar(),
            ),
            Expanded(child: widget.child),
          ],
        );
      },
    );
  }
}

class _OfflineBar extends StatelessWidget {
  const _OfflineBar();

  @override
  Widget build(BuildContext context) {
    final dimens = context.dimens;
    final onStatus = context.colors.onStatus;

    return Material(
      color: context.colors.warning,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: dimens.md,
            vertical: dimens.sm,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.wifi_off_outlined,
                size: dimens.iconSm,
                color: onStatus,
              ),
              SizedBox(width: dimens.sm),
              Text(
                'You are offline',
                style: context.text.labelMedium?.copyWith(color: onStatus),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
