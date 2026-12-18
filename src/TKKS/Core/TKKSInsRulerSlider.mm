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
    r1 = [arg0[0x20]->_knob setTransform:&local_0x0];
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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x136c5c;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r1->_minVal = 10;
    r1->_maxVal = 100;
    r1->_value = 78;
    r4 = [UISelectionFeedbackGenerator new];
    r1->_haptic = r4;
    r5 = [UIView new];
    r1->_ticksWrap = r5;
    r6 = [r1->_ticksWrap setUserInteractionEnabled:0];
    r7 = [(id)r1 addSubview:r1->_ticksWrap];
    r8 = [NSMutableArray arrayWithCapacity:25];
    if (!25) goto label_0x136b28;
    r9 = [UIView new];
    r10 = [(id)r9 layer];
    r11 = [(id)r10 setCornerRadius:0.75];
    r12 = [r1->_ticksWrap addSubview:r9];
    r13 = [(id)r8 addObject:r9];
    if ((25 - 1)) goto label_0x136af4;

label_0x136b28: ;
    r1->_ticks = r8;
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
    r27 = [(id)r26 setCornerRadius:12];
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
    r1 = [super layoutSubviews];
    r2 = [self traitCollection];
    r3 = [(id)r2 userInterfaceStyle];
    if (r3 != 2) goto label_0x136ce8;
    r4 = [UIColor whiteColor];
    goto label_0x136d14;

label_0x136ce8: ;
    r5 = [(id)v0 colorWithWhite:v2 alpha:v3];

label_0x136d14: ;
    r6 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r7 = [self bounds];
    r8 = DY_SDK_CALL(CGRectGetWidth, r7);
    r9 = [self bounds];
    r10 = DY_SDK_CALL(CGRectGetHeight, r9);
    if (r3 <= 2) goto label_0x136d94;

label_0x136d94: ;
    r11 = [self->_ticksWrap setFrame:CGRectMake(12, 2, d2, 18)];
    r12 = [self->_ticks count];

label_0x136df8: ;
    if (r12 == 0) goto label_0x136e8c;
    r13 = [self->_ticks objectAtIndexedSubscript:0];
    if (r12 < 2) goto label_0x136e34;

label_0x136e34: ;
    r14 = [(id)r13 setFrame:CGRectMake((d10 + d15), (d9 - d3), 1.5, d3)];
    r15 = [(id)r13 setBackgroundColor:r5];
    tmp16 = ((d10 hi d12) ? (0x610dd0 + (((v8 + (v8 << 1)) == 0) ? 8 : 0)) : (0x610dc0 + (((v8 + (v8 << 1)) == 0) ? 8 : 0)));
    r17 = [(id)r13 setAlpha:(*tmp16)];
    goto label_0x136df8;

label_0x136e8c: ;
    r18 = [self->_trackBg setBackgroundColor:r6];
    r19 = [self->_trackBg setFrame:CGRectMake(12, d1, d2, 4)];
    r20 = [self->_trackFill setBackgroundColor:r5];
    r21 = [self->_trackFill setFrame:CGRectMake(12, d1, d2, 4)];
    r22 = [UIColor whiteColor];
    r23 = [self->_knob setBackgroundColor:r22];
    r24 = [self->_knob layer];
    r25 = [(id)r24 setBorderWidth:1.5];
    r26 = [(id)r5 CGColor];
    r27 = [self->_knob layer];
    r28 = [(id)r27 setBorderColor:r26];
    r29 = [self->_knob setFrame:CGRectMake(((d8 + 12) + -12), (((d1 + -16) + 2) + -12), 24, 24)];
    return;
}

// [0x136f84..0x137064]
- (void)updateWithPoint:(CGPoint)point {
    DYVal r1, r2, r4, r5, r6, r7, tmp3;
    DYVal v10, v9;
    r1 = [self bounds];
    r2 = DY_SDK_CALL(CGRectGetWidth, r1, point);
    tmp3 = ((self[v10] < ((self[v10] - self[v9]) + self[v9])) ? self[v10] : ((self[v10] - self[v9]) + self[v9]));
    if (((self[v9] > tmp3) ? self[v9] : tmp3) == self->_value) goto label_0x13705c;
    self->_value = ((self[v9] > tmp3) ? self[v9] : tmp3);
    r4 = [self->_haptic selectionChanged];
    r5 = [self setNeedsLayout];
    r6 = [self onValueChanged];
    if (!r6) goto label_0x13705c;
    r7 = [self onValueChanged];
    (r7[0x10])(r7, ((self[v9] > tmp3) ? self[v9] : tmp3), point);
    return;
    return;

label_0x13705c: ;
    return;
}

// [0x137064..0x1370f0]
- (BOOL)beginTrackingWithTouch:(id)touch withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    r1 = [self->_haptic prepare];
    r2 = [UIView animateWithDuration:&local_0x8 animations:withEvent];
    r3 = [touch locationInView:self];
    r4 = [self updateWithPoint:self];
    return 1;
}

// [0x1370f0..0x137114]
- (BOOL)continueTrackingWithTouch:(id)touch withEvent:(id)withEvent {
    DYVal r1, r2;
    r1 = [touch locationInView:self];
    r2 = [self updateWithPoint:self];
    return 1;
}

// [0x137114..0x137158]
- (void)endTrackingWithTouch:(id)touch withEvent:(id)withEvent {
    DYVal r1;
    DYVal local_0x8;
    r1 = [UIView animateWithDuration:&local_0x8 animations:withEvent];
    return;
}

// [0x137158..0x13719c]
- (void)cancelTrackingWithEvent:(id)event {
    DYVal r1;
    DYVal local_0x8;
    DYVal v3;
    r1 = [UIView animateWithDuration:&local_0x8 animations:v3];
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

// [0x1371fc..0x137238]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
