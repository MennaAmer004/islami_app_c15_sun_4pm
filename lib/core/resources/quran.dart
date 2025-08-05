import 'package:flutter/material.dart';
import 'package:islami_app/core/resources/sura_details.dart';
import 'package:islami_app/core/resources/sura_model.dart';

import '../asset_manager.dart';
import '../color_manager.dart';

class RecentlyQuranWidget extends StatelessWidget {
  SuraModel sura;

  RecentlyQuranWidget(this.sura);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(
          context,
          SuraDetailsScreen.routeName,
          arguments: sura,
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: ColorManager.navBarColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Padding(
              padding: EdgeInsets.only(top: 12, bottom: 20, left: 17),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    sura.suraNameEn,
                    style: TextStyle(
                      color: ColorManager.background,
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    sura.suraNameAr,
                    style: TextStyle(
                      color: ColorManager.background,
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    "${sura.versesNumber} Verses",
                    style: TextStyle(
                      color: ColorManager.background,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            Image.asset(AssetManager.quranRecently),
          ],
        ),
      ),
    );
  }
}
