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
    r1 = DYCallSDK(CGColorSpaceCreateDeviceRGB, v30, arg1, arg2, arg3);
    r2 = DYCallSDK(CGBitmapContextCreate, 0, 1, 128, 8);
    if (!128) goto label_0x3f659c;

label_0x3f6544: ;
    if (((d8 / d9) + 1) <= d10) goto label_0x3f6570;
    r3 = DYCallSDK(cos);
    r4 = DYCallSDK(CGContextSetRGBFillColor, r2);
    r5 = DYCallSDK(CGContextFillRect, r2);
    if ((128 - 1)) goto label_0x3f6544;

label_0x3f659c: ;
    r6 = DYCallSDK(CGBitmapContextCreateImage, r2);
    g_data_0x88fa50 = r6;
    r7 = DYCallSDK(CGContextRelease, r2);
    return DYCallSDK(CGColorSpaceRelease, r1, v30);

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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsIGVariableBlurView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x3f5e64;
    r2 = DYMsg(r1, @selector(setUserInteractionEnabled:), 0);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r4 = DYMsg(r1, @selector(setBackgroundColor:), r3);
    r5 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), 4);
    r6 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), r5);
    ((DIInsIGVariableBlurView *)(id)DYVal(r1))->_blurView = r6;
    r7 = DYMsg(((DIInsIGVariableBlurView *)(id)DYVal(r1))->_blurView, @selector(setUserInteractionEnabled:), 0);
    r8 = DYMsg(r1, @selector(addSubview:), ((DIInsIGVariableBlurView *)(id)DYVal(r1))->_blurView);
    r9 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsIGVariableBlurView *)(id)DYVal(r1))->_fallbackMaskBox = r9;
    r10 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    ((DIInsIGVariableBlurView *)(id)DYVal(r1))->_fallbackMaskGrad = r10;
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), ((DIInsIGVariableBlurView *)(id)DYVal(r1))->_blurView, v3);
    r12 = DYMsg(r11, @selector(CGColor));
    r13 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), ((DIInsIGVariableBlurView *)(id)DYVal(r1))->_blurView, v3);
    r14 = DYMsg(r13, @selector(CGColor));
    r15 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), ((DIInsIGVariableBlurView *)(id)DYVal(r1))->_blurView, v3);
    r16 = DYMsg(r15, @selector(CGColor));
    r17 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), ((DIInsIGVariableBlurView *)(id)DYVal(r1))->_blurView, v3);
    r18 = DYMsg(r17, @selector(CGColor));
    r19 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x18, 4);
    r20 = DYMsg(((DIInsIGVariableBlurView *)(id)DYVal(r1))->_fallbackMaskGrad, @selector(setColors:), r19);
    r21 = DYMsg(((DIInsIGVariableBlurView *)(id)DYVal(r1))->_fallbackMaskGrad, @selector(setLocations:), @[@(0.0), @(0.42), @(0.76), @(1.0)]);
    r22 = DYMsg(((DIInsIGVariableBlurView *)(id)DYVal(r1))->_fallbackMaskBox, @selector(layer));
    r23 = DYMsg(r22, @selector(addSublayer:), ((DIInsIGVariableBlurView *)(id)DYVal(r1))->_fallbackMaskGrad);
    r24 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    ((DIInsIGVariableBlurView *)(id)DYVal(r1))->_tintGrad = r24;
    r25 = DYMsg(((DIInsIGVariableBlurView *)(id)DYVal(r1))->_tintGrad, @selector(setLocations:), @[@(0.0), @(0.46), @(0.78), @(1.0)]);
    r26 = DYMsg(r1, @selector(layer));
    r27 = DYMsg(r26, @selector(addSublayer:), ((DIInsIGVariableBlurView *)(id)DYVal(r1))->_tintGrad);
    r28 = DYMsg(r1, @selector(refreshTheme));
    if (stack_chk_guard != stack_chk_guard) goto label_0x3f5e84;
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
    r1 = DYMsg(self, @selector(varBlurInstalled));
    if ((r1 & 1)) goto label_0x3f6110;
    r2 = DYMsg(self, @selector(blurView));
    r3 = DYMsg(r2, @selector(subviews));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x60, 16);
    if (!r4) goto label_0x3f6108;

label_0x3f5f00: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x3f5f10;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x3f5f10: ;
    r6 = DYMsg(v8[0], @selector(class));
    r7 = DYCallSDK(NSStringFromClass, r6);
    r8 = DYMsg(r7, @selector(containsString:), @"Backdrop");
    if (!r8) goto label_0x3f5f44;
    goto label_0x3f5f5c;
    r9 = DYMsg(r7, @selector(containsString:), @"Subview");
    if (!r9) goto label_0x3f5f5c;
    r10 = DYMsg(r7, @selector(containsString:), @"Content");
    if ((r10 & 1)) goto label_0x3f5f5c;
    r11 = DYMsg(v8[0], @selector(setHidden:), 1);
    if ((0 + 1) < r4) goto label_0x3f5f04;
    r12 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x60, 16);
    if (r12) goto label_0x3f5f00;
    if (!v8[0]) goto label_0x3f610c;
    r13 = DYCallSDK(NSSelectorFromString, @"filterWithType:", &local_0x10, &local_0x60);
    r14 = DYMsg(objc_getClass("DIInsIGVariableBlurView"), @selector(sharedVariableBlurMask));
    if (!DYCallSDK(NSClassFromString, @"CAFilter")) goto label_0x3f6090;
    r15 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"CAFilter"), r13, &local_0x10, &local_0x60);
    if ((r14 != 0) != 1) goto label_0x3f6090;
    r16 = DYMsg(DYCallSDK(NSClassFromString, @"CAFilter"), r13, @"variableBlur");
    if (!r16) goto label_0x3f6090;
    r17 = DYMsg(r16, @selector(setValue:forKey:), r14, @"inputMaskImage");
    r18 = DYMsg(r16, @selector(setValue:forKey:), @(14.0), @"inputRadius");
    r19 = DYMsg(r16, @selector(setValue:forKey:), kCFBooleanTrue, @"inputNormalizeEdges");
    r20 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x58, 1);
    r21 = DYMsg(v8[0], @selector(layer));
    r22 = DYMsg(r21, @selector(setFilters:), r20);
    r23 = DYMsg(self, @selector(blurView));
    r24 = DYMsg(r23, @selector(setMaskView:), 0);
    r25 = DYMsg(self, @selector(setVarBlurInstalled:), 1);
    goto label_0x3f6108;
    if (r13 != 1) goto label_0x3f6124;
    r26 = DYCallSDK(objc_begin_catch, r25, r13, 1, 1);
    r27 = DYCallSDK(objc_end_catch, r26, r13, 1, 1);

label_0x3f6090: ;
    r28 = DYMsg(self, @selector(blurView));
    r29 = DYMsg(r28, @selector(maskView));
    r30 = DYMsg(self, @selector(fallbackMaskBox));
    if (((r29 == r30) & 1)) goto label_0x3f610c;
    r31 = DYMsg(self, @selector(fallbackMaskBox));
    r32 = DYMsg(self, @selector(blurView));
    r33 = DYMsg(r32, @selector(setMaskView:), r31);
    if (stack_chk_guard != v8) goto label_0x3f6120;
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
    r3 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r4 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r5 = DYMsg(r2, @selector(colorWithAlphaComponent:), 1);
    r6 = DYMsg(r5, @selector(CGColor));
    r7 = DYMsg(r2, @selector(colorWithAlphaComponent:), 1);
    r8 = DYMsg(r7, @selector(CGColor));
    r9 = DYMsg(r2, @selector(colorWithAlphaComponent:), 1);
    r10 = DYMsg(r9, @selector(CGColor));
    r11 = DYMsg(r2, @selector(colorWithAlphaComponent:), 1);
    r12 = DYMsg(r11, @selector(CGColor));
    r13 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 4);
    r14 = DYMsg(self, @selector(tintGrad));
    r15 = DYMsg(r14, @selector(setColors:), r13);
    r16 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    if (stack_chk_guard != stack_chk_guard) goto label_0x3f6268;
    return;

label_0x3f6268: ;
    return;
}

// [0x3f626c..0x3f62b4]
- (void)traitCollectionDidChange:(id)traitCollectionDidChange {
    DYVal r1, r2, r3, r4;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsIGVariableBlurView")), @selector(traitCollectionDidChange:), traitCollectionDidChange);
    r2 = DYMsg(self, @selector(setVarBlurInstalled:), 0);
    r3 = DYMsg(self, @selector(installVariableBlurIfNeeded));
    r4 = DYMsg(self, @selector(refreshTheme));
    return;
}

// [0x3f62b4..0x3f6374]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsIGVariableBlurView")), @selector(layoutSubviews));
    r2 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r3 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYMsg(self, @selector(blurView));
    r6 = DYMsg(r5, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r7 = DYMsg(self, @selector(bounds));
    r8 = DYMsg(self, @selector(fallbackMaskBox));
    r9 = DYMsg(r8, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r10 = DYMsg(self, @selector(bounds));
    r11 = DYMsg(self, @selector(fallbackMaskGrad));
    r12 = DYMsg(r11, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r13 = DYMsg(self, @selector(bounds));
    r14 = DYMsg(self, @selector(tintGrad));
    r15 = DYMsg(r14, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r16 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    r17 = DYMsg(self, @selector(installVariableBlurIfNeeded));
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


// [0x3f649c..0x3f64dc]
+ (struct CGImage *)sharedVariableBlurMask {
    DYVal r1;
    if (g_data_0x88fa58 != -1) goto label_0x3f64b8;

label_0x3f64ac: ;
    return g_data_0x88fa50;

label_0x3f64b8: ;
    r1 = DYCallSDK(dispatch_once, 0x88fa58, __global_block_0x3f64dc);
    goto label_0x3f64ac;
    return (struct CGImage *)DYVal();
}

@end
