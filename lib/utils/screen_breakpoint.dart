import 'package:flutter/material.dart';

/// 屏幕断点常量
abstract final class ScreenBreakpoint {
  /// 手机屏幕最大宽度
  static const double phone = 600;

  /// 平板屏幕最大宽度
  static const double tablet = 900;
}

/// 屏幕尺寸判断工具类
class ScreenSizeHelper {
  /// 检查当前是否为手机尺寸
  static bool isMobile(
    BuildContext context, {
    double phoneBreakpoint = ScreenBreakpoint.phone,
  }) {
    return MediaQuery.of(context).size.width < phoneBreakpoint;
  }

  /// 检查当前是否为平板尺寸
  static bool isTablet(
    BuildContext context, {
    double phoneBreakpoint = ScreenBreakpoint.phone,
    double tabletBreakpoint = ScreenBreakpoint.tablet,
  }) {
    final double width = MediaQuery.of(context).size.width;
    return width >= phoneBreakpoint && width < tabletBreakpoint;
  }

  /// 检查当前是否为桌面尺寸
  static bool isDesktop(
    BuildContext context, {
    double tabletBreakpoint = ScreenBreakpoint.tablet,
  }) {
    return MediaQuery.of(context).size.width >= tabletBreakpoint;
  }
}
