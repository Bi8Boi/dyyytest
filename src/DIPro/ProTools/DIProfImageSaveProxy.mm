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
    return hook_or_fn_0x42711c(v8, ((v9 == 0) ? @"已保存头像到相册" : @"保存失败，请检查相册权限"), arg2, arg3);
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
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x427458;
    r2 = hook_or_fn_0x45f0b4(0, 0, v30, arg3);
    r3 = [[UIVisualEffectView alloc] initWithEffect:r2];
    r4 = [(id)r3 layer];
    r5 = [(id)r4 setCornerRadius:26.5];
    r6 = [(id)r3 layer];
    r7 = [(id)r6 setCornerCurve:(*kCACornerCurveContinuous)];
    r8 = [(id)r3 setClipsToBounds:1];
    r9 = [(id)r3 layer];
    r10 = [(id)r9 setBorderWidth:0.5];
    r11 = [UIColor colorWithWhite:1 alpha:arg3];
    r12 = [(id)r11 CGColor];
    r13 = [(id)r3 layer];
    r14 = [(id)r13 setBorderColor:r12];
    r15 = [UIView new];
    r16 = [UIColor clearColor];
    r17 = [(id)r15 setBackgroundColor:r16];
    r18 = [UIColor blackColor];
    r19 = [(id)r18 CGColor];
    r20 = [(id)r15 layer];
    r21 = [(id)r20 setShadowColor:r19];
    r22 = [(id)r15 layer];
    r23 = [(id)r22 setShadowOpacity:r19];
    r24 = [(id)r15 layer];
    r25 = [(id)r24 setShadowRadius:r19];
    r26 = [(id)r15 layer];
    r27 = [(id)r26 setShadowOffset:r19];
    r28 = [(id)r15 addSubview:r3];
    r29 = [UILabel new];
    r30 = [(id)r29 setText:arg1];
    r31 = [UIFont systemFontOfSize:arg1 weight:arg3];
    r32 = [(id)r29 setFont:r31];
    r33 = [UIColor colorWithDynamicProvider:__global_block_0x427560];
    r34 = [(id)r29 setTextColor:r33];
    r35 = [(id)r29 setTextAlignment:1];
    r36 = [(id)r3 contentView];
    r37 = [(id)r36 addSubview:r29];
    r38 = [(id)r29 sizeThatFits:r29];
    r39 = [(id)arg0 bounds];
    r40 = DY_SDK_CALL(CGRectGetWidth, r39, 0, r29, arg3);
    r41 = [(id)arg0 bounds];
    r42 = DY_SDK_CALL(CGRectGetHeight, r41, 0, r29, arg3);
    r43 = [(id)r15 setFrame:CGRectMake((((240 + 38) - d8) + -53), ((((240 + 38) - d8) + -53) * 0.5), d2, 53)];
    r44 = [(id)r15 bounds];
    r45 = [(id)r3 setFrame:CGRectMake((((240 + 38) - d8) + -53), ((((240 + 38) - d8) + -53) * 0.5), d2, 53)];
    r46 = [(id)r3 bounds];
    r47 = [(id)r29 setFrame:CGRectMake((((240 + 38) - d8) + -53), ((((240 + 38) - d8) + -53) * 0.5), d2, 53)];
    r48 = [(id)r15 setAlpha:0.0];
    r49 = DY_SDK_CALL(CGAffineTransformMakeScale, r48, 0, r29, arg3);
    r50 = [(id)r15 setTransform:&local_0x50];
    r51 = [(id)arg0 addSubview:r15];
    r52 = [UIView animateWithDuration:0 delay:&local_0x28 usingSpringWithDamping:&local_0x0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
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
    r1 = [self window];
    if (!r1) goto label_0x427068;
    goto label_0x42708c;
    r2 = UIApplication.sharedApplication;
    r3 = [(id)r2 keyWindow];
    r4 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, v30, didFinishSavingWithError);
    r5 = DY_SDK_CALL(objc_setAssociatedObject, self, 0, 1);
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

// [0x4270f4..0x4270f8]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
