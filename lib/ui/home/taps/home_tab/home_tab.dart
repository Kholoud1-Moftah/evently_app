import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/ui/home/taps/home_tab/widget/event_item.dart';
import 'package:evently_app/ui/home/taps/home_tab/widget/event_tab_item.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:evently_app/utils/app_colors.dart';
import 'package:evently_app/utils/app_style.dart';
import 'package:flutter/material.dart';

class HomeTab extends StatefulWidget {
   HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    List<String> eventsNameList =[
      AppLocalizations.of(context)!.all,
      AppLocalizations.of(context)!.sport,
      AppLocalizations.of(context)!.birthday,
      AppLocalizations.of(context)!.meeting,
      AppLocalizations.of(context)!.gaming,
      AppLocalizations.of(context)!.work_shop,
      AppLocalizations.of(context)!.book_club,
      AppLocalizations.of(context)!.exhibition,
      AppLocalizations.of(context)!.holiday,
      AppLocalizations.of(context)!.eating,
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.only(
              bottomLeft: Radius.circular(30),
              bottomRight:  Radius.circular(25),
            )
        ),
        title: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(AppLocalizations.of(context)!.welcome_back,style: AppStyle.regular14white,),
                Text('Kholoud Mohsen',style: AppStyle.bold24white,),

              ],
            ),
            Spacer(),
            ImageIcon(AssetImage(AppAssets.themeIcon),
            color: AppColors.whiteColor,),
            Container(
              margin: EdgeInsets.only(left: width*0.02),
              padding: EdgeInsets.symmetric(horizontal:width*0.02 ,vertical:height*0.01 ),
              decoration: BoxDecoration(
                  color: AppColors.whiteColor,
                borderRadius: BorderRadius.circular(8)
              ),
              child: Text('EN',style: AppStyle.bold14Primary,),
            ),

          ],
        ),
        bottom: AppBar(
          backgroundColor: Theme.of(context).primaryColor,
          toolbarHeight: height*0.09,
          title: Column(
            children: [
              Row(
                children: [
                  Image.asset(AppAssets.mapIcon),
                  SizedBox(width: width*0.02,),
                  Text('Cairo , Egypt',style: AppStyle.medium14white,)
                ],
              ),
              SizedBox(height: height*0.01,),
              DefaultTabController(length: eventsNameList.length,
                  child: TabBar(
                    onTap: (index) {
                      selectedIndex = index;
                      setState(() {

                      });
                    },
                    indicatorColor: AppColors.transparentColor,
                    dividerColor: AppColors.transparentColor,
                    labelPadding: EdgeInsets.zero,
                    tabAlignment:TabAlignment.start ,
                    isScrollable: true,
                      tabs:eventsNameList.map((eventName) {
                        return EventTabItem(
                            isSelected: selectedIndex ==
                                eventsNameList.indexOf(eventName),
                            eventName: eventName);
                      }).toList()
                      ),
                ),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(child: ListView.separated(
            padding: EdgeInsets.only(
                top: height*0.02),
              itemBuilder: (context, index) {
                return EventItem();
              },
              separatorBuilder: (context, index) {
                return SizedBox(
                    height: height*0.02,
                );
              },

              itemCount: 20))
        ],
      ),
    );
  }
}
