// ============================================================================
//  DIInsLiveRightSpacingHUD.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsLiveRightSpacingHUD : UIView <UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x888978 | Instance Size: 56 bytes
//  Members   : 6 ivars, 10 properties, 22 methods, 8 helper/hook funcs
//  Pref Keys : DYInsDYskinHomeRailVerticalOffset, DYInsXStyleEnabled
//  Class Refs: NSNotificationCenter, NSString, NSUserDefaults, TKKSConfig, UIBlurEffect, UIButton, UIColor, UIControl (+7 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x44ce84..0x44cf74] // Keys: DYInsDYskinHomeRailVerticalOffset | Refs: NSNotificationCenter, NSUserDefaults, TKKSConfig
DYVal hook_or_fn_0x44ce84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal w1;
    g_data_0x88bf0a = 1;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 setInteger:0 forKey:@"DYInsDYskinHomeRailVerticalOffset"];
    if (!DY_SDK_CALL(NSClassFromString, @"TKKSConfig")) goto label_0x44cf2c;
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"TKKSConfig"), @selector(shared), 0, @"DYInsDYskinHomeRailVerticalOffset");
    if (!(r3 & 1)) goto label_0x44cf2c;
    r4 = [DY_SDK_CALL(NSClassFromString, @"TKKSConfig") performSelector:@selector(shared)];
    r5 = [(id)r4 setValue:0x802590 forKey:@"homeRailVerticalOffset"];

label_0x44cf2c: ;
    r6 = hook_or_fn_0x44cbd8();
    r7 = NSNotificationCenter.defaultCenter;
    r8 = [(id)r7 postNotificationName:@"DIInsRightStackLiveDidChangeNotification" object:0];
    return r1;
    if (w1 != 1) goto label_0x44cf70;
    r9 = DY_SDK_CALL(objc_begin_catch, r1, @"DIInsRightStackLiveDidChangeNotification", 0);
    r10 = DY_SDK_CALL(objc_end_catch, r9, @"DIInsRightStackLiveDidChangeNotification", 0);
    goto label_0x44cf28;

label_0x44cf70: ;
    r11 = __Unwind_Resume();

label_0x44cf28: ;
    return (DYVal)DYVal();
}

// [0x44cf74..0x44d008] // Refs: UIControl, UIScrollView
DYVal hook_or_fn_0x44cf74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [(id)arg0 view];
    if (!r1) goto label_0x44cff0;

label_0x44cfac: ;
    r2 = [UIControl class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2);
    if ((r3 & 1)) goto label_0x44cfec;
    r4 = [UIScrollView class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r4);
    if ((r5 & 1)) goto label_0x44cfec;
    r6 = [(id)r1 superview];
    if (!r6) goto label_0x44cff0;
    goto label_0x44cfac;

label_0x44cff0: ;
    return (r6 != 0);

label_0x44cfec: ;
    return (DYVal)DYVal();
}

// [0x44d008..0x44d038]
DYVal hook_or_fn_0x44d008(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = hook_or_fn_0x44d0c8(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x44d02c;
    r2 = hook_or_fn_0x44cce8(r1, arg1, arg2, arg3);

label_0x44d02c: ;
    return v0;
}

// [0x44d038..0x44d068]
DYVal hook_or_fn_0x44d038(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = hook_or_fn_0x44d0c8(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x44d05c;
    r2 = hook_or_fn_0x44cce8(r1, arg1, arg2, arg3);

label_0x44d05c: ;
    return v0;
}

// [0x44d068..0x44d098]
DYVal hook_or_fn_0x44d068(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = hook_or_fn_0x44d0c8(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x44d08c;
    r2 = hook_or_fn_0x44cce8(r1, arg1, arg2, arg3);

label_0x44d08c: ;
    return v0;
}

// [0x44d098..0x44d0c8]
DYVal hook_or_fn_0x44d098(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = hook_or_fn_0x44d0c8(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x44d0bc;
    r2 = hook_or_fn_0x44cce8(r1, arg1, arg2, arg3);

label_0x44d0bc: ;
    return v0;
}

// [0x44d0c8..0x44d104] // Keys: DYInsXStyleEnabled | Refs: NSUserDefaults
DYVal hook_or_fn_0x44d0c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 boolForKey:@"DYInsXStyleEnabled"];
    return r2;
}

// [0x44dc14..0x44dc40]
DYVal hook_or_fn_0x44dc14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:0.0];
    r2 = DY_SDK_CALL(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = [arg0[0x20] setTransform:&local_0x0];
    return r3;
}

#pragma mark - @implementation DIInsLiveRightSpacingHUD

@implementation DIInsLiveRightSpacingHUD

// [0x44d104..0x44d560]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67;
    DYVal v3, v5, v6, v7;
    double d1 = 0.0, d10 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x44d548;
    r2 = [(id)r1 layer];
    r3 = [(id)r2 setCornerRadius:22];
    r4 = [(id)r1 layer];
    r5 = [(id)r4 setCornerCurve:(*kCACornerCurveContinuous)];
    r6 = [(id)r1 setClipsToBounds:1];
    r7 = [(id)r1 layer];
    r8 = [(id)r7 setBorderWidth:0.6];
    r9 = [UIColor colorWithWhite:1 alpha:v3];
    r10 = [(id)r9 CGColor];
    r11 = [(id)r1 layer];
    r12 = [(id)r11 setBorderColor:r10];
    r13 = [(id)r1 layer];
    r14 = [(id)r13 setZPosition:r10];
    r15 = [UIBlurEffect effectWithStyle:20];
    r16 = [[UIVisualEffectView alloc] initWithEffect:r15];
    r17 = [(id)r1 bounds];
    r18 = [(id)r16 setFrame:CGRectMake(9999, 0.22, d2, d3)];
    r19 = [(id)r16 setAutoresizingMask:18];
    r20 = [(id)r1 addSubview:r16];
    r21 = DY_SDK_CALL(CGRectGetWidth, r20, @selector(initWithFrame:), r16);
    r22 = [[UILabel alloc] initWithFrame:CGRectMake(16, 12, (d10 + -124), 22)];
    r23 = [(id)r22 setText:@"Ins 右侧控件调节"];
    r24 = [UIFont systemFontOfSize:@"Ins 右侧控件调节" weight:v3];
    r25 = [(id)r22 setFont:r24];
    r26 = [UIColor whiteColor];
    r27 = [(id)r22 setTextColor:r26];
    r28 = [(id)r1 addSubview:r22];
    r29 = [UIButton buttonWithType:1];
    r30 = [(id)r29 setFrame:CGRectMake((d10 + -108), 10, (d10 + -124), 26)];
    r31 = [(id)r29 setTitle:@"重置" forState:0];
    r32 = [UIColor colorWithWhite:@"重置" alpha:0];
    r33 = [(id)r29 setTitleColor:r32 forState:0];
    r34 = [UIFont systemFontOfSize:r32 weight:0];
    r35 = [(id)r29 titleLabel];
    r36 = [(id)r35 setFont:r34];
    r37 = [UIColor colorWithWhite:r34 alpha:0];
    r38 = [(id)r29 setBackgroundColor:r37];
    r39 = [(id)r29 layer];
    r40 = [(id)r39 setCornerRadius:13];
    r41 = [(id)r29 addTarget:r1 action:@selector(handleReset) forControlEvents:64];
    r42 = [(id)r1 addSubview:r29];
    r43 = [UIButton buttonWithType:1];
    r44 = [(id)r43 setFrame:CGRectMake((d10 + -56), 10, 44, 26)];
    r45 = [(id)r43 setTitle:@"完成" forState:0];
    r46 = [UIColor blackColor];
    r47 = [(id)r43 setTitleColor:r46 forState:0];
    r48 = [UIFont systemFontOfSize:r46 weight:0];
    r49 = [(id)r43 titleLabel];
    r50 = [(id)r49 setFont:r48];
    r51 = [UIColor whiteColor];
    r52 = [(id)r43 setBackgroundColor:r51];
    r53 = [(id)r43 layer];
    r54 = [(id)r53 setCornerRadius:13];
    r55 = [(id)r43 addTarget:r1 action:@selector(handleDone) forControlEvents:64];
    r56 = [(id)r1 addSubview:r43];
    r57 = hook_or_fn_0x44dc74(r56, @selector(initWithFrame:), r43, @selector(handleDone));
    r58 = [(id)r1 makeRow:@"控件间距" y:&(r1->_slSpacing) slider:64 min:v5 max:v6 val:v7];
    r1->_lblSpacing = r58;
    r59 = hook_or_fn_0x44d008(r1->_lblSpacing, @selector(initWithFrame:), @"控件间距", &(r1->_slSpacing));
    r60 = [(id)r1 makeRow:@"左右偏移 X" y:&(r1->_slX) slider:64 min:v5 max:v6 val:v7];
    r1->_lblX = r60;
    r61 = hook_or_fn_0x44d038(r1->_lblX, @selector(initWithFrame:), @"左右偏移 X", &(r1->_slX));
    r62 = [(id)r1 makeRow:@"上下偏移 Y" y:&(r1->_slY) slider:64 min:v5 max:v6 val:v7];
    r1->_lblY = r62;
    r63 = [(id)r1 refreshLabels];
    r64 = [[UIPanGestureRecognizer alloc] initWithTarget:r1 action:@selector(handlePan:)];
    r65 = [(id)r64 setDelegate:r1];
    r66 = [(id)r64 setCancelsTouchesInView:0];
    r67 = [(id)r1 addGestureRecognizer:r64];

label_0x44d548: ;
    return r1;
}

// [0x44d560..0x44d704]
- (id)makeRow:(id)makeRow y:(double)y slider:(id *)slider min:(float)min max:(float)max val:(float)val {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal v30;
    double d11 = 0.0, d12 = 0.0;
    r1 = [self bounds];
    r2 = DY_SDK_CALL(CGRectGetWidth, r1, v30, makeRow, y);
    r3 = [[UILabel alloc] initWithFrame:CGRectMake(16, y, 88, 16)];
    r4 = [(id)r3 setText:makeRow];
    r5 = [UIFont systemFontOfSize:makeRow weight:y];
    r6 = [(id)r3 setFont:r5];
    r7 = [UIColor colorWithWhite:r5 alpha:y];
    r8 = [(id)r3 setTextColor:r7];
    r9 = [self addSubview:r3];
    r10 = [[UILabel alloc] initWithFrame:CGRectMake((d12 + -76), 1, 60, 16)];
    r11 = [(id)r10 setTextAlignment:2];
    r12 = [UIFont monospacedDigitSystemFontOfSize:2 weight:y];
    r13 = [(id)r10 setFont:r12];
    r14 = [UIColor whiteColor];
    r15 = [(id)r10 setTextColor:r14];
    r16 = [self addSubview:r10];
    r17 = [[UISlider alloc] initWithFrame:CGRectMake(16, (d11 + 16), (d12 + -32), 26)];
    r18 = [(id)r17 setMinimumValue:r10];
    r19 = [(id)r17 setMaximumValue:r10];
    r20 = [(id)r17 setValue:r10];
    r21 = [UIColor whiteColor];
    r22 = [(id)r17 setMinimumTrackTintColor:r21];
    r23 = [UIColor colorWithWhite:r21 alpha:y];
    r24 = [(id)r17 setMaximumTrackTintColor:r23];
    r25 = [(id)r17 addTarget:self action:@selector(handleChanged) forControlEvents:0x1000];
    r26 = [(id)r17 addTarget:self action:@selector(handleCommit) forControlEvents:448];
    r27 = [self addSubview:r17];
    if (!y) goto label_0x44d6f0;
    *y = r17;
    return r10;

label_0x44d6f0: ;
    return (id)DYVal();
}

// [0x44d704..0x44d71c]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldReceiveTouch:(id)shouldReceiveTouch {
    DYVal r1;
    r1 = hook_or_fn_0x44cf74(shouldReceiveTouch, gestureRecognizer, shouldReceiveTouch);
    return r1;
}

// [0x44d71c..0x44d824]
- (void)refreshLabels {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = [self slSpacing];
    r2 = [(id)r1 value];
    r3 = [NSString stringWithFormat:@"%ldpt"];
    r4 = [self lblSpacing];
    r5 = [(id)r4 setText:r3];
    r6 = [self slX];
    r7 = [(id)r6 value];
    r8 = [NSString stringWithFormat:@"%+.0fpt"];
    r9 = [self lblX];
    r10 = [(id)r9 setText:r8];
    r11 = [self slY];
    r12 = [(id)r11 value];
    r13 = [NSString stringWithFormat:@"%+.0fpt"];
    r14 = [self lblY];
    r15 = [(id)r14 setText:r13];
    return;
}

// [0x44d824..0x44d8c0]
- (void)handleChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    double d0 = 0.0;
    r1 = [self refreshLabels];
    g_data_0x88bf0a = 1;
    r2 = [self slSpacing];
    r3 = [(id)r2 value];
    g_data_0x88b3f8 = d0;
    r4 = [self slX];
    r5 = [(id)r4 value];
    g_data_0x8904d0 = d0;
    r6 = [self slY];
    r7 = [(id)r6 value];
    g_data_0x8904d8 = d0;
    r8 = NSNotificationCenter.defaultCenter;
    r9 = [(id)r8 postNotificationName:@"DIInsRightStackLiveDidChangeNotification" object:0];
    return;
}

// [0x44d8c0..0x44d8c4]
- (void)handleCommit {
    hook_or_fn_0x44cbd8(self);
    return;
}

// [0x44d8c4..0x44d934]
- (void)handleReset {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v2;
    r1 = [self slSpacing];
    r2 = [(id)r1 setValue:v2];
    r3 = [self slX];
    r4 = [(id)r3 setValue:v2];
    r5 = [self slY];
    r6 = [(id)r5 setValue:v2];
    r7 = [self handleChanged];
    hook_or_fn_0x44cbd8(r7);
    return;
}

// [0x44d934..0x44d98c]
- (void)handleDone {
    DYVal r1, r2;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = hook_or_fn_0x44cbd8(self);
    r2 = [UIView animateWithDuration:&local_0x28 animations:&local_0x0 completion:v4];
    return;
}

// [0x44d98c..0x44da8c]
- (void)handlePan:(id)handlePan {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v2, v3, v30;
    r1 = [self superview];
    r2 = [handlePan translationInView:r1];
    r3 = [self center];
    r4 = [self superview];
    if (!r4) goto label_0x44da54;
    r5 = [self bounds];
    r6 = DY_SDK_CALL(CGRectGetWidth, r5, v30, r1);
    r7 = [self bounds];
    r8 = DY_SDK_CALL(CGRectGetHeight, r7, v30, r1);
    r9 = [self superview];
    r10 = [(id)r9 bounds];
    r11 = DY_SDK_CALL(CGRectGetWidth, r10, v30, r1);
    r12 = [self superview];
    r13 = [(id)r12 bounds];
    r14 = DY_SDK_CALL(CGRectGetHeight, r13, v30, r1);

label_0x44da54: ;
    r15 = [self setCenter:v2];
    r16 = [self superview];
    r17 = [handlePan setTranslation:r16 inView:v3];
    return;
}

// [0x44da8c..0x44da98]
- (id)slSpacing {
    return self->_slSpacing;
}

// [0x44da98..0x44dac4]
- (void)setSlSpacing:(id)slSpacing {
    self->_slSpacing = slSpacing;
    return;
}

// [0x44dac4..0x44dad0]
- (id)slX {
    return self->_slX;
}

// [0x44dad0..0x44dafc]
- (void)setSlX:(id)slX {
    self->_slX = slX;
    return;
}

// [0x44dafc..0x44db08]
- (id)slY {
    return self->_slY;
}

// [0x44db08..0x44db34]
- (void)setSlY:(id)slY {
    self->_slY = slY;
    return;
}

// [0x44db34..0x44db40]
- (id)lblSpacing {
    return self->_lblSpacing;
}

// [0x44db40..0x44db6c]
- (void)setLblSpacing:(id)lblSpacing {
    self->_lblSpacing = lblSpacing;
    return;
}

// [0x44db6c..0x44db78]
- (id)lblX {
    return self->_lblX;
}

// [0x44db78..0x44dba4]
- (void)setLblX:(id)lblX {
    self->_lblX = lblX;
    return;
}

// [0x44dba4..0x44dbb0]
- (id)lblY {
    return self->_lblY;
}

// [0x44dbb0..0x44dbdc]
- (void)setLblY:(id)lblY {
    self->_lblY = lblY;
    return;
}

// [0x44dbdc..0x44dc14]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
