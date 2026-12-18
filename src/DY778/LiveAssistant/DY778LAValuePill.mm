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
    r1 = [NSDateFormatter new];
    g_data_0x88e6a0 = r1;
    r2 = [NSLocale localeWithLocaleIdentifier:@"zh_CN"];
    r3 = [(id)g_data_0x88e6a0 setLocale:r2];
    r4 = [NSTimeZone timeZoneWithName:@"Asia/Shanghai"];
    r5 = [(id)g_data_0x88e6a0 setTimeZone:r4];
    return [(id)g_data_0x88e6a0 setDateFormat:@"HH:mm:ss"];
}

// [0x2c69e4..0x2c6a7c] // Refs: DAITheme, UIView
DYVal hook_or_fn_0x2c69e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [UIView new];
    r2 = [DAITheme cardBg];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 layer];
    r5 = [(id)r4 setCornerRadius:20];
    r6 = [(id)r1 layer];
    r7 = [(id)r6 setCornerCurve:(*kCACornerCurveContinuous)];
    r8 = hook_or_fn_0x2c021c(r1, arg0, (*kCACornerCurveContinuous), arg3);
    return r1;
}

// [0x2c6a7c..0x2c6b44] // Refs: DY778LATag, UIFont, UIFontMetrics
DYVal hook_or_fn_0x2c6a7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [DY778LATag new];
    r2 = [(id)r1 setTextAlignment:1];
    r3 = [(id)r1 setClipsToBounds:1];
    r4 = [UIFontMetrics metricsForTextStyle:(*UIFontTextStyleCaption1)];
    r5 = [UIFont monospacedDigitSystemFontOfSize:(*UIFontTextStyleCaption1) weight:arg3];
    r6 = [(id)r4 scaledFontForFont:r5 maximumPointSize:arg3];
    r7 = [(id)r1 setFont:r6];
    r8 = [(id)r1 setAdjustsFontForContentSizeCategory:1];
    r9 = [(id)r1 setAdjustsFontSizeToFitWidth:1];
    r10 = [(id)r1 setMinimumScaleFactor:1];
    r11 = [(id)r1 setContentHuggingPriority:0 forAxis:arg3];
    return r1;
}

// [0x2c6b44..0x2c6b68]
DYVal hook_or_fn_0x2c6b44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) tapRoom];
    return *(arg0 + 0x20);
}

#pragma mark - @implementation DY778LAValuePill

@implementation DY778LAValuePill

// [0x2c6b68..0x2c6bb8]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5;
    double d0 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = DY_SDK_CALL(CGRectGetHeight, r2, @selector(layoutSubviews));
    r4 = [self layer];
    r5 = [(id)r4 setCornerRadius:d0];
    return;
}

@end
