import 'dart:ui' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:arun_portfolio/data/portfolio_data.dart';
import 'package:arun_portfolio/main.dart';
import 'package:arun_portfolio/widgets/common/mouse_pointer_overlay.dart';
import 'package:arun_portfolio/widgets/common/moving_highlight.dart';
import 'package:arun_portfolio/widgets/common/portfolio_primitives.dart';
import 'package:arun_portfolio/widgets/common/scroll_reveal.dart';
import 'package:arun_portfolio/widgets/sections/contact_section.dart';
import 'package:arun_portfolio/widgets/sections/hero_section.dart';
import 'package:arun_portfolio/widgets/sections/showcase_section.dart';

void main() {
  testWidgets('Portfolio SPA renders desktop layout and navigation',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('ARUN K'), findsOneWidget);
    expect(find.byType(FlutterLogo), findsNWidgets(2));
    expect(find.textContaining('Built with Flutter 3.47.9'), findsNWidgets(2));
    expect(find.text('Hire Me'), findsOneWidget);
    expect(find.text('ABOUT'), findsOneWidget);
    expect(find.text('CONTACT'), findsWidgets);
    expect(find.text('Flutter Experience'), findsOneWidget);
    expect(find.text('MVVM'), findsOneWidget);
    expect(find.text('SQLite'), findsOneWidget);
    expect(find.text('Hive'), findsOneWidget);
    expect(find.text('Crashlytics'), findsOneWidget);
    expect(find.text('QR Scanner'), findsOneWidget);
    expect(find.text('Deep Linking'), findsOneWidget);
    expect(PortfolioLinks.gmailAppUrl(), startsWith('googlegmail:///co?'));
    expect(
      PortfolioLinks.gmailAndroidIntentUrl(),
      allOf(
        contains('package=com.google.android.gm'),
        contains('S.browser_fallback_url='),
      ),
    );
    expect(find.text('Objective-C'), findsOneWidget);
    expect(find.text('4+ Years'), findsOneWidget);
    expect(find.text('Freelance Flutter Developer'), findsOneWidget);
    expect(find.text('Angular'), findsOneWidget);
    expect(find.text('VS Code'), findsOneWidget);
    expect(find.text('Raspberry Pi'), findsOneWidget);
    expect(find.text('App Store ↗'), findsNWidgets(2));
    expect(find.text('Google Play ↗'), findsNWidgets(3));
    expect(find.text('Website ↗'), findsNothing);
    expect(find.text('AmmaBhoj'), findsNWidgets(2));
    expect(find.text('Location Services'), findsNWidgets(2));
    expect(find.text('Custom Widgets'), findsNWidgets(2));
    expect(find.text('Offline & Secure'), findsNWidgets(2));
    expect(find.text('Encryption'), findsNWidgets(2));
    expect(find.byType(StoreScreenshotCard), findsNWidgets(8));
    expect(find.byType(HeroSection), findsOneWidget);
    expect(find.byType(HeroFlutterBackdrop), findsOneWidget);
    expect(find.byType(MovingHighlight), findsWidgets);
    expect(find.byType(MovingGradientText), findsOneWidget);
    expect(find.text('PRODUCT & UI\nDESIGNER'), findsOneWidget);
    expect(find.byType(ResumeDownloadButton), findsOneWidget);
    expect(find.text('PDF'), findsOneWidget);
    expect(find.text('Contact via Gmail ↗'), findsOneWidget);
    expect(find.text('Open Mail App ↗'), findsOneWidget);
  });

  testWidgets('Portfolio SPA adapts to narrow mobile layout',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(430, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byIcon(Icons.menu), findsOneWidget);
    expect(find.text('ABOUT'), findsNothing);
  });

  testWidgets('Education grids align full-width with equal row heights',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(milliseconds: 100));

    final btechCard = tester.getRect(
      find.ancestor(
        of: find.text('B.Tech in Computer Science and Engineering'),
        matching: find.byType(GlassCard),
      ).first,
    );
    final diplomaCard = tester.getRect(
      find.ancestor(
        of: find.text('Diploma in Computer Engineering'),
        matching: find.byType(GlassCard),
      ).first,
    );
    expect(btechCard.height, equals(diplomaCard.height));
    expect(btechCard.width, closeTo(diplomaCard.width, 0.5));
    expect(btechCard.width, greaterThan(500));

    final certCard = tester.getRect(
      find.ancestor(
        of: find.text('Certifications'),
        matching: find.byType(GlassCard),
      ).first,
    );
    final langCard = tester.getRect(
      find.ancestor(
        of: find.text('Languages'),
        matching: find.byType(GlassCard),
      ).first,
    );
    expect(certCard.height, equals(langCard.height));
    expect(certCard.width, closeTo(langCard.width, 0.5));
    expect(certCard.width, greaterThan(340));
  });

  testWidgets('Tapping character keeps Hi speech bubble text',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Hi, I’m Arun! 👋'), findsOneWidget);
    await tester.tap(find.byType(TiltCharacter));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Hi, I’m Arun! 👋'), findsOneWidget);

    // Advance past the speech auto-hide timer to avoid pending timer assertions.
    await tester.pump(const Duration(seconds: 2));
  });

  testWidgets('MousePointerOverlay tracks mouse hover and click ripples',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(milliseconds: 50));

    expect(find.byType(MousePointerOverlay), findsOneWidget);

    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await gesture.addPointer(location: const Offset(200, 200));
    addTearDown(gesture.removePointer);

    await gesture.moveTo(const Offset(420, 320));
    await tester.pump(const Duration(milliseconds: 100));

    await gesture.down(const Offset(420, 320));
    await tester.pump(const Duration(milliseconds: 50));
    await gesture.up();
    await tester.pump(const Duration(milliseconds: 600));

    // Verify hovering a hero highlight card triggers its cursor highlight cleanly.
    await tester.pump(const Duration(milliseconds: 2500));
    final heroCardCenter = tester.getCenter(find.text('PRODUCT & UI\nDESIGNER'));
    await gesture.moveTo(heroCardCenter);
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.byIcon(Icons.arrow_forward_rounded), findsWidgets);
  });

  testWidgets('Hero entrance and ScrollReveal animate sections into view',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const PortfolioApp());
    // Finish HeroSection staggered entrance (2400ms) and trigger initial visibility check.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 2500));

    final contactRevealFinder = find.ancestor(
      of: find.byType(ContactSection),
      matching: find.byType(ScrollReveal),
    );
    expect(contactRevealFinder, findsOneWidget);

    // Off-screen ContactSection starts hidden until scrolled into view.
    final beforeOpacity = tester.widget<Opacity>(
      find.descendant(of: contactRevealFinder, matching: find.byType(Opacity)).first,
    );
    expect(beforeOpacity.opacity, equals(0.0));

    final scrollView = tester.widget<SingleChildScrollView>(
      find.byWidgetPredicate(
        (w) =>
            w is SingleChildScrollView &&
            w.scrollDirection == Axis.vertical &&
            w.controller != null,
      ),
    );
    scrollView.controller!.jumpTo(scrollView.controller!.position.maxScrollExtent);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    final midOpacity = tester.widget<Opacity>(
      find.descendant(of: contactRevealFinder, matching: find.byType(Opacity)).first,
    );
    expect(midOpacity.opacity, greaterThan(0.0));
    expect(midOpacity.opacity, lessThan(1.0));

    await tester.pump(const Duration(milliseconds: 800));

    final afterOpacity = tester.widget<Opacity>(
      find.descendant(of: contactRevealFinder, matching: find.byType(Opacity)).first,
    );
    expect(afterOpacity.opacity, equals(1.0));
  });

  testWidgets('MovingGradientText animates continuously and responds to hover',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(milliseconds: 2500));

    final gradientTextFinder = find.byType(MovingGradientText);
    expect(gradientTextFinder, findsOneWidget);

    final rect = tester.getRect(gradientTextFinder);
    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await gesture.addPointer(location: rect.centerLeft);
    addTearDown(gesture.removePointer);

    await gesture.moveTo(rect.center);
    await tester.pump(const Duration(milliseconds: 300));
    await gesture.moveTo(rect.centerRight);
    await tester.pump(const Duration(milliseconds: 300));

    expect(tester.takeException(), isNull);
  });

  testWidgets('Back-to-top button appears on scroll and returns to top on tap',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(milliseconds: 2500));

    final scrollView = tester.widget<SingleChildScrollView>(
      find.byWidgetPredicate(
        (w) =>
            w is SingleChildScrollView &&
            w.scrollDirection == Axis.vertical &&
            w.controller != null,
      ),
    );
    scrollView.controller!.jumpTo(scrollView.controller!.position.maxScrollExtent);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    final backToTop = find.byTooltip('Back to top');
    expect(backToTop, findsOneWidget);

    await tester.tap(backToTop);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 700));
    expect(scrollView.controller!.offset, closeTo(0.0, 1.0));
  });
}
