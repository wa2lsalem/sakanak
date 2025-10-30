// import 'package:flutter/material.dart';
// import 'package:sakanak_app/core/utils/app_colors.dart';
// import 'package:sakanak_app/core/widgets/custom_button_widget.dart';
// import 'package:sakanak_app/core/widgets/custom_text_form_field.dart';

// // ===== OTP Fields Widget =====
// class OtpFields extends StatefulWidget {
//   final int length;
//   final void Function(String) onCompleted;

//   const OtpFields({super.key, this.length = 6, required this.onCompleted});

//   @override
//   State<OtpFields> createState() => _OtpFieldsState();
// }

// class _OtpFieldsState extends State<OtpFields> {
//   late List<TextEditingController> _controllers;
//   late List<FocusNode> _focusNodes;

//   @override
//   void initState() {
//     super.initState();
//     _controllers = List.generate(widget.length, (_) => TextEditingController());
//     _focusNodes = List.generate(widget.length, (_) => FocusNode());
//   }

//   // @override
//   // void dispose() {
//   //   for (var c in _controllers) c.dispose();
//   //   for (var f in _focusNodes) f.dispose();
//   //   super.dispose();
//   // }

//   void _onChanged(int index, String value) {
//     if (value.length == 1 && index < widget.length - 1) {
//       _focusNodes[index + 1].requestFocus();
//     }
//     if (value.isEmpty && index > 0) {
//       _focusNodes[index - 1].requestFocus();
//     }

//     String otp = _controllers.map((c) => c.text).join();
//     if (otp.length == widget.length) widget.onCompleted(otp);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: List.generate(widget.length, (index) {
//         return SizedBox(
//           width: 50,
//           child: TextField(
//             controller: _controllers[index],
//             focusNode: _focusNodes[index],
//             keyboardType: TextInputType.number,
//             textAlign: TextAlign.center,
//             maxLength: 1,
//             decoration: InputDecoration(
//               counterText: '',
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(8),
//                 borderSide: const BorderSide(color: Colors.grey),
//               ),
//               enabledBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(8),
//                 borderSide: const BorderSide(color: Colors.grey),
//               ),
//               focusedBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(8),
//                 borderSide: const BorderSide(
//                   color: AppColors.primaryColor,
//                   width: 2,
//                 ),
//               ),
//             ),
//             onChanged: (value) => _onChanged(index, value),
//           ),
//         );
//       }),
//     );
//   }
// }

// // ===== Reset Password Screen =====
// class ResetPasswordScreen extends StatefulWidget {
//   const ResetPasswordScreen({super.key});

//   @override
//   State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
// }

// class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
//   int currentStep = 1; // 1: بريد، 2: OTP، 3: كلمة المرور

//   // final _emailController = TextEditingController();
//   // final _passwordController = TextEditingController();
//   // final _confirmPasswordController = TextEditingController();

//   bool showPassword = false;
//   String otpCode = '';

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("إعادة تعيين كلمة المرور"),
//         centerTitle: true,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             // ======= Lines Indicator =======
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: List.generate(3, (index) {
//                 return Container(
//                   margin: const EdgeInsets.symmetric(horizontal: 6),
//                   width: 20,
//                   height: 4,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(2),
//                     color: currentStep == index + 1
//                         ? AppColors.primaryColor
//                         : AppColors.greyColor,
//                   ),
//                 );
//               }),
//             ),
//             const SizedBox(height: 20),
//             getStepWidget(),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget getStepWidget() {
//     switch (currentStep) {
//       case 1:
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               "يرجى إدخال البريد الإلكتروني المرتبط بحسابك، وسنقوم بإرسال رابط لإعادة تعيين كلمة المرور إلى بريدك الإلكتروني.",
//               style: TextStyle(color: Color(0xff000000)),
//             ),
//             const SizedBox(height: 16),
//             const Text("أدخل بريدك الإلكتروني"),
//             const SizedBox(height: 8),
//             CustomTextFormField(
//               hintText: "البريد الإلكتروني",
//               onChanged: (value) {},
//               suffixIcon: IconButton(
//                 onPressed: () {},
//                 icon: const Icon(Icons.email_outlined),
//               ),
//             ),
//             const SizedBox(height: 20),
//             CustomButtonWidget(
//               text: 'التالي',
//               color: AppColors.primaryColor,
//               ontap: () => setState(() => currentStep = 2),
//             ),
//           ],
//         );

//       case 2:
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               'تم إرسال رمز التحقق المكوّن من 6 أرقام إلى بريدك الإلكتروني. يرجى إدخال الرمز خلال الدقائق القادمة لإتمام عملية التحقق.',
//             ),
//             const SizedBox(height: 12),
//             const Text("أدخل الرمز المرسل إلى بريدك"),
//             const SizedBox(height: 16),
//             OtpFields(
//               length: 6,
//               onCompleted: (value) {
//                 otpCode = value;
//               },
//             ),
//             const SizedBox(height: 20),
//             CustomButtonWidget(
//               text: 'التالي',
//               color: AppColors.primaryColor,
//               ontap: () => setState(() => currentStep = 3),
//             ),
//           ],
//         );

//       case 3:
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               'يرجى إدخال كلمة مرور جديدة لحسابك. احرص على اختيار كلمة مرور قوية تحتوي على أحرف كبيرة وصغيرة، أرقام، ورموز.',
//             ),
//             const SizedBox(height: 12),
//             const Text("أدخل كلمة المرور الجديدة"),
//             const SizedBox(height: 16),
//             CustomTextFormField(
//               hintText: "كلمة المرور الجديدة",
//               obscureText: !showPassword,
//               suffixIcon: IconButton(
//                 icon: Icon(
//                   showPassword ? Icons.visibility_off : Icons.visibility,
//                   color: Colors.grey,
//                 ),
//                 onPressed: () {
//                   setState(() {
//                     showPassword = !showPassword;
//                   });
//                 },
//               ),
//               onChanged: (value) {},
//             ),
//             const SizedBox(height: 16),
//             CustomTextFormField(
//               hintText: "أعد إدخال كلمة المرور الجديدة",
//               obscureText: !showPassword,
//               suffixIcon: IconButton(
//                 icon: Icon(
//                   showPassword ? Icons.visibility_off : Icons.visibility,
//                   color: Colors.grey,
//                 ),
//                 onPressed: () {
//                   setState(() {
//                     showPassword = !showPassword;
//                   });
//                 },
//               ),
//               onChanged: (value) {},
//             ),
//             const SizedBox(height: 20),
//             CustomButtonWidget(
//               text: 'تأكيد',
//               color: AppColors.primaryColor,
//               ontap: () {
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(
//                     content: Text("تم إعادة تعيين كلمة المرور بنجاح"),
//                   ),
//                 );
//                 setState(() => currentStep = 1);
//               },
//             ),
//           ],
//         );

//       default:
//         return Container();
//     }
//   }
// }
