// ============================================================================
//  DIInsIGVariableBlurView.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsIGVariableBlurView : UIView
//  Layout    : Binary Class @ 0x887e88 | Instance Size: 48 bytes
//  Members   : 5 ivars, 5 properties, 17 methods, 1 helper/hook funcs
//  Class Refs: CAFilter, CAGradientLayer, CATransaction, NSArray, UIBlurEffect, UIColor, UIView, UIVisualEffectView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3f64dc..0x3f65cc] // GlobalBlock struct @ 0x74aef8
DYVal __global_block_invoke_0x3f64dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v30;
    double d10 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DY_SDK_CALL(CGColorSpaceCreateDeviceRGB, v30, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(CGBitmapContextCreate, 0, 1, 128, 8);
    if (!128) goto label_0x3f659c;

label_0x3f6544: ;
    if (((d8 / d9) + 1) <= d10) goto label_0x3f6570;
    r3 = DY_SDK_CALL(cos);
    r4 = DY_SDK_CALL(CGContextSetRGBFillColor, r2);
    r5 = DY_SDK_CALL(CGContextFillRect, r2);
    if ((128 - 1)) goto label_0x3f6544;

label_0x3f659c: ;
    r6 = DY_SDK_CALL(CGBitmapContextCreateImage, r2);
    g_data_0x88fa50 = r6;
    r7 = DY_SDK_CALL(CGContextRelease, r2);
    return DY_SDK_CALL(CGColorSpaceRelease, r1, v30);

label_0x3f6570: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsIGVariableBlurView

@implementation DIInsIGVariableBlurView

// [0x3f5c80..0x3f5e88]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x18;
    DYVal stack_chk_guard, v3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x3f5e64;
    r2 = [(id)r1 setUserInteractionEnabled:0];
    r3 = [UIColor clearColor];
    r4 = [(id)r1 setBackgroundColor:r3];
    r5 = [UIBlurEffect effectWithStyle:4];
    r6 = [[UIVisualEffectView alloc] initWithEffect:r5];
    r1->_blurView = r6;
    r7 = [r1->_blurView setUserInteractionEnabled:0];
    r8 = [(id)r1 addSubview:r1->_blurView];
    r9 = [UIView new];
    r1->_fallbackMaskBox = r9;
    r10 = CAGradientLayer.layer;
    r1->_fallbackMaskGrad = r10;
    r11 = [UIColor colorWithWhite:r1->_blurView alpha:v3];
    r12 = [(id)r11 CGColor];
    r13 = [UIColor colorWithWhite:r1->_blurView alpha:v3];
    r14 = [(id)r13 CGColor];
    r15 = [UIColor colorWithWhite:r1->_blurView alpha:v3];
    r16 = [(id)r15 CGColor];
    r17 = [UIColor colorWithWhite:r1->_blurView alpha:v3];
    r18 = [(id)r17 CGColor];
    r19 = [NSArray arrayWithObjects:&local_0x18 count:4];
    r20 = [r1->_fallbackMaskGrad setColors:r19];
    r21 = [r1->_fallbackMaskGrad setLocations:@[@(0.0), @(0.42), @(0.76), @(1.0)]];
    r22 = [r1->_fallbackMaskBox layer];
    r23 = [(id)r22 addSublayer:r1->_fallbackMaskGrad];
    r24 = CAGradientLayer.layer;
    r1->_tintGrad = r24;
    r25 = [r1->_tintGrad setLocations:@[@(0.0), @(0.46), @(0.78), @(1.0)]];
    r26 = [(id)r1 layer];
    r27 = [(id)r26 addSublayer:r1->_tintGrad];
    r28 = [(id)r1 refreshTheme];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x3f5e84;
    return r1;

label_0x3f5e84: ;

label_0x3f5e64: ;
    return (id)DYVal();
}

// [0x3f5e88..0x3f6128]
- (void)installVariableBlurIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x10, local_0x58, local_0x60;
    DYVal stack_chk_guard, v8;
    r1 = [self varBlurInstalled];
    if ((r1 & 1)) goto label_0x3f6110;
    r2 = [self blurView];
    r3 = [(id)r2 subviews];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0x60 count:16];
    if (!r4) goto label_0x3f6108;

label_0x3f5f00: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x3f5f10;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x3f5f10: ;
    r6 = [v8[0] class];
    r7 = DY_SDK_CALL(NSStringFromClass, r6);
    r8 = [(id)r7 containsString:@"Backdrop"];
    if (!r8) goto label_0x3f5f44;
    goto label_0x3f5f5c;
    r9 = [(id)r7 containsString:@"Subview"];
    if (!r9) goto label_0x3f5f5c;
    r10 = [(id)r7 containsString:@"Content"];
    if ((r10 & 1)) goto label_0x3f5f5c;
    r11 = [v8[0] setHidden:1];
    if ((0 + 1) < r4) goto label_0x3f5f04;
    r12 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0x60 count:16];
    if (r12) goto label_0x3f5f00;
    if (!v8[0]) goto label_0x3f610c;
    r13 = DY_SDK_CALL(NSSelectorFromString, @"filterWithType:", &local_0x10, &local_0x60);
    r14 = [DIInsIGVariableBlurView sharedVariableBlurMask];
    if (!DY_SDK_CALL(NSClassFromString, @"CAFilter")) goto label_0x3f6090;
    r15 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"CAFilter"), r13, &local_0x10, &local_0x60);
    if ((r14 != 0) != 1) goto label_0x3f6090;
    r16 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"CAFilter"), r13, @"variableBlur");
    if (!r16) goto label_0x3f6090;
    r17 = [(id)r16 setValue:r14 forKey:@"inputMaskImage"];
    r18 = [(id)r16 setValue:@(14.0) forKey:@"inputRadius"];
    r19 = [(id)r16 setValue:kCFBooleanTrue forKey:@"inputNormalizeEdges"];
    r20 = [NSArray arrayWithObjects:&local_0x58 count:1];
    r21 = [v8[0] layer];
    r22 = [(id)r21 setFilters:r20];
    r23 = [self blurView];
    r24 = [(id)r23 setMaskView:0];
    r25 = [self setVarBlurInstalled:1];
    goto label_0x3f6108;
    if (r13 != 1) goto label_0x3f6124;
    r26 = DY_SDK_CALL(objc_begin_catch, r25, r13, 1, 1);
    r27 = DY_SDK_CALL(objc_end_catch, r26, r13, 1, 1);

label_0x3f6090: ;
    r28 = [self blurView];
    r29 = [(id)r28 maskView];
    r30 = [self fallbackMaskBox];
    if (((r29 == r30) & 1)) goto label_0x3f610c;
    r31 = [self fallbackMaskBox];
    r32 = [self blurView];
    r33 = [(id)r32 setMaskView:r31];
    if ((*stack_chk_guard) != v8) goto label_0x3f6120;
    return;

label_0x3f6120: ;

label_0x3f6124: ;
    r34 = __Unwind_Resume();

label_0x3f5f04: ;
label_0x3f5f44: ;
label_0x3f5f5c: ;
label_0x3f6108: ;
label_0x3f610c: ;
label_0x3f6110: ;
    return;
}

// [0x3f6128..0x3f626c]
- (void)refreshTheme {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x8;
    DYVal stack_chk_guard, v30;
    r1 = hook_or_fn_0x3f5004(self, v30);
    r2 = hook_or_fn_0x3f5c30(r1, v30);
    r3 = [CATransaction begin];
    r4 = [CATransaction setDisableActions:1];
    r5 = [(id)r2 colorWithAlphaComponent:1];
    r6 = [(id)r5 CGColor];
    r7 = [(id)r2 colorWithAlphaComponent:1];
    r8 = [(id)r7 CGColor];
    r9 = [(id)r2 colorWithAlphaComponent:1];
    r10 = [(id)r9 CGColor];
    r11 = [(id)r2 colorWithAlphaComponent:1];
    r12 = [(id)r11 CGColor];
    r13 = [NSArray arrayWithObjects:&local_0x8 count:4];
    r14 = [self tintGrad];
    r15 = [(id)r14 setColors:r13];
    r16 = [CATransaction commit];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x3f6268;
    return;

label_0x3f6268: ;
    return;
}

// [0x3f626c..0x3f62b4]
- (void)traitCollectionDidChange:(id)traitCollectionDidChange {
    DYVal r1, r2, r3, r4;
    r1 = [super traitCollectionDidChange:traitCollectionDidChange];
    r2 = [self setVarBlurInstalled:0];
    r3 = [self installVariableBlurIfNeeded];
    r4 = [self refreshTheme];
    return;
}

// [0x3f62b4..0x3f6374]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [CATransaction begin];
    r3 = [CATransaction setDisableActions:1];
    r4 = [self bounds];
    r5 = [self blurView];
    r6 = [(id)r5 setFrame:CGRectMake(d0, d1, d2, d3)];
    r7 = [self bounds];
    r8 = [self fallbackMaskBox];
    r9 = [(id)r8 setFrame:CGRectMake(d0, d1, d2, d3)];
    r10 = [self bounds];
    r11 = [self fallbackMaskGrad];
    r12 = [(id)r11 setFrame:CGRectMake(d0, d1, d2, d3)];
    r13 = [self bounds];
    r14 = [self tintGrad];
    r15 = [(id)r14 setFrame:CGRectMake(d0, d1, d2, d3)];
    r16 = [CATransaction commit];
    r17 = [self installVariableBlurIfNeeded];
    return;
}

// [0x3f6374..0x3f6380]
- (id)blurView {
    return self->_blurView;
}

// [0x3f6380..0x3f63ac]
- (void)setBlurView:(id)blurView {
    self->_blurView = blurView;
    return;
}

// [0x3f63ac..0x3f63b8]
- (id)fallbackMaskBox {
    return self->_fallbackMaskBox;
}

// [0x3f63b8..0x3f63e4]
- (void)setFallbackMaskBox:(id)fallbackMaskBox {
    self->_fallbackMaskBox = fallbackMaskBox;
    return;
}

// [0x3f63e4..0x3f63f0]
- (id)fallbackMaskGrad {
    return self->_fallbackMaskGrad;
}

// [0x3f63f0..0x3f641c]
- (void)setFallbackMaskGrad:(id)fallbackMaskGrad {
    self->_fallbackMaskGrad = fallbackMaskGrad;
    return;
}

// [0x3f641c..0x3f6428]
- (id)tintGrad {
    return self->_tintGrad;
}

// [0x3f6428..0x3f6454]
- (void)setTintGrad:(id)tintGrad {
    self->_tintGrad = tintGrad;
    return;
}

// [0x3f6454..0x3f6460]
- (BOOL)varBlurInstalled {
    return self->_varBlurInstalled;
}

// [0x3f6460..0x3f646c]
- (void)setVarBlurInstalled:(BOOL)varBlurInstalled {
    self->_varBlurInstalled = varBlurInstalled;
    return;
}

// [0x3f646c..0x3f649c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

// [0x3f649c..0x3f64dc]
+ (struct CGImage *)sharedVariableBlurMask {
    DYVal r1;
    if (g_data_0x88fa58 != -1) goto label_0x3f64b8;

label_0x3f64ac: ;
    return g_data_0x88fa50;

label_0x3f64b8: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88fa58, __global_block_0x3f64dc);
    goto label_0x3f64ac;
    return (struct CGImage *)DYVal();
}

@end
