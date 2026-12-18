// ============================================================================
//  DIInsBouncingDotsFooterView.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsBouncingDotsFooterView : UIView
//  Layout    : Binary Class @ 0x888158 | Instance Size: 24 bytes
//  Members   : 2 ivars, 2 properties, 10 methods, 14 helper/hook funcs
//  Class Refs: CAKeyframeAnimation, CAMediaTimingFunction, NSArray, NSMutableArray, NSString, UIColor, UIImage, UIView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x40e7bc..0x40e880]
DYVal hook_or_fn_0x40e7bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x40e878;
    r1 = [(id)*(arg0 + 0x20) item];
    if (!r1) goto label_0x40e878;
    r2 = [(id)*(arg0 + 0x20) item];
    r3 = [(id)r2 setLikedPresetIdx:arg1];
    r4 = [(id)*(arg0 + 0x20) refreshControls];
    r5 = [(id)*(arg0 + 0x20) onStateChanged];
    if (!r5) goto label_0x40e878;
    r6 = [(id)*(arg0 + 0x20) onStateChanged];
    return (r6[0x10])(r6, arg1, arg1, arg3);
    return *(arg0 + 0x20);

label_0x40e878: ;
    return v0;
}

// [0x40e880..0x40e944]
DYVal hook_or_fn_0x40e880(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x40e93c;
    r1 = [(id)*(arg0 + 0x20) item];
    if (!r1) goto label_0x40e93c;
    r2 = [(id)*(arg0 + 0x20) item];
    r3 = [(id)r2 setLikedPresetIdx:arg1];
    r4 = [(id)*(arg0 + 0x20) refreshControls];
    r5 = [(id)*(arg0 + 0x20) onStateChanged];
    if (!r5) goto label_0x40e93c;
    r6 = [(id)*(arg0 + 0x20) onStateChanged];
    return (r6[0x10])(r6, arg1, arg1, arg3);
    return *(arg0 + 0x20);

label_0x40e93c: ;
    return v0;
}

// [0x40e944..0x40ea08]
DYVal hook_or_fn_0x40e944(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x8;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x40e9f8;
    r1 = [(id)*(arg0 + 0x20) item];
    if (!r1) goto label_0x40e9f8;
    r2 = [(id)*(arg0 + 0x20) item];
    r3 = [(id)*(arg0 + 0x20) item];
    r4 = [(id)r3 isFollowed];
    r5 = hook_or_fn_0x401f24(r2, (arg0 + 0x20), &local_0x8, arg3);

label_0x40e9f8: ;
    return v0;
    r6 = __Unwind_Resume(v0);
    return (DYVal)DYVal();
}

// [0x40ea08..0x40ea8c]
DYVal hook_or_fn_0x40ea08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x40ea84;
    r1 = [(id)*(arg0 + 0x20) refreshControls];
    r2 = [(id)*(arg0 + 0x20) setNeedsLayout];
    r3 = [(id)*(arg0 + 0x20) onStateChanged];
    if (!r3) goto label_0x40ea84;
    r4 = [(id)*(arg0 + 0x20) onStateChanged];
    return (r4[0x10])(r4, arg1, arg2, arg3);
    return *(arg0 + 0x20);

label_0x40ea84: ;
    return v0;
}

// [0x40ea8c..0x40eb18] // Refs: UIImage
DYVal hook_or_fn_0x40ea8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    if (arg3) goto label_0x40eb0c;
    r1 = [(id)arg1 length];
    if (r1 < 64) goto label_0x40eb0c;
    r2 = [UIImage imageWithData:arg1];
    if (!r2) goto label_0x40eb08;
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg1, arg3);
    return arg1;

label_0x40eb08: ;
label_0x40eb0c: ;
    return (DYVal)DYVal();
}

// [0x40eb18..0x40ec28]
DYVal hook_or_fn_0x40eb18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x60;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [(id)arg1 setTransform:&local_0x60];
    r2 = [(id)arg1 setFrame:CGRectMake(CGAffineTransformIdentity[0x20], d1, d2, d3)];
    r3 = DY_SDK_CALL(CGAffineTransformMakeScale, r2, arg1, &local_0x60, arg3);
    r4 = [(id)arg1 setTransform:&local_0x60];
    if ((arg0[0x30] & 1)) goto label_0x40eb94;
    r5 = [(id)arg1 setAlpha:arg0[0x28]];
    r6 = [(id)arg1 setUserInteractionEnabled:&local_0x60];
    if (!arg2) goto label_0x40ebfc;
    r7 = [(id)arg2 setTransform:&local_0x60];
    r8 = [(id)arg2 setFrame:CGRectMake(CGAffineTransformIdentity[0x20], d1, d2, d3)];
    r9 = DY_SDK_CALL(CGAffineTransformMakeScale, r8, arg1, &local_0x60, arg3);
    r10 = [(id)arg2 setTransform:&local_0x60];
    if ((arg0[0x30] & 1)) goto label_0x40ebf8;
    r11 = [(id)arg2 setAlpha:arg0[0x28]];
    return arg1;

label_0x40eb94: ;
label_0x40ebf8: ;
label_0x40ebfc: ;
    return (DYVal)DYVal();
}

// [0x40ec28..0x40ec90]
DYVal hook_or_fn_0x40ec28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = [(id)*(arg0 + 0x30) loadedMusicURL];
    r2 = [(id)r1 isEqualToString:arg0[0x20]];
    if (!r2) goto label_0x40ec88;
    r3 = [(id)*(arg0 + 0x30) musicCoverIV];
    r4 = [(id)r3 setImage:arg0[0x28]];
    return *(arg0 + 0x30);

label_0x40ec88: ;
    return v0;
}

// [0x40ec90..0x40ecdc]
DYVal hook_or_fn_0x40ec90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = [arg0[0x20] pauseGlassView];
    r2 = [(id)r1 setAlpha:1];
    r3 = [arg0[0x20] pauseGlassView];
    r4 = [(id)r3 setTransform:&local_0x0];
    return r3;
}

// [0x40ecdc..0x40ed30]
DYVal hook_or_fn_0x40ecdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    r1 = [arg0[0x20] pauseGlassView];
    r2 = [(id)r1 setAlpha:0.0];
    r3 = DY_SDK_CALL(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r4 = [arg0[0x20] pauseGlassView];
    r5 = [(id)r4 setTransform:&local_0x0];
    return r4;
}

// [0x40ed30..0x40ed94]
DYVal hook_or_fn_0x40ed30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    double d8 = 0.0;
    if (!arg1) goto label_0x40ed8c;
    r1 = [arg0[0x20] pauseGlassView];
    r2 = [(id)r1 alpha];
    if (d8 <= 0.05) goto label_0x40ed8c;
    r3 = [arg0[0x20] pauseGlassView];
    r4 = [(id)r3 setHidden:1];
    return r3;

label_0x40ed8c: ;
    return v0;
}

// [0x40ed94..0x40ee3c] // Refs: NSString
DYVal hook_or_fn_0x40ed94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r3, tmp1, tmp2;
    DYVal v0, v2, v8, v9;
    tmp1 = ((v9 != 0x7ff0000000000000) ? ((v8 >= 0) ? 0 : ((v9 - 1) < 4503599627370495)) : (0 + 1));
    tmp2 = ((((v8 >= 0) ? 0 : ((v9 + 0xfff0000000000000) < 0x3ff)) != 0) ? 0 : ((v9 <= 0x7ff0000000000000) ? tmp1 : (0 + 1)));
    if (tmp2 < 0xe10) goto label_0x40ee18;
    goto label_0x40ee28;

label_0x40ee28: ;
    r3 = [(id)v0 stringWithFormat:v2];
    return r3;

label_0x40ee18: ;
    return (DYVal)DYVal();
}

// [0x40ee3c..0x40ee60]
DYVal hook_or_fn_0x40ee3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) refreshXProgressUI];
    return *(arg0 + 0x20);
}

// [0x40ee60..0x40eec0]
DYVal hook_or_fn_0x40ee60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = [(id)*(arg0 + 0x20) onToggleHeroMute];
    if (!r1) goto label_0x40eeb8;
    r2 = [(id)*(arg0 + 0x20) onToggleHeroMute];
    return (r2[0x10])(r2, arg1, arg2, arg3);
    return *(arg0 + 0x20);

label_0x40eeb8: ;
    return v0;
}

// [0x40eec0..0x40ef20]
DYVal hook_or_fn_0x40eec0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = [(id)*(arg0 + 0x20) onTogglePlay];
    if (!r1) goto label_0x40ef18;
    r2 = [(id)*(arg0 + 0x20) onTogglePlay];
    return (r2[0x10])(r2, arg1, arg2, arg3);
    return *(arg0 + 0x20);

label_0x40ef18: ;
    return v0;
}

#pragma mark - @implementation DIInsBouncingDotsFooterView

@implementation DIInsBouncingDotsFooterView

// [0x40ef20..0x40efdc]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x40efd0;
    r2 = [(id)r1 setUserInteractionEnabled:0];
    r3 = [NSMutableArray arrayWithCapacity:3];
    if (!3) goto label_0x40efb8;

label_0x40ef70: ;
    r4 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, 7, 7)];
    r5 = [(id)r4 layer];
    r6 = [(id)r5 setCornerRadius:3.5];
    r7 = [(id)r4 setAlpha:0.0];
    r8 = [(id)r1 addSubview:r4];
    r9 = [(id)r3 addObject:r4];
    if ((3 - 1)) goto label_0x40ef70;
    r10 = [(id)r3 copy];
    r1->_dots = r10;
    r11 = [(id)r1 refreshTheme];

label_0x40efd0: ;
    return r1;

label_0x40efb8: ;
    return (id)DYVal();
}

// [0x40efdc..0x40f0a8]
- (void)refreshTheme {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v2, v3, v30, v4, v5, v8;
    r1 = hook_or_fn_0x3f5004(self, v30);
    if (!(r1 & 1)) goto label_0x40f018;
    goto label_0x40f028;

label_0x40f018: ;

label_0x40f028: ;
    r2 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r3 = [self dots];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x40f08c;

label_0x40f060: ;
    if ((*v8) == g_data_0x5c1000) goto label_0x40f070;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = [(*v8)[0] setBackgroundColor:r2];
    if ((0 + 1) < r4) goto label_0x40f064;
    r7 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x40f060;
    if ((*stack_chk_guard) != (*v8)) goto label_0x40f0a4;
    return;

label_0x40f0a4: ;

label_0x40f064: ;
label_0x40f070: ;
label_0x40f08c: ;
    return;
}

// [0x40f0a8..0x40f16c]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = [self bounds];
    r5 = DY_SDK_CALL(CGRectGetHeight, r4, @selector(layoutSubviews));

label_0x40f100: ;
    r6 = [self dots];
    r7 = [(id)r6 count];
    if (0 >= r7) goto label_0x40f164;
    r8 = [self dots];
    r9 = [(id)r8 objectAtIndexedSubscript:0];
    r10 = [(id)r9 setCenter:0];
    goto label_0x40f100;

label_0x40f164: ;
    return;
}

// [0x40f16c..0x40f408]
- (void)startAnimating {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x20;
    DYVal stack_chk_guard, v30;
    r1 = [self animating];
    if (!(r1 & 1)) goto label_0x40f1a0;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x40f404;
    return;
    r2 = [self setAnimating:1];
    r3 = [self refreshTheme];
    r4 = DY_SDK_CALL(CACurrentMediaTime, r3, v30, 1);

label_0x40f1f8: ;
    r5 = [self dots];
    r6 = [(id)r5 count];
    if (0 >= r6) goto label_0x40f190;
    r7 = [self dots];
    r8 = [(id)r7 objectAtIndexedSubscript:0];
    r9 = [(id)r8 setAlpha:1];
    r10 = [(id)r8 layer];
    r11 = [(id)r10 removeAllAnimations];
    r12 = [CAKeyframeAnimation animationWithKeyPath:@"transform.translation.y"];
    r13 = [(id)r12 setValues:@[@(0.0), @(-6.0), @(0.0), @(0.0)]];
    r14 = [(id)r12 setKeyTimes:@[@(0.0), @(0.28), @(0.58), @(1.0)]];
    r15 = [(id)r12 setDuration:@[@(0.0), @(0.28), @(0.58), @(1.0)]];
    r16 = [(id)r12 setBeginTime:@[@(0.0), @(0.28), @(0.58), @(1.0)]];
    r17 = [(id)r12 setRepeatCount:@[@(0.0), @(0.28), @(0.58), @(1.0)]];
    r18 = [CAMediaTimingFunction functionWithName:@[@(0.0), @(0.28), @(0.58), @(1.0)]];
    r19 = [CAMediaTimingFunction functionWithName:@[@(0.0), @(0.28), @(0.58), @(1.0)]];
    r20 = [CAMediaTimingFunction functionWithName:(*kCAMediaTimingFunctionLinear)];
    r21 = [NSArray arrayWithObjects:&local_0x20 count:3];
    r22 = [(id)r12 setTimingFunctions:r21];
    r23 = [CAKeyframeAnimation animationWithKeyPath:@"opacity"];
    r24 = [(id)r23 setValues:@[@(0.38), @(1.0), @(0.38), @(0.38)]];
    r25 = [(id)r23 setKeyTimes:@[@(0.0), @(0.28), @(0.58), @(1.0)]];
    r26 = [(id)r23 setDuration:@[@(0.0), @(0.28), @(0.58), @(1.0)]];
    r27 = [(id)r23 setBeginTime:@[@(0.0), @(0.28), @(0.58), @(1.0)]];
    r28 = [(id)r23 setRepeatCount:@[@(0.0), @(0.28), @(0.58), @(1.0)]];
    r29 = [(id)r8 layer];
    r30 = [(id)r29 addAnimation:r12 forKey:@"di_dot_y"];
    r31 = [(id)r8 layer];
    r32 = [(id)r31 addAnimation:r23 forKey:@"di_dot_a"];
    goto label_0x40f1f8;

label_0x40f404: ;

label_0x40f190: ;
label_0x40f1a0: ;
    return;
}

// [0x40f408..0x40f4a0]
- (void)stopAnimating {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [self setAnimating:0];
    r2 = [self dots];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x40f488;

label_0x40f444: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x40f454;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x40f454: ;
    r5 = [v8[0] layer];
    r6 = [(id)r5 removeAllAnimations];
    r7 = [v8[0] setAlpha:0.0];
    if ((0 + 1) < r3) goto label_0x40f448;
    r8 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x40f444;
    if ((*stack_chk_guard) != v8) goto label_0x40f49c;
    return;

label_0x40f49c: ;

label_0x40f448: ;
label_0x40f488: ;
    return;
}

// [0x40f4a0..0x40f4ac]
- (id)dots {
    return self->_dots;
}

// [0x40f4ac..0x40f4d8]
- (void)setDots:(id)dots {
    self->_dots = dots;
    return;
}

// [0x40f4d8..0x40f4e4]
- (BOOL)animating {
    return self->_animating;
}

// [0x40f4e4..0x40f4f0]
- (void)setAnimating:(BOOL)animating {
    self->_animating = animating;
    return;
}

// [0x40f4f0..0x40f4fc]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
