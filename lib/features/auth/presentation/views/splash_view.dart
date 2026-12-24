// lib/features/auth/presentation/views/splash_view.dart
import 'package:go_router/go_router.dart';
import 'package:kira/core/config/configrations.dart';
import 'package:kira/core/di/di.dart';
import 'package:kira/core/network/token_service.dart';
import 'package:material_ui/material_ui.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});
  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    _decide();
  }

  Future<void> _decide() async {
    final status = await getIt<TokenService>().checkSession();
    if (!mounted) return;
    context.goNamed(
      status == SessionStatus.authenticated
          ? AppRoutesNames.home
          : AppRoutesNames.login,
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: /* لوجو KIRA من assets/logo */ CircularProgressIndicator(),
      ),
    );
  }
}
