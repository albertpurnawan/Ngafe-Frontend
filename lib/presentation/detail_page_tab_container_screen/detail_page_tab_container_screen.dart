import 'bloc/detail_page_tab_container_bloc.dart';
import 'models/detail_page_tab_container_model.dart';
import 'package:flutter/material.dart';
import 'package:ngafe/core/app_export.dart';
import 'package:ngafe/presentation/detail_page_one_page/detail_page_one_page.dart';
import 'package:ngafe/presentation/wishlist_page_one_page/wishlist_page_one_page.dart';
import 'package:ngafe/widgets/app_bar/appbar_title.dart';
import 'package:ngafe/widgets/app_bar/custom_app_bar.dart';
import 'package:ngafe/widgets/custom_bottom_bar.dart';

class DetailPageTabContainerScreen extends StatefulWidget {
  const DetailPageTabContainerScreen({Key? key})
      : super(
          key: key,
        );

  @override
  DetailPageTabContainerScreenState createState() =>
      DetailPageTabContainerScreenState();
  static Widget builder(BuildContext context) {
    return BlocProvider<DetailPageTabContainerBloc>(
      create: (context) =>
          DetailPageTabContainerBloc(DetailPageTabContainerState(
        detailPageTabContainerModelObj: DetailPageTabContainerModel(),
      ))
            ..add(DetailPageTabContainerInitialEvent()),
      child: DetailPageTabContainerScreen(),
    );
  }
}

class DetailPageTabContainerScreenState
    extends State<DetailPageTabContainerScreen> with TickerProviderStateMixin {
  late TabController tabviewController;

  GlobalKey<NavigatorState> navigatorKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    tabviewController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DetailPageTabContainerBloc, DetailPageTabContainerState>(
      builder: (context, state) {
        return SafeArea(
          child: Scaffold(
            backgroundColor: theme.colorScheme.background,
            appBar: AppBar(
              elevation: 0,
              backgroundColor: theme.colorScheme.background,
              leading: IconButton(
                icon: Icon(Icons.arrow_back_ios_new_rounded, color: theme.colorScheme.primary),
                onPressed: () => Navigator.of(context).pop(),
              ),
              title: Text(
                'Nama Cafe', // TODO: Ganti dengan nama cafe dari model
                style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              centerTitle: true,
              actions: [
                IconButton(
                  icon: Icon(Icons.favorite_border, color: theme.colorScheme.primary),
                  onPressed: () {},
                ),
                IconButton(
                  icon: Icon(Icons.share_outlined, color: theme.colorScheme.primary),
                  onPressed: () {},
                ),
                SizedBox(width: 8.h),
              ],
            ),
            body: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Gambar Cafe
                  Container(
                    width: double.infinity,
                    height: 220.v,
                    margin: EdgeInsets.symmetric(horizontal: 16.h, vertical: 16.v),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24.h),
                      boxShadow: [
                        BoxShadow(
                          color: theme.colorScheme.onBackground.withOpacity(0.08),
                          blurRadius: 16,
                          offset: Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(24.h),
                          child: CustomImageView(
                            imagePath: '', // TODO: Ganti dengan image cafe dari model
                            width: double.infinity,
                            height: 220.v,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Positioned(
                          left: 8.h,
                          top: 0,
                          bottom: 0,
                          child: Center(
                            child: GestureDetector(
                              onTap: () {}, // TODO: Navigasi gambar sebelumnya
                              child: CircleAvatar(
                                backgroundColor: theme.colorScheme.surface.withOpacity(0.7),
                                child: Icon(Icons.chevron_left, color: theme.colorScheme.primary),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          right: 8.h,
                          top: 0,
                          bottom: 0,
                          child: Center(
                            child: GestureDetector(
                              onTap: () {}, // TODO: Navigasi gambar berikutnya
                              child: CircleAvatar(
                                backgroundColor: theme.colorScheme.surface.withOpacity(0.7),
                                child: Icon(Icons.chevron_right, color: theme.colorScheme.primary),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Info Cafe
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Nama Cafe', // TODO: Ganti dengan nama cafe dari model
                          style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 8.v),
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.amber, size: 20),
                            SizedBox(width: 4.h),
                            Text('4.8', style: theme.textTheme.bodyLarge),
                            SizedBox(width: 12.h),
                            Icon(Icons.location_on_outlined, color: theme.colorScheme.primary, size: 20),
                            SizedBox(width: 4.h),
                            Text('Jakarta', style: theme.textTheme.bodyLarge),
                          ],
                        ),
                        SizedBox(height: 8.v),
                        Text('Cafe • Wifi • Outdoor', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onBackground.withOpacity(0.7))),
                      ],
                    ),
                  ),
                  SizedBox(height: 16.v),
                  // TabBar
                  DefaultTabController(
                    length: 2,
                    child: Column(
                      children: [
                        TabBar(
                          indicatorColor: theme.colorScheme.primary,
                          labelColor: theme.colorScheme.primary,
                          unselectedLabelColor: theme.colorScheme.onBackground.withOpacity(0.5),
                          tabs: [
                            Tab(text: 'Detail'),
                            Tab(text: 'Ulasan'),
                          ],
                        ),
                        SizedBox(
                          height: 400.v,
                          child: TabBarView(
                            children: [
                              // Tab Detail
                              Padding(
                                padding: EdgeInsets.all(20.h),
                                child: Text(
                                  'Deskripsi cafe, fasilitas, jam buka, dsb. (Improvisasi jika data belum ada)',
                                  style: theme.textTheme.bodyLarge,
                                ),
                              ),
                              // Tab Ulasan
                              Padding(
                                padding: EdgeInsets.all(20.h),
                                child: ListView.separated(
                                  itemCount: 3, // TODO: Ganti dengan jumlah review
                                  separatorBuilder: (_, __) => SizedBox(height: 16.v),
                                  itemBuilder: (context, index) {
                                    return Container(
                                      padding: EdgeInsets.all(16.h),
                                      decoration: BoxDecoration(
                                        color: theme.colorScheme.surface,
                                        borderRadius: BorderRadius.circular(16.h),
                                        boxShadow: [
                                          BoxShadow(
                                            color: theme.colorScheme.onBackground.withOpacity(0.04),
                                            blurRadius: 8,
                                            offset: Offset(0, 2),
                                          ),
                                        ],
                                      ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              CircleAvatar(
                                                backgroundColor: theme.colorScheme.primary.withOpacity(0.2),
                                                child: Icon(Icons.person, color: theme.colorScheme.primary),
                                              ),
                                              SizedBox(width: 12.h),
                                              Text('Nama User', style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold)),
                                              Spacer(),
                                              Icon(Icons.star, color: Colors.amber, size: 18),
                                              SizedBox(width: 2.h),
                                              Text('5.0', style: theme.textTheme.bodyMedium),
                                            ],
                                          ),
                                          SizedBox(height: 8.v),
                                          Text('Komentar user tentang cafe ini. (Improvisasi jika data belum ada)', style: theme.textTheme.bodyMedium),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24.v),
                ],
              ),
            ),
            bottomNavigationBar: _buildBottomBar(context),
          ),
        );
      },
    );
  }

  /// Section Widget
  Widget _buildMainStack(BuildContext context) {
    return SizedBox(
      height: 360.adaptSize,
      width: double.maxFinite,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.center,
            child: Container(
              height: 360.adaptSize,
              width: double.maxFinite,
              decoration: BoxDecoration(
                color: theme.colorScheme.secondaryContainer,
              ),
            ),
          ),
          Align(
            alignment: Alignment.center,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 13.h),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomAppBar(
                    height: 23.v,
                    title: AppbarTitle(
                      text: "lbl_reply".tr,
                      margin: EdgeInsets.only(left: 20.h),
                    ),
                  ),
                  SizedBox(height: 111.v),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "lbl_angle_left".tr,
                        style: theme.textTheme.displaySmall,
                      ),
                      Padding(
                        padding: EdgeInsets.only(top: 16.v),
                        child: Text(
                          "lbl_foto_tempat".tr,
                          style: CustomTextStyles.titleLargeRoboto,
                        ),
                      ),
                      Text(
                        "lbl_angle_right".tr,
                        style: theme.textTheme.displaySmall,
                      ),
                    ],
                  ),
                  SizedBox(height: 121.v),
                  Text(
                    "lbl_1_1".tr,
                    style: CustomTextStyles.titleLargeRobotoWhiteA700,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildDetailScrollView(BuildContext context) {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 366.v,
              width: double.maxFinite,
              child: Stack(
                alignment: Alignment.topCenter,
                children: [
                  Align(
                    alignment: Alignment.center,
                    child: Container(
                      height: 366.v,
                      width: double.maxFinite,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.onPrimaryContainer,
                      ),
                    ),
                  ),
                  Container(
                    height: 69.v,
                    width: 322.h,
                    margin: EdgeInsets.only(top: 9.v),
                    child: TabBar(
                      controller: tabviewController,
                      labelPadding: EdgeInsets.zero,
                      labelColor: theme.colorScheme.primary,
                      unselectedLabelColor: appTheme.whiteA700,
                      tabs: [
                        Tab(
                          child: Text(
                            "lbl_detail".tr,
                          ),
                        ),
                        Tab(
                          child: Text(
                            "lbl_ulasan".tr,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 288.v,
              child: TabBarView(
                controller: tabviewController,
                children: [
                  DetailPageOnePage.builder(context),
                  DetailPageOnePage.builder(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Section Widget
  Widget _buildBottomBar(BuildContext context) {
    return CustomBottomBar(
      onChanged: (BottomBarEnum type) {
        Navigator.pushNamed(
            navigatorKey.currentContext!, getCurrentRoute(type));
      },
    );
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
}
