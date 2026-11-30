import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:template/core/config/app_config.dart';
import 'package:template/core/multi_screen_widgets/app_scaffold/app_scaffold.dart';
import 'package:template/core/theme/theme_x.dart';
import 'package:template/features/splash/presentation/bloc/splash_bloc.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    context.read<SplashBloc>().add(const SplashStarted());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashBloc, SplashState>(
      listenWhen: (p, c) => p.status != c.status,
      listener: (context, state) {
        final route = state.nextRoute;
        if (route != null) Navigator.pushReplacementNamed(context, route);
      },
      child: AppScaffold(
        showAppBar: false,
        body: Center(
          child: Text(AppConfig.appName, style: context.text.displaySmall),
        ),
      ),
    );
  }
}
