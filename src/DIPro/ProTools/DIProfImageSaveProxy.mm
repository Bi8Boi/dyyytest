// ============================================================================
//  DIProfImageSaveProxy.mm
//  Subsystem : DIPro / ProTools
//  Hierarchy : DIProfImageSaveProxy : NSObject
//  Layout    : Binary Class @ 0x8883b0 | Instance Size: 16 bytes
//  Members   : 1 ivars, 1 properties, 4 methods, 2 helper/hook funcs
//  Class Refs: UIApplication, UIColor, UIFont, UILabel, UIView, UIVisualEffectView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4270f8..0x42711c]
DYVal hook_or_fn_0x4270f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8, v9;
    return hook_or_fn_0x42711c(v8, ((v9 == 0) ? DYVal(@"已保存头像到相册" ) : DYVal(@"保存失败，请检查相册权限")), arg2, arg3);
}

// [0x42711c..0x427478] // Refs: UIColor, UIFont, UILabel, UIView
DYVal hook_or_fn_0x42711c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52;
    DYVal local_0x0, local_0x28, local_0x50;
    DYVal v30, v5, v6, v7;
    double d2 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x427458;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x427458;
    r2 = hook_or_fn_0x45f0b4(0, 0, v30, arg3);
    r3 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), r2);
    r4 = DYMsg(r3, @selector(layer));
    r5 = DYMsg(r4, @selector(setCornerRadius:), 26.5);
    r6 = DYMsg(r3, @selector(layer));
    r7 = DYMsg(r6, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r8 = DYMsg(r3, @selector(setClipsToBounds:), 1);
    r9 = DYMsg(r3, @selector(layer));
    r10 = DYMsg(r9, @selector(setBorderWidth:), 0.5);
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, arg3);
    r12 = DYMsg(r11, @selector(CGColor));
    r13 = DYMsg(r3, @selector(layer));
    r14 = DYMsg(r13, @selector(setBorderColor:), r12);
    r15 = DYMsg(objc_getClass("UIView"), @selector(new));
    r16 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r17 = DYMsg(r15, @selector(setBackgroundColor:), r16);
    r18 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r19 = DYMsg(r18, @selector(CGColor));
    r20 = DYMsg(r15, @selector(layer));
    r21 = DYMsg(r20, @selector(setShadowColor:), r19);
    r22 = DYMsg(r15, @selector(layer));
    r23 = DYMsg(r22, @selector(setShadowOpacity:), r19);
    r24 = DYMsg(r15, @selector(layer));
    r25 = DYMsg(r24, @selector(setShadowRadius:), r19);
    r26 = DYMsg(r15, @selector(layer));
    r27 = DYMsg(r26, @selector(setShadowOffset:), r19);
    r28 = DYMsg(r15, @selector(addSubview:), r3);
    r29 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r30 = DYMsg(r29, @selector(setText:), arg1);
    r31 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), arg1, arg3);
    r32 = DYMsg(r29, @selector(setFont:), r31);
    r33 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x427560);
    r34 = DYMsg(r29, @selector(setTextColor:), r33);
    r35 = DYMsg(r29, @selector(setTextAlignment:), 1);
    r36 = DYMsg(r3, @selector(contentView));
    r37 = DYMsg(r36, @selector(addSubview:), r29);
    r38 = DYMsg(r29, @selector(sizeThatFits:), r29);
    r39 = DYMsg(arg0, @selector(bounds));
    r40 = DYCallSDK(CGRectGetWidth, r39, 0, r29, arg3);
    r41 = DYMsg(arg0, @selector(bounds));
    r42 = DYCallSDK(CGRectGetHeight, r41, 0, r29, arg3);
    r43 = DYMsg(r15, @selector(setFrame:), CGRectMake((((240 + 38) - d8) + -53), ((((240 + 38) - d8) + -53) * 0.5), d2, 53));
    r44 = DYMsg(r15, @selector(bounds));
    r45 = DYMsg(r3, @selector(setFrame:), CGRectMake((((240 + 38) - d8) + -53), ((((240 + 38) - d8) + -53) * 0.5), d2, 53));
    r46 = DYMsg(r3, @selector(bounds));
    r47 = DYMsg(r29, @selector(setFrame:), CGRectMake((((240 + 38) - d8) + -53), ((((240 + 38) - d8) + -53) * 0.5), d2, 53));
    r48 = DYMsg(r15, @selector(setAlpha:), 0.0);
    r49 = DYCallSDK(CGAffineTransformMakeScale, r48, 0, r29, arg3);
    r50 = DYMsg(r15, @selector(setTransform:), &local_0x50);
    r51 = DYMsg(arg0, @selector(addSubview:), r15);
    r52 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0, &local_0x28, &local_0x0, v5, v6, v7, 0x5c0000);
    return v30;

label_0x427458: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIProfImageSaveProxy

@implementation DIProfImageSaveProxy

// [0x427024..0x4270dc]
- (void)image:(id)image didFinishSavingWithError:(id)didFinishSavingWithError contextInfo:(void *)contextInfo {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    DYVal v30;
    r1 = DYMsg(self, @selector(window));
    if (!r1) goto label_0x427068;
    goto label_0x42708c;
    r2 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r3 = DYMsg(r2, @selector(keyWindow));
    r4 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, v30, didFinishSavingWithError);
    r5 = DYCallSDK(objc_setAssociatedObject, self, 0, 1);
    return;

label_0x427068: ;
label_0x42708c: ;
    return;
}

// [0x4270dc..0x4270f0]
- (id)window {
    return self->_window;
}

// [0x4270f0..0x4270f4]
- (void)setWindow:(id)window {
    self->_window = window;
    return;
}


@end
