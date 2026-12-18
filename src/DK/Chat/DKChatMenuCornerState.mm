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
    r1 = DYMsg(arg0, @selector(subviews));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x01aa68;

label_0x01aa30: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x01aa40;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg(objc_getClass("DKFeedCardBackdropView"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r4);
    if ((r5 & 1)) goto label_0x01aa70;
    if ((0 + 1) < r2) goto label_0x01aa34;
    r6 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x01aa30;

label_0x01aa68: ;
    goto label_0x01aa74;
    if (stack_chk_guard != v8) goto label_0x01aa8c;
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
    r2 = DYMsg(r1, @selector(resamplePending));
    if ((r2 & 1)) goto label_0x01abac;
    r3 = DYMsg(r1, @selector(setResamplePending:), 1);
    goto label_0x01ab48;

label_0x01ab38: ;
    r4 = DYMsg(v0, @selector(samplePending));
    if ((r4 & 1)) goto label_0x01abac;
    r5 = DYMsg(r1, @selector(setSamplePending:), 1);
    *&local_0x48 = /* weak */ arg0;
    *&local_0x40 = /* weak */ r1;
    r6 = DYCallSDK(dispatch_time, 0, r1, 1);
    r7 = DYCallSDK(dispatch_after, r6, dispatch_main_q, &local_0x8);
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
    r3 = DYMsg(*(arg0 + 0x28), @selector(setResamplePending:), 0);
    goto label_0x01ac2c;

label_0x01ac24: ;
    r4 = DYMsg(v0, @selector(setSamplePending:), 0);
    r5 = hook_or_fn_0x01a9fc(*(arg0 + 0x20), 0);
    if (!r5) goto label_0x01ae48;
    r6 = DYMsg(*(arg0 + 0x20), @selector(window));
    if (!r6) goto label_0x01ae48;
    r7 = DYMsg(*(arg0 + 0x20), @selector(bounds));
    r8 = DYMsg(*(arg0 + 0x20), @selector(traitCollection));
    r9 = DYMsg(r8, @selector(displayScale));
    if (d9 <= 0.0) goto label_0x01ae5c;
    r10 = DYMsg(r5, @selector(contentBottom));
    r11 = DYCallSDK(CGRectGetMinY, r10, 0);
    r12 = DYCallSDK(CGRectGetMaxY, r11, 0);
    r13 = DYMsg(r5, @selector(contentBottom));
    if (d14 <= 0.0) goto label_0x01ae64;
    r14 = DYCallSDK(CGRectGetWidth, r13, 0);
    if ((d14 - (d9 * d0)) <= 0.0) goto label_0x01ae64;
    r15 = DYCallSDK(CGRectGetWidth, r14, 0);
    r16 = DYCallSDK(CGColorSpaceCreateWithName, DYVal(kCGColorSpaceSRGB), 0);
    r17 = DYCallSDK(CGBitmapContextCreate, 0, v24, r8, 8);
    r18 = DYCallSDK(CGColorSpaceRelease, r16, v24, r8, 8);
    if (!r17) goto label_0x01ae64;
    r19 = DYCallSDK(CGContextTranslateCTM, r17, v24, r8, 8);
    r20 = DYCallSDK(CGContextScaleCTM, r17, v24, r8, 8);
    r21 = DYCallSDK(CGRectGetMinX, r20, v24, r8, 8);
    r22 = DYCallSDK(CGContextTranslateCTM, r17, v24, r8, 8);
    r23 = DYMsg(r5, @selector(layer));
    r24 = DYMsg(r23, @selector(isHidden));
    r25 = DYMsg(r5, @selector(layer));
    r26 = DYMsg(r25, @selector(setHidden:), 1);
    r27 = DYMsg(*(arg0 + 0x20), @selector(layer));
    r28 = DYMsg(r27, @selector(renderInContext:), r17);
    r29 = DYMsg(r5, @selector(layer));
    r30 = DYMsg(r29, @selector(setHidden:), r24);
    r31 = DYCallSDK(CGBitmapContextGetData, r17, v24, r24, 8);
    r32 = DYCallSDK(CGBitmapContextGetBytesPerRow, r17, v24, r24, 8);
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
    r33 = DYMsg(r5, @selector(setImage:), 0);
    r34 = DYMsg(r5, @selector(setHidden:), (0 == 0));
    if (!0) goto label_0x01aec0;
    r35 = DYMsg(*(arg0 + 0x20), @selector(bounds));
    r36 = DYCallSDK(CGRectGetMinX, r35, (0 == 0));
    r37 = DYMsg(*(arg0 + 0x20), @selector(bounds));
    r38 = DYCallSDK(CGRectGetWidth, r37, (0 == 0));
    r39 = DYMsg(*(arg0 + 0x20), @selector(bounds));
    r40 = DYCallSDK(CGRectGetMaxY, r39, (0 == 0));
    r41 = DYMsg(r5, @selector(setFrame:), CGRectMake(d0, d1, d2, (d0 - 0.0)));
    goto label_0x01aec8;

label_0x01aec0: ;

label_0x01aec8: ;
    *v8 = ((*DYVal(v8)) + 1);
    return *(arg0 + 0x20);

label_0x01aef0: ;
    r42 = DYCallSDK(CGBitmapContextCreateImage, r17);
    r43 = DYCallSDK(CGImageCreateWithImageInRect, r42);
    r44 = DYMsg(objc_getClass("UIImage"), @selector(imageWithCGImage:scale:orientation:), r43, 0, v4);
    r45 = DYCallSDK(CGImageRelease, r43, r43, 0);
    r46 = DYCallSDK(CGImageRelease, r42, r43, 0);

label_0x01af4c: ;
    r47 = DYCallSDK(CGContextRelease, r17);
    goto label_0x01ae6c;

label_0x01ac2c: ;
label_0x01ae6c: ;
label_0x01aed8: ;
label_0x01aee0: ;
    return (DYVal)DYVal();
}

// [0x01af58..0x01af78]
DYVal hook_or_fn_0x01af58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(objc_copyWeak, (arg0 + 0x28), (arg1 + 0x28), arg2, arg3);
}

// [0x01af78..0x01af94]
DYVal hook_or_fn_0x01af78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(objc_destroyWeak, (arg0 + 0x20), arg1, arg2, arg3);
}

// [0x01af94..0x01b094]
DYVal hook_or_fn_0x01af94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(g_data_0x88c768, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xb8), 16);
    if (!r2) goto label_0x01b000;

label_0x01afd4: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x01afe4;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = hook_or_fn_0x01a7b4((*DYVal(v8))[0]);
    if ((0 + 1) < r2) goto label_0x01afd8;
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xb8), 16);
    if (r5) goto label_0x01afd4;
    r6 = DYMsg(g_data_0x88c768, @selector(removeAllObjects));
    r7 = DYMsg(g_data_0x88c770, @selector(allObjects));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r8) goto label_0x01b070;

label_0x01b034: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x01b044;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = hook_or_fn_0x01a9fc((*DYVal(v8))[0]);
    r11 = DYMsg(r10, @selector(removeFromSuperview));
    if ((0 + 1) < r8) goto label_0x01b038;
    r12 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r12) goto label_0x01b034;
    r13 = DYMsg(g_data_0x88c770, @selector(removeAllObjects));
    if (stack_chk_guard != 0x88c000) goto label_0x01b090;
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


@end
