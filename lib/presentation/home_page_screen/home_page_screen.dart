import '../home_page_screen/widgets/recentorders_item_widget.dart';
import 'bloc/home_page_bloc.dart';
import 'models/home_page_model.dart';
import 'models/recentorders_item_model.dart';
import 'package:flutter/material.dart';
import 'package:ngafe/core/app_export.dart';
import 'package:ngafe/presentation/wishlist_page_one_page/wishlist_page_one_page.dart';
import 'package:ngafe/widgets/app_bar/appbar_subtitle.dart';
import 'package:ngafe/widgets/app_bar/custom_app_bar.dart';
import 'package:ngafe/widgets/custom_bottom_bar.dart';
import 'package:ngafe/widgets/custom_search_view.dart';

// ignore_for_file: must_be_immutable
class HomePageScreen extends StatelessWidget {
  HomePageScreen({Key? key}) : super(key: key);

  GlobalKey<NavigatorState> navigatorKey = GlobalKey();

  static Widget builder(BuildContext context) {
    return BlocProvider<HomePageBloc>(
        create: (context) =>
            HomePageBloc(HomePageState(homePageModelObj: HomePageModel()))
              ..add(HomePageInitialEvent()),
        child: HomePageScreen());
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: theme.colorScheme.background,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: theme.colorScheme.background,
          leading: Padding(
            padding: EdgeInsets.only(left: 16.h),
            child: CustomImageView(
              imagePath: ImageConstant.imgAddAHeading1,
              width: 32.h,
              height: 32.h,
            ),
          ),
          title: Text(
            'Ngafe',
            style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          actions: [
            IconButton(
              icon: Icon(Icons.person_outline, color: theme.colorScheme.primary),
              onPressed: () => onTapView(context),
            ),
            SizedBox(width: 8.h),
          ],
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 8.v),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search Bar
              CustomSearchView(
                hintText: 'Cari cafe, menu, lokasi...'.tr,
                prefix: Icon(Icons.search, color: theme.colorScheme.primary),
                contentPadding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 12.v),
                borderDecoration: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24.h),
                  borderSide: BorderSide(color: theme.colorScheme.primary.withOpacity(0.2)),
                ),
                fillColor: theme.colorScheme.surface.withOpacity(0.12),
              ),
              SizedBox(height: 24.v),
              // Terakhir Dilihat
              Text('Terakhir Dilihat', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              SizedBox(height: 12.v),
              SizedBox(
                height: 220.v,
                child: BlocSelector<HomePageBloc, HomePageState, HomePageModel?>(
                  selector: (state) => state.homePageModelObj,
                  builder: (context, homePageModelObj) {
                    final items = homePageModelObj?.recentordersItemList ?? [];
                    return ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: items.length,
                      separatorBuilder: (_, __) => SizedBox(width: 16.h),
                      itemBuilder: (context, index) {
                        final model = items[index];
                        return GestureDetector(
                          onTap: () {
                            // Navigasi ke detail cafe
                            NavigatorService.pushNamed(AppRoutes.detailPageTabContainerScreen);
                          },
                          child: RecentordersItemWidget(model),
                        );
                      },
                    );
                  },
                ),
              ),
              SizedBox(height: 32.v),
              // Rekomendasi/Populer
              Text('Rekomendasi untukmu', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              SizedBox(height: 12.v),
              BlocSelector<HomePageBloc, HomePageState, HomePageModel?>(
                selector: (state) => state.homePageModelObj,
                builder: (context, homePageModelObj) {
                  final items = homePageModelObj?.recentordersItemList ?? [];
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 16.v,
                      crossAxisSpacing: 16.h,
                      childAspectRatio: 0.75,
                    ),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final model = items[index];
                      return GestureDetector(
                        onTap: () {
                          // Navigasi ke detail cafe
                          NavigatorService.pushNamed(AppRoutes.detailPageTabContainerScreen);
                        },
                        child: RecentordersItemWidget(model),
                      );
                    },
                  );
                },
              ),
              SizedBox(height: 32.v),
              // Tambah Cafe
              Center(
                child: GestureDetector(
                  onTap: () => onTapTxtTambahkandisini(context),
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'Ingin menambahkan cafe baru? ',
                          style: theme.textTheme.bodyLarge,
                        ),
                        TextSpan(
                          text: 'Tambah di sini',
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 24.v),
            ],
          ),
        ),
        bottomNavigationBar: CustomBottomBar(onChanged: (BottomBarEnum type) {
          Navigator.pushNamed(navigatorKey.currentContext!, getCurrentRoute(type));
        }),
      ),
    );
  }

  /// Section Widget
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
        title: AppbarSubtitle(
            text: "lbl_bars".tr, margin: EdgeInsets.only(left: 21.h)),
        actions: [
          GestureDetector(
              onTap: () {
                onTapView(context);
              },
              child: Container(
                  height: 36.adaptSize,
                  width: 36.adaptSize,
                  margin:
                      EdgeInsets.symmetric(horizontal: 15.h, vertical: 10.v),
                  decoration: BoxDecoration(
                      color: appTheme.blueGray100,
                      borderRadius: BorderRadius.circular(18.h))))
        ]);
  }

  /// Section Widget
  Widget _buildRecentOrders(BuildContext context) {
    return BlocSelector<HomePageBloc, HomePageState, HomePageModel?>(
        selector: (state) => state.homePageModelObj,
        builder: (context, homePageModelObj) {
          return GridView.builder(
              shrinkWrap: true,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  mainAxisExtent: 194.v,
                  crossAxisCount: 2,
                  mainAxisSpacing: 23.h,
                  crossAxisSpacing: 23.h),
              physics: NeverScrollableScrollPhysics(),
              itemCount: homePageModelObj?.recentordersItemList.length ?? 0,
              itemBuilder: (context, index) {
                RecentordersItemModel model =
                    homePageModelObj?.recentordersItemList[index] ??
                        RecentordersItemModel();
                return RecentordersItemWidget(model);
              });
        });
  }

  /// Section Widget
  Widget _buildUserProfile(BuildContext context) {
    return Padding(
        padding: EdgeInsets.only(left: 11.h, right: 29.h),
        child: Row(children: [
          Text("msg_ingin_menambahkan".tr,
              textAlign: TextAlign.center,
              style: CustomTextStyles.bodyMedium15),
          GestureDetector(
              onTap: () {
                onTapTxtTambahkandisini(context);
              },
              child: Padding(
                  padding: EdgeInsets.only(left: 3.h),
                  child: RichText(
                      text: TextSpan(children: [
                        TextSpan(
                            text: "lbl_t".tr,
                            style: CustomTextStyles.bodyMediumffff0000),
                        TextSpan(
                            text: "lbl_ambahkan_disini".tr,
                            style: CustomTextStyles.bodyMediumffff0000)
                      ]),
                      textAlign: TextAlign.center)))
        ]));
  }

  /// Section Widget
  Widget _buildBottomBar(BuildContext context) {
    return CustomBottomBar(onChanged: (BottomBarEnum type) {
      Navigator.pushNamed(navigatorKey.currentContext!, getCurrentRoute(type));
    });
  }

  ///Handling route based on bottom click actions
  String getCurrentRoute(BottomBarEnum type) {
    switch (type) {
      case BottomBarEnum.Favoriteprimary:
        return "/";
      case BottomBarEnum.Home:
        return AppRoutes.wishlistPageOnePage;
      case BottomBarEnum.Starblack900:
        return "/";
      default:
        return "/";
    }
  }

  ///Handling page based on route
  Widget getCurrentPage(
    BuildContext context,
    String currentRoute,
  ) {
    switch (currentRoute) {
      case AppRoutes.wishlistPageOnePage:
        return WishlistPageOnePage.builder(context);
      default:
        return DefaultWidget();
    }
  }

  /// Navigates to the profilePopupScreen when the action is triggered.
  onTapView(BuildContext context) {
    NavigatorService.pushNamed(
      AppRoutes.profilePopupScreen,
    );
  }

  /// Navigates to the addCafePageScreen when the action is triggered.
  onTapTxtTambahkandisini(BuildContext context) {
    NavigatorService.pushNamed(
      AppRoutes.addCafePageScreen,
    );
  }

  /// Navigates to the wishlistPageScreen when the action is triggered.
  onTapTxtHeart(BuildContext context) {
    NavigatorService.pushNamed(
      AppRoutes.wishlistPageScreen,
    );
  }

  /// Navigates to the favoritPageScreen when the action is triggered.
  onTapTxtStar(BuildContext context) {
    NavigatorService.pushNamed(
      AppRoutes.favoritPageScreen,
    );
  }
}
