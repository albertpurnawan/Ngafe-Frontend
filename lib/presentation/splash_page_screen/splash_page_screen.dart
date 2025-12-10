import 'bloc/splash_page_bloc.dart';
import 'models/splash_page_model.dart';
import 'package:flutter/material.dart';
import 'package:ngafe/core/app_export.dart';

class SplashPageScreen extends StatelessWidget {
  const SplashPageScreen({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    return BlocProvider<SplashPageBloc>(
        create: (context) => SplashPageBloc(
            SplashPageState(splashPageModelObj: SplashPageModel()))
          ..add(SplashPageInitialEvent()),
        child: SplashPageScreen());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SplashPageBloc, SplashPageState>(
      builder: (context, state) {
        return SafeArea(
          child: Scaffold(
            extendBody: true,
            extendBodyBehindAppBar: true,
            body: Container(
              width: SizeUtils.width,
              height: SizeUtils.height,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    theme.colorScheme.primary.withOpacity(0.95),
                    theme.colorScheme.background,
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 180.h,
                      height: 180.h,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surface.withOpacity(0.15),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: theme.colorScheme.onBackground.withOpacity(0.08),
                            blurRadius: 24,
                            offset: Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Center(
                        child: CustomImageView(
                          imagePath: ImageConstant.imgAddAHeading1,
                          height: 120.h,
                          width: 120.h,
                        ),
                      ),
                    ),
                    SizedBox(height: 32.v),
                    Text(
                      'Ngafe',
                      style: theme.textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.onBackground,
                        letterSpacing: 2,
                      ),
                    ),
                    SizedBox(height: 12.v),
                    Text(
                      'Temukan & Nikmati Cafe Favoritmu',
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: theme.colorScheme.onBackground.withOpacity(0.7),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  /// Section Widget
  Widget _buildSplashPageTwo(BuildContext context) {
    return SizedBox(
        height: 354.v,
        width: 308.h,
        child: Stack(alignment: Alignment.center, children: [
          Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                  height: 300.adaptSize,
                  width: 300.adaptSize,
                  margin: EdgeInsets.only(bottom: 8.v),
                  decoration: BoxDecoration(
                      color: appTheme.blueGray100.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(150.h)))),
          CustomImageView(
              imagePath: ImageConstant.imgAddAHeading1,
              height: 354.v,
              width: 308.h,
              alignment: Alignment.center)
        ]));
  }
}
