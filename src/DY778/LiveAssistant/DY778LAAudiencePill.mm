// ============================================================================
//  DY778LAAudiencePill.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAAudiencePill : UIView
//  Layout    : Binary Class @ 0x884af8 | Instance Size: 56 bytes
//  Members   : 6 ivars, 6 properties, 19 methods, 0 helper/hook funcs
//  Class Refs: NSString, UIActivityIndicatorView, UIColor, UIFont, UILabel, UIView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DY778LAAudiencePill

@implementation DY778LAAudiencePill

// [0x27ca98..0x27cbd4]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x0;
    DYVal v3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAAudiencePill")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x27cbb8;
    r2 = DYMsg(r1, @selector(setUserInteractionEnabled:), 0);
    r3 = DYMsg(r1, @selector(setIsAccessibilityElement:), 1);
    r4 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DY778LAAudiencePill *)(id)DYVal(r1))->_label = r4;
    r5 = DYMsg(((DY778LAAudiencePill *)(id)DYVal(r1))->_label, @selector(setTextAlignment:), 1);
    r6 = DYMsg(((DY778LAAudiencePill *)(id)DYVal(r1))->_label, @selector(setNumberOfLines:), 2);
    r7 = DYMsg(((DY778LAAudiencePill *)(id)DYVal(r1))->_label, @selector(setLineBreakMode:), 1);
    r8 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), 1, v3);
    r9 = DYMsg(((DY778LAAudiencePill *)(id)DYVal(r1))->_label, @selector(setFont:), r8);
    r10 = DYMsg(((DY778LAAudiencePill *)(id)DYVal(r1))->_label, @selector(setAdjustsFontSizeToFitWidth:), 1);
    r11 = DYMsg(((DY778LAAudiencePill *)(id)DYVal(r1))->_label, @selector(setMinimumScaleFactor:), 1);
    r12 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DY778LAAudiencePill *)(id)DYVal(r1))->_sourceLabel = r12;
    r13 = DYMsg(((DY778LAAudiencePill *)(id)DYVal(r1))->_sourceLabel, @selector(setTextAlignment:), 1);
    r14 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, v3);
    r15 = DYMsg(((DY778LAAudiencePill *)(id)DYVal(r1))->_sourceLabel, @selector(setFont:), r14);
    r16 = DYMsg(DYMsg(objc_getClass("UIActivityIndicatorView"), @selector(alloc)), @selector(initWithActivityIndicatorStyle:), 100);
    ((DY778LAAudiencePill *)(id)DYVal(r1))->_spinner = r16;
    r17 = DYMsg(((DY778LAAudiencePill *)(id)DYVal(r1))->_spinner, @selector(setHidesWhenStopped:), 1);
    r18 = DYCallSDK(CGAffineTransformMakeScale, r17, @selector(initWithFrame:), 1);
    r19 = DYMsg(((DY778LAAudiencePill *)(id)DYVal(r1))->_spinner, @selector(setTransform:), &local_0x0);
    r20 = DYMsg(r1, @selector(addSubview:), ((DY778LAAudiencePill *)(id)DYVal(r1))->_label);
    r21 = DYMsg(r1, @selector(addSubview:), ((DY778LAAudiencePill *)(id)DYVal(r1))->_sourceLabel);
    r22 = DYMsg(r1, @selector(addSubview:), ((DY778LAAudiencePill *)(id)DYVal(r1))->_spinner);

label_0x27cbb8: ;
    return r1;
}

// [0x27cbd4..0x27cd20]
- (void)refreshColors {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v0, v2;
    r1 = DYMsg(self, @selector(source));
    r2 = DYMsg(r1, @selector(isEqual:), @"pk_contribution");
    if (!(r2 & 1)) goto label_0x27cc20;
    r3 = DYMsg(objc_getClass("UIColor"), @selector(systemIndigoColor));
    goto label_0x27cc2c;

label_0x27cc20: ;
    r4 = DYMsg(v0, @selector(systemTealColor));
    r5 = DYMsg(r4, @selector(colorWithAlphaComponent:), v2);
    r6 = DYMsg(self, @selector(setBackgroundColor:), r5);
    r7 = DYMsg(self, @selector(label));
    r8 = DYMsg(r7, @selector(text));
    r9 = DYMsg(r8, @selector(hasPrefix:), @"-");
    if (!r9) goto label_0x27cc9c;
    r10 = DYMsg(objc_getClass("UIColor"), @selector(systemRedColor));
    goto label_0x27cca8;

label_0x27cc9c: ;
    r11 = DYMsg(v0, @selector(labelColor));
    r12 = DYMsg(self, @selector(label));
    r13 = DYMsg(r12, @selector(setTextColor:), r11);
    r14 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r15 = DYMsg(self, @selector(sourceLabel));
    r16 = DYMsg(r15, @selector(setTextColor:), r14);
    r17 = DYMsg(self, @selector(spinner));
    r18 = DYMsg(r17, @selector(setColor:), r4);
    return;

label_0x27cc2c: ;
label_0x27cca8: ;
    return;
}

// [0x27cd20..0x27cfb8]
- (void)updateScore:(id)updateScore source:(id)source waiting:(BOOL)waiting {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x10;
    DYVal v30, v6;
    r1 = DYMsg(self, @selector(setSource:), source);
    r2 = DYMsg(self, @selector(setWaiting:), waiting);
    r3 = DYMsg(updateScore, @selector(length));
    if (!r3) goto label_0x27cd88;
    r4 = hook_or_fn_0x2b3818(updateScore, v30, waiting, source);
    r5 = DYMsg(r4, @selector(stringByAppendingString:), @" 分");
    goto label_0x27cd98;

label_0x27cd98: ;
    r6 = DYMsg(source, @selector(isEqual:), @"pk_contribution");
    r7 = DYMsg(self, @selector(sourceLabel));
    r8 = DYMsg(r7, @selector(setText:), ((r6 != 0) ? DYVal(@"本场PK" ) : DYVal(@"房间贡献")));
    r9 = DYMsg(self, @selector(label));
    r10 = DYMsg(r9, @selector(text));
    r11 = DYMsg(r10, @selector(isEqual:), ((waiting != 0) ? DYVal(@"获取中" ) : DYVal(@"未公开")));
    if ((r11 & 1)) goto label_0x27ceec;
    r12 = DYMsg(self, @selector(window));
    if (!r12) goto label_0x27ced0;
    r13 = DYMsg(self, @selector(label));
    r14 = DYMsg(r13, @selector(text));
    r15 = DYMsg(r14, @selector(length));
    if (!r15) goto label_0x27cec4;
    r16 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, r15, ((waiting != 0) ? DYVal(@"获取中" ) : DYVal(@"未公开")));
    if ((r16 & 1)) goto label_0x27ced0;
    r17 = DYMsg(self, @selector(label));
    r18 = DYMsg(objc_getClass("UIView"), @selector(transitionWithView:duration:options:animations:completion:), r17, 0x500006, &local_0x10, 0, v6);
    goto label_0x27cee8;

label_0x27ced0: ;
    r19 = DYMsg(self, @selector(label));
    r20 = DYMsg(r19, @selector(setText:), ((waiting != 0) ? DYVal(@"获取中" ) : DYVal(@"未公开")));

label_0x27cee8: ;

label_0x27ceec: ;
    if (!waiting) goto label_0x27cf20;
    r21 = DYMsg(self, @selector(window));
    if (!r21) goto label_0x27cf20;
    r22 = DYMsg(self, @selector(spinner));
    r23 = DYMsg(r22, @selector(startAnimating));
    goto label_0x27cf38;

label_0x27cf20: ;
    r24 = DYMsg(self, @selector(spinner));
    r25 = DYMsg(r24, @selector(stopAnimating));
    r26 = DYMsg(self, @selector(sourceLabel));
    r27 = DYMsg(r26, @selector(text));
    r28 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@，%@");
    r29 = DYMsg(self, @selector(setAccessibilityLabel:), r28);
    r30 = DYMsg(self, @selector(refreshColors));
    r31 = DYMsg(self, @selector(setNeedsLayout));
    return;

label_0x27cd88: ;
label_0x27cec4: ;
label_0x27cf38: ;
    return;
}

// [0x27cfb8..0x27d038]
- (void)didMoveToWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAAudiencePill")), @selector(didMoveToWindow));
    r2 = DYMsg(self, @selector(waiting));
    if (!r2) goto label_0x27d014;
    r3 = DYMsg(self, @selector(window));
    if (!r3) goto label_0x27d014;
    r4 = DYMsg(self, @selector(spinner));
    r5 = DYMsg(r4, @selector(startAnimating));
    goto label_0x27d02c;

label_0x27d014: ;
    r6 = DYMsg(r4, @selector(spinner));
    r7 = DYMsg(r6, @selector(stopAnimating));
    return;

label_0x27d02c: ;
    return;
}

// [0x27d038..0x27d068]
- (void)traitCollectionDidChange:(id)traitCollectionDidChange {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAAudiencePill")), @selector(traitCollectionDidChange:), traitCollectionDidChange);
    r2 = DYMsg(self, @selector(refreshColors));
    return;
}

// [0x27d068..0x27d170]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v2;
    double d0 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAAudiencePill")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYMsg(self, @selector(layer));
    r4 = DYMsg(r3, @selector(setCornerRadius:), d0);
    r5 = DYMsg(self, @selector(waiting));
    r6 = DYMsg(self, @selector(bounds));
    r7 = DYMsg(self, @selector(spinner));
    r8 = DYMsg(r7, @selector(setCenter:), v2);
    r9 = DYMsg(self, @selector(bounds));
    r10 = DYMsg(self, @selector(bounds));
    r11 = DYMsg(self, @selector(label));
    r12 = DYMsg(r11, @selector(setFrame:), CGRectMake(-17, 3, d2, d3));
    r13 = DYMsg(self, @selector(bounds));
    r14 = DYMsg(self, @selector(bounds));
    r15 = DYMsg(self, @selector(sourceLabel));
    r16 = DYMsg(r15, @selector(setFrame:), CGRectMake(5, 3, d2, 11));
    return;
}

// [0x27d170..0x27d17c]
- (id)label {
    return self->_label;
}

// [0x27d17c..0x27d1a8]
- (void)setLabel:(id)label {
    self->_label = label;
    return;
}

// [0x27d1a8..0x27d1b4]
- (id)sourceLabel {
    return self->_sourceLabel;
}

// [0x27d1b4..0x27d1e0]
- (void)setSourceLabel:(id)sourceLabel {
    self->_sourceLabel = sourceLabel;
    return;
}

// [0x27d1e0..0x27d1ec]
- (id)spinner {
    return self->_spinner;
}

// [0x27d1ec..0x27d218]
- (void)setSpinner:(id)spinner {
    self->_spinner = spinner;
    return;
}

// [0x27d218..0x27d224]
- (id)uid {
    return self->_uid;
}

// [0x27d224..0x27d230]
- (void)setUid:(id)uid {
    self->_uid = uid;
    return;
}

// [0x27d230..0x27d23c]
- (id)source {
    return self->_source;
}

// [0x27d23c..0x27d248]
- (void)setSource:(id)source {
    self->_source = source;
    return;
}

// [0x27d248..0x27d254]
- (BOOL)waiting {
    return self->_waiting;
}

// [0x27d254..0x27d260]
- (void)setWaiting:(BOOL)waiting {
    self->_waiting = waiting;
    return;
}


@end
