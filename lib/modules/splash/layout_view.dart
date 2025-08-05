// import 'package:flutter/material.dart';
// import '../../core/asset_manager.dart';
// import '../../core/resources/hadith_tab.dart';
// import '../../core/resources/prayer_time_tab.dart';
// import '../../core/resources/quran_tab.dart';
// import '../../core/resources/radio_tab.dart';
// import '../../core/resources/sebha_tab.dart';
//
// class Layout extends StatefulWidget {
//   static const String routeName = '/layout';
//
//   const Layout({super.key});
//
//   @override
//   State<Layout> createState() => _LayoutState();
// }
//
// class _LayoutState extends State<Layout> {
//   int selectedIndex = 0;
//
//   final List<Widget> tabs = [
//     QuranTab(),
//     HadethTab(),
//     RadioTab(),
//     SebhaTab(),
//     PrayerTimeTab(),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         Positioned.fill(
//           child: Image.asset(
//             'assets/images/quran_back.png',
//             fit: BoxFit.cover,
//           ),
//         ),
//         Scaffold(
//           backgroundColor: Colors.transparent,
//           body: tabs[selectedIndex],
//           bottomNavigationBar: BottomNavigationBar(
//             currentIndex: selectedIndex,
//             onTap: (index) {
//               setState(() {
//                 selectedIndex = index;
//               });
//             },
//             items: [
//               BottomNavigationBarItem(
//                 icon: ImageIcon(AssetImage(AssetManager.QuranIcon)),
//                 label: 'Quran',
//               ),
//               BottomNavigationBarItem(
//                 icon: ImageIcon(AssetImage(AssetManager.hadethIcon)),
//                 label: 'Hadith',
//               ),
//               BottomNavigationBarItem(
//                 icon: ImageIcon(AssetImage(AssetManager.radioIcon)),
//                 label: 'Radio',
//               ),
//               BottomNavigationBarItem(
//                 icon: ImageIcon(AssetImage(AssetManager.SebhaIcon)),
//                 label: 'Sebha',
//               ),
//               BottomNavigationBarItem(
//                 icon: ImageIcon(AssetImage(AssetManager.TimeIcon)),
//                 label: 'Time',
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }
