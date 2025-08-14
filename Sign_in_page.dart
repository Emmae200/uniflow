import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class SignInPage extends StatelessWidget {
  const SignInPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Color mintSurface = const Color(0xFFE9F7F1);
    final Color mintAccent = const Color(0xFF77D7B0);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          _CurvedHeader(
            height: 420,
            child: Image.network(
              'https://images.unsplash.com/photo-1523875194681-bedd468c58bf?q=80&w=1740&auto=format&fit=crop',
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
            ),
          ),
          SafeArea(
            child: Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.only(top: 8, right: 16),
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    'Skip',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: Colors.black87,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 120),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
                decoration: BoxDecoration(
                  color: mintSurface.withOpacity(0.92),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x33000000),
                      offset: Offset(0, 6),
                      blurRadius: 16,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'SIGN IN',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.2,
                        shadows: const [
                          Shadow(color: Colors.black26, offset: Offset(0, 1), blurRadius: 2),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    _SignInPillButton(
                      label: 'Sign in with Apple',
                      background: Colors.white.withOpacity(0.55),
                      foreground: Colors.black87,
                      leading: const Icon(CupertinoIcons.logo_apple, size: 22, color: Colors.black87),
                      onPressed: () {},
                    ),
                    const SizedBox(height: 12),
                    _SignInPillButton(
                      label: 'Sign in with Google',
                      background: Colors.white.withOpacity(0.55),
                      foreground: Colors.black87,
                      leading: const _GoogleGIcon(),
                      onPressed: () {},
                    ),
                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _Dot(color: Colors.black26),
                        _Dot(color: mintAccent, isActive: true),
                        _Dot(color: Colors.black26),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 44),
              child: Opacity(
                opacity: 0.8,
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: theme.textTheme.bodySmall?.copyWith(color: Colors.black54, height: 1.4),
                    children: const [
                      TextSpan(text: 'By using this app you agree to our '),
                      TextSpan(
                        text: 'Privacy Policy',
                        style: TextStyle(color: Colors.redAccent, decoration: TextDecoration.underline),
                      ),
                      TextSpan(text: ' and '),
                      TextSpan(
                        text: 'Terms and Conditions',
                        style: TextStyle(color: Colors.redAccent, decoration: TextDecoration.underline),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CurvedHeader extends StatelessWidget {
  const _CurvedHeader({required this.height, required this.child});

  final double height;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: _BigCurveClipper(),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: child,
      ),
    );
  }
}

class _BigCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final Path path = Path();
    path.lineTo(0, size.height * 0.78);
    path.quadraticBezierTo(
      size.width * 0.25,
      size.height * 0.88,
      size.width * 0.52,
      size.height * 0.86,
    );
    path.quadraticBezierTo(
      size.width * 0.85,
      size.height * 0.84,
      size.width,
      size.height * 0.62,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class _SignInPillButton extends StatelessWidget {
  const _SignInPillButton({
    required this.label,
    required this.leading,
    required this.onPressed,
    this.background = Colors.white,
    this.foreground = Colors.black,
  });

  final String label;
  final Widget leading;
  final VoidCallback onPressed;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          foregroundColor: foreground,
          backgroundColor: background,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            leading,
            const SizedBox(width: 12),
            Text(
              label,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.color, this.isActive = false});

  final Color color;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: isActive ? 10 : 8,
      height: isActive ? 10 : 8,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}

class _GoogleGIcon extends StatelessWidget {
  const _GoogleGIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 22,
      height: 22,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
      ),
      child: Stack(
        fit: StackFit.expand,
        children: const [
          Align(alignment: Alignment.centerRight, child: _ColorArc(color: Color(0xFF4285F4))),
          Align(alignment: Alignment.topCenter, child: _ColorArc(color: Color(0xFFEA4335))),
          Align(alignment: Alignment.centerLeft, child: _ColorArc(color: Color(0xFFFBBC05))),
          Align(alignment: Alignment.bottomCenter, child: _ColorArc(color: Color(0xFF34A853))),
        ],
      ),
    );
  }
}

class _ColorArc extends StatelessWidget {
  const _ColorArc({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        border: Border.all(color: color, width: 3),
        shape: BoxShape.circle,
      ),
    );
  }
}