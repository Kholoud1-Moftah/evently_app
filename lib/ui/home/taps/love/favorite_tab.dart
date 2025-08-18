import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/ui/home/taps/widgets/custom_text_form_field.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:evently_app/utils/app_style.dart';
import 'package:flutter/material.dart';

import '../home_tab/widget/event_item.dart';
class FavoriteTab extends StatelessWidget {
  FavoriteTab({super.key});
  TextEditingController search = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return SafeArea(
        child: Column(
          children: [
            SizedBox(height: height*0.04,),
            CustomTextFormField(
              controller: search,
              hintText: AppLocalizations.of(context)!.search_event,
            hintStyle: AppStyle.bold14Primary,
              prefixIcon: Image.asset(AppAssets.searchIcon) ,
               ),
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
