import 'package:flutter/material.dart';
import 'package:recipes_app/Core/Utils/constant.dart';

import '../l10n/app_localizations.dart';

class HomeBanner extends StatelessWidget {
  const HomeBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,width: double.infinity,
      decoration: BoxDecoration(
        color: kBannarColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 30,left: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(AppLocalizations.of(context)!.homeBannerTitle , style: TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold,
                  height: 1 , color: Colors.white
                ),),
                SizedBox(height: 15,),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 33),
                    backgroundColor: Colors.white,
                    elevation: 0
                  ),
                    onPressed: (){},
                    child: Text( AppLocalizations.of(context)!.explore , style: TextStyle(
                      fontSize: 15 , fontWeight: FontWeight.bold,
                      color: Colors.black
                    ),))
              ],
            ),
          ),
          Positioned(
            top: 0,bottom: 0,
              right: -20,
              child: Image.network("http://pngimg.com/d/chef_PNG190.png"))
        ],
      ),
    );
  }
}

