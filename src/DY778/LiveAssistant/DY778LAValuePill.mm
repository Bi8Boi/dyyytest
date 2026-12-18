// ============================================================================
//  DY778LAValuePill.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAValuePill : UIView
//  Layout    : Binary Class @ 0x885660 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 1 methods, 4 helper/hook funcs
//  Class Refs: DAITheme, DY778LATag, NSDateFormatter, NSLocale, NSTimeZone, UIFont, UIFontMetrics, UIView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2c694c..0x2c69e4] // GlobalBlock struct @ 0x745a40 | Refs: NSDateFormatter, NSLocale, NSTimeZone
DYVal __global_block_invoke_0x2c694c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSDateFormatter"), @selector(new));
    g_data_0x88e6a0 = r1;
    r2 = DYMsg(objc_getClass("NSLocale"), @selector(localeWithLocaleIdentifier:), @"zh_CN");
    r3 = DYMsg(g_data_0x88e6a0, @selector(setLocale:), r2);
    r4 = DYMsg(objc_getClass("NSTimeZone"), @selector(timeZoneWithName:), @"Asia/Shanghai");
    r5 = DYMsg(g_data_0x88e6a0, @selector(setTimeZone:), r4);
    return DYMsg(g_data_0x88e6a0, @selector(setDateFormat:), @"HH:mm:ss");
}

// [0x2c69e4..0x2c6a7c] // Refs: DAITheme, UIView
DYVal hook_or_fn_0x2c69e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("UIView"), @selector(new));
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(layer));
    r5 = DYMsg(r4, @selector(setCornerRadius:), 20);
    r6 = DYMsg(r1, @selector(layer));
    r7 = DYMsg(r6, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r8 = hook_or_fn_0x2c021c(r1, arg0, DYVal(kCACornerCurveContinuous), arg3);
    return r1;
}

// [0x2c6a7c..0x2c6b44] // Refs: DY778LATag, UIFont, UIFontMetrics
DYVal hook_or_fn_0x2c6a7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(objc_getClass("DY778LATag"), @selector(new));
    r2 = DYMsg(r1, @selector(setTextAlignment:), 1);
    r3 = DYMsg(r1, @selector(setClipsToBounds:), 1);
    r4 = DYMsg(objc_getClass("UIFontMetrics"), @selector(metricsForTextStyle:), DYVal(UIFontTextStyleCaption1));
    r5 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), DYVal(UIFontTextStyleCaption1), arg3);
    r6 = DYMsg(r4, @selector(scaledFontForFont:maximumPointSize:), r5, arg3);
    r7 = DYMsg(r1, @selector(setFont:), r6);
    r8 = DYMsg(r1, @selector(setAdjustsFontForContentSizeCategory:), 1);
    r9 = DYMsg(r1, @selector(setAdjustsFontSizeToFitWidth:), 1);
    r10 = DYMsg(r1, @selector(setMinimumScaleFactor:), 1);
    r11 = DYMsg(r1, @selector(setContentHuggingPriority:forAxis:), 0, arg3);
    return r1;
}

// [0x2c6b44..0x2c6b68]
DYVal hook_or_fn_0x2c6b44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(tapRoom));
    return *(arg0 + 0x20);
}

#pragma mark - @implementation DY778LAValuePill

@implementation DY778LAValuePill

// [0x2c6b68..0x2c6bb8]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5;
    double d0 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAValuePill")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYCallSDK(CGRectGetHeight, r2, @selector(layoutSubviews));
    r4 = DYMsg(self, @selector(layer));
    r5 = DYMsg(r4, @selector(setCornerRadius:), d0);
    return;
}

@end
