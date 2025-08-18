import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/ui/home/taps/home_tab/home_tab.dart';
import 'package:evently_app/ui/home/taps/love/favorite_tab.dart';
import 'package:evently_app/ui/home/taps/map/map_tab.dart';
import 'package:evently_app/ui/home/taps/profile_tab.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:evently_app/utils/app_colors.dart';
import 'package:evently_app/utils/app_routes.dart';
import 'package:flutter/material.dart';
class HomeScreen extends StatefulWidget {
   HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
   int selectedIndex = 0;
   List<Widget> tabs = [
     HomeTab() ,MapTab(),FavoriteTab(),ProfileTab()
   ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomAppBar(
        color: Theme.of(context).primaryColor,
        shape: CircularNotchedRectangle(),
        notchMargin: 8,
        child: BottomNavigationBar(currentIndex: selectedIndex,
          onTap: (index) {
            selectedIndex = index;
            setState(() {

            });
          },
          items: [
            builtBottomNavigationBarItem(selectedIconName: AppAssets.selectedHomeIcon,
                unSelectedIconName: AppAssets.homeIcon,
                index: 0,
                label:AppLocalizations.of(context)!.home),
          builtBottomNavigationBarItem(selectedIconName: AppAssets.selectedMapIcon,
              unSelectedIconName: AppAssets.mapIcon,
              index: 1,
              label:AppLocalizations.of(context)!.map ),
          builtBottomNavigationBarItem(selectedIconName: AppAssets.selectedHeartIcon,
              unSelectedIconName: AppAssets.heartIcon,
              index: 2,
              label: AppLocalizations.of(context)!.love),
          builtBottomNavigationBarItem(selectedIconName: AppAssets.selectedProfileIcon,
              unSelectedIconName: AppAssets.profileIcon,
              index: 3,
              label: AppLocalizations.of(context)!.profile),
            ],
          ),
      ),
      floatingActionButton: FloatingActionButton(onPressed: () {
        // todo navigate to create event screen
        Navigator.of(context).pushNamed(AppRoutes.addEventRouteName);
          },
        child: Icon(Icons.add,color: AppColors.whiteColor,size: 30,),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      body: tabs[selectedIndex],
    );
  }

  //usable widget
  BottomNavigationBarItem builtBottomNavigationBarItem(
      {required String selectedIconName, required String unSelectedIconName ,
        required String label, required int index}){
    return BottomNavigationBarItem(icon: ImageIcon(
        AssetImage(selectedIndex == index? selectedIconName:unSelectedIconName)),
    label: label);
  }
}
