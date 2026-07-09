// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:ui';

class ImageCarousel extends StatefulWidget {
  const ImageCarousel({
    super.key,
    this.width,
    this.height,
    this.imgHeight,
    required this.fulScrIcon,
    this.activeDotColor,
    this.inActiveDotColor,
    this.thumbnailHeight,
    this.thumbnailWidth,
    this.thumbnailBorderColor,
    this.fullScrBgColor,
    required this.imageUrls,
    this.foregroundImgHeight,
    this.foregroundImgWidth,
    this.foregroundImgBorderRadius,
    required this.isBgVisible,
    required this.isThumbnailVisible,
  });

  final double? width;
  final double? height;
  final double? imgHeight;
  final Widget fulScrIcon;
  final Color? activeDotColor;
  final Color? inActiveDotColor;
  final double? thumbnailHeight;
  final double? thumbnailWidth;
  final Color? thumbnailBorderColor;
  final Color? fullScrBgColor;
  final List<String> imageUrls;
  final double? foregroundImgHeight;
  final double? foregroundImgWidth;
  final double? foregroundImgBorderRadius;
  final bool isBgVisible;
  final bool isThumbnailVisible;

  @override
  State<ImageCarousel> createState() => _ImageCarouselState();
}

class _ImageCarouselState extends State<ImageCarousel> {
  List<String> imageList = [];
  late PageController _controller;
  late ScrollController _scrollController;
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    imageList = widget.imageUrls;
    _controller = PageController();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
    _scrollController.dispose();
  }

  void _scrollThumbnailToCenter(int index) {
    if (!_scrollController.hasClients) return;

    final itemWidth = (widget.thumbnailWidth ?? 60) + 8;

    final viewportWidth = _scrollController.position.viewportDimension;

    final targetOffset = index * itemWidth - viewportWidth / 2 + itemWidth / 2;

    _scrollController.animateTo(
      targetOffset.clamp(
        0,
        _scrollController.position.maxScrollExtent,
      ),
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Stack(alignment: Alignment.bottomRight, children: [
          SizedBox(
            height: widget.isBgVisible
                ? widget.imgHeight ?? 500
                : widget.foregroundImgHeight,
            child: PageView.builder(
              controller: _controller,
              itemCount: imageList.length,
              onPageChanged: (idx) {
                _scrollThumbnailToCenter(currentIndex);
                setState(() {
                  currentIndex = idx;
                });
              },
              itemBuilder: (context, index) =>
                  Stack(alignment: Alignment.center, children: [
                //bg blurred image
                widget.isBgVisible == true
                    ? Positioned.fill(
                        child: ImageFiltered(
                          imageFilter:
                              ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
                          child: Container(
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: NetworkImage(imageList[index]),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      )
                    : const SizedBox.shrink(),
                //foreground image with original size
                Container(
                  height: widget.foregroundImgHeight,
                  width: widget.foregroundImgWidth,
                  clipBehavior: Clip.hardEdge,
                  decoration: BoxDecoration(
                      border: Border.all(color: Colors.transparent),
                      borderRadius: BorderRadius.circular(
                          widget.foregroundImgBorderRadius ?? 0)),
                  child: InteractiveViewer(
                      clipBehavior: Clip.none,
                      minScale: 1.0,
                      maxScale: 3.0,
                      child: Image.network(
                        imageList[index],
                        fit: BoxFit.cover,
                      )),
                ),
              ]),
            ),
          ),
          GestureDetector(
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => FullScreenCarousel(
                            imageUrls: imageList,
                            initialPage: currentIndex,
                            bgColor: widget.fullScrBgColor)));
              },
              child: widget.fulScrIcon),
        ]),
        const SizedBox(height: 12),
        //dot indicators
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 10,
            children: List.generate(
              imageList.length,
              (index) => AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 8,
                width: currentIndex == index ? 20 : 8,
                decoration: BoxDecoration(
                    color: currentIndex == index
                        ? widget.activeDotColor ?? Colors.white
                        : widget.inActiveDotColor ?? Colors.grey,
                    borderRadius: BorderRadius.circular(20)),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        //thumbnail
        widget.isThumbnailVisible
            ? SizedBox(
                height: widget.thumbnailHeight ?? 60,
                child: ListView.builder(
                  controller: _scrollController,
                  itemCount: imageList.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) => GestureDetector(
                    onTap: () {
                      _controller.animateToPage(
                        index,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.ease,
                      );

                      _scrollThumbnailToCenter(currentIndex);
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: widget.thumbnailWidth ?? 60,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: currentIndex == index
                              ? widget.thumbnailBorderColor ?? Colors.blue
                              : Colors.transparent,
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(6),
                        image: DecorationImage(
                          image: NetworkImage(imageList[index]),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),
              )
            : const SizedBox.shrink()
      ],
    );
  }
}

class FullScreenCarousel extends StatelessWidget {
  final List<String> imageUrls;
  final int initialPage;
  final Color? bgColor;

  const FullScreenCarousel(
      {super.key,
      required this.imageUrls,
      required this.initialPage,
      this.bgColor});

  @override
  Widget build(BuildContext context) {
    final PageController controller = PageController(initialPage: initialPage);

    return Scaffold(
      backgroundColor: bgColor ?? Colors.black,
      body: Stack(
        children: [
          PageView.builder(
            controller: controller,
            itemCount: imageUrls.length,
            itemBuilder: (context, index) {
              return InteractiveViewer(
                minScale: 1.0,
                maxScale: 4.0,
                child: Center(
                  child: Image.network(
                    imageUrls[index],
                    fit: BoxFit.contain,
                  ),
                ),
              );
            },
          ),
          Positioned(
            top: 40,
            left: 16,
            child: IconButton(
              icon: const Icon(Icons.close, color: Colors.white, size: 30),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ],
      ),
    );
  }
}
