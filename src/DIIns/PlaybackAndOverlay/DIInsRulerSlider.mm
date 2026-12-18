// ============================================================================
//  DIInsRulerSlider.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsRulerSlider : UIControl
//  Layout    : Binary Class @ 0x8893f0 | Instance Size: 88 bytes
//  Members   : 10 ivars, 4 properties, 17 methods, 6 helper/hook funcs
//  Class Refs: NSMutableArray, UIColor, UISelectionFeedbackGenerator, UIView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4b177c..0x4b1798]
DYVal hook_or_fn_0x4b177c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v30;
    return hook_or_fn_0x4b07bc(16777215, 0x161618, v30, arg3);
}

// [0x4b1798..0x4b17ac]
DYVal hook_or_fn_0x4b1798(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4b07bc(0, 16777215, arg2, arg3);
}

// [0x4b17ac..0x4b17cc]
DYVal hook_or_fn_0x4b17ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4b07bc(0xa1a1a6, 0x5a5a5e, arg2, arg3);
}

// [0x4b17cc..0x4b17e0]
DYVal hook_or_fn_0x4b17cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4b07bc(0, 16777215, arg2, arg3);
}

// [0x4b1fa4..0x4b1fd0]
DYVal hook_or_fn_0x4b1fa4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20]->_knob, @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x4b1fd0..0x4b1ffc]
DYVal hook_or_fn_0x4b1fd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20]->_knob, @selector(setTransform:), &local_0x0);
    return r1;
}

#pragma mark - @implementation DIInsRulerSlider

@implementation DIInsRulerSlider

// [0x4b17e0..0x4b19ec]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsRulerSlider")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x4b19e0;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(objc_getClass("UISelectionFeedbackGenerator"), @selector(new));
    ((DIInsRulerSlider *)(id)DYVal(r1))->_tickHaptic = r4;
    r5 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsRulerSlider *)(id)DYVal(r1))->_ticksContainer = r5;
    r6 = DYMsg(((DIInsRulerSlider *)(id)DYVal(r1))->_ticksContainer, @selector(setUserInteractionEnabled:), 0);
    r7 = DYMsg(r1, @selector(addSubview:), ((DIInsRulerSlider *)(id)DYVal(r1))->_ticksContainer);
    r8 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    if (!25) goto label_0x4b18ac;
    r9 = DYMsg(objc_getClass("UIView"), @selector(new));
    r10 = DYMsg(r9, @selector(layer));
    r11 = DYMsg(r10, @selector(setCornerRadius:), 0.75);
    r12 = DYMsg(((DIInsRulerSlider *)(id)DYVal(r1))->_ticksContainer, @selector(addSubview:), r9);
    r13 = DYMsg(r8, @selector(addObject:), r9);
    if ((25 - 1)) goto label_0x4b1878;

label_0x4b18ac: ;
    ((DIInsRulerSlider *)(id)DYVal(r1))->_tickViews = r8;
    r14 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsRulerSlider *)(id)DYVal(r1))->_trackBg = r14;
    r15 = DYMsg(((DIInsRulerSlider *)(id)DYVal(r1))->_trackBg, @selector(setUserInteractionEnabled:), 0);
    r16 = DYMsg(((DIInsRulerSlider *)(id)DYVal(r1))->_trackBg, @selector(layer));
    r17 = DYMsg(r16, @selector(setCornerRadius:), 2);
    r18 = DYMsg(r1, @selector(addSubview:), ((DIInsRulerSlider *)(id)DYVal(r1))->_trackBg);
    r19 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsRulerSlider *)(id)DYVal(r1))->_trackFill = r19;
    r20 = DYMsg(((DIInsRulerSlider *)(id)DYVal(r1))->_trackFill, @selector(setUserInteractionEnabled:), 0);
    r21 = DYMsg(((DIInsRulerSlider *)(id)DYVal(r1))->_trackFill, @selector(layer));
    r22 = DYMsg(r21, @selector(setCornerRadius:), 2);
    r23 = DYMsg(r1, @selector(addSubview:), ((DIInsRulerSlider *)(id)DYVal(r1))->_trackFill);
    r24 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsRulerSlider *)(id)DYVal(r1))->_knob = r24;
    r25 = DYMsg(((DIInsRulerSlider *)(id)DYVal(r1))->_knob, @selector(setUserInteractionEnabled:), 0);
    r26 = DYMsg(((DIInsRulerSlider *)(id)DYVal(r1))->_knob, @selector(layer));
    r27 = DYMsg(r26, @selector(setCornerRadius:), 13);
    r28 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r29 = DYMsg(r28, @selector(CGColor));
    r30 = DYMsg(((DIInsRulerSlider *)(id)DYVal(r1))->_knob, @selector(layer));
    r31 = DYMsg(r30, @selector(setShadowColor:), r29);
    r32 = DYMsg(((DIInsRulerSlider *)(id)DYVal(r1))->_knob, @selector(layer));
    r33 = DYMsg(r32, @selector(setShadowOpacity:), r29);
    r34 = DYMsg(((DIInsRulerSlider *)(id)DYVal(r1))->_knob, @selector(layer));
    r35 = DYMsg(r34, @selector(setShadowRadius:), r29);
    r36 = DYMsg(((DIInsRulerSlider *)(id)DYVal(r1))->_knob, @selector(layer));
    r37 = DYMsg(r36, @selector(setShadowOffset:), r29);
    r38 = DYMsg(r1, @selector(addSubview:), ((DIInsRulerSlider *)(id)DYVal(r1))->_knob);

label_0x4b19e0: ;
    return r1;

label_0x4b1878: ;
    return (id)DYVal();
}

// [0x4b19ec..0x4b1a50]
- (double)ratioForValue:(NSInteger)ratioForValue {
    DYVal r1, r2, r3, r4, r5;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(maxVal));
    r2 = DYMsg(self, @selector(minVal));
    if (r1 <= r2) goto label_0x4b1a48;
    r3 = DYMsg(self, @selector(minVal));
    r4 = DYMsg(self, @selector(maxVal));
    r5 = DYMsg(self, @selector(minVal));

label_0x4b1a48: ;
    return d0;
}

// [0x4b1a50..0x4b1cfc]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal v8, v9;
    double d1 = 0.0, d10 = 0.0, d12 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsRulerSlider")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYCallSDK(CGRectGetHeight, r4, @selector(layoutSubviews));
    r6 = DYMsg(self->_ticksContainer, @selector(setFrame:), CGRectMake(14, 2, d2, 18));
    r7 = DYMsg(self->_tickViews, @selector(count));
    r8 = DYMsg(self, @selector(value));
    r9 = DYMsg(self, @selector(ratioForValue:), r8);

label_0x4b1b00: ;
    if (r7 == 0) goto label_0x4b1bd8;
    r10 = DYMsg(self->_tickViews, @selector(objectAtIndexedSubscript:), 0);
    if (r7 < 2) goto label_0x4b1b38;

label_0x4b1b38: ;
    r11 = DYMsg(r10, @selector(setFrame:), CGRectMake((d10 + d15), (d9 - d3), 1.5, d3));
    if (d10 > d12) goto label_0x4b1b7c;
    r12 = hook_or_fn_0x4b078c(r11);
    goto label_0x4b1b8c;

label_0x4b1b7c: ;
    r13 = hook_or_fn_0x4b17ac();
    r14 = DYMsg(r10, @selector(setBackgroundColor:), r13);
    if (d10 > d12) goto label_0x4b1bb0;
    goto label_0x4b1bc4;

label_0x4b1bc4: ;
    r15 = DYMsg(r10, @selector(setAlpha:), v9[v8]);
    goto label_0x4b1b00;

label_0x4b1bd8: ;
    r16 = hook_or_fn_0x4b17cc();
    r17 = DYMsg(self->_trackBg, @selector(setBackgroundColor:), r16);
    r18 = DYMsg(self->_trackBg, @selector(setFrame:), CGRectMake(14, d1, d2, 4));
    r19 = hook_or_fn_0x4b078c(r18, r16);
    r20 = DYMsg(self->_trackFill, @selector(setBackgroundColor:), r19);
    r21 = DYMsg(self->_trackFill, @selector(setFrame:), CGRectMake(14, d1, d2, 4));
    r22 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r23 = DYMsg(self->_knob, @selector(setBackgroundColor:), r22);
    r24 = DYMsg(self->_knob, @selector(layer));
    r25 = DYMsg(r24, @selector(setBorderWidth:), 1.5);
    r26 = hook_or_fn_0x4b078c(r24, r22);
    r27 = DYMsg(r26, @selector(CGColor));
    r28 = DYMsg(self->_knob, @selector(layer));
    r29 = DYMsg(r28, @selector(setBorderColor:), r27);
    r30 = DYMsg(self->_knob, @selector(setFrame:), CGRectMake(((d8 + 14) + -13), (((d1 + -18) + 2) + -13), 26, 26));
    return;

label_0x4b1b8c: ;
label_0x4b1bb0: ;
    return;
}

// [0x4b1cfc..0x4b1de8]
- (void)updateFromTouchPoint:(CGPoint)updateFromTouchPoint {
    DYVal r1, r2, r3, r4, r5, r6, r7, r9, r10, r11, r12, r13, r14, tmp8;
    r1 = DYMsg(self, @selector(bounds));
    r2 = DYCallSDK(CGRectGetWidth, r1, updateFromTouchPoint);
    r3 = DYMsg(self, @selector(minVal));
    r4 = DYMsg(self, @selector(maxVal));
    r5 = DYMsg(self, @selector(minVal));
    r6 = DYMsg(self, @selector(maxVal));
    r7 = DYMsg(self, @selector(minVal));
    tmp8 = ((r6 < ((r7 > ((r4 - r5) + r3)) ? r7 : ((r4 - r5) + r3))) ? r6 : ((r7 > ((r4 - r5) + r3)) ? r7 : ((r4 - r5) + r3)));
    r9 = DYMsg(self, @selector(value));
    if (tmp8 == r9) goto label_0x4b1de0;
    r10 = DYMsg(self, @selector(setValue:), tmp8);
    r11 = DYMsg(self->_tickHaptic, @selector(selectionChanged));
    r12 = DYMsg(self, @selector(setNeedsLayout));
    r13 = DYMsg(self, @selector(onValueChanged));
    if (!r13) goto label_0x4b1de0;
    r14 = DYMsg(self, @selector(onValueChanged));
    (r14[0x10])(r14, tmp8, tmp8);
    return;
    return;

label_0x4b1de0: ;
    return;
}

// [0x4b1de8..0x4b1e74]
- (BOOL)beginTrackingWithTouch:(id)touch withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    r1 = DYMsg(self->_tickHaptic, @selector(prepare));
    r2 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x8, withEvent);
    r3 = DYMsg(touch, @selector(locationInView:), self);
    r4 = DYMsg(self, @selector(updateFromTouchPoint:), self);
    return 1;
}

// [0x4b1e74..0x4b1e98]
- (BOOL)continueTrackingWithTouch:(id)touch withEvent:(id)withEvent {
    DYVal r1, r2;
    r1 = DYMsg(touch, @selector(locationInView:), self);
    r2 = DYMsg(self, @selector(updateFromTouchPoint:), self);
    return 1;
}

// [0x4b1e98..0x4b1ed0]
- (void)endTrackingWithTouch:(id)touch withEvent:(id)withEvent {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x8, withEvent);
    return;
}

// [0x4b1ed0..0x4b1f08]
- (void)cancelTrackingWithEvent:(id)event {
    DYVal r1;
    DYVal local_0x8;
    DYVal v3;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x8, v3);
    return;
}

// [0x4b1f08..0x4b1f14]
- (NSInteger)minVal {
    return self->_minVal;
}

// [0x4b1f14..0x4b1f20]
- (void)setMinVal:(NSInteger)minVal {
    self->_minVal = minVal;
    return;
}

// [0x4b1f20..0x4b1f2c]
- (NSInteger)maxVal {
    return self->_maxVal;
}

// [0x4b1f2c..0x4b1f38]
- (void)setMaxVal:(NSInteger)maxVal {
    self->_maxVal = maxVal;
    return;
}

// [0x4b1f38..0x4b1f44]
- (NSInteger)value {
    return self->_value;
}

// [0x4b1f44..0x4b1f50]
- (void)setValue:(NSInteger)value {
    self->_value = value;
    return;
}

// [0x4b1f50..0x4b1f5c]
- (id /* block */)onValueChanged {
    return self->_onValueChanged;
}

// [0x4b1f5c..0x4b1f68]
- (void)setOnValueChanged:(id /* block */)onValueChanged {
    self->_onValueChanged = onValueChanged;
    return;
}


@end
