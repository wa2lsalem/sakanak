// import 'package:flutter/material.dart';
// import 'package:sakanak_app/features/auth/presentation/login_screen.dart';

// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});

//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }

// // SingleTickerProviderStateMixin مطلوب علشان نوفر vsync للـ controller
// class _SplashScreenState extends State<SplashScreen>
//     with SingleTickerProviderStateMixin {
//   // المتغيرات بتاعة الأنيميشن
//   late final AnimationController _controller; // يتحكم في الوقت (0 -> 1)
//   late final Animation<double> _scaleAnimation; // للتحكم في التكبير/التصغير
//   late final Animation<Color?> _fgColorAnim; // لون الـ container (foreground)
//   late final Animation<Color?>
//   _bgColorAnim; // لون خلفية الـ Scaffold (background) - العكس

//   @override
//   void initState() {
//     super.initState();

//     // 1) نعمل controller — طول دورة الانيميشن 2 ثانية (تقدر تغيّرها)
//     _controller = AnimationController(
//       vsync: this, // مهم للأداء: يوقّف الأنيميشن لو الشاشة مش ظاهرة
//       duration: const Duration(seconds: 2),
//     )..repeat(reverse: true); // نعيد الانيميشن رايح جاي (forward + reverse)

//     // 2) نضيف CurvedAnimation عشان الحركة تبقى ناعمة مش خطية
//     final curved = CurvedAnimation(
//       parent: _controller,
//       curve: Curves.easeInOutCirc,
//     );

//     // 3) Tween للحجم: نكبر من 0.8 لـ 1.2 (يعني 80% -> 120%)
//     _scaleAnimation = Tween<double>(begin: 0.8, end: 1.2).animate(curved);

//     // 4) ColorTween للـ foreground (لون البلاكة/الشخبطة ورا النص)
//     //    - لما قيمة الأنيميشن 0 => اللون هيبقى white
//     //    - لما قيمة الأنيميشن 1 => اللون هيبقى lightGreenAccent (أخضر فاتح)
//     _fgColorAnim = ColorTween(
//       begin: Colors.white,
//       end: Colors.tealAccent[400], // الاختيار هنا أخضر فاتح
//     ).animate(curved);

//     // 5) ColorTween عكسه للـ background (علشان الخلفية تبقى عكس لون البلاكة)
//     //    - لما foreground أبيض -> background أخضر
//     //    - لما foreground أخضر -> background أبيض
//     _bgColorAnim = ColorTween(
//       begin: Colors.tealAccent[400],
//       end: Colors.white,
//     ).animate(curved);
//     Future.delayed(const Duration(seconds: 5), () {
//       Navigator.pushReplacement(
//         // ignore: use_build_context_synchronously
//         context,
//         MaterialPageRoute(builder: (context) => const LoginScreen()),
//       );
//     });
//   }

//   @override
//   void dispose() {
//     // مهم جدًا نفضّي الكنترولر لما الويجت يتشال من الذاكرة
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     // AnimatedBuilder بيراقب الـ _controller ويعيد بناء الـ UI عند كل فريم.
//     // بنستخدمه هنا عشان نقدر نغيّر لون الخلفية والـ container كل فريم.
//     return AnimatedBuilder(
//       animation: _controller,
//       builder: (context, child) {
//         // نحصل على ألوان الوقتية من الأنيميشن (قد تكون null في بعض الأحوال لذا نستخدم ??)
//         // final Color fgColor = _fgColorAnim.value ?? Colors.white;
//         final Color bgColor = _bgColorAnim.value ?? Colors.white;

//         return Scaffold(
//           // الخلفية بتتغير عكس لون البلاكة (بنستخدم _bgColorAnim)
//           backgroundColor: bgColor,
//           body: Center(
//             child: ScaleTransition(
//               scale: _scaleAnimation,
//               child: Container(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 12,
//                   vertical: 8,
//                 ),

//                 child: Image.asset('assets/logo.png'),
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
