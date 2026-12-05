import 'package:core/core.dart';
import 'package:core_ui/core_ui.dart';
import 'package:dashboard/src/home/ui/map_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeLayoutWeb extends StatefulWidget {
  const HomeLayoutWeb({
    required this.scrollOffset,
    required this.width,
    super.key,
  });

  final double scrollOffset;
  final double width;

  @override
  State<HomeLayoutWeb> createState() => _HomeLayoutWebState();
}

class _HomeLayoutWebState extends State<HomeLayoutWeb> {
  late bool isMapHover;
  late ScrollController scrollController;

  Future<void> updateScrollControllerOffset(double offset) async {
    await SecureStorageProvider().setScrollOffset(offset);

  }

  late ScaffoldMessengerState _scaffoldMessengerState;

  @override
  void initState() {
    scrollController =
        ScrollController(initialScrollOffset: widget.scrollOffset);
    isMapHover = false;
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      showConsentSnackbar(context, () {
        _scaffoldMessengerState.hideCurrentSnackBar();
      }, false);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _scaffoldMessengerState = ScaffoldMessenger.of(context);
  }

  @override
  void dispose() {
    _scaffoldMessengerState.hideCurrentSnackBar();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final contentInset = widget.width * 0.078125;
    return NotificationListener<ScrollNotification>(
      onNotification: (scrollNotification) {
        if (scrollNotification is ScrollEndNotification) {
          updateScrollControllerOffset(scrollNotification.metrics.pixels);
        }
        return true;
      },
      child: SingleChildScrollView(
        physics: isMapHover ? const NeverScrollableScrollPhysics() : null,
        controller: scrollController,
        child: Stack(
          children: [
            BackgroundWidget(
              width: widget.width,
              isMobile: false,
            ),
            Column(
              children: <Widget>[
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    contentInset,
                    widget.width * 0.03125,
                    contentInset,
                    26,
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          LogoButton(
                              width: widget.width * 0.3615,
                              onTap: () {
                                context.goNamed('home');
                              }),
                          TitleWidget(
                            width: widget.width,
                            isMobile: false,
                            onTap: () {
                              context.goNamed('report_category');
                            },
                          ),
                        ],
                      ),
                      MapScreen(
                        isMapHover: (isHover) {
                          setState(() {
                            isMapHover = isHover;
                          });
                        },
                        width: widget.width,
                        isMobile: false,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: contentInset - 16),
                  child: Footer(
                    width: widget.width,
                    isMobile: false,
                    onErrorReportPress: () {
                      context.goNamed('error_report');
                    },
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
