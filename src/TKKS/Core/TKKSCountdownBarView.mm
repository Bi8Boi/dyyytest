// ============================================================================
//  TKKSCountdownBarView.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSCountdownBarView : UIView
//  Layout    : Binary Class @ 0x8829b0 | Instance Size: 64 bytes
//  Members   : 7 ivars, 7 properties, 20 methods, 7 helper/hook funcs
//  Class Refs: NSDate, NSDateFormatter, NSString, TKKSConfig, TKKSGlassCardView, UIColor, UIFont, UIImage (+5 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x133b6c..0x133bac] // GlobalBlock struct @ 0x73e1d0 | Refs: UIColor
DYVal __global_block_invoke_0x133b6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg1, @selector(userInterfaceStyle));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), arg2, arg3);
    return r2;
}

// [0x133bac..0x133bf0] // GlobalBlock struct @ 0x73e210 | Refs: UIColor
DYVal __global_block_invoke_0x133bac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg1, @selector(userInterfaceStyle));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), arg2, arg3);
    return r2;
}

// [0x133bf0..0x133c74]
DYVal hook_or_fn_0x133bf0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x133c3c;
    r1 = DYMsg(*(arg0 + 0x20), @selector(activeStyle));
    if (r1 != 5) goto label_0x133c44;
    r2 = DYMsg(*(arg0 + 0x20), @selector(refreshClockValues));
    goto label_0x133c64;
    r3 = DYMsg(arg1, @selector(invalidate));
    goto label_0x133c68;

label_0x133c44: ;
    r4 = DYMsg(v0, @selector(activeStyle));
    if (r4 != 1) goto label_0x133c68;
    r5 = DYMsg(*(arg0 + 0x20), @selector(refreshTimeCapsuleValues));

label_0x133c64: ;

label_0x133c68: ;
    return arg1;

label_0x133c3c: ;
    return (DYVal)DYVal();
}

// [0x133c74..0x133c9c] // Refs: UISelectionFeedbackGenerator
DYVal hook_or_fn_0x133c74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(DYMsg(objc_getClass("UISelectionFeedbackGenerator"), @selector(alloc)), @selector(init));
    r2 = DYMsg(r1, @selector(selectionChanged));
    return r1;
}

// [0x133c9c..0x133cb8]
DYVal hook_or_fn_0x133c9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x133cb8..0x133cc0]
DYVal hook_or_fn_0x133cb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(refreshFortuneValues));
}

// [0x133cc0..0x133cc8]
DYVal hook_or_fn_0x133cc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(refreshTimeCapsuleValues));
}

#pragma mark - @implementation TKKSCountdownBarView

@implementation TKKSCountdownBarView

// [0x133cc8..0x133f68]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal v3, v4, v5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSCountdownBarView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x133f5c;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), r2, v3);
    ((TKKSCountdownBarView *)(id)DYVal(r1))->_countdownBar = r4;
    r5 = DYMsg(((TKKSCountdownBarView *)(id)DYVal(r1))->_countdownBar, @selector(setCardMaterialKey:), @"card_countdown");
    r6 = DYMsg(((TKKSCountdownBarView *)(id)DYVal(r1))->_countdownBar, @selector(setInteractiveGlass:), 1);
    r7 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleCountdownTap));
    r8 = DYMsg(((TKKSCountdownBarView *)(id)DYVal(r1))->_countdownBar, @selector(addGestureRecognizer:), r7);
    r9 = DYMsg(r1, @selector(addSubview:), ((TKKSCountdownBarView *)(id)DYVal(r1))->_countdownBar);
    r10 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, @selector(handleCountdownTap));
    r11 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"calendar", r10);
    r12 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r11);
    ((TKKSCountdownBarView *)(id)DYVal(r1))->_calIcon = r12;
    r13 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r11, r10, v4, v5);
    r14 = DYMsg(((TKKSCountdownBarView *)(id)DYVal(r1))->_calIcon, @selector(setTintColor:), r13);
    r15 = DYMsg(((TKKSCountdownBarView *)(id)DYVal(r1))->_calIcon, @selector(setContentMode:), 1);
    r16 = DYMsg(((TKKSCountdownBarView *)(id)DYVal(r1))->_countdownBar, @selector(contentView));
    r17 = DYMsg(r16, @selector(addSubview:), ((TKKSCountdownBarView *)(id)DYVal(r1))->_calIcon);
    r18 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    ((TKKSCountdownBarView *)(id)DYVal(r1))->_countdownTextLabel = r18;
    r19 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((TKKSCountdownBarView *)(id)DYVal(r1))->_calIcon, r10);
    r20 = DYMsg(((TKKSCountdownBarView *)(id)DYVal(r1))->_countdownTextLabel, @selector(setFont:), r19);
    r21 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r22 = DYMsg(((TKKSCountdownBarView *)(id)DYVal(r1))->_countdownTextLabel, @selector(setTextColor:), r21);
    r23 = DYMsg(((TKKSCountdownBarView *)(id)DYVal(r1))->_countdownBar, @selector(contentView));
    r24 = DYMsg(r23, @selector(addSubview:), ((TKKSCountdownBarView *)(id)DYVal(r1))->_countdownTextLabel);
    r25 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    ((TKKSCountdownBarView *)(id)DYVal(r1))->_countdownBadgeLabel = r25;
    r26 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((TKKSCountdownBarView *)(id)DYVal(r1))->_countdownTextLabel, r10);
    r27 = DYMsg(((TKKSCountdownBarView *)(id)DYVal(r1))->_countdownBadgeLabel, @selector(setFont:), r26);
    r28 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r29 = DYMsg(((TKKSCountdownBarView *)(id)DYVal(r1))->_countdownBadgeLabel, @selector(setTextColor:), r28);
    r30 = DYMsg(((TKKSCountdownBarView *)(id)DYVal(r1))->_countdownBadgeLabel, @selector(setTextAlignment:), 1);
    r31 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, r10, v4, v5);
    r32 = DYMsg(((TKKSCountdownBarView *)(id)DYVal(r1))->_countdownBadgeLabel, @selector(setBackgroundColor:), r31);
    r33 = DYMsg(((TKKSCountdownBarView *)(id)DYVal(r1))->_countdownBadgeLabel, @selector(layer));
    r34 = DYMsg(r33, @selector(setCornerRadius:), 12.5);
    r35 = DYMsg(((TKKSCountdownBarView *)(id)DYVal(r1))->_countdownBadgeLabel, @selector(setClipsToBounds:), 1);
    r36 = DYMsg(((TKKSCountdownBarView *)(id)DYVal(r1))->_countdownBar, @selector(contentView));
    r37 = DYMsg(r36, @selector(addSubview:), ((TKKSCountdownBarView *)(id)DYVal(r1))->_countdownBadgeLabel);
    r38 = DYMsg(r1, @selector(reloadFromConfig));

label_0x133f5c: ;
    return r1;
}

// [0x133f68..0x133fb4]
- (void)handleCountdownTap {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(onTapCountdown));
    if (!r1) goto label_0x133fac;
    r2 = DYMsg(self, @selector(onTapCountdown));
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x133fac: ;
    return;
}

// [0x133fb4..0x133fc4]
- (double)preferredHeight {
    return 44;
}

// [0x133fc4..0x1341f8]
- (void)reloadFromConfig {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(self, @selector(cardInstanceId));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x134034;
    r4 = DYMsg(self, @selector(instanceConfig));
    r5 = DYMsg(r4, @selector(count));
    if (!r5) goto label_0x13403c;
    r6 = DYMsg(self, @selector(instanceConfig));
    goto label_0x134040;

label_0x134034: ;
    goto label_0x134044;

label_0x13403c: ;
    r7 = DYMsg(0, @selector(objectForKeyedSubscript:), @"label");
    r8 = DYMsg(objc_getClass("NSString"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8, @"label");
    if (!(r9 & 1)) goto label_0x1340a4;
    r10 = DYMsg(0, @selector(objectForKeyedSubscript:), @"label");
    r11 = DYMsg(r10, @selector(length));
    if (!r11) goto label_0x1340a4;
    r12 = DYMsg(0, @selector(objectForKeyedSubscript:), @"label");
    goto label_0x1340bc;

label_0x1340a4: ;
    r13 = DYMsg(r1, @selector(countdownLabel));
    if (!(r9 & 1)) goto label_0x1340c0;
    r14 = DYMsg(r1, @selector(daysUntilCountdownTarget));
    if (!0) goto label_0x134184;
    r15 = DYMsg(0, @selector(objectForKeyedSubscript:), @"targetDate");
    r16 = DYMsg(objc_getClass("NSString"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r15, r16, @"targetDate");
    if (!(r17 & 1)) goto label_0x134180;
    r18 = DYMsg(0, @selector(objectForKeyedSubscript:), @"targetDate");
    r19 = DYMsg(r18, @selector(length));
    if (!r19) goto label_0x134184;
    r20 = DYMsg(DYMsg(objc_getClass("NSDateFormatter"), @selector(alloc)), @selector(init));
    r21 = DYMsg(r20, @selector(setDateFormat:), @"yyyy-MM-dd");
    r22 = DYMsg(0, @selector(objectForKeyedSubscript:), @"targetDate");
    r23 = DYMsg(r20, @selector(dateFromString:), r22);
    if (!r23) goto label_0x13417c;
    r24 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r25 = DYMsg(r23, @selector(timeIntervalSinceDate:), r24);

label_0x134184: ;
    r26 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"距离 %@ 还有");
    r27 = DYMsg(self->_countdownTextLabel, @selector(setText:), r26);
    r28 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld 天");
    r29 = DYMsg(self->_countdownBadgeLabel, @selector(setText:), r28);
    r30 = DYMsg(self, @selector(setNeedsLayout));
    return;

label_0x134040: ;
label_0x134044: ;
label_0x1340bc: ;
label_0x1340c0: ;
label_0x13417c: ;
label_0x134180: ;
    return;
}

// [0x1341f8..0x1342c8]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v2;
    double d10 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSCountdownBarView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    if (d2 <= 0.0) goto label_0x1342c0;
    r3 = DYMsg(self->_countdownBar, @selector(setFrame:), CGRectMake(16, 0.0, d2, d3));
    r4 = DYMsg(self->_calIcon, @selector(setFrame:), CGRectMake(18, 13, 18, 18));
    r5 = DYMsg(self->_countdownBadgeLabel, @selector(sizeThatFits:), v2);
    r6 = DYMsg(self->_countdownBadgeLabel, @selector(setFrame:), CGRectMake((((d2 + -32) + -14) - d10), 9.5, 18, 25));
    r7 = DYMsg(self->_countdownTextLabel, @selector(setFrame:), CGRectMake((((d2 + -32) + -44) - d10), 0.0, ((((d2 + -32) + -44) - d10) + -22), 25));

label_0x1342c0: ;
    return;
}

// [0x1342c8..0x1342d4]
- (id)cardInstanceId {
    return self->_cardInstanceId;
}

// [0x1342d4..0x1342e0]
- (void)setCardInstanceId:(id)cardInstanceId {
    self->_cardInstanceId = cardInstanceId;
    return;
}

// [0x1342e0..0x1342ec]
- (id)instanceConfig {
    return self->_instanceConfig;
}

// [0x1342ec..0x1342f8]
- (void)setInstanceConfig:(id)instanceConfig {
    self->_instanceConfig = instanceConfig;
    return;
}

// [0x1342f8..0x134304]
- (id /* block */)onTapCountdown {
    return self->_onTapCountdown;
}

// [0x134304..0x134310]
- (void)setOnTapCountdown:(id /* block */)onTapCountdown {
    self->_onTapCountdown = onTapCountdown;
    return;
}

// [0x134310..0x13431c]
- (id)countdownBar {
    return self->_countdownBar;
}

// [0x13431c..0x134348]
- (void)setCountdownBar:(id)countdownBar {
    self->_countdownBar = countdownBar;
    return;
}

// [0x134348..0x134354]
- (id)calIcon {
    return self->_calIcon;
}

// [0x134354..0x134380]
- (void)setCalIcon:(id)calIcon {
    self->_calIcon = calIcon;
    return;
}

// [0x134380..0x13438c]
- (id)countdownTextLabel {
    return self->_countdownTextLabel;
}

// [0x13438c..0x1343b8]
- (void)setCountdownTextLabel:(id)countdownTextLabel {
    self->_countdownTextLabel = countdownTextLabel;
    return;
}

// [0x1343b8..0x1343c4]
- (id)countdownBadgeLabel {
    return self->_countdownBadgeLabel;
}

// [0x1343c4..0x1343f0]
- (void)setCountdownBadgeLabel:(id)countdownBadgeLabel {
    self->_countdownBadgeLabel = countdownBadgeLabel;
    return;
}


@end
