import 'package:material_ui/material_ui.dart';
import 'package:tradingapp/helper_function_widgets/color_codes.dart';
import 'package:tradingapp/helper_function_widgets/custom_widgets/greeting_background.dart';
import 'package:tradingapp/helper_function_widgets/helper_string.dart';
import 'package:tradingapp/helper_function_widgets/text_style_custom.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {

  final List portfolioTabsList = [
    '1D',
    '1W',
    '1M',
    '3M',
    '1Y',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorCodes.backgroundColor,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          appBar(context),
          portfolioCard(context),
        ],
      ),
    );
  }

  Widget appBar(BuildContext context){
    return GreetingBackground(
      height: 160,
      child: SafeArea(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Good morning,',
                    style: TextStyleCustom.headerMediumStyle,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Saurabh 👋',
                    style: TextStyleCustom.headerLargeStyle,
                  ),
                ],
              ),
            ),
            Icon(Icons.notifications_active),
            const SizedBox(
              width: 16,
            ),
            CircleAvatar(child: Image.asset('assets/png/photo.jpeg')),
          ],
        ),
      ),
    );
  }

  Widget portfolioCard(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 20,
      ),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: ColorCodes.foregroundColor,
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Portfolio Value',
                      style: TextStyleCustom.headerSmallStyle,
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Text(
                      '${HelperString.rupee} 8,45,635.50',
                      style: TextStyleCustom.headerLargeStyle,
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Row(
                      children: [
                        const Icon(
                          Icons.arrow_drop_up_outlined,
                          color: ColorCodes.profitColor,
                        ),
                        Text(
                          '+1.49% (+12,450)',
                          style: TextStyleCustom.headerMediumStyle.copyWith(
                            color: ColorCodes.profitColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.remove_red_eye,
                color: ColorCodes.primaryTextColor,
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: ListView.separated(
                  shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index){
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(25),
                            color: ColorCodes.backgroundColor
                        ),
                        child: Center(
                          child: Text(
                            portfolioTabsList[index],
                            style: TextStyleCustom.headerMediumStyle,
                          ),
                        ),
                      );
                    },
                    separatorBuilder: (context, index) => const SizedBox(
                      width: 8,
                    ),
                    itemCount: portfolioTabsList.length,
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(
                portfolioTabsList.length,
                    (index){
                  return Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        color: ColorCodes.backgroundColor
                      ),
                      child: Center(
                        child: Text(
                          portfolioTabsList[index],
                          style: TextStyleCustom.headerMediumStyle,
                        ),
                      ),
                    ),
                  );
                    }),
          ),
        ],
      ),
    );
  }

}
