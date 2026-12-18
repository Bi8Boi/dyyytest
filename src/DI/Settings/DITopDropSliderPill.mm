// ============================================================================
//  DITopDropSliderPill.mm
//  Subsystem : DI / Settings
//  Hierarchy : DITopDropSliderPill : UIControl
//  Layout    : Binary Class @ 0x888c98 | Instance Size: 72 bytes
//  Members   : 9 ivars, 9 properties, 25 methods, 0 helper/hook funcs
//  Class Refs: NSString, UIColor, UIFont, UIImage, UIImageSymbolConfiguration, UIImageView, UILabel, UIView (+1 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DITopDropSliderPill

@implementation DITopDropSliderPill

// [0x46a5ac..0x46aac8]
- (id)initWithFrame:(CGRect)frame title:(id)title symbol:(id)symbol clearGlass:(BOOL)clearGlass alignRight:(BOOL)alignRight initialValue:(double)initialValue {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69;
    DYVal v3;
    double d3 = 0.0, d9 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DITopDropSliderPill")), @selector(initWithFrame:), CGRectMake(frame, title, symbol, clearGlass));
    if (!r1) goto label_0x46aaa8;
    ((DITopDropSliderPill *)(id)DYVal(r1))->_clearGlass = symbol;
    ((DITopDropSliderPill *)(id)DYVal(r1))->_alignRight = clearGlass;
    ((DITopDropSliderPill *)(id)DYVal(r1))->_value = 1;
    r2 = DYCallSDK(CGRectGetWidth, r1, @selector(initWithFrame:), frame, title);
    r3 = DYCallSDK(CGRectGetHeight, r2, @selector(initWithFrame:), frame, title);
    r4 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    ((DITopDropSliderPill *)(id)DYVal(r1))->_glassBg = r4;
    r5 = DYMsg(r1, @selector(bounds));
    r6 = DYMsg(((DITopDropSliderPill *)(id)DYVal(r1))->_glassBg, @selector(setFrame:), CGRectMake(1, 0.0, symbol, clearGlass));
    r7 = DYMsg(((DITopDropSliderPill *)(id)DYVal(r1))->_glassBg, @selector(setUserInteractionEnabled:), 0);
    r8 = DYMsg(((DITopDropSliderPill *)(id)DYVal(r1))->_glassBg, @selector(setClipsToBounds:), 1);
    r9 = DYMsg(r1, @selector(addSubview:), ((DITopDropSliderPill *)(id)DYVal(r1))->_glassBg);
    r10 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(1, 0.0, symbol, clearGlass));
    ((DITopDropSliderPill *)(id)DYVal(r1))->_fillBar = r10;
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), ((DITopDropSliderPill *)(id)DYVal(r1))->_glassBg, title);
    r12 = DYMsg(((DITopDropSliderPill *)(id)DYVal(r1))->_fillBar, @selector(setBackgroundColor:), r11);
    r13 = DYMsg(((DITopDropSliderPill *)(id)DYVal(r1))->_fillBar, @selector(layer));
    r14 = DYMsg(r13, @selector(setCornerRadius:), 1);
    r15 = DYMsg(((DITopDropSliderPill *)(id)DYVal(r1))->_fillBar, @selector(setUserInteractionEnabled:), 0);
    r16 = DYMsg(((DITopDropSliderPill *)(id)DYVal(r1))->_glassBg, @selector(contentView));
    r17 = DYMsg(r16, @selector(addSubview:), ((DITopDropSliderPill *)(id)DYVal(r1))->_fillBar);
    r18 = DYMsg(title, @selector(length));
    r19 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(11, 0.26, 15, 15));
    ((DITopDropSliderPill *)(id)DYVal(r1))->_iconIV = r19;
    r20 = DYMsg(((DITopDropSliderPill *)(id)DYVal(r1))->_iconIV, @selector(setContentMode:), 1);
    if (!r18) goto label_0x46a7c4;
    r21 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, title);
    r22 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), title, r21);
    r23 = DYMsg(r22, @selector(imageWithRenderingMode:), 2);
    r24 = DYMsg(((DITopDropSliderPill *)(id)DYVal(r1))->_iconIV, @selector(setImage:), r23);
    goto label_0x46a7c8;

label_0x46a7c4: ;

label_0x46a7c8: ;
    r25 = DYMsg(((DITopDropSliderPill *)(id)DYVal(r1))->_iconIV, @selector(setHidden:), (r18 == 0));
    r26 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), (r18 == 0), v3);
    r27 = DYMsg(((DITopDropSliderPill *)(id)DYVal(r1))->_iconIV, @selector(setTintColor:), r26);
    r28 = DYMsg(((DITopDropSliderPill *)(id)DYVal(r1))->_iconIV, @selector(setUserInteractionEnabled:), 0);
    r29 = DYMsg(((DITopDropSliderPill *)(id)DYVal(r1))->_glassBg, @selector(contentView));
    r30 = DYMsg(r29, @selector(addSubview:), ((DITopDropSliderPill *)(id)DYVal(r1))->_iconIV);
    r31 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(1, 0.0, 56, d3));
    ((DITopDropSliderPill *)(id)DYVal(r1))->_titleLbl = r31;
    r32 = DYMsg(((DITopDropSliderPill *)(id)DYVal(r1))->_titleLbl, @selector(setText:), frame);
    r33 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), frame, v3);
    r34 = DYMsg(((DITopDropSliderPill *)(id)DYVal(r1))->_titleLbl, @selector(setFont:), r33);
    r35 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r33, v3);
    r36 = DYMsg(((DITopDropSliderPill *)(id)DYVal(r1))->_titleLbl, @selector(setTextColor:), r35);
    r37 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r38 = DYMsg(r37, @selector(CGColor));
    r39 = DYMsg(((DITopDropSliderPill *)(id)DYVal(r1))->_titleLbl, @selector(layer));
    r40 = DYMsg(r39, @selector(setShadowColor:), r38);
    r41 = DYMsg(((DITopDropSliderPill *)(id)DYVal(r1))->_titleLbl, @selector(layer));
    r42 = DYMsg(r41, @selector(setShadowOpacity:), r38);
    r43 = DYMsg(((DITopDropSliderPill *)(id)DYVal(r1))->_titleLbl, @selector(layer));
    r44 = DYMsg(r43, @selector(setShadowRadius:), r38);
    r45 = DYMsg(((DITopDropSliderPill *)(id)DYVal(r1))->_titleLbl, @selector(layer));
    r46 = DYMsg(r45, @selector(setShadowOffset:), r38);
    r47 = DYMsg(((DITopDropSliderPill *)(id)DYVal(r1))->_titleLbl, @selector(setUserInteractionEnabled:), 0);
    r48 = DYMsg(((DITopDropSliderPill *)(id)DYVal(r1))->_glassBg, @selector(contentView));
    r49 = DYMsg(r48, @selector(addSubview:), ((DITopDropSliderPill *)(id)DYVal(r1))->_titleLbl);
    r50 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake((d9 + -50), 0.0, 38, d3));
    ((DITopDropSliderPill *)(id)DYVal(r1))->_percentLbl = r50;
    r51 = DYMsg(((DITopDropSliderPill *)(id)DYVal(r1))->_percentLbl, @selector(setTextAlignment:), 2);
    r52 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), 2, v3);
    r53 = DYMsg(((DITopDropSliderPill *)(id)DYVal(r1))->_percentLbl, @selector(setFont:), r52);
    r54 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r52, v3);
    r55 = DYMsg(((DITopDropSliderPill *)(id)DYVal(r1))->_percentLbl, @selector(setTextColor:), r54);
    r56 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r57 = DYMsg(r56, @selector(CGColor));
    r58 = DYMsg(((DITopDropSliderPill *)(id)DYVal(r1))->_percentLbl, @selector(layer));
    r59 = DYMsg(r58, @selector(setShadowColor:), r57);
    r60 = DYMsg(((DITopDropSliderPill *)(id)DYVal(r1))->_percentLbl, @selector(layer));
    r61 = DYMsg(r60, @selector(setShadowOpacity:), r57);
    r62 = DYMsg(((DITopDropSliderPill *)(id)DYVal(r1))->_percentLbl, @selector(layer));
    r63 = DYMsg(r62, @selector(setShadowRadius:), r57);
    r64 = DYMsg(((DITopDropSliderPill *)(id)DYVal(r1))->_percentLbl, @selector(layer));
    r65 = DYMsg(r64, @selector(setShadowOffset:), r57);
    r66 = DYMsg(((DITopDropSliderPill *)(id)DYVal(r1))->_percentLbl, @selector(setUserInteractionEnabled:), 0);
    r67 = DYMsg(((DITopDropSliderPill *)(id)DYVal(r1))->_glassBg, @selector(contentView));
    r68 = DYMsg(r67, @selector(addSubview:), ((DITopDropSliderPill *)(id)DYVal(r1))->_percentLbl);
    r69 = DYMsg(r1, @selector(updateFillVisual));
    return r1;

label_0x46aaa8: ;
    return (id)DYVal();
}

// [0x46aac8..0x46ab4c]
- (void)didMoveToWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DITopDropSliderPill")), @selector(didMoveToWindow));
    r2 = DYMsg(self, @selector(window));
    if (!r2) goto label_0x46ab44;
    r3 = DYMsg(self, @selector(glassBg));
    r4 = DYMsg(self, @selector(clearGlass));
    r5 = DYMsg(self, @selector(bounds));
    r6 = DYCallSDK(CGRectGetHeight, r5, @selector(didMoveToWindow));
    r7 = hook_or_fn_0x492394(r3, r4, 1);

label_0x46ab44: ;
    return;
}

// [0x46ab4c..0x46ac24]
- (void)updateFillVisual {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v30;
    double d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(self, @selector(bounds));
    r2 = DYCallSDK(CGRectGetWidth, r1, v30);
    r3 = DYMsg(self, @selector(bounds));
    r4 = DYCallSDK(CGRectGetHeight, r3, v30);
    r5 = DYMsg(self, @selector(value));
    r6 = DYMsg(self, @selector(value));
    r7 = DYMsg(self, @selector(fillBar));
    r8 = DYMsg(r7, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r9 = DYMsg(self, @selector(value));
    r10 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld%%");
    r11 = DYMsg(self, @selector(percentLbl));
    r12 = DYMsg(r11, @selector(setText:), r10);
    return;
}

// [0x46ac24..0x46acbc]
- (void)applyTouchPoint:(CGPoint)applyTouchPoint {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    double d8 = 0.0;
    r1 = DYMsg(self, @selector(bounds));
    r2 = DYCallSDK(CGRectGetWidth, r1, applyTouchPoint);
    r3 = DYMsg(self, @selector(value));
    if ((d8 / applyTouchPoint) <= 0.004) goto label_0x46acb4;
    r4 = DYMsg(self, @selector(setValue:), applyTouchPoint);
    r5 = DYMsg(self, @selector(updateFillVisual));
    r6 = DYMsg(self, @selector(onValueChanged));
    if (!r6) goto label_0x46acb4;
    r7 = DYMsg(self, @selector(onValueChanged));
    (r7[0x10])(r7, _cmd, applyTouchPoint);
    return;
    return;

label_0x46acb4: ;
    return;
}

// [0x46acbc..0x46ace0]
- (BOOL)beginTrackingWithTouch:(id)touch withEvent:(id)withEvent {
    DYVal r1, r2;
    r1 = DYMsg(touch, @selector(locationInView:), self);
    r2 = DYMsg(self, @selector(applyTouchPoint:), self);
    return 1;
}

// [0x46ace0..0x46ad04]
- (BOOL)continueTrackingWithTouch:(id)touch withEvent:(id)withEvent {
    DYVal r1, r2;
    r1 = DYMsg(touch, @selector(locationInView:), self);
    r2 = DYMsg(self, @selector(applyTouchPoint:), self);
    return 1;
}

// [0x46ad04..0x46ad10]
- (id)glassBg {
    return self->_glassBg;
}

// [0x46ad10..0x46ad3c]
- (void)setGlassBg:(id)glassBg {
    self->_glassBg = glassBg;
    return;
}

// [0x46ad3c..0x46ad48]
- (id)fillBar {
    return self->_fillBar;
}

// [0x46ad48..0x46ad74]
- (void)setFillBar:(id)fillBar {
    self->_fillBar = fillBar;
    return;
}

// [0x46ad74..0x46ad80]
- (id)iconIV {
    return self->_iconIV;
}

// [0x46ad80..0x46adac]
- (void)setIconIV:(id)iconIV {
    self->_iconIV = iconIV;
    return;
}

// [0x46adac..0x46adb8]
- (id)titleLbl {
    return self->_titleLbl;
}

// [0x46adb8..0x46ade4]
- (void)setTitleLbl:(id)titleLbl {
    self->_titleLbl = titleLbl;
    return;
}

// [0x46ade4..0x46adf0]
- (id)percentLbl {
    return self->_percentLbl;
}

// [0x46adf0..0x46ae1c]
- (void)setPercentLbl:(id)percentLbl {
    self->_percentLbl = percentLbl;
    return;
}

// [0x46ae1c..0x46ae28]
- (double)value {
    return self->_value;
}

// [0x46ae28..0x46ae34]
- (void)setValue:(double)value {
    self->_value = value;
    return;
}

// [0x46ae34..0x46ae40]
- (BOOL)clearGlass {
    return self->_clearGlass;
}

// [0x46ae40..0x46ae4c]
- (void)setClearGlass:(BOOL)clearGlass {
    self->_clearGlass = clearGlass;
    return;
}

// [0x46ae4c..0x46ae58]
- (BOOL)alignRight {
    return self->_alignRight;
}

// [0x46ae58..0x46ae64]
- (void)setAlignRight:(BOOL)alignRight {
    self->_alignRight = alignRight;
    return;
}

// [0x46ae64..0x46ae70]
- (id /* block */)onValueChanged {
    return self->_onValueChanged;
}

// [0x46ae70..0x46ae7c]
- (void)setOnValueChanged:(id /* block */)onValueChanged {
    self->_onValueChanged = onValueChanged;
    return;
}


@end
