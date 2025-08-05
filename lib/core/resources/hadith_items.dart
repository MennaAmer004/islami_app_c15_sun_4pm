import 'package:flutter/material.dart';

import '../asset_manager.dart';
import '../color_manager.dart';
import 'hadith_details.dart';
import 'hadith_model.dart';

class HadethItem extends StatelessWidget {
  HadithModel hadithModel;

  HadethItem(this.hadithModel);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(
          context,
          HadethDetailsScreen.routeName,
          arguments: hadithModel,
        );
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: ColorManager.navBarColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(11),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Image.asset(
                            AssetManager.leftHadithCorner,
                            color: Colors.black,
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            hadithModel.title,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: ColorManager.background,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Image.asset(
                            AssetManager.rightHadithCorner,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                    Expanded(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Opacity(
                            opacity: 0.4,
                            child: Image.asset(
                              AssetManager.hadeithCardBack,
                              color: Colors.black,
                            ),
                          ),
                          Text(
                            hadithModel.content,
                            textDirection: TextDirection.rtl,
                            textAlign: TextAlign.center,
                            maxLines: 13,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: ColorManager.background,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Image.asset(
              AssetManager.hadeithMosque,
              width: double.infinity,
              fit: BoxFit.fill,
            ),
          ],
        ),
      ),
    );
  }
}
