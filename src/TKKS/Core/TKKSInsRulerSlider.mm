// ============================================================================
//  TKKSInsRulerSlider.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSInsRulerSlider : UIControl
//  Layout    : Binary Class @ 0x881bf0 | Instance Size: 88 bytes
//  Members   : 10 ivars, 4 properties, 16 methods, 1 helper/hook funcs
//  Class Refs: NSMutableArray, UIColor, UISelectionFeedbackGenerator, UIView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x137238..0x137258]
DYVal hook_or_fn_0x137238(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20]->_knob, @selector(setTransform:), &local_0x0);
    return r1;
}

#pragma mark - @implementation TKKSInsRulerSlider

@implementation TKKSInsRulerSlider

// [0x136a34..0x136c68]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSInsRulerSlider")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x136c5c;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    ((TKKSInsRulerSlider *)(id)DYVal(r1))->_minVal = 10;
    ((TKKSInsRulerSlider *)(id)DYVal(r1))->_maxVal = 100;
    ((TKKSInsRulerSlider *)(id)DYVal(r1))->_value = 78;
    r4 = DYMsg(objc_getClass("UISelectionFeedbackGenerator"), @selector(new));
    ((TKKSInsRulerSlider *)(id)DYVal(r1))->_haptic = r4;
    r5 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((TKKSInsRulerSlider *)(id)DYVal(r1))->_ticksWrap = r5;
    r6 = DYMsg(((TKKSInsRulerSlider *)(id)DYVal(r1))->_ticksWrap, @selector(setUserInteractionEnabled:), 0);
    r7 = DYMsg(r1, @selector(addSubview:), ((TKKSInsRulerSlider *)(id)DYVal(r1))->_ticksWrap);
    r8 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), 25);
    if (!25) goto label_0x136b28;
    r9 = DYMsg(objc_getClass("UIView"), @selector(new));
    r10 = DYMsg(r9, @selector(layer));
    r11 = DYMsg(r10, @selector(setCornerRadius:), 0.75);
    r12 = DYMsg(((TKKSInsRulerSlider *)(id)DYVal(r1))->_ticksWrap, @selector(addSubview:), r9);
    r13 = DYMsg(r8, @selector(addObject:), r9);
    if ((25 - 1)) goto label_0x136af4;

label_0x136b28: ;
    ((TKKSInsRulerSlider *)(id)DYVal(r1))->_ticks = r8;
    r14 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((TKKSInsRulerSlider *)(id)DYVal(r1))->_trackBg = r14;
    r15 = DYMsg(((TKKSInsRulerSlider *)(id)DYVal(r1))->_trackBg, @selector(setUserInteractionEnabled:), 0);
    r16 = DYMsg(((TKKSInsRulerSlider *)(id)DYVal(r1))->_trackBg, @selector(layer));
    r17 = DYMsg(r16, @selector(setCornerRadius:), 2);
    r18 = DYMsg(r1, @selector(addSubview:), ((TKKSInsRulerSlider *)(id)DYVal(r1))->_trackBg);
    r19 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((TKKSInsRulerSlider *)(id)DYVal(r1))->_trackFill = r19;
    r20 = DYMsg(((TKKSInsRulerSlider *)(id)DYVal(r1))->_trackFill, @selector(setUserInteractionEnabled:), 0);
    r21 = DYMsg(((TKKSInsRulerSlider *)(id)DYVal(r1))->_trackFill, @selector(layer));
    r22 = DYMsg(r21, @selector(setCornerRadius:), 2);
    r23 = DYMsg(r1, @selector(addSubview:), ((TKKSInsRulerSlider *)(id)DYVal(r1))->_trackFill);
    r24 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((TKKSInsRulerSlider *)(id)DYVal(r1))->_knob = r24;
    r25 = DYMsg(((TKKSInsRulerSlider *)(id)DYVal(r1))->_knob, @selector(setUserInteractionEnabled:), 0);
    r26 = DYMsg(((TKKSInsRulerSlider *)(id)DYVal(r1))->_knob, @selector(layer));
    r27 = DYMsg(r26, @selector(setCornerRadius:), 12);
    r28 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r29 = DYMsg(r28, @selector(CGColor));
    r30 = DYMsg(((TKKSInsRulerSlider *)(id)DYVal(r1))->_knob, @selector(layer));
    r31 = DYMsg(r30, @selector(setShadowColor:), r29);
    r32 = DYMsg(((TKKSInsRulerSlider *)(id)DYVal(r1))->_knob, @selector(layer));
    r33 = DYMsg(r32, @selector(setShadowOpacity:), r29);
    r34 = DYMsg(((TKKSInsRulerSlider *)(id)DYVal(r1))->_knob, @selector(layer));
    r35 = DYMsg(r34, @selector(setShadowRadius:), r29);
    r36 = DYMsg(((TKKSInsRulerSlider *)(id)DYVal(r1))->_knob, @selector(layer));
    r37 = DYMsg(r36, @selector(setShadowOffset:), r29);
    r38 = DYMsg(r1, @selector(addSubview:), ((TKKSInsRulerSlider *)(id)DYVal(r1))->_knob);

label_0x136c5c: ;
    return r1;

label_0x136af4: ;
    return (id)DYVal();
}

// [0x136c68..0x136f84]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r17;
    DYVal r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, tmp16;
    DYVal v0, v2, v3, v8;
    double d1 = 0.0, d10 = 0.0, d12 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSInsRulerSlider")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(traitCollection));
    r3 = DYMsg(r2, @selector(userInterfaceStyle));
    if (r3 != 2) goto label_0x136ce8;
    r4 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x136d14;

label_0x136ce8: ;
    r5 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x136d14: ;
    r6 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r7 = DYMsg(self, @selector(bounds));
    r8 = DYCallSDK(CGRectGetWidth, r7);
    r9 = DYMsg(self, @selector(bounds));
    r10 = DYCallSDK(CGRectGetHeight, r9);
    if (r3 <= 2) goto label_0x136d94;

label_0x136d94: ;
    r11 = DYMsg(self->_ticksWrap, @selector(setFrame:), CGRectMake(12, 2, d2, 18));
    r12 = DYMsg(self->_ticks, @selector(count));

label_0x136df8: ;
    if (r12 == 0) goto label_0x136e8c;
    r13 = DYMsg(self->_ticks, @selector(objectAtIndexedSubscript:), 0);
    if (r12 < 2) goto label_0x136e34;

label_0x136e34: ;
    r14 = DYMsg(r13, @selector(setFrame:), CGRectMake((d10 + d15), (d9 - d3), 1.5, d3));
    r15 = DYMsg(r13, @selector(setBackgroundColor:), r5);
    tmp16 = ((d10 > d12) ? (0x610dd0 + (((v8 + (v8 << 1)) == 0) ? 8 : 0)) : (0x610dc0 + (((v8 + (v8 << 1)) == 0) ? 8 : 0)));
    r17 = DYMsg(r13, @selector(setAlpha:), (*DYVal(tmp16)));
    goto label_0x136df8;

label_0x136e8c: ;
    r18 = DYMsg(self->_trackBg, @selector(setBackgroundColor:), r6);
    r19 = DYMsg(self->_trackBg, @selector(setFrame:), CGRectMake(12, d1, d2, 4));
    r20 = DYMsg(self->_trackFill, @selector(setBackgroundColor:), r5);
    r21 = DYMsg(self->_trackFill, @selector(setFrame:), CGRectMake(12, d1, d2, 4));
    r22 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r23 = DYMsg(self->_knob, @selector(setBackgroundColor:), r22);
    r24 = DYMsg(self->_knob, @selector(layer));
    r25 = DYMsg(r24, @selector(setBorderWidth:), 1.5);
    r26 = DYMsg(r5, @selector(CGColor));
    r27 = DYMsg(self->_knob, @selector(layer));
    r28 = DYMsg(r27, @selector(setBorderColor:), r26);
    r29 = DYMsg(self->_knob, @selector(setFrame:), CGRectMake(((d8 + 12) + -12), (((d1 + -16) + 2) + -12), 24, 24));
    return;
}

// [0x136f84..0x137064]
- (void)updateWithPoint:(CGPoint)point {
    DYVal r1, r2, r4, r5, r6, r7, tmp3;
    DYVal v10, v9;
    r1 = DYMsg(self, @selector(bounds));
    r2 = DYCallSDK(CGRectGetWidth, r1, point);
    tmp3 = ((self[v10] < ((self[v10] - self[v9]) + self[v9])) ? self[v10] : ((self[v10] - self[v9]) + self[v9]));
    if (((self[v9] > tmp3) ? DYVal(self[v9] ) : DYVal(tmp3)) == self->_value) goto label_0x13705c;
    self->_value = ((self[v9] > tmp3) ? DYVal(self[v9] ) : DYVal(tmp3));
    r4 = DYMsg(self->_haptic, @selector(selectionChanged));
    r5 = DYMsg(self, @selector(setNeedsLayout));
    r6 = DYMsg(self, @selector(onValueChanged));
    if (!r6) goto label_0x13705c;
    r7 = DYMsg(self, @selector(onValueChanged));
    (r7[0x10])(r7, ((self[v9] > tmp3) ? DYVal(self[v9] ) : DYVal(tmp3)), point);
    return;
    return;

label_0x13705c: ;
    return;
}

// [0x137064..0x1370f0]
- (BOOL)beginTrackingWithTouch:(id)touch withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    r1 = DYMsg(self->_haptic, @selector(prepare));
    r2 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x8, withEvent);
    r3 = DYMsg(touch, @selector(locationInView:), self);
    r4 = DYMsg(self, @selector(updateWithPoint:), self);
    return 1;
}

// [0x1370f0..0x137114]
- (BOOL)continueTrackingWithTouch:(id)touch withEvent:(id)withEvent {
    DYVal r1, r2;
    r1 = DYMsg(touch, @selector(locationInView:), self);
    r2 = DYMsg(self, @selector(updateWithPoint:), self);
    return 1;
}

// [0x137114..0x137158]
- (void)endTrackingWithTouch:(id)touch withEvent:(id)withEvent {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x8, withEvent);
    return;
}

// [0x137158..0x13719c]
- (void)cancelTrackingWithEvent:(id)event {
    DYVal r1;
    DYVal local_0x8;
    DYVal v3;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x8, v3);
    return;
}

// [0x13719c..0x1371a8]
- (NSInteger)minVal {
    return self->_minVal;
}

// [0x1371a8..0x1371b4]
- (void)setMinVal:(NSInteger)minVal {
    self->_minVal = minVal;
    return;
}

// [0x1371b4..0x1371c0]
- (NSInteger)maxVal {
    return self->_maxVal;
}

// [0x1371c0..0x1371cc]
- (void)setMaxVal:(NSInteger)maxVal {
    self->_maxVal = maxVal;
    return;
}

// [0x1371cc..0x1371d8]
- (NSInteger)value {
    return self->_value;
}

// [0x1371d8..0x1371e4]
- (void)setValue:(NSInteger)value {
    self->_value = value;
    return;
}

// [0x1371e4..0x1371f0]
- (id /* block */)onValueChanged {
    return self->_onValueChanged;
}

// [0x1371f0..0x1371fc]
- (void)setOnValueChanged:(id /* block */)onValueChanged {
    self->_onValueChanged = onValueChanged;
    return;
}


@end
