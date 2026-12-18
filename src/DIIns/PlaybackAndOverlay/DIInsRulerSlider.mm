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
    r1 = [arg0[0x20]->_knob setTransform:&local_0x0];
    return r1;
}

// [0x4b1fd0..0x4b1ffc]
DYVal hook_or_fn_0x4b1fd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = [arg0[0x20]->_knob setTransform:&local_0x0];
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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x4b19e0;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [UISelectionFeedbackGenerator new];
    r1->_tickHaptic = r4;
    r5 = [UIView new];
    r1->_ticksContainer = r5;
    r6 = [r1->_ticksContainer setUserInteractionEnabled:0];
    r7 = [(id)r1 addSubview:r1->_ticksContainer];
    r8 = [NSMutableArray array];
    if (!25) goto label_0x4b18ac;
    r9 = [UIView new];
    r10 = [(id)r9 layer];
    r11 = [(id)r10 setCornerRadius:0.75];
    r12 = [r1->_ticksContainer addSubview:r9];
    r13 = [(id)r8 addObject:r9];
    if ((25 - 1)) goto label_0x4b1878;

label_0x4b18ac: ;
    r1->_tickViews = r8;
    r14 = [UIView new];
    r1->_trackBg = r14;
    r15 = [r1->_trackBg setUserInteractionEnabled:0];
    r16 = [r1->_trackBg layer];
    r17 = [(id)r16 setCornerRadius:2];
    r18 = [(id)r1 addSubview:r1->_trackBg];
    r19 = [UIView new];
    r1->_trackFill = r19;
    r20 = [r1->_trackFill setUserInteractionEnabled:0];
    r21 = [r1->_trackFill layer];
    r22 = [(id)r21 setCornerRadius:2];
    r23 = [(id)r1 addSubview:r1->_trackFill];
    r24 = [UIView new];
    r1->_knob = r24;
    r25 = [r1->_knob setUserInteractionEnabled:0];
    r26 = [r1->_knob layer];
    r27 = [(id)r26 setCornerRadius:13];
    r28 = [UIColor blackColor];
    r29 = [(id)r28 CGColor];
    r30 = [r1->_knob layer];
    r31 = [(id)r30 setShadowColor:r29];
    r32 = [r1->_knob layer];
    r33 = [(id)r32 setShadowOpacity:r29];
    r34 = [r1->_knob layer];
    r35 = [(id)r34 setShadowRadius:r29];
    r36 = [r1->_knob layer];
    r37 = [(id)r36 setShadowOffset:r29];
    r38 = [(id)r1 addSubview:r1->_knob];

label_0x4b19e0: ;
    return r1;

label_0x4b1878: ;
    return (id)DYVal();
}

// [0x4b19ec..0x4b1a50]
- (double)ratioForValue:(NSInteger)ratioForValue {
    DYVal r1, r2, r3, r4, r5;
    double d0 = 0.0;
    r1 = [self maxVal];
    r2 = [self minVal];
    if (r1 <= r2) goto label_0x4b1a48;
    r3 = [self minVal];
    r4 = [self maxVal];
    r5 = [self minVal];

label_0x4b1a48: ;
    return d0;
}

// [0x4b1a50..0x4b1cfc]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal v8, v9;
    double d1 = 0.0, d10 = 0.0, d12 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = [self bounds];
    r5 = DY_SDK_CALL(CGRectGetHeight, r4, @selector(layoutSubviews));
    r6 = [self->_ticksContainer setFrame:CGRectMake(14, 2, d2, 18)];
    r7 = [self->_tickViews count];
    r8 = [self value];
    r9 = [self ratioForValue:r8];

label_0x4b1b00: ;
    if (r7 == 0) goto label_0x4b1bd8;
    r10 = [self->_tickViews objectAtIndexedSubscript:0];
    if (r7 < 2) goto label_0x4b1b38;

label_0x4b1b38: ;
    r11 = [(id)r10 setFrame:CGRectMake((d10 + d15), (d9 - d3), 1.5, d3)];
    if (d10 hi d12) goto label_0x4b1b7c;
    r12 = hook_or_fn_0x4b078c(r11);
    goto label_0x4b1b8c;

label_0x4b1b7c: ;
    r13 = hook_or_fn_0x4b17ac();
    r14 = [(id)r10 setBackgroundColor:r13];
    if (d10 hi d12) goto label_0x4b1bb0;
    goto label_0x4b1bc4;

label_0x4b1bc4: ;
    r15 = [(id)r10 setAlpha:v9[v8]];
    goto label_0x4b1b00;

label_0x4b1bd8: ;
    r16 = hook_or_fn_0x4b17cc();
    r17 = [self->_trackBg setBackgroundColor:r16];
    r18 = [self->_trackBg setFrame:CGRectMake(14, d1, d2, 4)];
    r19 = hook_or_fn_0x4b078c(r18, r16);
    r20 = [self->_trackFill setBackgroundColor:r19];
    r21 = [self->_trackFill setFrame:CGRectMake(14, d1, d2, 4)];
    r22 = [UIColor whiteColor];
    r23 = [self->_knob setBackgroundColor:r22];
    r24 = [self->_knob layer];
    r25 = [(id)r24 setBorderWidth:1.5];
    r26 = hook_or_fn_0x4b078c(r24, r22);
    r27 = [(id)r26 CGColor];
    r28 = [self->_knob layer];
    r29 = [(id)r28 setBorderColor:r27];
    r30 = [self->_knob setFrame:CGRectMake(((d8 + 14) + -13), (((d1 + -18) + 2) + -13), 26, 26)];
    return;

label_0x4b1b8c: ;
label_0x4b1bb0: ;
    return;
}

// [0x4b1cfc..0x4b1de8]
- (void)updateFromTouchPoint:(CGPoint)updateFromTouchPoint {
    DYVal r1, r2, r3, r4, r5, r6, r7, r9, r10, r11, r12, r13, r14, tmp8;
    r1 = [self bounds];
    r2 = DY_SDK_CALL(CGRectGetWidth, r1, updateFromTouchPoint);
    r3 = [self minVal];
    r4 = [self maxVal];
    r5 = [self minVal];
    r6 = [self maxVal];
    r7 = [self minVal];
    tmp8 = ((r6 < ((r7 > ((r4 - r5) + r3)) ? r7 : ((r4 - r5) + r3))) ? r6 : ((r7 > ((r4 - r5) + r3)) ? r7 : ((r4 - r5) + r3)));
    r9 = [self value];
    if (tmp8 == r9) goto label_0x4b1de0;
    r10 = [self setValue:tmp8];
    r11 = [self->_tickHaptic selectionChanged];
    r12 = [self setNeedsLayout];
    r13 = [self onValueChanged];
    if (!r13) goto label_0x4b1de0;
    r14 = [self onValueChanged];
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
    r1 = [self->_tickHaptic prepare];
    r2 = [UIView animateWithDuration:&local_0x8 animations:withEvent];
    r3 = [touch locationInView:self];
    r4 = [self updateFromTouchPoint:self];
    return 1;
}

// [0x4b1e74..0x4b1e98]
- (BOOL)continueTrackingWithTouch:(id)touch withEvent:(id)withEvent {
    DYVal r1, r2;
    r1 = [touch locationInView:self];
    r2 = [self updateFromTouchPoint:self];
    return 1;
}

// [0x4b1e98..0x4b1ed0]
- (void)endTrackingWithTouch:(id)touch withEvent:(id)withEvent {
    DYVal r1;
    DYVal local_0x8;
    r1 = [UIView animateWithDuration:&local_0x8 animations:withEvent];
    return;
}

// [0x4b1ed0..0x4b1f08]
- (void)cancelTrackingWithEvent:(id)event {
    DYVal r1;
    DYVal local_0x8;
    DYVal v3;
    r1 = [UIView animateWithDuration:&local_0x8 animations:v3];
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

// [0x4b1f68..0x4b1fa4]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
