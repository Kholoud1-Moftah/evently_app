import 'package:evently_app/utils/app_assets.dart';
import 'package:evently_app/utils/app_colors.dart';
import 'package:evently_app/utils/app_style.dart';
import 'package:flutter/material.dart';

class EventItem extends StatelessWidget {
  const EventItem({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: width*0.04),
      height: height*0.31,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.primaryColor,
          width: 2,
        ),
        image: DecorationImage(
            image:AssetImage(AppAssets.birthdayImage),
        fit:BoxFit.fill ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: width*0.02,vertical: height*0.001),
            margin: EdgeInsets.symmetric(horizontal: width*0.02,vertical: height*0.02),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: AppColors.whiteColor,),
            child: Column(
              children: [
                Text('22',
                  style:AppStyle.bold20Primary,),
                Text('Nov',
                  style:AppStyle.bold14Primary,),

              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: width*0.02,vertical: height*0.01),
            margin: EdgeInsets.symmetric(horizontal: width*0.02,vertical: height*0.01),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: AppColors.whiteColor,),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text('This is a Birthday Party  ',
                    style:AppStyle.bold14Black,),
                ),
              InkWell(
                onTap: () {
                  // todo add event to favorite
                },
                  child: Image.asset(AppAssets.favIcon)),

              ],
            ),
          ),

        ],
      ),
    );
  }
}
