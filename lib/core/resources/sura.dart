import 'package:flutter/material.dart';
import 'package:islami_app/core/resources/sura_details.dart';
import 'package:islami_app/core/resources/sura_model.dart';

import '../asset_manager.dart';

class SuraWidget extends StatelessWidget {
  SuraModel suraModel;
  void Function() onSuraClicked;

  SuraWidget(this.suraModel, this.onSuraClicked);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // add sura object in recently list
        onSuraClicked();
        Navigator.pushNamed(
          context,
          SuraDetailsScreen.routeName,
          arguments: suraModel,
        );
      },
      child: Row(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Image.asset(AssetManager.quranNumber),
              Text(
                suraModel.suraNumber.toString(),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          SizedBox(width: 24),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  suraModel.suraNameEn,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  "${suraModel.versesNumber} Verses",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          Text(
            suraModel.suraNameAr,
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
