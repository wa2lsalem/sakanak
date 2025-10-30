import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:percent_indicator/flutter_percent_indicator.dart';
import 'package:sakanak_app/core/api/dio_consumer.dart';
import 'package:sakanak_app/core/utils/app_colors.dart';
import 'package:sakanak_app/features/home/data/models/offer_request_model.dart';
import 'package:sakanak_app/features/home/data/repo/offer_repo.dart';
import 'package:sakanak_app/features/home/logic/cubit/offer_cubit.dart';
import 'package:sakanak_app/features/home/presentation/widgets/extra_space.dart';
import 'package:sakanak_app/features/home/presentation/widgets/how_connect.dart';
import 'package:sakanak_app/features/home/presentation/widgets/how_many_person.dart';
import 'package:sakanak_app/features/home/presentation/widgets/new_place.dart';
import 'package:sakanak_app/features/home/presentation/widgets/residence_widget.dart';
import 'package:sakanak_app/features/home/presentation/widgets/when_trasnefer.dart';
import 'package:sakanak_app/features/home/presentation/widgets/where_live.dart';
import 'package:sakanak_app/features/home/presentation/widgets/who_cost.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  OfferRequestModel holder = OfferRequestModel();

  final PageController controller = PageController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('مقارنة العروض'),

        leading: IconButton(
          onPressed: () {
            if (controller.page! > 0) {
              controller.previousPage(
                duration: Duration(milliseconds: 400),
                curve: Curves.easeOutCubic,
              );
            } else {
              Navigator.pop(context);
            }
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: BlocProvider(
          create: (context) => OfferCubit(
            repo: OfferRepo(api: DioConsumer(dio: Dio())),
          ),
          child: Column(
            children: [
              LinearPercentIndicator(progressColor: AppColors.primaryColor),
              Expanded(
                child: PageView(
                  controller: controller,
                  physics: NeverScrollableScrollPhysics(),
                  children: [
                    ResidenceScreen(controller: controller, holder: holder),
                    WhereLive(controller: controller, holder: holder),
                    ExtraSpace(controller: controller, holder: holder),
                    NewPlace(controller: controller, holder: holder),
                    HowManyPerson(controller: controller, holder: holder),
                    WhoCost(controller: controller, holder: holder),
                    WhenTrasnefer(controller: controller, holder: holder),
                    HowConnect(controller: controller, holder: holder),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
