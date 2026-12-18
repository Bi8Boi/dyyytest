// ============================================================================
//  DKChatMenuCornerState.mm
//  Subsystem : DK / Chat
//  Hierarchy : DKChatMenuCornerState : NSObject
//  Layout    : Binary Class @ 0x8800c0 | Instance Size: 24 bytes
//  Members   : 2 ivars, 2 properties, 5 methods, 7 helper/hook funcs
//  Class Refs: DKFeedCardBackdropView, UIImage
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x01a9fc..0x01aa90] // Refs: DKFeedCardBackdropView
DYVal hook_or_fn_0x01a9fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)arg0 subviews];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x01aa68;

label_0x01aa30: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x01aa40;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [DKFeedCardBackdropView class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r4);
    if ((r5 & 1)) goto label_0x01aa70;
    if ((0 + 1) < r2) goto label_0x01aa34;
    r6 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x01aa30;

label_0x01aa68: ;
    goto label_0x01aa74;
    if ((*stack_chk_guard) != v8) goto label_0x01aa8c;
    return 0;

label_0x01aa8c: ;

label_0x01aa34: ;
label_0x01aa40: ;
label_0x01aa70: ;
label_0x01aa74: ;
    return (DYVal)DYVal();
}

// [0x01aa90..0x01aaf0]
DYVal hook_or_fn_0x01aa90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x020708(arg0, arg1, arg2, arg3);
    if (!arg0) goto label_0x01aae4;
    if (!r1) goto label_0x01aae4;
    r2 = hook_or_fn_0x01a9fc(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x01aae4;
    r3 = hook_or_fn_0x01aaf0(arg0, 0, arg2, arg3);
    r4 = hook_or_fn_0x01aaf0(arg0, 1, arg2, arg3);

label_0x01aae4: ;
    return arg0;
}

// [0x01aaf0..0x01abbc]
DYVal hook_or_fn_0x01aaf0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x40, local_0x48, local_0x8;
    DYVal v0, v30;
    r1 = hook_or_fn_0x01a9fc(arg0, arg1, v30, arg3);
    if (!arg1) goto label_0x01ab38;
    r2 = [(id)r1 resamplePending];
    if ((r2 & 1)) goto label_0x01abac;
    r3 = [(id)r1 setResamplePending:1];
    goto label_0x01ab48;

label_0x01ab38: ;
    r4 = [(id)v0 samplePending];
    if ((r4 & 1)) goto label_0x01abac;
    r5 = [(id)r1 setSamplePending:1];
    *&local_0x48 = /* weak */ arg0;
    *&local_0x40 = /* weak */ r1;
    r6 = DY_SDK_CALL(dispatch_time, 0, r1, 1);
    r7 = DY_SDK_CALL(dispatch_after, r6, dispatch_main_q, &local_0x8);
    return arg0;

label_0x01ab48: ;
label_0x01abac: ;
    return (DYVal)DYVal();
}

// [0x01abbc..0x01af58] // Refs: UIImage
DYVal hook_or_fn_0x01abbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47;
    DYVal v0, v24, v30, v4, v8, w13;
    double d0 = 0.0, d1 = 0.0, d14 = 0.0, d2 = 0.0, d9 = 0.0;
    if (!*(arg0 + 0x28)) goto label_0x01aee0;
    r1 = hook_or_fn_0x020708(*(arg0 + 0x28), v30, arg2, arg3);
    if (!r1) goto label_0x01aee0;
    r2 = hook_or_fn_0x01a9fc(*(arg0 + 0x20), v30, arg2, arg3);
    if (r2 != *(arg0 + 0x28)) goto label_0x01aee0;
    if (arg0[0x30] != 1) goto label_0x01ac24;
    r3 = [(id)*(arg0 + 0x28) setResamplePending:0];
    goto label_0x01ac2c;

label_0x01ac24: ;
    r4 = [(id)v0 setSamplePending:0];
    r5 = hook_or_fn_0x01a9fc(*(arg0 + 0x20), 0);
    if (!r5) goto label_0x01ae48;
    r6 = [(id)*(arg0 + 0x20) window];
    if (!r6) goto label_0x01ae48;
    r7 = [(id)*(arg0 + 0x20) bounds];
    r8 = [(id)*(arg0 + 0x20) traitCollection];
    r9 = [(id)r8 displayScale];
    if (d9 ls 0.0) goto label_0x01ae5c;
    r10 = [(id)r5 contentBottom];
    r11 = DY_SDK_CALL(CGRectGetMinY, r10, 0);
    r12 = DY_SDK_CALL(CGRectGetMaxY, r11, 0);
    r13 = [(id)r5 contentBottom];
    if (d14 ls 0.0) goto label_0x01ae64;
    r14 = DY_SDK_CALL(CGRectGetWidth, r13, 0);
    if ((d14 - (d9 * d0)) ls 0.0) goto label_0x01ae64;
    r15 = DY_SDK_CALL(CGRectGetWidth, r14, 0);
    r16 = DY_SDK_CALL(CGColorSpaceCreateWithName, (*kCGColorSpaceSRGB), 0);
    r17 = DY_SDK_CALL(CGBitmapContextCreate, 0, v24, r8, 8);
    r18 = DY_SDK_CALL(CGColorSpaceRelease, r16, v24, r8, 8);
    if (!r17) goto label_0x01ae64;
    r19 = DY_SDK_CALL(CGContextTranslateCTM, r17, v24, r8, 8);
    r20 = DY_SDK_CALL(CGContextScaleCTM, r17, v24, r8, 8);
    r21 = DY_SDK_CALL(CGRectGetMinX, r20, v24, r8, 8);
    r22 = DY_SDK_CALL(CGContextTranslateCTM, r17, v24, r8, 8);
    r23 = [(id)r5 layer];
    r24 = [(id)r23 isHidden];
    r25 = [(id)r5 layer];
    r26 = [(id)r25 setHidden:1];
    r27 = [(id)*(arg0 + 0x20) layer];
    r28 = [(id)r27 renderInContext:r17];
    r29 = [(id)r5 layer];
    r30 = [(id)r29 setHidden:r24];
    r31 = DY_SDK_CALL(CGBitmapContextGetData, r17, v24, r24, 8);
    r32 = DY_SDK_CALL(CGBitmapContextGetBytesPerRow, r17, v24, r24, 8);
    if (!r8) goto label_0x01ae40;

label_0x01ae14: ;

label_0x01ae20: ;
    if ((d14 - (d9 * d0)) == 0.0) goto label_0x01aef0;
    if (w13 == 0xff) goto label_0x01ae20;
    if ((r8 - 1)) goto label_0x01ae14;

label_0x01ae40: ;
    goto label_0x01af4c;

label_0x01ae48: ;
    g_data_0x88c780 = (g_data_0x88c780 + 1);
    goto label_0x01aed8;

label_0x01ae5c: ;
    goto label_0x01ae6c;

label_0x01ae64: ;
    r33 = [(id)r5 setImage:0];
    r34 = [(id)r5 setHidden:(0 == 0)];
    if (!0) goto label_0x01aec0;
    r35 = [(id)*(arg0 + 0x20) bounds];
    r36 = DY_SDK_CALL(CGRectGetMinX, r35, (0 == 0));
    r37 = [(id)*(arg0 + 0x20) bounds];
    r38 = DY_SDK_CALL(CGRectGetWidth, r37, (0 == 0));
    r39 = [(id)*(arg0 + 0x20) bounds];
    r40 = DY_SDK_CALL(CGRectGetMaxY, r39, (0 == 0));
    r41 = [(id)r5 setFrame:CGRectMake(d0, d1, d2, (d0 - 0.0))];
    goto label_0x01aec8;

label_0x01aec0: ;

label_0x01aec8: ;
    *v8 = ((*v8) + 1);
    return *(arg0 + 0x20);

label_0x01aef0: ;
    r42 = DY_SDK_CALL(CGBitmapContextCreateImage, r17);
    r43 = DY_SDK_CALL(CGImageCreateWithImageInRect, r42);
    r44 = [UIImage imageWithCGImage:r43 scale:0 orientation:v4];
    r45 = DY_SDK_CALL(CGImageRelease, r43, r43, 0);
    r46 = DY_SDK_CALL(CGImageRelease, r42, r43, 0);

label_0x01af4c: ;
    r47 = DY_SDK_CALL(CGContextRelease, r17);
    goto label_0x01ae6c;

label_0x01ac2c: ;
label_0x01ae6c: ;
label_0x01aed8: ;
label_0x01aee0: ;
    return (DYVal)DYVal();
}

// [0x01af58..0x01af78]
DYVal hook_or_fn_0x01af58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x28), (arg1 + 0x28), arg2, arg3);
}

// [0x01af78..0x01af94]
DYVal hook_or_fn_0x01af78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DY_SDK_CALL(objc_destroyWeak, (arg0 + 0x20), arg1, arg2, arg3);
}

// [0x01af94..0x01b094]
DYVal hook_or_fn_0x01af94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v8;
    r1 = [(id)g_data_0x88c768 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xb8) count:16];
    if (!r2) goto label_0x01b000;

label_0x01afd4: ;
    if ((*v8) == g_data_0x88c000) goto label_0x01afe4;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = hook_or_fn_0x01a7b4((*v8)[0]);
    if ((0 + 1) < r2) goto label_0x01afd8;
    r5 = [(id)r1 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xb8) count:16];
    if (r5) goto label_0x01afd4;
    r6 = [(id)g_data_0x88c768 removeAllObjects];
    r7 = [(id)g_data_0x88c770 allObjects];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (!r8) goto label_0x01b070;

label_0x01b034: ;
    if ((*v8) == (*(*v8))) goto label_0x01b044;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);
    r10 = hook_or_fn_0x01a9fc((*v8)[0]);
    r11 = [(id)r10 removeFromSuperview];
    if ((0 + 1) < r8) goto label_0x01b038;
    r12 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (r12) goto label_0x01b034;
    r13 = [(id)g_data_0x88c770 removeAllObjects];
    if ((*stack_chk_guard) != 0x88c000) goto label_0x01b090;
    return r13;

label_0x01b090: ;

label_0x01afd8: ;
label_0x01afe4: ;
label_0x01b000: ;
label_0x01b038: ;
label_0x01b044: ;
label_0x01b070: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKChatMenuCornerState

@implementation DKChatMenuCornerState

// [0x01b094..0x01b09c]
- (double)radius {
    return self->_radius;
}

// [0x01b09c..0x01b0a4]
- (void)setRadius:(double)radius {
    self->_radius = radius;
    return;
}

// [0x01b0a4..0x01b0a8]
- (id)curve {
    return self->_curve;
}

// [0x01b0a8..0x01b0ac]
- (void)setCurve:(id)curve {
    self->_curve = curve;
    return;
}

// [0x01b0ac..0x01b0b4]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
