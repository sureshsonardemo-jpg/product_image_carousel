import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_toggle_icon.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'home_page_widget.dart' show HomePageWidget;
import 'package:flutter/material.dart';
import 'package:flutterflow_colorpicker/flutterflow_colorpicker.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class HomePageModel extends FlutterFlowModel<HomePageWidget> {
  ///  Local state fields for this page.

  List<String> imgUrls = [
    'https://cdn09.nnnow.com/web-images/large/styles/YMA6F8FMPBA/1713784841556/1.jpg',
    'https://cdn.pixabay.com/photo/2020/10/11/05/36/nike-5644799_640.jpg',
    'https://assets.myntassets.com/w_200,q_50,,dpr_3,fl_progressive,f_webp/assets/images/2026/APRIL/23/ol5vJxSo_65da9d31cca04c7ebf95865bce594fd7.jpg',
    'https://t4.ftcdn.net/jpg/04/42/54/79/360_F_442547913_tWYOcGkO06Vbo30KOvrOPte5JqDHVWmR.jpg',
    'https://img.tatacliq.com/images/i20//252Wx374H/MP000000023531878_252Wx374H_202409190225341.jpeg'
  ];
  void addToImgUrls(String item) => imgUrls.add(item);
  void removeFromImgUrls(String item) => imgUrls.remove(item);
  void removeAtIndexFromImgUrls(int index) => imgUrls.removeAt(index);
  void insertAtIndexInImgUrls(int index, String item) =>
      imgUrls.insert(index, item);
  void updateImgUrlsAtIndex(int index, Function(String) updateFn) =>
      imgUrls[index] = updateFn(imgUrls[index]);

  Color? activeDotColor = Color(4294046968);

  Color? inActiveDotColor = Color(2153210732);

  Color? thumbnailBorderColor = Color(4280391411);

  Color? fullScrBgColor = Color(4279506971);

  double? bgImgHeight = 400.0;

  double? foregroundHeight = 300.0;

  double? foregroundWidth = 350.0;

  double? foregroundBorderRadius = 10.0;

  double? thumbnailHeight = 60.0;

  double? thumbnailWidth = 60.0;

  bool isBgVisible = true;

  bool isThumbnailVisible = true;

  ///  State fields for stateful widgets in this page.

  Color? colorPicked1;
  Color? colorPicked2;
  Color? colorPicked3;
  Color? colorPicked4;
  // State field(s) for Slider widget.
  double? sliderValue1;
  // State field(s) for Slider widget.
  double? sliderValue2;
  // State field(s) for Slider widget.
  double? sliderValue3;
  // State field(s) for Slider widget.
  double? sliderValue4;
  // State field(s) for Slider widget.
  double? sliderValue5;
  // State field(s) for Slider widget.
  double? sliderValue6;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
