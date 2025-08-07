import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:therapist/core/constants/texts_constants.dart';
import 'package:therapist/core/extentions/context_extensions.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';
import 'package:therapist/core/styles/app_text_styles.dart';

import '../../../../core/styles/app_colors.dart';
import '../widgets/monthly_revenue_screeen.dart';
import '../widgets/transaction_history_screen.dart';

class InsightsScreen extends StatefulWidget {
  const InsightsScreen({super.key});

  static const path = '/insights';

  @override
  State<InsightsScreen> createState() => _InsightsScreenState();
}

class _InsightsScreenState extends State<InsightsScreen> {
  final List<ChartData> chartData = [
    ChartData(1, 35),
    ChartData(2, 23),
    ChartData(3, 34),
    ChartData(4, 25),
    ChartData(5, 40)
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        backgroundColor: AppColors.whiteLightColour,
        title: Text(
          AppTexts.earningsPageTitle,
          style: AppTextStyles.nunito16w800.black10,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          child: Column(
            children: [
              /// TabView

              SizedBox(
                width: context.width,
                child: DefaultTabController(
                  length: 2,
                  child: Column(
                    children: [
                      TabBar(
                        indicatorColor: AppColors.primary4Colour,
                        indicatorSize: TabBarIndicatorSize.tab,
                        indicatorWeight: 3.h,

                        labelColor: AppColors.blackDarkColour,
                        unselectedLabelColor: AppColors.whiteDarkActiveColour,

                        // dividerColor: AppColors.primary4Colour,
                        // dividerHeight: 2.h,

                        tabs: const [
                          Tab(text: AppTexts.monthlyRevenue),
                          Tab(text: AppTexts.transactionHistory),
                        ],
                      ),
                      Container(
                        color: AppColors.whiteLightColour,
                        height: context.height * 1.5,
                        // Adjust height as necessary
                        child: TabBarView(
                          physics: NeverScrollableScrollPhysics(),
                          children: [
                            /// Monthly Revenue Tab
                            MonthlyRevenueScreeen(chartData: chartData),

                            /// Transaction History
                            TransactionHistoryScreen(),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
