// ============================================================================
//  TKKSChatCoordinator.mm
//  Subsystem : TKKS / ChatAndMessage
//  Hierarchy : TKKSChatCoordinator : NSObject
//  Layout    : Binary Class @ 0x880a70 | Instance Size: 800 bytes
//  Members   : 91 ivars, 91 properties, 256 methods, 45 helper/hook funcs
//  Pref Keys : DYInsChatInputGlass, DYInsChatPanelGlass
//  Class Refs: AWEIMInputVCUnhighlightedBadgeButton, AWEIMMediaMessageQuickQuoteReplyButton, AWEUserService, CAGradientLayer, CATransaction, NSArray, NSAttributedString, NSCharacterSet (+51 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x058d18..0x0590f0] // Refs: NSArray, NSNull
DYVal hook_or_fn_0x058d18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x40, local_0x88, local_0xa0;
    DYVal stack_chk_guard, v3, v4, v5, v8;
    double d0 = 0.0, d1 = 0.0, d8 = 0.0;
    if (arg0[0x20]) goto label_0x058d58;
    r1 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x058d58: ;
    r2 = DYMsg(arg0[0x28], @selector(anchoredVoice));
    if (r2) goto label_0x058d8c;
    r3 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x058d8c: ;
    r4 = DYMsg(arg0[0x28], @selector(anchoredTrailingTool));
    if (r4) goto label_0x058dbc;
    r5 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x058dbc: ;
    r6 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x88, 3);
    if (r4) goto label_0x058de4;
    if (r2) goto label_0x058df0;
    if (arg0[0x20]) goto label_0x058dfc;

label_0x058dfc: ;
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xa0, 16);
    if (!r7) goto label_0x0590d8;

label_0x058e1c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x058e2c;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x058e2c: ;
    r9 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (v8[0] == r9) goto label_0x0590bc;
    r10 = DYMsg(v8[0], @selector(superview));
    if (!r10) goto label_0x0590bc;
    r11 = DYMsg(v8[0], @selector(isHidden));
    if ((r11 & 1)) goto label_0x0590c0;
    r12 = hook_or_fn_0x058bd0(v8[0]);
    r13 = DYMsg(((r12 == 0) ? DYVal(v8[0] ) : DYVal(r12)), @selector(bounds));
    r14 = DYMsg(((r12 == 0) ? DYVal(v8[0] ) : DYVal(r12)), @selector(convertRect:toView:), arg0[0x30], v3);
    r15 = DYCallSDK(CGRectIsEmpty, r14, arg0[0x30]);
    if ((r15 & 1)) goto label_0x0590bc;
    r16 = DYCallSDK(CGRectGetMidX, r15, arg0[0x30]);
    r17 = DYCallSDK(CGRectGetMidY, r16, arg0[0x30]);
    if (!arg0[0x20]) goto label_0x058ef0;
    r18 = DYMsg(arg0[0x20], @selector(isHidden));
    if ((r18 & 1)) goto label_0x058ef0;
    r19 = DYMsg(arg0[0x28], @selector(toolSpacing));

label_0x058ef0: ;
    r20 = DYMsg(arg0[0x28], @selector(anchoredTrailingTool));
    r21 = DYMsg(arg0[0x28], @selector(rightOrbGlass));
    r22 = DYMsg(r21, @selector(frame));
    if (v8[0] == r20) goto label_0x058f80;
    r23 = DYMsg(arg0[0x28], @selector(toolCapsule));
    if (d8 != 0.0) goto label_0x058f90;
    r24 = DYCallSDK(CGRectGetMaxX, r23);
    goto label_0x058f94;
    r25 = DYCallSDK(CGRectGetMidX, r24);
    goto label_0x058f94;

label_0x058f90: ;
    r26 = DYCallSDK(CGRectGetMidY);
    if (d0 <= d1) goto label_0x058fc0;
    if (d0 <= d1) goto label_0x058fc0;
    goto label_0x0590bc;

label_0x058fc0: ;
    r27 = DYMsg(v8[0], @selector(superview));
    r28 = DYMsg(arg0[0x30], @selector(convertPoint:toView:), r27, v3);
    r29 = DYMsg(v8[0], @selector(superview));
    r30 = DYMsg(arg0[0x30], @selector(convertPoint:toView:), r29, v3);
    if (!v8[0]) goto label_0x05902c;
    r31 = DYMsg(v8[0], @selector(transform));
    goto label_0x059040;

label_0x05902c: ;

label_0x059040: ;
    r32 = DYMsg(arg0[0x28], @selector(nudgeButton:dx:dy:maxHorizontalShift:), v8[0], v3, v4, v5);
    r33 = DYMsg(v8[0], @selector(layer));
    r34 = DYMsg(r33, @selector(removeAnimationForKey:), @"position");
    r35 = DYMsg(v8[0], @selector(layer));
    r36 = DYMsg(r35, @selector(removeAnimationForKey:), @"transform");
    if ((0 + 1) < r7) goto label_0x058e20;
    r37 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xa0, 16);
    if (r37) goto label_0x058e1c;
    if (stack_chk_guard != 0x4060000000000000) goto label_0x0590ec;
    return r6;

label_0x0590ec: ;

label_0x058de4: ;
label_0x058df0: ;
label_0x058e20: ;
label_0x058f80: ;
label_0x058f94: ;
label_0x0590bc: ;
label_0x0590c0: ;
label_0x0590d8: ;
    return (DYVal)DYVal();
}

// [0x0590f0..0x0591d4]
DYVal hook_or_fn_0x0590f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, g_data_0x88a268, arg2, arg3);
    if (!r1) goto label_0x0591c4;
    r2 = DYMsg(arg0, @selector(layer));
    r3 = DYMsg(r2, @selector(mask));
    r4 = DYMsg(r1, @selector(appliedLayerMask));
    if (r3 == r4) goto label_0x0591c4;
    r5 = DYMsg(arg0, @selector(layer));
    r6 = DYMsg(r5, @selector(mask));
    r7 = DYMsg(r1, @selector(setNativeLayerMask:), r6);
    r8 = DYMsg(r1, @selector(appliedLayerMask));
    r9 = DYMsg(arg0, @selector(layer));
    r10 = DYMsg(r9, @selector(setMask:), r8);
    return arg0;

label_0x0591c4: ;
    return (DYVal)DYVal();
}

// [0x06fc8c..0x06fcc0] // Refs: TKKSConfig
DYVal hook_or_fn_0x06fc8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(chatMessageStyleEnabled));
    return r2;
}

// [0x06fcc0..0x06ff10] // Refs: NSDate
DYVal hook_or_fn_0x06fcc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v2, v30, v8, v9, w1;
    double d11 = 0.0, d12 = 0.0, d13 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x06fed0;
    r1 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r1) goto label_0x06fec8;

label_0x06fd34: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x06fd48;
    r2 = DYCallSDK(objc_enumerationMutation, arg1);
    r3 = DYCallSDK(NSSelectorFromString, (*DYVal(v8))[0]);
    r4 = DYCallSDK(objc_opt_respondsToSelector, arg0, r3);
    if (!(r4 & 1)) goto label_0x06fe14;
    r5 = DYMsg(arg0, @selector(methodSignatureForSelector:), r3);
    if (!r5) goto label_0x06fe10;
    r6 = DYMsg(r5, @selector(numberOfArguments));
    if (r6 != 2) goto label_0x06fe10;
    r7 = DYMsg(r5, @selector(methodReturnType));
    if (!r7) goto label_0x06fe10;
    if (((*DYVal(r7)) - 0x64) <= 8) goto label_0x06fdc8;
    if ((*DYVal(r7)) == 64) goto label_0x06fe40;
    if ((*DYVal(r7)) == 0x49) goto label_0x06fdd8;
    if ((*DYVal(r7)) == 0x4c) goto label_0x06fdd8;
    if ((*DYVal(r7)) == 0x51) goto label_0x06fdd8;
    if ((*DYVal(r7)) == 0x71) goto label_0x06fdd8;
    goto label_0x06fe10;

label_0x06fdc8: ;
    return ((0x6fdd8 + (DYVal(0x5c2188)[v9] << 2)))();
    r8 = DYMsg(arg0, r3, v2);

label_0x06fde4: ;
    if (d8 <= d9) goto label_0x06fdf4;
    goto label_0x06fe00;

label_0x06fdf4: ;
    if (d8 <= d13) goto label_0x06fe00;

label_0x06fe00: ;
    if (d8 <= d11) goto label_0x06fe10;
    if (d8 > d12) goto label_0x06fed8;
    if ((0 + 1) < r1) goto label_0x06fd3c;
    goto label_0x06febc;
    r9 = DYMsg(arg0, r3, v2);
    goto label_0x06fde4;
    r10 = DYMsg(arg0, r3, v2);
    goto label_0x06fde4;
    r11 = DYMsg(arg0, r3, v2);
    r12 = DYMsg(objc_getClass("NSDate"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r11, r12);
    if (!(r13 & 1)) goto label_0x06fe78;
    r14 = DYMsg(r11, @selector(timeIntervalSince1970));
    goto label_0x06fe8c;

label_0x06fe78: ;
    r15 = DYCallSDK(objc_opt_respondsToSelector, r11, @selector(doubleValue));
    if (!(r15 & 1)) goto label_0x06fe90;
    r16 = DYMsg(r11, @selector(doubleValue));

label_0x06fe8c: ;
    goto label_0x06fde4;
    goto label_0x06fea8;
    goto label_0x06fea8;
    goto label_0x06fea8;
    goto label_0x06fea8;

label_0x06fea8: ;
    if (w1 != 1) goto label_0x06ff0c;
    r17 = DYCallSDK(objc_begin_catch);
    r18 = DYCallSDK(objc_end_catch, r17);
    goto label_0x06fe14;
    r19 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r19) goto label_0x06fd34;

label_0x06fec8: ;
    goto label_0x06fedc;

label_0x06fed0: ;
    goto label_0x06fee0;
    if (stack_chk_guard != v8) goto label_0x06ff08;
    return v30;

label_0x06ff08: ;

label_0x06ff0c: ;
    r20 = __Unwind_Resume();

label_0x06fd3c: ;
label_0x06fd48: ;
label_0x06fdd8: ;
label_0x06fe10: ;
label_0x06fe14: ;
label_0x06fe40: ;
label_0x06fe90: ;
label_0x06febc: ;
label_0x06fed8: ;
label_0x06fedc: ;
label_0x06fee0: ;
    return (DYVal)DYVal();
}

// [0x06ff10..0x070058]
DYVal hook_or_fn_0x06ff10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x40, local_0x78;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x070030;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, g_data_0x88b248, arg2, arg3);
    if (!r1) goto label_0x06ff58;
    goto label_0x06ff78;

label_0x06ff58: ;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, g_data_0x88b250);
    if (!r2) goto label_0x06ffd4;

label_0x06ff78: ;
    r3 = DYMsg(arg0, @selector(transform));
    r4 = DYCallSDK(CGAffineTransformIsIdentity, &local_0x40);
    if ((r4 & 1)) goto label_0x06ffbc;
    r5 = DYMsg(arg0, @selector(setTransform:), &local_0x40);
    r6 = DYMsg(arg0, @selector(layer));
    r7 = DYMsg(r6, @selector(removeAnimationForKey:), @"transform");

label_0x06ffbc: ;
    r8 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88b248, 0, 1);
    r9 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88b250, 0, 1);

label_0x06ffd4: ;
    if (!arg1) goto label_0x070030;
    r10 = DYMsg(arg0, @selector(subviews));
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x78, 16);
    if (!r11) goto label_0x07002c;

label_0x06fffc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x07000c;
    r12 = DYCallSDK(objc_enumerationMutation, r10);
    r13 = hook_or_fn_0x06ff10((*DYVal(v8))[0], (arg1 - 1));
    if ((0 + 1) < r11) goto label_0x070000;
    r14 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x78, 16);
    if (r14) goto label_0x06fffc;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x070054;
    return arg0;

label_0x070054: ;

label_0x070000: ;
label_0x07000c: ;
label_0x07002c: ;
label_0x070030: ;
    return (DYVal)DYVal();
}

// [0x070058..0x070108]
DYVal hook_or_fn_0x070058(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;

label_0x07007c: ;
    r1 = DYMsg(arg0, @selector(superview));
    if (!r1) goto label_0x0700f4;
    r2 = DYMsg(arg0, @selector(superview));
    if (r2 == arg2) goto label_0x0700ec;
    r3 = DYMsg(arg0, @selector(superview));
    r4 = DYMsg(arg1, @selector(isDescendantOfView:), r3);
    if ((r4 & 1)) goto label_0x0700f4;
    r5 = DYMsg(arg0, @selector(superview));
    goto label_0x07007c;
    return r5;

label_0x0700ec: ;
label_0x0700f4: ;
    return (DYVal)DYVal();
}

// [0x070108..0x070244]
DYVal hook_or_fn_0x070108(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, g_data_0x88b270, arg2, v30);
    if (!r1) goto label_0x070220;
    r2 = DYMsg(r1, @selector(keyEnumerator));
    r3 = DYMsg(r2, @selector(allObjects));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r4) goto label_0x070204;

label_0x07017c: ;
    if ((*DYVal(v8)) == g_data_0x88b000) goto label_0x07018c;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    if ((*DYVal(v8))[0] == arg1) goto label_0x0701f0;
    r6 = hook_or_fn_0x070244((*DYVal(v8))[0], r1);
    r7 = DYMsg((*DYVal(v8))[0], @selector(center));
    if (d0 == d8) goto label_0x0701e8;
    r8 = DYMsg((*DYVal(v8))[0], @selector(superview));
    if (!r8) goto label_0x0701dc;
    r9 = DYMsg((*DYVal(v8))[0], @selector(isDescendantOfView:), arg0);
    if (!r9) goto label_0x0701e8;
    r10 = DYMsg((*DYVal(v8))[0], @selector(center));
    r11 = DYMsg((*DYVal(v8))[0], @selector(setCenter:), arg0);
    r12 = DYMsg(r1, @selector(removeObjectForKey:), (*DYVal(v8))[0]);
    if ((0 + 1) < r4) goto label_0x070180;
    r13 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r13) goto label_0x07017c;
    r14 = DYMsg(r1, @selector(count));
    if (r14) goto label_0x070220;
    r15 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88b270, 0, 1);
    if (stack_chk_guard != 0x88b000) goto label_0x070240;
    return arg0;

label_0x070240: ;

label_0x070180: ;
label_0x07018c: ;
label_0x0701dc: ;
label_0x0701e8: ;
label_0x0701f0: ;
label_0x070204: ;
label_0x070220: ;
    return (DYVal)DYVal();
}

// [0x070244..0x0702a8]
DYVal hook_or_fn_0x070244(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg1, @selector(objectForKey:), arg0);
    if (!r1) goto label_0x07028c;
    r2 = DYMsg(r1, @selector(CGPointValue));
    r3 = DYMsg(arg0, @selector(center));
    goto label_0x070294;
    r4 = DYMsg(arg0, @selector(center));
    return arg0;

label_0x07028c: ;
label_0x070294: ;
    return (DYVal)DYVal();
}

// [0x0702a8..0x070330] // Refs: NSValue
DYVal hook_or_fn_0x0702a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    double d0 = 0.0, d9 = 0.0;
    r1 = hook_or_fn_0x070244(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(center));
    if (d0 == (d9 + d0)) goto label_0x070320;
    r3 = DYMsg(arg0, @selector(center));
    r4 = DYMsg(arg0, @selector(setCenter:), arg2);
    r5 = DYMsg(arg0, @selector(center));
    r6 = DYMsg(objc_getClass("NSValue"), @selector(valueWithCGPoint:), arg2);
    r7 = DYMsg(arg1, @selector(setObject:forKey:), r6, arg0);
    return arg0;

label_0x070320: ;
    return (DYVal)DYVal();
}

// [0x070330..0x070380] // Refs: CATransaction
DYVal hook_or_fn_0x070330(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r2 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r3 = DYMsg(arg0[0x20], @selector(setClipsToBounds:), 0);
    r4 = DYMsg(arg0[0x20], @selector(setBounds:), 0);
    r5 = DYMsg(arg0[0x20], @selector(layer));
    r6 = DYMsg(r5, @selector(removeAnimationForKey:), @"bounds");
    return DYMsg(objc_getClass("CATransaction"), @selector(commit));
}

// [0x070380..0x07038c]
DYVal hook_or_fn_0x070380(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x06ff10(arg0[0x20], 6, arg2, arg3);
}

// [0x07038c..0x070420] // Refs: CATransaction, NSNumber
DYVal hook_or_fn_0x07038c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0;
    r1 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r2 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r3 = DYCallSDK(CGAffineTransformMakeTranslation, r2, arg1, 1, arg3);
    r4 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    r5 = DYMsg(arg0[0x20], @selector(layer));
    r6 = DYMsg(r5, @selector(removeAnimationForKey:), @"transform");
    r7 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), arg0[0x28]);
    r8 = DYCallSDK(objc_setAssociatedObject, arg0[0x20], g_data_0x88b250, r7, 1);
    r9 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    return r9;
}

// [0x070420..0x070484] // Refs: CATransaction
DYVal hook_or_fn_0x070420(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    r1 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r2 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r3 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    r4 = DYMsg(arg0[0x20], @selector(layer));
    r5 = DYMsg(r4, @selector(removeAnimationForKey:), @"transform");
    r6 = DYCallSDK(objc_setAssociatedObject, arg0[0x20], g_data_0x88b250, 0, 1);
    r7 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    return r7;
}

// [0x070484..0x0704f8]
DYVal hook_or_fn_0x070484(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x0704f0;
    if (!*(arg0 + 0x28)) goto label_0x0704e4;
    r1 = DYMsg(*(arg0 + 0x28), @selector(window));
    if (!r1) goto label_0x0704f0;
    r2 = DYMsg(*(arg0 + 0x20), @selector(polishMessageCell:), *(arg0 + 0x28));

label_0x0704e4: ;
    return *(arg0 + 0x20);

label_0x0704f0: ;
    return v0;
}

// [0x0704f8..0x070618]
DYVal hook_or_fn_0x0704f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    double d0 = 0.0;
    if (arg0[0x50] != 1) goto label_0x070578;
    r1 = DYMsg(arg0[0x20], @selector(setTextAlignment:), 0);
    r2 = DYMsg(arg0[0x20], @selector(setFrame:), CGRectMake(((arg0[0x40] + -48) + 7), arg0[0x48], 39, 15));
    r3 = DYMsg(arg0[0x28], @selector(setFrame:), CGRectMake(((arg0[0x40] + -48) + -3), (arg0[0x48] + 4), 7, 7));
    r4 = DYMsg(arg0[0x30], @selector(setTextAlignment:), 2);
    goto label_0x0705c8;

label_0x070578: ;
    r5 = DYMsg(arg0[0x20], @selector(setTextAlignment:), 2);
    r6 = DYMsg(arg0[0x20], @selector(setFrame:), CGRectMake(2, arg0[0x48], 39, 15));
    r7 = DYMsg(arg0[0x28], @selector(setFrame:), CGRectMake(45, (arg0[0x48] + 4), 7, 7));
    r8 = DYMsg(arg0[0x30], @selector(setTextAlignment:), 0);

label_0x0705c8: ;
    r9 = DYMsg(arg0[0x30], @selector(setFrame:), CGRectMake(d0, arg0[0x48], 60, 15));
    r10 = DYMsg(arg0[0x38], @selector(bringSubviewToFront:), arg0[0x20]);
    r11 = DYMsg(arg0[0x38], @selector(bringSubviewToFront:), arg0[0x28]);
    return DYMsg(r11, @selector(bringSubviewToFront:), arg0[0x28]);
}

// [0x070618..0x070690] // Refs: UIView
DYVal hook_or_fn_0x070618(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    DYVal v0;
    if (!arg0) goto label_0x07068c;
    r1 = DYMsg(arg0, @selector(contentView));
    r2 = DYMsg(r1, @selector(bounds));
    r3 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x8);
    return r1;

label_0x07068c: ;
    return v0;
}

// [0x070690..0x0706e4] // Refs: CATransaction
DYVal hook_or_fn_0x070690(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r2 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r3 = DYMsg(arg0[0x20], @selector(setClipsToBounds:), 0);
    r4 = DYMsg(arg0[0x20], @selector(setBounds:), 0);
    r5 = DYMsg(arg0[0x20], @selector(layer));
    r6 = DYMsg(r5, @selector(removeAnimationForKey:), @"bounds");
    return DYMsg(objc_getClass("CATransaction"), @selector(commit));
}

// [0x0706e4..0x070810]
DYVal hook_or_fn_0x0706e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x0707f4;
    if (((arg1 >> 63) & 1)) goto label_0x0707f4;
    r1 = DYMsg(arg0, @selector(subviews));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r2) goto label_0x0707d8;

label_0x070750: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x070760;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(frame));
    r5 = DYMsg((*DYVal(v8))[0], @selector(class));
    r6 = DYCallSDK(NSStringFromClass, r5);
    r7 = DYMsg(r6, @selector(containsString:), @"Avatar");
    if (r7 <= 0) goto label_0x0707e8;
    r8 = hook_or_fn_0x0706e4((*DYVal(v8))[0], (arg1 - 1), @"Avatar");
    if (!r8) goto label_0x0707b8;
    if (r8) goto label_0x0707e0;
    if ((0 + 1) < r2) goto label_0x070754;
    r9 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r9) goto label_0x070750;

label_0x0707d8: ;
    goto label_0x0707f0;

label_0x0707e0: ;
    goto label_0x0707f0;
    if (stack_chk_guard != v8) goto label_0x07080c;
    return r8;

label_0x07080c: ;

label_0x070754: ;
label_0x070760: ;
label_0x0707b8: ;
label_0x0707e8: ;
label_0x0707f0: ;
label_0x0707f4: ;
    return (DYVal)DYVal();
}

// [0x070810..0x0708f8] // Refs: UIImageView
DYVal hook_or_fn_0x070810(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x0708dc;
    if (((arg1 >> 63) & 1)) goto label_0x0708dc;
    r1 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x070874;
    r3 = DYMsg(arg0, @selector(image));
    if (!r3) goto label_0x070874;
    r4 = DYMsg(arg0, @selector(image));
    goto label_0x0708dc;
    r5 = DYMsg(arg0, @selector(subviews));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r6) goto label_0x0708cc;

label_0x070894: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0708a4;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = hook_or_fn_0x070810((*DYVal(v8))[0], (arg1 - 1));
    if (r8) goto label_0x0708d8;
    if ((0 + 1) < r6) goto label_0x070898;
    r9 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x070894;
    goto label_0x0708dc;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0708f4;
    return r5;

label_0x0708f4: ;

label_0x070874: ;
label_0x070898: ;
label_0x0708a4: ;
label_0x0708cc: ;
label_0x0708d8: ;
label_0x0708dc: ;
    return (DYVal)DYVal();
}

// [0x0708f8..0x070a64] // Refs: NSArray, NSString, NSURL, TKKSRuntime
DYVal hook_or_fn_0x0708f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x0709dc;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x070944;
    r3 = DYMsg(arg0, @selector(length));

label_0x070938: ;

label_0x07093c: ;
    goto label_0x0709e0;

label_0x070944: ;
    r4 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg0, r4);
    if (!(r5 & 1)) goto label_0x070970;
    r6 = DYMsg(arg0, @selector(absoluteString));
    goto label_0x0709e0;

label_0x070970: ;
    r7 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, arg0, r7);
    if (!(r8 & 1)) goto label_0x0709f8;
    r9 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r9) goto label_0x0709d8;

label_0x070998: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0709a8;
    r10 = DYCallSDK(objc_enumerationMutation, arg0);
    r11 = hook_or_fn_0x0708f8((*DYVal(v8))[0]);
    r12 = DYMsg(r11, @selector(length));
    if (r12) goto label_0x070938;
    if ((0 + 1) < r9) goto label_0x07099c;
    r13 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r13) goto label_0x070998;

label_0x0709dc: ;
    if (stack_chk_guard != v8) goto label_0x070a60;
    return 0;
    r14 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0, @[@"originURLList", @"urlList", @"URLList"]);
    r15 = DYMsg(DYVal(0)[0xc48], @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r14, r15, arg0, @[@"originURLList", @"urlList", @"URLList"]);
    if (!(r16 & 1)) goto label_0x070a3c;
    r17 = hook_or_fn_0x0708f8(r14, r15, arg0, @[@"originURLList", @"urlList", @"URLList"]);
    goto label_0x070a58;

label_0x070a3c: ;
    r18 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), arg0, @[@"urlString", @"url", @"absoluteString"]);
    goto label_0x07093c;

label_0x070a60: ;

label_0x07099c: ;
label_0x0709a8: ;
label_0x0709d8: ;
label_0x0709e0: ;
label_0x0709f8: ;
label_0x070a58: ;
    return (DYVal)DYVal();
}

// [0x070a64..0x070a9c]
DYVal hook_or_fn_0x070a64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!*(arg0 + 0x20)) goto label_0x070a90;
    r1 = hook_or_fn_0x070c14(*(arg0 + 0x20), 3, arg2, arg3);

label_0x070a90: ;
    return *(arg0 + 0x20);
}

// [0x070a9c..0x070bf4] // Refs: UIImageView
DYVal hook_or_fn_0x070a9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d2 = 0.0;
    if (!arg0) goto label_0x070ac4;
    r1 = DYMsg(arg0, @selector(isHidden));
    if (!(r1 & 1)) goto label_0x070acc;

label_0x070ac4: ;
    goto label_0x070b70;
    r2 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2);
    if (!(r3 & 1)) goto label_0x070aec;
    r4 = DYMsg(arg0, @selector(bounds));
    if (d2 >= 72) goto label_0x070b6c;
    r5 = DYMsg(arg0, @selector(class));
    r6 = DYCallSDK(NSStringFromClass, r5, r2);
    r7 = DYMsg(r6, @selector(containsString:), @"Video");
    if ((r7 & 1)) goto label_0x070b60;
    r8 = DYMsg(r6, @selector(containsString:), @"Player");
    if ((r8 & 1)) goto label_0x070b60;
    r9 = DYMsg(r6, @selector(containsString:), @"FeedCard");
    if ((r9 & 1)) goto label_0x070b60;
    r10 = DYMsg(r6, @selector(containsString:), @"ShareAweme");
    if ((r10 & 1)) goto label_0x070b60;
    r11 = DYMsg(r6, @selector(containsString:), @"POI");
    if ((r11 & 1)) goto label_0x070b60;
    r12 = DYMsg(r6, @selector(containsString:), @"Location");
    if (!(r12 & 1)) goto label_0x070b88;

label_0x070b60: ;
    goto label_0x070b70;

label_0x070b6c: ;
    if (stack_chk_guard != v8) goto label_0x070bf0;
    return 1;

label_0x070b88: ;
    if (!1) goto label_0x070b64;
    r13 = DYMsg(arg0, @selector(subviews));
    r14 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r14) goto label_0x070bdc;

label_0x070bac: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x070bbc;
    r15 = DYCallSDK(objc_enumerationMutation, r13);
    r16 = hook_or_fn_0x070a9c((*DYVal(v8))[0], (1 - 1));
    if ((r16 & 1)) goto label_0x070be4;
    if ((0 + 1) < r14) goto label_0x070bb0;
    r17 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r17) goto label_0x070bac;

label_0x070bdc: ;
    goto label_0x070be8;

label_0x070be4: ;
    goto label_0x070b64;

label_0x070bf0: ;

label_0x070acc: ;
label_0x070aec: ;
label_0x070b64: ;
label_0x070b70: ;
label_0x070bb0: ;
label_0x070bbc: ;
label_0x070be8: ;
    return (DYVal)DYVal();
}

// [0x070bf4..0x070c14]
DYVal hook_or_fn_0x070bf4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x8];
}

// [0x070c14..0x070f14] // Refs: NSArray, NSValue, UIControl, UITapGestureRecognizer
DYVal hook_or_fn_0x070c14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x170, local_0x30, local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v29, v30, v8, w1;
    if (!arg0) goto label_0x070c78;
    r1 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x070c84;
    r3 = DYMsg(arg0, @selector(allTargets));
    r4 = DYMsg(r3, @selector(count));
    if (!r4) goto label_0x070c80;
    r5 = DYMsg(arg0, @selector(sendActionsForControlEvents:), 64);
    goto label_0x070ee8;

label_0x070c78: ;
    goto label_0x070ee8;

label_0x070c80: ;
    r6 = DYMsg(arg0, @selector(gestureRecognizers));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0xe0), 16);
    if (!r7) goto label_0x070e48;

label_0x070cbc: ;

label_0x070cc0: ;
    if ((*DYVal(v8)) == (*DYVal(r7))) goto label_0x070cd0;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x070cd0: ;
    r9 = DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r9);
    if (!(r10 & 1)) goto label_0x070e08;
    r11 = DYMsg(v8[0], @selector(valueForKey:), @"_targets");
    r12 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r11, r12, @"_targets");
    if (!(r13 & 1)) goto label_0x070e04;
    r14 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x170, 16);
    if (!r14) goto label_0x070e00;

label_0x070d3c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x070d4c;
    r15 = DYCallSDK(objc_enumerationMutation, r11);

label_0x070d4c: ;
    r16 = DYMsg(v8[0], @selector(valueForKey:), @"_target");
    r17 = DYMsg(v8[0], @selector(valueForKey:), @"_action");
    r18 = DYMsg(objc_getClass("NSValue"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, r17, r18, @"_action");
    if (!(r19 & 1)) goto label_0x070dac;
    r20 = DYMsg(r17, @selector(pointerValue));
    goto label_0x070db0;

label_0x070dac: ;
    if (!r16) goto label_0x070dc4;
    if (!0) goto label_0x070dc4;
    r21 = DYCallSDK(objc_opt_respondsToSelector, r16, 0);
    if ((r21 & 1)) goto label_0x070ec8;
    if ((0 + 1) < r14) goto label_0x070d40;
    goto label_0x070df0;
    goto label_0x070ddc;

label_0x070ddc: ;
    if (w1 != 1) goto label_0x070f10;
    r22 = DYCallSDK(objc_begin_catch);
    r23 = DYCallSDK(objc_end_catch, r22);
    goto label_0x070dc4;
    r24 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x170, 16);
    if (r24) goto label_0x070d3c;

label_0x070e08: ;
    if ((0 + 1) < r7) goto label_0x070cc0;
    goto label_0x070e34;
    if (w1 != 1) goto label_0x070f10;
    r25 = DYCallSDK(objc_begin_catch);
    r26 = DYCallSDK(objc_end_catch, r25);
    goto label_0x070d0c;

label_0x070e34: ;
    r27 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0xe0), 16);
    if (r27) goto label_0x070cbc;
    if (!arg1) goto label_0x070ec0;
    r28 = DYMsg(arg0, @selector(subviews));
    r29 = DYMsg(r28, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xf0, 16);
    if (!r29) goto label_0x070ebc;

label_0x070e84: ;
    if ((*DYVal(v8)) == (*DYVal(arg1))) goto label_0x070e94;
    r30 = DYCallSDK(objc_enumerationMutation, r28);
    r31 = hook_or_fn_0x070c14((*DYVal(v8))[0], (arg1 - 1));
    if ((r31 & 1)) goto label_0x070f04;
    if ((0 + 1) < r29) goto label_0x070e88;
    r32 = DYMsg(r28, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xf0, 16);
    if (r32) goto label_0x070e84;

label_0x070ec0: ;
    goto label_0x070ee4;
    r33 = DYMsg((0 + 1), r28, v8[0]);

label_0x070ee0: ;

label_0x070ee4: ;
    if (stack_chk_guard != v8) goto label_0x070f0c;
    return 1;
    goto label_0x070ee0;

label_0x070f0c: ;

label_0x070f10: ;
    r34 = __Unwind_Resume();

label_0x070c84: ;
label_0x070d0c: ;
label_0x070d40: ;
label_0x070db0: ;
label_0x070dc4: ;
label_0x070df0: ;
label_0x070e00: ;
label_0x070e04: ;
label_0x070e48: ;
label_0x070e88: ;
label_0x070e94: ;
label_0x070ebc: ;
label_0x070ec8: ;
label_0x070ee8: ;
label_0x070f04: ;
    return (DYVal)DYVal();
}

// [0x070f14..0x070fb0] // Refs: CATransaction
DYVal hook_or_fn_0x070f14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v2;
    double d1 = 0.0;
    r1 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r2 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    if (d1 > 0.1) goto label_0x070f54;
    if (arg0[0x30] <= 0.1) goto label_0x070f80;

label_0x070f54: ;
    r3 = DYMsg(arg0[0x20], @selector(setBounds:), v2);
    r4 = DYMsg(arg0[0x20], @selector(layer));
    r5 = DYMsg(r4, @selector(removeAnimationForKey:), @"bounds");

label_0x070f80: ;
    r6 = hook_or_fn_0x070108(arg0[0x20], 0, 0);
    r7 = hook_or_fn_0x06ff10(arg0[0x20], 6, 0);
    r8 = DYCallSDK(objc_setAssociatedObject, arg0[0x20], g_data_0x88b260, 0, 1);
    return DYMsg(objc_getClass("CATransaction"), @selector(commit));
}

// [0x070fb0..0x070fec] // GlobalBlock struct @ 0x73c2d8 | Refs: NSDateFormatter
DYVal __global_block_invoke_0x070fb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(DYMsg(objc_getClass("NSDateFormatter"), @selector(alloc)), @selector(init));
    g_data_0x88cfa0 = r1;
    return DYMsg(g_data_0x88cfa0, @selector(setDateFormat:), @"HH:mm");
}

// [0x070fec..0x07112c] // Refs: NSArray, NSNumber
DYVal hook_or_fn_0x070fec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x8;
    DYVal stack_chk_guard, v30;
    double d0 = 0.0;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, g_data_0x88b240, arg2, v30);
    if (!arg1) goto label_0x0710b8;
    if (r1) goto label_0x071094;
    r2 = DYMsg(arg0, @selector(alpha));
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r4 = DYMsg(arg0, @selector(isUserInteractionEnabled));
    r5 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r4);
    r6 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 2);
    r7 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88b240, r6, 1);
    r8 = DYMsg(arg0, @selector(alpha));
    if (d0 == 0.0) goto label_0x0710a4;
    r9 = DYMsg(arg0, @selector(setAlpha:), 0.0);

label_0x0710a4: ;
    if (!arg2) goto label_0x071110;
    r10 = DYMsg(arg0, @selector(isUserInteractionEnabled));
    if (!r10) goto label_0x071110;
    r11 = DYMsg(arg0, @selector(setUserInteractionEnabled:), 0);
    goto label_0x071110;

label_0x0710b8: ;
    if (!r6) goto label_0x071110;
    r12 = DYMsg(arg0, @selector(alpha));
    if (d0 != 0.0) goto label_0x0710e4;
    r13 = DYMsg(r6, @selector(objectAtIndexedSubscript:), 0);
    r14 = DYMsg(r13, @selector(doubleValue));
    r15 = DYMsg(arg0, @selector(setAlpha:), d0);
    r16 = DYMsg(arg0, @selector(isUserInteractionEnabled));
    if ((r16 & 1)) goto label_0x071108;
    r17 = DYMsg(r6, @selector(objectAtIndexedSubscript:), 1);
    r18 = DYMsg(r17, @selector(boolValue));
    r19 = DYMsg(arg0, @selector(setUserInteractionEnabled:), r18);

label_0x071108: ;
    r20 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88b240, 0, 1);
    if (stack_chk_guard != stack_chk_guard) goto label_0x071128;
    return arg0;

label_0x071128: ;

label_0x071094: ;
label_0x0710e4: ;
label_0x071110: ;
    return (DYVal)DYVal();
}

// [0x07112c..0x07116c] // GlobalBlock struct @ 0x73bbc8 | Refs: NSRegularExpression
DYVal __global_block_invoke_0x07112c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSRegularExpression"), @selector(regularExpressionWithPattern:options:error:), @"^(昨天|今天|前天|星期.|周.|\\d{1,2}月\\d{1,2}日|\\d{4}[-/]\\d{1,2}[-/]\\d{1,2})?\\s*(上午|下午|晚上|凌晨|中午)?\\s*\\d{1,2}:\\d{2}$", 0, 0);
    g_data_0x88cf78 = r1;
    return g_data_0x88cf78;
}

// [0x07116c..0x07125c] // Refs: TKKSRuntime, UIButton, UIControl
DYVal hook_or_fn_0x07116c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x0711d4;
    if (g_data_0x88cf98 != -1) goto label_0x071244;

label_0x0711a0: ;
    if (!g_data_0x88cf90) goto label_0x0711d4;
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, g_data_0x88cf90);
    if (!(r3 & 1)) goto label_0x0711d4;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), arg0, @[@"style"], -1);
    if (r4 != 14) goto label_0x0711e8;
    goto label_0x0711d8;

label_0x0711d4: ;
    return 0;
    r5 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, arg0, r5);
    if (!(r6 & 1)) goto label_0x07121c;
    r7 = DYMsg(arg0, @selector(currentTitle));
    r8 = DYMsg(r7, @selector(isEqualToString:), @"装扮");
    if (!(r8 & 1)) goto label_0x07121c;
    goto label_0x07123c;

label_0x07121c: ;
    r9 = DYMsg(arg0, @selector(accessibilityLabel));
    r10 = DYMsg(r9, @selector(isEqualToString:), @"装扮");
    if (!(r6 & 1)) goto label_0x0711d8;
    goto label_0x0711d8;

label_0x071244: ;
    r11 = DYCallSDK(dispatch_once, 0x88cf98, __global_block_0x07125c);
    goto label_0x0711a0;

label_0x0711d8: ;
label_0x0711e8: ;
label_0x07123c: ;
    return (DYVal)DYVal();
}

// [0x07125c..0x071280] // GlobalBlock struct @ 0x73c2b8 | Refs: AWEIMMediaMessageQuickQuoteReplyButton
DYVal __global_block_invoke_0x07125c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88cf90 = DYCallSDK(NSClassFromString, @"AWEIMMediaMessageQuickQuoteReplyButton");
    return DYCallSDK(NSClassFromString, @"AWEIMMediaMessageQuickQuoteReplyButton");
}

// [0x071280..0x07132c] // Refs: CATransaction, NSNumber
DYVal hook_or_fn_0x071280(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0;
    DYVal v30;
    r1 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r2 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r3 = DYCallSDK(CGAffineTransformMakeTranslation, r2, v30, 1, arg3);
    r4 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    r5 = DYMsg(arg0[0x20], @selector(layer));
    r6 = DYMsg(r5, @selector(removeAnimationForKey:), @"transform");
    r7 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), arg0[0x30]);
    r8 = DYCallSDK(objc_setAssociatedObject, arg0[0x20], g_data_0x88b248, r7, 1);
    r9 = DYCallSDK(objc_setAssociatedObject, arg0[0x28], g_data_0x88b260, kCFBooleanTrue, 1);
    r10 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    return r10;
}

// [0x07132c..0x0713a4] // Refs: TKKSRuntime, UITextView
DYVal hook_or_fn_0x07132c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal cond;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0, @[@"internalTextView"]);
    r2 = DYMsg(objc_getClass("UITextView"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg0, @[@"internalTextView"]);
    if ((r3 & 1)) goto label_0x07138c;
    r4 = DYMsg(objc_getClass("UITextView"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg0, r4, arg0, @[@"internalTextView"]);
    return ((cond != 0) ? DYVal(arg0 ) : DYVal(0));

label_0x07138c: ;
    return (DYVal)DYVal();
}

// [0x0713a4..0x071524] // Refs: TKKSRuntime, UIView
DYVal hook_or_fn_0x0713a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v3;
    double d0 = 0.0;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), arg0, @[@"currentInputType"], -1);
    if (((r1 >> 63) & 1)) goto label_0x0713dc;
    goto label_0x071504;

label_0x0713dc: ;
    r2 = DYMsg(arg0, @selector(viewIfLoaded));
    r3 = DYMsg(r2, @selector(window));
    r4 = DYMsg((r1 == 2)[0xf60], @selector(safeObjectFrom:selectors:), arg0, @[@"emoticonView"]);
    if (!r3) goto label_0x071454;
    r5 = DYMsg(objc_getClass("UIView"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, arg0, @[@"emoticonView"]);
    if (!(r6 & 1)) goto label_0x071454;
    r7 = DYMsg(r4, @selector(window));
    if (r7 == r3) goto label_0x07145c;
    goto label_0x0714f4;

label_0x071454: ;
    goto label_0x0714fc;
    r8 = hook_or_fn_0x071690(r4, r3);
    if (!(r8 & 1)) goto label_0x0714f4;
    r9 = DYMsg(r4, @selector(bounds));
    r10 = DYMsg(r4, @selector(convertRect:toView:), r3, v3);
    r11 = DYMsg(r3, @selector(bounds));
    r12 = DYCallSDK(CGRectIntersection, r11, r3, r3);
    r13 = DYMsg(r4, @selector(superview));
    if (!r13) goto label_0x0714d8;

label_0x071498: ;
    if (r13 == r3) goto label_0x0714d8;
    r14 = DYMsg(r13, @selector(clipsToBounds));
    if (!r14) goto label_0x0714bc;
    r15 = DYMsg(r13, @selector(bounds));
    r16 = DYMsg(r13, @selector(convertRect:toView:), r3, v3);
    r17 = DYCallSDK(CGRectIntersection, r16, r3);

label_0x0714bc: ;
    r18 = DYMsg(r13, @selector(superview));
    if (r18) goto label_0x071498;
    r19 = DYCallSDK(CGRectIsEmpty, r18);
    if ((r19 & 1)) goto label_0x0714f4;
    r20 = DYCallSDK(CGRectGetWidth, r19);
    if (d0 >= 120) goto label_0x071514;

label_0x0714f4: ;
    return 0;
    r21 = DYCallSDK(CGRectGetHeight, 0);
    goto label_0x0714f8;

label_0x07145c: ;
label_0x0714d8: ;
label_0x0714f8: ;
label_0x0714fc: ;
label_0x071504: ;
label_0x071514: ;
    return (DYVal)DYVal();
}

// [0x071524..0x0715f4]
DYVal hook_or_fn_0x071524(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0, v30;
    double d0 = 0.0, d12 = 0.0;
    r1 = DYCallSDK(CGRectGetMinY, v30, arg1, arg2, arg3);
    r2 = DYCallSDK(CGRectIsEmpty, r1, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x0715e4;
    r3 = DYCallSDK(CGRectGetWidth, r2, arg1, arg2, arg3);
    if (d0 > 120) goto label_0x0715e4;
    r4 = DYCallSDK(CGRectGetHeight, r3, arg1, arg2, arg3);
    if (d0 > 28) goto label_0x0715e4;
    r5 = DYCallSDK(CGRectGetMinY, r4, arg1, arg2, arg3);
    if (d12 > (d0 + 44)) goto label_0x0715e4;
    r6 = DYCallSDK(CGRectGetMaxY, r5, arg1, arg2, arg3);
    if (d12 >= (d0 + 44)) goto label_0x0715e4;
    r7 = DYCallSDK(CGRectGetMinY, r6, arg1, arg2, arg3);

label_0x0715e4: ;
    return v0;
}

// [0x0715f4..0x071690]
DYVal hook_or_fn_0x0715f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x07166c;

label_0x071628: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x071638;
    r2 = DYCallSDK(objc_enumerationMutation, arg1);
    if (arg0 == (*DYVal(v8))[0]) goto label_0x071668;
    r3 = DYMsg(arg0, @selector(isDescendantOfView:), (*DYVal(v8))[0]);
    if ((r3 & 1)) goto label_0x071668;
    if ((0 + 1) < r1) goto label_0x07162c;
    r4 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r4) goto label_0x071628;
    goto label_0x07166c;

label_0x071668: ;
    if (stack_chk_guard != v8) goto label_0x07168c;
    return 1;

label_0x07168c: ;

label_0x07162c: ;
label_0x071638: ;
label_0x07166c: ;
    return (DYVal)DYVal();
}

// [0x071690..0x071754]
DYVal hook_or_fn_0x071690(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    double d0 = 0.0, d8 = 0.0;
    if (!arg1) goto label_0x0716e0;
    r1 = DYMsg(arg0, @selector(superview));
    if (!r1) goto label_0x071738;
    r2 = DYMsg(arg0, @selector(isDescendantOfView:), arg1);
    if (!r2) goto label_0x071738;
    r3 = DYMsg(arg0, @selector(bounds));
    r4 = DYCallSDK(CGRectIsEmpty, r3, arg1, arg1, arg3);
    if (!(r4 & 1)) goto label_0x0716e8;

label_0x0716e0: ;
    goto label_0x071740;

label_0x0716f8: ;
    if (!arg0) goto label_0x07173c;
    if (arg0 == arg1) goto label_0x07173c;
    r5 = DYMsg(arg0, @selector(isHidden));
    if ((r5 & 1)) goto label_0x071738;
    r6 = DYMsg(arg0, @selector(alpha));
    if (d0 > d8) goto label_0x071738;
    r7 = DYMsg(arg0, @selector(superview));
    goto label_0x0716f8;

label_0x071738: ;
    return 0;

label_0x0716e8: ;
label_0x07173c: ;
label_0x071740: ;
    return (DYVal)DYVal();
}

// [0x071754..0x0717f4] // Refs: UIView
DYVal hook_or_fn_0x071754(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYMsg(objc_getClass("UIView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x0717c4;
    r3 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x0717bc;

label_0x07178c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x07179c;
    r4 = DYCallSDK(objc_enumerationMutation, arg1);
    r5 = DYMsg(arg0, @selector(isDescendantOfView:), (*DYVal(v8))[0]);
    if ((r5 & 1)) goto label_0x0717cc;
    if ((0 + 1) < r3) goto label_0x071790;
    r6 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x07178c;

label_0x0717bc: ;
    goto label_0x0717d0;

label_0x0717c4: ;
    goto label_0x0717d4;
    if (stack_chk_guard != v8) goto label_0x0717f0;
    return 0;

label_0x0717f0: ;

label_0x071790: ;
label_0x07179c: ;
label_0x0717cc: ;
label_0x0717d0: ;
label_0x0717d4: ;
    return (DYVal)DYVal();
}

// [0x0717f4..0x0718f4] // Refs: NSNull
DYVal hook_or_fn_0x0717f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0, @selector(allTargets));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r2) goto label_0x0718d0;

label_0x071838: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x071848;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if ((*DYVal(v8))[0] == r4) goto label_0x0718b0;
    r5 = DYMsg(arg0, @selector(actionsForTarget:forControlEvent:), (*DYVal(v8))[0], 64);
    r6 = DYMsg(r5, @selector(containsObject:), arg1);
    if (r6) goto label_0x0718c8;
    r7 = DYMsg(arg0, @selector(actionsForTarget:forControlEvent:), (*DYVal(v8))[0], 0x2000);
    r8 = DYMsg(r7, @selector(containsObject:), arg1);
    if ((r8 & 1)) goto label_0x0718cc;
    if ((0 + 1) < r2) goto label_0x07183c;
    r9 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r9) goto label_0x071838;
    goto label_0x0718d0;

label_0x0718cc: ;
    if (stack_chk_guard != v8) goto label_0x0718f0;
    return 1;

label_0x0718f0: ;

label_0x07183c: ;
label_0x071848: ;
label_0x0718b0: ;
label_0x0718c8: ;
label_0x0718d0: ;
    return (DYVal)DYVal();
}

// [0x0718f4..0x071a14] // Refs: NSArray, TKKSRuntime, UIImageView
DYVal hook_or_fn_0x0718f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x10, local_0x58, local_0x60;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(@[@"imageContentView", @"attachmentView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x60, 16);
    if (!r1) goto label_0x0719f4;

label_0x071948: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x071960;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"imageContentView", @"attachmentView"]);

label_0x071960: ;
    r3 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x58, 1);
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0, r3);
    r5 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, arg0, r3);
    if (!(r6 & 1)) goto label_0x0719d0;
    r7 = hook_or_fn_0x071754(r4, arg1, arg0, r3);
    if (!r7) goto label_0x0719d0;
    r8 = DYMsg(r4, @selector(isDescendantOfView:), arg0);
    if ((r8 & 1)) goto label_0x0719d0;
    r9 = DYMsg(arg2, @selector(addObject:), r4);
    if ((0 + 1) < r1) goto label_0x07194c;
    r10 = DYMsg(@[@"imageContentView", @"attachmentView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x60, 16);
    if (r10) goto label_0x071948;
    if (stack_chk_guard != v8[0]) goto label_0x071a10;
    return arg0;

label_0x071a10: ;

label_0x07194c: ;
label_0x0719d0: ;
label_0x0719f4: ;
    return (DYVal)DYVal();
}

// [0x071a14..0x071cec] // Refs: NSMutableArray, UIControl
DYVal hook_or_fn_0x071a14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x160, local_0x30, local_0x78, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v3, v8;
    double d0 = 0.0, d12 = 0.0;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x160, 16);
    if (!r2) goto label_0x071af0;

label_0x071a74: ;

label_0x071a78: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x071a88;
    r3 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x071a88: ;
    if (!v8[0]) goto label_0x071ac8;

label_0x071aa0: ;
    if ((0 & 1)) goto label_0x071ac8;
    r4 = DYMsg(arg2, @selector(containsObject:), v8[0]);
    r5 = DYMsg(v8[0], @selector(superview));
    if (r5) goto label_0x071aa0;
    if ((r4 & 1)) goto label_0x071ad8;
    r6 = DYMsg(r1, @selector(addObject:), v8[0]);
    if ((0 + 1) < r2) goto label_0x071a78;
    r7 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x160, 16);
    if (r7) goto label_0x071a74;
    r8 = DYMsg(r1, @selector(sortUsingComparator:), &local_0x78);
    r9 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r10 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xe0, 16);
    if (!r10) goto label_0x071cb0;

label_0x071b60: ;

label_0x071b64: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x071b74;
    r11 = DYCallSDK(objc_enumerationMutation, r1);

label_0x071b74: ;
    r12 = DYMsg(v8[0], @selector(superview));
    r13 = DYMsg(v8[0], @selector(frame));
    r14 = DYMsg(r12, @selector(convertRect:toView:), arg1, v3);
    r15 = DYMsg(r9, @selector(count));
    if (0 >= r15) goto label_0x071c34;
    r16 = DYMsg(r9, @selector(objectAtIndexedSubscript:), 0);
    r17 = DYMsg(r16, @selector(superview));
    r18 = DYMsg(r16, @selector(frame));
    r19 = DYMsg(r17, @selector(convertRect:toView:), arg1, v3);
    r20 = DYMsg(arg3, @selector(containsObject:), v8[0]);
    r21 = DYMsg(arg3, @selector(containsObject:), r16);
    r22 = DYCallSDK(CGRectGetMidX, r21, r16);
    r23 = DYCallSDK(CGRectGetMidX, r22, r16);
    if (!r20) goto label_0x071c1c;
    if ((r21 & 1)) goto label_0x071c28;

label_0x071c1c: ;
    if (d0 > 14) goto label_0x071c3c;
    goto label_0x071ba8;
    r24 = DYMsg(r9, @selector(addObject:), v8[0]);
    goto label_0x071c6c;
    r25 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r26 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r25, v8[0]);
    r27 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r28 = DYCallSDK(objc_opt_isKindOfClass, r16, r27, v8[0]);
    if (!(r20 & 1)) goto label_0x071c64;
    r29 = DYMsg(r9, @selector(setObject:atIndexedSubscript:), v8[0], (0 + 1));
    goto label_0x071c68;

label_0x071c64: ;
    if (!(r21 & 1)) goto label_0x071c78;
    if ((0 + 1) < r10) goto label_0x071b64;
    goto label_0x071ca0;

label_0x071c78: ;
    if (!(r26 & 1)) goto label_0x071c54;
    if ((r26 & 1)) goto label_0x071c68;
    if (d0 > d12) goto label_0x071c54;
    goto label_0x071c68;
    r30 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xe0, 16);
    if (r30) goto label_0x071b60;

label_0x071cb0: ;
    if (stack_chk_guard != v8) goto label_0x071ce8;
    return r9;

label_0x071ce8: ;

label_0x071ac8: ;
label_0x071ad8: ;
label_0x071af0: ;
label_0x071ba8: ;
label_0x071c28: ;
label_0x071c34: ;
label_0x071c3c: ;
label_0x071c54: ;
label_0x071c68: ;
label_0x071c6c: ;
label_0x071ca0: ;
    return (DYVal)DYVal();
}

// [0x071cec..0x071d58]
DYVal hook_or_fn_0x071cec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0, v8;
    r1 = DYCallSDK(CGRectGetMinY, arg0, arg1, arg2, arg3);
    if (v8 > 9218868437227405311) goto label_0x071d2c;
    r2 = DYCallSDK(CGRectGetHeight, r1, arg1, arg2, arg3);
    if (v8 <= 9218868437227405311) goto label_0x071d34;

label_0x071d2c: ;
    goto label_0x071d44;
    r3 = DYCallSDK(CGRectGetHeight, 0);

label_0x071d44: ;
    return v0;

label_0x071d34: ;
    return (DYVal)DYVal();
}

// [0x071d58..0x071e14]
DYVal hook_or_fn_0x071d58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v30;
    r1 = DYCallSDK(CGRectIsEmpty, v30, arg1, arg2, arg3);
    if (r1) goto label_0x071e08;
    r2 = DYCallSDK(CGRectGetMinY, r1, arg1, arg2, arg3);
    r3 = DYCallSDK(CGRectGetMinY, r2, arg1, arg2, arg3);
    r4 = DYCallSDK(CGRectGetMaxY, r3, arg1, arg2, arg3);
    r5 = DYCallSDK(CGRectGetMaxY, r4, arg1, arg2, arg3);
    r6 = DYCallSDK(CGRectGetMinX, r5, arg1, arg2, arg3);
    r7 = DYCallSDK(CGRectGetWidth, r6, arg1, arg2, arg3);
    return r7;

label_0x071e08: ;
    return (DYVal)DYVal();
}

// [0x071e14..0x072164] // Refs: TKKSChatEditorInk, TKKSConfig, UIColor
DYVal hook_or_fn_0x071e14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55;
    DYVal v30;
    if (!arg0) goto label_0x072154;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, g_data_0x88b1e0, arg2, v30);
    if (r1) goto label_0x071efc;
    r2 = DYMsg(objc_getClass("TKKSChatEditorInk"), @selector(new));
    r3 = DYMsg(arg0, @selector(textColor));
    r4 = DYMsg(r2, @selector(setNativeText:), r3);
    r5 = DYMsg(arg0, @selector(tintColor));
    r6 = DYMsg(r2, @selector(setNativeTint:), r5);
    r7 = DYMsg(arg0, @selector(typingAttributes));
    r8 = DYMsg(r7, @selector(objectForKeyedSubscript:), DYVal(NSForegroundColorAttributeName));
    r9 = DYMsg(r2, @selector(setNativeTyping:), r8);
    r10 = DYMsg(arg0, @selector(backgroundColor));
    r11 = DYMsg(r2, @selector(setNativeBackground:), r10);
    r12 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88b1e0, r2, 1);

label_0x071efc: ;
    r13 = DYMsg(r2, @selector(ink));
    r14 = DYMsg(r13, @selector(isEqual:), arg1);
    r15 = DYMsg(r2, @selector(setInk:), arg1);
    r16 = DYMsg(arg0, @selector(isFirstResponder));
    r17 = DYMsg(r2, @selector(setEditing:), r16);
    r18 = DYMsg(r2, @selector(setLight:), arg2);
    r19 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r20 = DYMsg(r19, @selector(wallpaperRevision));
    r21 = DYMsg(r2, @selector(setRevision:), r20);
    r22 = DYMsg(arg0, @selector(traitCollection));
    r23 = DYMsg(r22, @selector(userInterfaceStyle));
    r24 = DYMsg(r2, @selector(setStyle:), r23);
    r25 = DYMsg(r2, @selector(setApplying:), 1);
    r26 = DYMsg(arg0, @selector(backgroundColor));
    r27 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r28 = DYMsg(r26, @selector(isEqual:), r27);
    if ((r28 & 1)) goto label_0x071fcc;
    r29 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r30 = DYMsg(arg0, @selector(setBackgroundColor:), r29);

label_0x071fcc: ;
    r31 = DYMsg(arg0, @selector(tintColor));
    r32 = DYMsg(r31, @selector(isEqual:), arg1);
    if ((r32 & 1)) goto label_0x071fec;
    r33 = DYMsg(arg0, @selector(setTintColor:), arg1);

label_0x071fec: ;
    r34 = DYMsg(arg0, @selector(markedTextRange));
    if (!r34) goto label_0x072010;
    r35 = DYMsg(r2, @selector(setNeedsInk:), 1);
    goto label_0x072148;

label_0x072010: ;
    if (!r14) goto label_0x072020;
    r36 = DYMsg(r2, @selector(needsInk));
    if (!(r36 & 1)) goto label_0x0720b0;
    r37 = DYMsg(r2, @selector(setNeedsInk:), 0);
    r38 = DYMsg(arg0, @selector(hasText));
    if (!(r38 & 1)) goto label_0x0720a8;
    r39 = DYMsg(arg0, @selector(textStorage));
    r40 = DYMsg(r39, @selector(beginEditing));
    r41 = DYMsg(r39, @selector(length));
    r42 = DYMsg(r39, @selector(enumerateAttributesInRange:options:usingBlock:), 0, r41, 0);
    r43 = DYMsg(r39, @selector(endEditing));
    goto label_0x0720d8;
    r44 = DYMsg(arg0, @selector(setTextColor:), arg1);
    goto label_0x0720d8;
    r45 = DYMsg(arg0, @selector(hasText));
    if ((r45 & 1)) goto label_0x0720d8;
    r46 = DYMsg(arg0, @selector(textColor));
    r47 = DYMsg(r46, @selector(isEqual:), arg1);
    if (!(r47 & 1)) goto label_0x072020;

label_0x0720d8: ;
    r48 = DYMsg(arg0, @selector(typingAttributes));
    r49 = DYMsg(arg0, @selector(traitCollection));
    r50 = hook_or_fn_0x072550(r48, r49);
    if (!r50) goto label_0x072140;
    r51 = DYMsg(r48, @selector(objectForKeyedSubscript:), DYVal(NSForegroundColorAttributeName));
    r52 = DYMsg(r51, @selector(isEqual:), arg1);
    if ((r52 & 1)) goto label_0x072144;
    r53 = hook_or_fn_0x072688(r48, arg1, arg1);
    r54 = DYMsg(arg0, @selector(setTypingAttributes:), r53);
    r55 = DYMsg(r2, @selector(setApplying:), 0);
    return arg0;

label_0x072020: ;
label_0x0720a8: ;
label_0x0720b0: ;
label_0x072140: ;
label_0x072144: ;
label_0x072148: ;
label_0x072154: ;
    return (DYVal)DYVal();
}

// [0x072164..0x07228c] // Refs: UIButton
DYVal hook_or_fn_0x072164(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    double d0 = 0.0, d12 = 0.0, d2 = 0.0;
    r1 = DYMsg(arg0, @selector(superview));
    r2 = DYMsg(arg0, @selector(frame));
    r3 = DYMsg(r1, @selector(convertRect:toView:), arg1, arg3);
    r4 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg0, r4, arg1, arg3);
    if (!(r5 & 1)) goto label_0x072278;
    r6 = DYMsg(arg0, @selector(imageView));
    if (!r6) goto label_0x072274;
    r7 = DYMsg(r6, @selector(image));
    if (!r7) goto label_0x072270;
    r8 = DYMsg(r6, @selector(isHidden));
    if ((r8 & 1)) goto label_0x072270;
    r9 = DYMsg(r6, @selector(bounds));
    if (d2 <= 6) goto label_0x072270;
    r10 = DYMsg(r6, @selector(bounds));
    if (d12 <= 6) goto label_0x072274;
    r11 = DYMsg(r6, @selector(superview));
    r12 = DYMsg(r6, @selector(frame));
    r13 = DYMsg(r11, @selector(convertRect:toView:), arg1, arg3);
    r14 = DYCallSDK(CGRectGetWidth, r11, r4, arg1, arg3);
    if (d0 <= 6) goto label_0x072274;
    r15 = DYCallSDK(CGRectGetWidth, r14, r4, arg1, arg3);
    r16 = DYCallSDK(CGRectGetWidth, r15, r4, arg1, arg3);
    if (2 hi (d0 + 2)) goto label_0x072274;
    goto label_0x072274;
    return arg0;

label_0x072270: ;
label_0x072274: ;
label_0x072278: ;
    return (DYVal)DYVal();
}

// [0x07228c..0x0724c4] // Refs: TKKSConfig, TKKSRuntime, UIVisualEffectView
DYVal hook_or_fn_0x07228c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x60, local_0xa0;
    DYVal stack_chk_guard, v8;
    double d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(mainGlass));
    r2 = DYMsg(r1, @selector(superview));
    r3 = DYMsg(r2, @selector(subviews));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (!r4) goto label_0x072388;

label_0x072304: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x072314;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x072314: ;
    r6 = DYMsg(arg0[0x20], @selector(mainGlass));
    if (v8[0] == r6) goto label_0x07233c;
    r7 = DYMsg(v8[0], @selector(isHidden));
    if (!(r7 & 1)) goto label_0x07234c;
    if ((0 + 1) < r4) goto label_0x072308;
    goto label_0x072374;
    r8 = DYMsg(v8[0], @selector(alpha));
    if (d8 > d9) goto label_0x072340;
    r9 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r9);
    goto label_0x072340;

label_0x072374: ;
    r11 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (r11) goto label_0x072304;
    goto label_0x07238c;

label_0x072388: ;
    r12 = DYMsg(arg0[0x20], @selector(mainGlass));
    r13 = DYMsg(r12, @selector(description));
    r14 = DYMsg(arg0[0x20], @selector(leftOrbGlass));
    r15 = DYMsg(r14, @selector(description));
    r16 = DYMsg(arg0[0x20], @selector(rightOrbGlass));
    r17 = DYMsg(r16, @selector(description));
    r18 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r19 = DYMsg(r18, @selector(liquidGlassMode));
    r20 = DYMsg(arg0[0x20], @selector(mainGlass));
    r21 = DYMsg(r20, @selector(overrideUserInterfaceStyle));
    r22 = DYMsg(arg0[0x20], @selector(mainGlass));
    r23 = DYMsg(r22, @selector(traitCollection));
    r24 = DYMsg(r23, @selector(userInterfaceStyle));
    r25 = DYMsg(r24, @selector(log:), @"DYMsg(ChatGlass, @selector(beta2)) main{%@} left{%@} right{%@} mode=%ld override=%ld traitDark=%d nativeEffectBehind=%ld");
    if (stack_chk_guard != (r24 == 2)) goto label_0x0724c0;
    return r2;

label_0x0724c0: ;

label_0x072308: ;
label_0x07233c: ;
label_0x072340: ;
label_0x07234c: ;
label_0x07238c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSChatCoordinator

@implementation TKKSChatCoordinator

// [0x0591d4..0x059388]
- (id)initWithBaseVC:(id)baseVC {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x10, local_0x60, local_0x80;
    DYVal stack_chk_guard, v8;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSChatCoordinator")), @selector(init));
    if (!r1) goto label_0x059360;
    *(r1 + 0x20) = /* weak */ baseVC;
    *(r1 + 0x100) = 0x3fe0000000000000;
    r2 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    *(r1 + 0x198) = r2;
    if (g_data_0x88b948) goto label_0x05926c;
    r3 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88b948 = r3;

label_0x05926c: ;
    r4 = hook_or_fn_0x074bb0();
    *(r1 + 0x1b) = r4;
    r5 = DYMsg(g_data_0x88b948, @selector(addObject:), r1);
    r6 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r7 = DYMsg(r6, @selector(addObserver:selector:name:object:), r1, @selector(handleConfigChanged), @"TKKSConfigDidChangeNotification", 0);
    r8 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x60, 4);
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x80, 16);
    if (!r9) goto label_0x059358;

label_0x059308: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x05931c;
    r10 = DYCallSDK(objc_enumerationMutation, r8);
    r11 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r12 = DYMsg(r11, @selector(addObserver:selector:name:object:), r1, @selector(handleKeyboardNotification:), (*DYVal(v8))[0], 0);
    if ((0 + 1) < r9) goto label_0x059310;
    r13 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x80, 16);
    if (r13) goto label_0x059308;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x059384;
    return r1;

label_0x059384: ;

label_0x059310: ;
label_0x05931c: ;
label_0x059358: ;
label_0x059360: ;
    return (id)DYVal();
}

// [0x059388..0x059420]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsg(*(self + 0x158), @selector(panGestureRecognizer));
    r4 = DYMsg(r3, @selector(removeTarget:action:), self, @selector(keyboardTailUserDidPan:));
    r5 = DYMsg(*(self + 0x1d8), @selector(removeTarget:action:), self, @selector(popGestureDidChange:));
    r6 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSChatCoordinator")), @selector(dealloc));
    return;
}

// [0x059420..0x059528]
- (BOOL)hasLocalKeyboardFocus {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(self, @selector(resolvedInputVC));
    r2 = DYMsg(self, @selector(baseVC));
    r3 = DYMsg(r2, @selector(viewIfLoaded));
    r4 = DYMsg(r3, @selector(window));
    if (!r4) goto label_0x0594b0;
    r5 = DYMsg(r1, @selector(viewIfLoaded));
    r6 = DYMsg(r5, @selector(window));
    if (r6 == r4) goto label_0x0594b8;

label_0x0594b0: ;
    goto label_0x059514;
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"textView"]);
    r8 = hook_or_fn_0x07132c(r7, r1, @[@"textView"]);
    r9 = DYMsg(r8, @selector(isFirstResponder));
    if (!(r9 & 1)) goto label_0x0594f8;
    goto label_0x05950c;

label_0x0594f8: ;
    r10 = DYMsg(DYVal(1)[0xf60], @selector(safeBoolFrom:selectors:defaultValue:), r1, @[@"keyboardShowing"], 0);
    return r10;

label_0x0594b8: ;
label_0x05950c: ;
label_0x059514: ;
    return (BOOL)DYVal();
}

// [0x059528..0x059568]
- (BOOL)usesNativeKeyboardLayout {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(isKeyboardVisible));
    if ((r1 & 1)) goto label_0x05954c;
    r2 = DYMsg(self, @selector(keyboardTransitioning));
    if (!(r2 & 1)) goto label_0x059558;

label_0x05954c: ;
    return 1;

label_0x059558: ;
    return DYMsg(self, @selector(hasLocalKeyboardFocus));
}

// [0x059568..0x0595c0]
- (void)stopKeepingKeyboardTail {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(keyboardTailTable));
    r2 = DYMsg(r1, @selector(panGestureRecognizer));
    r3 = DYMsg(r2, @selector(removeTarget:action:), self, @selector(keyboardTailUserDidPan:));
    r4 = DYMsg(self, @selector(setKeyboardTailTable:), 0);
    DYMsg(self, @selector(setRestoreKeyboardTail:), 0);
    return;
}

// [0x0595c0..0x0595f0]
- (void)keyboardTailUserDidPan:(id)keyboardTailUserDidPan {
    DYVal r1;
    r1 = DYMsg(keyboardTailUserDidPan, @selector(state));
    if (r1 != 1) goto label_0x0595e8;
    DYMsg(self, @selector(stopKeepingKeyboardTail));
    return;

label_0x0595e8: ;
    return;
}

// [0x0595f0..0x059750]
- (BOOL)followsOutgoingTailInTable:(id)followsOutgoingTailInTable {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v30;
    double d8 = 0.0;
    if (!followsOutgoingTailInTable) goto label_0x0596e8;
    r1 = DYMsg(self, @selector(outgoingTailTable));
    if (followsOutgoingTailInTable != r1) goto label_0x0596e4;
    r2 = DYCallSDK(CACurrentMediaTime, r1, v30, followsOutgoingTailInTable);
    r3 = DYMsg(self, @selector(outgoingTailDeadline));
    if (d8 > followsOutgoingTailInTable) goto label_0x0596e4;
    r4 = DYMsg(self, @selector(baseVC));
    r5 = DYMsg(r4, @selector(viewIfLoaded));
    r6 = DYMsg(r5, @selector(window));
    if (!r6) goto label_0x0596dc;
    r7 = DYMsg(followsOutgoingTailInTable, @selector(window));
    r8 = DYMsg(self, @selector(baseVC));
    r9 = DYMsg(r8, @selector(viewIfLoaded));
    r10 = DYMsg(r9, @selector(window));
    if (r7 != r10) goto label_0x0596c8;
    r11 = DYMsg(self, @selector(isMultiselectMode));
    if ((r11 & 1)) goto label_0x0596c8;
    r12 = DYMsg(self, @selector(isGuardingCallList));
    if (!(r12 & 1)) goto label_0x0596fc;

label_0x0596e8: ;
    return 0;

label_0x0596fc: ;
    r13 = DYMsg(self, @selector(popRecoveryToken));
    if (r13) goto label_0x0596e8;
    r14 = DYMsg(followsOutgoingTailInTable, @selector(isTracking));
    if ((r14 & 1)) goto label_0x0596e8;
    r15 = DYMsg(followsOutgoingTailInTable, @selector(isDragging));
    if ((r15 & 1)) goto label_0x0596e8;
    r16 = DYMsg(followsOutgoingTailInTable, @selector(isDecelerating));
    goto label_0x0596ec;

label_0x0596c8: ;
label_0x0596dc: ;
label_0x0596e4: ;
label_0x0596ec: ;
    return (BOOL)DYVal();
}

// [0x059750..0x05977c]
- (void)cancelOutgoingTail {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(setOutgoingTailTable:), 0);
    r2 = DYMsg(self, @selector(setOutgoingTailDeadline:), 0);
    DYMsg(self, @selector(setDeferredOutgoingScroll:), 0);
    return;
}

// [0x05977c..0x0599bc]
- (void)trackOutgoingTail {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal v30;
    double d0 = 0.0, d12 = 0.0, d13 = 0.0, d14 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(resolvedTableView));
    r2 = DYMsg(self, @selector(baseVC));
    r3 = DYMsg(r2, @selector(viewIfLoaded));
    r4 = DYMsg(r3, @selector(window));
    if (!r4) goto label_0x059818;
    r5 = DYMsg(r1, @selector(window));
    if (r5 != r4) goto label_0x059814;
    r6 = DYMsg(r1, @selector(bounds));
    r7 = DYCallSDK(CGRectIsEmpty, r6, v30);
    if ((r7 & 1)) goto label_0x059814;
    r8 = DYMsg(self, @selector(isMultiselectMode));
    if ((r8 & 1)) goto label_0x059814;
    r9 = DYMsg(self, @selector(isGuardingCallList));
    if (!r9) goto label_0x059828;
    return;

label_0x059828: ;
    r10 = DYMsg(self, @selector(popRecoveryToken));
    if (r10) goto label_0x059818;
    r11 = DYMsg(self, @selector(followsOutgoingTailInTable:), r1);
    if (!r11) goto label_0x059864;
    r12 = DYCallSDK(CACurrentMediaTime, r11, r1);
    r13 = DYMsg(self, @selector(setOutgoingTailDeadline:), r1);
    goto label_0x059818;

label_0x059864: ;
    r14 = DYMsg(self, @selector(cancelOutgoingTail));
    r15 = hook_or_fn_0x0728d0(r1);
    if (!r15) goto label_0x059894;
    r16 = DYMsg(r1, @selector(rectForRowAtIndexPath:), r15);
    goto label_0x059898;
    r17 = DYMsg(r1, @selector(adjustedContentInset));
    r18 = DYMsg(r1, @selector(contentSize));
    r19 = DYMsg(r1, @selector(bounds));
    r20 = DYCallSDK(CGRectGetHeight, r19, r15);
    if (!r15) goto label_0x059904;
    r21 = DYMsg(r1, @selector(cellForRowAtIndexPath:), r15);
    if (!r21) goto label_0x059904;
    r22 = DYCallSDK(CGRectGetMinY, r21, r15);
    r23 = DYMsg(r1, @selector(bounds));
    r24 = DYCallSDK(CGRectGetMinY, r23, r15);
    if (d12 >= ((d13 + (d14 - d0)) + -3)) goto label_0x0599a0;

label_0x059904: ;
    r25 = DYMsg(r1, @selector(isTracking));
    if ((r25 & 1)) goto label_0x05991c;
    r26 = DYMsg(r1, @selector(isDragging));
    if (!(r26 & 1)) goto label_0x059924;

label_0x05991c: ;
    goto label_0x05992c;
    r27 = DYMsg(r1, @selector(isDecelerating));
    r28 = DYMsg(r1, @selector(contentOffset));
    if ((r27 & 1)) goto label_0x059814;
    if (d0 <= 12) goto label_0x059960;
    if (d8 > 60) goto label_0x059814;
    if (!((d8 < -3) ? DYVal(0 ) : DYVal(0))) goto label_0x059814;
    r29 = DYMsg(self, @selector(setOutgoingTailTable:), r1);
    r30 = DYCallSDK(CACurrentMediaTime, r29, r1);
    r31 = DYMsg(self, @selector(setOutgoingTailDeadline:), r1);
    r32 = DYMsg(r1, @selector(contentOffset));
    r33 = DYMsg(r1, @selector(bounds));
    r34 = DYCallSDK(CGRectGetHeight, r33, r1);
    r35 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"DYMsg(ChatSendTail, @selector(r35)) tracking latest (offset=%.0.0f tail=%.0.0f height=%.0.0f)");
    goto label_0x059814;
    r36 = DYMsg(r1, @selector(bounds));
    r37 = DYCallSDK(CGRectGetMaxY, r36, @"DYMsg(ChatSendTail, @selector(r35)) tracking latest (offset=%.0.0f tail=%.0.0f height=%.0.0f)");
    r38 = DYCallSDK(CGRectGetMaxY, r37, @"DYMsg(ChatSendTail, @selector(r35)) tracking latest (offset=%.0.0f tail=%.0.0f height=%.0.0f)");
    goto label_0x05990c;

label_0x059814: ;
label_0x059818: ;
label_0x059894: ;
label_0x059898: ;
label_0x05990c: ;
label_0x059924: ;
label_0x05992c: ;
label_0x059960: ;
label_0x0599a0: ;
    return;
}

// [0x0599bc..0x059a18]
- (BOOL)isDeferringOutgoingScroll {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(keyboardTransitioning));
    if (!(r1 & 1)) goto label_0x0599dc;
    goto label_0x059a0c;

label_0x0599dc: ;
    r2 = DYMsg(1, @selector(resolvedInputVC));
    r3 = DYCallSDK(objc_getAssociatedObject, r2, g_data_0x88b1b0);

label_0x059a0c: ;
    return (r3 != 0);
}

// [0x059a18..0x059ce4]
- (void)reconcileOutgoingTail {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40;
    DYVal local_0x20;
    DYVal v26, v30;
    double d0 = 0.0, d10 = 0.0, d11 = 0.0;
    r1 = DYMsg(self, @selector(outgoingTailTable));
    r2 = DYMsg(self, @selector(reconcilingOutgoingTail));
    if ((r2 & 1)) goto label_0x059c90;
    r3 = DYMsg(self, @selector(isDeferringOutgoingScroll));
    if ((r3 & 1)) goto label_0x059c90;
    r4 = DYMsg(self, @selector(followsOutgoingTailInTable:), r1);
    if (!(r4 & 1)) goto label_0x059bf0;
    r5 = DYMsg(r1, @selector(contentOffset));
    r6 = DYMsg(self, @selector(setReconcilingOutgoingTail:), 1);
    r7 = DYMsg(self, @selector(deferredOutgoingScroll));
    r8 = DYMsg(self, @selector(setDeferredOutgoingScroll:), 0);
    if (!r7) goto label_0x059a9c;
    (r7[0x10])(r7, v30, 0);
    return;

label_0x059a9c: ;
    r9 = DYMsg(self, @selector(resolvedInputVC));
    r10 = DYCallSDK(objc_getAssociatedObject, r9, g_data_0x88b1b8);
    r11 = DYMsg(r10, @selector(hasFoldedTail));
    if (!r11) goto label_0x059b30;
    r12 = DYMsg(self, @selector(nativeTailAfterKeyboard));
    if ((r12 & 1)) goto label_0x059b30;
    r13 = DYMsg(self, @selector(usesNativeKeyboardLayout));
    if ((r13 & 1)) goto label_0x059b30;
    r14 = hook_or_fn_0x0713a4(r9, g_data_0x88b1b8);
    if ((r14 & 1)) goto label_0x059b30;
    r15 = DYMsg(self, @selector(baseVC));
    r16 = DYMsg(r15, @selector(viewIfLoaded));
    r17 = DYMsg(self, @selector(foldedDockTopInChatView:), r16);
    if (v26 <= 9218868437227405311) goto label_0x059cd8;
    r18 = DYMsg(r1, @selector(adjustedContentInset));
    r19 = DYMsg(r1, @selector(contentSize));
    r20 = DYMsg(r1, @selector(bounds));
    r21 = DYCallSDK(CGRectGetHeight, r20, g_data_0x88b1b8, r16);
    r22 = DYMsg(r1, @selector(contentOffset));
    if ((d10 + (d11 - d0)) <= 0.5) goto label_0x059bb0;
    r23 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x20);
    r24 = DYMsg(self, @selector(setReconcilingOutgoingTail:), 0);
    r25 = DYMsg(r1, @selector(contentOffset));
    if (1.60807e-314 <= 0.5) goto label_0x059c84;
    r26 = DYMsg(r1, @selector(contentOffset));
    r27 = DYMsg(r1, @selector(bounds));
    r28 = DYCallSDK(CGRectGetHeight, r27, g_data_0x88b1b8, 0);
    r29 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"DYMsg(ChatSendTail, @selector(r35)) settled %.0.0f->%.0.0f at height %.0.0f");
    goto label_0x059c84;

label_0x059bf0: ;
    r30 = DYMsg(objc_getClass("TKKSRuntime"), @selector(deferredOutgoingScroll));
    r31 = DYMsg(objc_getClass("TKKSRuntime"), @selector(cancelOutgoingTail));
    if (!r30) goto label_0x059c8c;
    r32 = DYMsg(r1, @selector(window));
    if (!r32) goto label_0x059c8c;
    r33 = DYMsg(r1, @selector(window));
    r34 = DYMsg(objc_getClass("TKKSRuntime"), @selector(baseVC));
    r35 = DYMsg(r34, @selector(viewIfLoaded));
    r36 = DYMsg(r35, @selector(window));
    if (r33 != r36) goto label_0x059c78;
    r37 = DYMsg(r1, @selector(isTracking));
    if ((r37 & 1)) goto label_0x059c78;
    r38 = DYMsg(r1, @selector(isDragging));
    if (!(r38 & 1)) goto label_0x059cb4;

label_0x059c90: ;
    return;
    r39 = DYMsg(r1, @selector(isDecelerating));
    if ((r39 & 1)) goto label_0x059c8c;
    (r30[0x10])(r30);
    return;
    goto label_0x059c8c;
    r40 = DYMsg(r34, @selector(syncTableBottomSpacingForDock:idle:), r33, 1);
    goto label_0x059bb0;

label_0x059b30: ;
label_0x059bb0: ;
label_0x059c78: ;
label_0x059c84: ;
label_0x059c8c: ;
label_0x059cb4: ;
label_0x059cd8: ;
    return;
}

// [0x059ce4..0x059ed0]
- (void)beginKeyboardHide:(id)beginKeyboardHide {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r29, r30, r31, r32, r33;
    DYVal r34, tmp28;
    DYVal v2, v30;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(chatGlassEnabled));
    if (!r2) goto label_0x059eac;
    r3 = DYMsg(self, @selector(keyboardHiding));
    if ((r3 & 1)) goto label_0x059eac;
    r4 = DYMsg(self, @selector(isKeyboardVisible));
    if ((r4 & 1)) goto label_0x059d34;
    r5 = DYMsg(self, @selector(keyboardTransitioning));
    if (!(r5 & 1)) goto label_0x059ebc;
    r6 = DYMsg(self, @selector(setKeyboardHiding:), 1);
    r7 = DYMsg(self, @selector(setKeyboardTransitioning:), 1);
    r8 = DYMsg(self, @selector(setNativeTailAfterKeyboard:), 1);
    r9 = DYMsg(self, @selector(resolvedTableView));
    r10 = DYMsg(r9, @selector(bounds));
    r11 = DYCallSDK(CGRectGetHeight, r10, v30, 1);
    r12 = DYMsg(self, @selector(keyboardOpenListHeight));
    if (beginKeyboardHide > 0.0) goto label_0x059d80;
    r13 = DYMsg(self, @selector(setKeyboardOpenListHeight:), 1);

label_0x059d80: ;
    r14 = DYMsg(beginKeyboardHide, @selector(userInfo));
    r15 = DYMsg(r14, @selector(objectForKeyedSubscript:), DYVal(UIKeyboardFrameBeginUserInfoKey));
    r16 = DYMsg(r14, @selector(objectForKeyedSubscript:), DYVal(UIKeyboardFrameEndUserInfoKey));
    if (!r15) goto label_0x059df4;
    if (!r16) goto label_0x059df4;
    r17 = DYMsg(r16, @selector(CGRectValue));
    r18 = DYCallSDK(CGRectGetMinY, r17, DYVal(UIKeyboardFrameEndUserInfoKey));
    r19 = DYMsg(r15, @selector(CGRectValue));
    r20 = DYCallSDK(CGRectGetMinY, r19, DYVal(UIKeyboardFrameEndUserInfoKey));

label_0x059df4: ;
    r21 = DYMsg(self, @selector(setKeyboardHideTravel:), v2);
    r22 = DYMsg(r14, @selector(objectForKeyedSubscript:), DYVal(UIKeyboardAnimationDurationUserInfoKey));
    r23 = DYMsg(r22, @selector(doubleValue));
    r24 = DYCallSDK(CACurrentMediaTime, r22, DYVal(UIKeyboardAnimationDurationUserInfoKey));
    r25 = DYMsg(self, @selector(setKeyboardHideDeadline:), DYVal(UIKeyboardAnimationDurationUserInfoKey));
    r26 = DYMsg(r14, @selector(objectForKeyedSubscript:), DYVal(UIKeyboardAnimationCurveUserInfoKey));
    if (!r26) goto label_0x059e60;
    r27 = DYMsg(r26, @selector(integerValue));
    tmp28 = ((UIKeyboardAnimationCurveUserInfoKey < 7) ? DYVal(UIKeyboardAnimationCurveUserInfoKey ) : DYVal(7));
    goto label_0x059e64;

label_0x059e60: ;

label_0x059e64: ;
    r29 = DYMsg(self, @selector(setKeyboardHideCurve:), v2);
    r30 = DYMsg(self, @selector(stopKeepingKeyboardTail));
    r31 = DYMsg(self, @selector(trackKeyboardTailInCurrentViewport));
    r32 = DYMsg(self, @selector(keyboardTailTable));
    r33 = DYMsg(self, @selector(setRestoreKeyboardTail:), (r32 != 0));

label_0x059eb0: ;
    return;

label_0x059ebc: ;
    r34 = DYMsg(self, @selector(hasLocalKeyboardFocus));
    if ((r34 & 1)) goto label_0x059d38;
    goto label_0x059eb0;

label_0x059d34: ;
label_0x059d38: ;
label_0x059eac: ;
    return;
}

// [0x059ed0..0x05a12c]
- (void)applyFoldedLayoutDuringKeyboardHideForTable:(id)applyFoldedLayoutDuringKeyboardHideForTable {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    double d0 = 0.0, d10 = 0.0, d11 = 0.0, d14 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(keyboardHiding));
    if (!r1) goto label_0x059fdc;
    r2 = DYMsg(self, @selector(applyingFoldedKeyboardLayout));
    if ((r2 & 1)) goto label_0x059fdc;
    r3 = DYMsg(self, @selector(restoreKeyboardTail));
    if (!applyFoldedLayoutDuringKeyboardHideForTable) goto label_0x059fdc;
    if (!r3) goto label_0x059fdc;
    r4 = DYMsg(self, @selector(keyboardTailTable));
    if (applyFoldedLayoutDuringKeyboardHideForTable != r4) goto label_0x059fd8;
    r5 = DYMsg(self, @selector(keyboardFoldedTable));
    if (applyFoldedLayoutDuringKeyboardHideForTable != r5) goto label_0x059fd4;
    r6 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r7 = DYMsg(r6, @selector(chatGlassEnabled));
    if (!r7) goto label_0x059fd0;
    r8 = DYMsg(self, @selector(isMultiselectMode));
    if ((r8 & 1)) goto label_0x059fdc;
    r9 = DYMsg(self, @selector(baseVC));
    r10 = DYMsg(r9, @selector(viewIfLoaded));
    r11 = DYMsg(r10, @selector(window));
    if (!r11) goto label_0x059fd8;
    r12 = DYMsg(applyFoldedLayoutDuringKeyboardHideForTable, @selector(window));
    r13 = DYMsg(r10, @selector(window));
    if (r12 == r13) goto label_0x059fe8;

label_0x059fdc: ;
    return;
    r14 = DYMsg(r10, @selector(bounds));
    r15 = DYMsg(self, @selector(keyboardFoldedRootSize));
    if (d8 != d10) goto label_0x059fd8;
    r16 = DYMsg(self, @selector(resolvedInputVC));
    r17 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r16, @[@"currentInputType"], -1);
    if (!r16) goto label_0x059fd4;
    if (r17 > 1) goto label_0x059fd4;
    r18 = hook_or_fn_0x0713a4(r16, r16, @[@"currentInputType"]);
    if ((r18 & 1)) goto label_0x059fd4;
    r19 = DYMsg(applyFoldedLayoutDuringKeyboardHideForTable, @selector(bounds));
    r20 = DYMsg(applyFoldedLayoutDuringKeyboardHideForTable, @selector(convertRect:toView:), r10, @[@"currentInputType"]);
    r21 = DYMsg(self, @selector(keyboardOpenListHeight));
    r22 = DYCallSDK(CGRectGetHeight, r21, r10, @[@"currentInputType"]);
    r23 = DYMsg(self, @selector(keyboardHideTravel));
    r24 = DYCallSDK(CGRectGetMaxY, r23, r10, @[@"currentInputType"]);
    r25 = DYMsg(self, @selector(keyboardFoldedDockTop));
    r26 = DYMsg(self, @selector(nativeNavTopOffset));
    if (d14 <= 0.0) goto label_0x059fd4;
    if (d11 < 0.0) goto label_0x059fd4;
    if ((d11 - d10) hi (d0 + 82)) goto label_0x059fd4;
    r27 = DYCallSDK(objc_getAssociatedObject, r16, g_data_0x88b1b8, r10, @[@"currentInputType"]);
    r28 = DYMsg(self, @selector(setApplyingFoldedKeyboardLayout:), 1);
    r29 = DYMsg(self, @selector(syncTableBottomSpacingForDock:idle:), r27, 1);
    r30 = DYMsg(self, @selector(setApplyingFoldedKeyboardLayout:), 0);
    goto label_0x059fd0;

label_0x059fd0: ;
label_0x059fd4: ;
label_0x059fd8: ;
label_0x059fe8: ;
    return;
}

// [0x05a12c..0x05a3b4]
- (void)handleKeyboardNotification:(id)handleKeyboardNotification {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal v0, v2, v24, w27;
    r1 = DYMsg(handleKeyboardNotification, @selector(name));
    r2 = DYMsg(r1, @selector(isEqualToString:), DYVal(UIKeyboardWillShowNotification));
    if (!(r2 & 1)) goto label_0x05a17c;
    goto label_0x05a184;
    r3 = DYMsg(r1, @selector(isEqualToString:), DYVal(UIKeyboardDidShowNotification));
    r4 = DYMsg(r1, @selector(isEqualToString:), DYVal(UIKeyboardDidShowNotification));
    if (!(r4 & 1)) goto label_0x05a194;
    goto label_0x05a1a8;

label_0x05a194: ;
    r5 = DYMsg(r1, @selector(isEqualToString:), DYVal(UIKeyboardDidHideNotification));

label_0x05a1a8: ;
    r6 = DYMsg(self, @selector(isKeyboardVisible));
    if (!r3) goto label_0x05a1f0;
    if ((r6 & 1)) goto label_0x05a1c4;
    r7 = DYMsg(self, @selector(hasLocalKeyboardFocus));
    if (!(r7 & 1)) goto label_0x05a3a4;
    r8 = DYMsg(self, @selector(restoreKeyboardTail));
    if ((r8 & 1)) goto label_0x05a1d8;
    r9 = DYMsg(self, @selector(keyboardHiding));
    if (!r9) goto label_0x05a1e4;
    r10 = DYMsg(self, @selector(stopKeepingKeyboardTail));
    r11 = DYMsg(self, @selector(setCheckedKeyboardTail:), 0);
    r12 = DYMsg(self, @selector(setKeyboardHiding:), 0);
    goto label_0x05a20c;

label_0x05a1f0: ;
    if ((v0 & 1)) goto label_0x05a200;
    r13 = DYMsg(self, @selector(keyboardTransitioning));
    if (!(r13 & 1)) goto label_0x05a3a4;

label_0x05a200: ;
    if ((r5 & 1)) goto label_0x05a20c;
    r14 = DYMsg(self, @selector(beginKeyboardHide:), handleKeyboardNotification);

label_0x05a20c: ;
    r15 = DYMsg(self, @selector(setIsKeyboardVisible:), v2);
    r16 = DYMsg(self, @selector(setKeyboardTransitioning:), v24);
    if (w27 != 1) goto label_0x05a25c;
    r17 = DYMsg(self, @selector(setKeyboardHiding:), 0);
    r18 = DYMsg(self, @selector(setKeyboardHideDeadline:), 0);
    r19 = DYMsg(self, @selector(setCheckedKeyboardTail:), 0);
    r20 = DYMsg(self, @selector(setKeyboardOpenListHeight:), 0);
    r21 = DYMsg(self, @selector(stopKeepingKeyboardTail));

label_0x05a25c: ;
    r22 = DYMsg(self, @selector(baseVC));
    r23 = DYMsg(r22, @selector(viewIfLoaded));
    r24 = DYMsg(r23, @selector(window));
    if (!r24) goto label_0x05a2d8;
    r25 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r26 = DYMsg(r25, @selector(chatGlassEnabled));
    if (!r26) goto label_0x05a3a4;
    if (!r3) goto label_0x05a2e0;
    r27 = DYMsg(self, @selector(releaseIdleTailForKeyboard));
    goto label_0x05a2e4;
    goto label_0x05a3a0;

label_0x05a2e0: ;

label_0x05a2e4: ;
    r28 = DYMsg(self, @selector(resolvedTableView));
    if (!0) goto label_0x05a30c;
    r29 = DYMsg(r28, @selector(bounds));
    r30 = DYCallSDK(CGRectGetHeight, r29);
    r31 = DYMsg(self, @selector(setKeyboardOpenListHeight:), v2);

label_0x05a30c: ;
    r32 = DYMsg(r28, @selector(bounds));
    r33 = DYCallSDK(CGRectGetHeight, r32);
    r34 = DYMsg(r28, @selector(contentOffset));
    r35 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ChatKeyboard] %@ %@ list height=%.0.0f offset=%.0.0f");
    if (!0) goto label_0x05a388;
    r36 = DYMsg(self, @selector(resolvedInputVC));
    r37 = hook_or_fn_0x0755d8(r36, @"[ChatKeyboard] %@ %@ list height=%.0.0f offset=%.0.0f");

label_0x05a388: ;
    if (!w27) goto label_0x05a394;
    r38 = DYMsg(self, @selector(scheduleRefresh));

label_0x05a394: ;
    if (!r5) goto label_0x05a3a0;
    r39 = DYMsg(self, @selector(reconcileOutgoingTail));
    return;

label_0x05a17c: ;
label_0x05a184: ;
label_0x05a1c4: ;
label_0x05a1d8: ;
label_0x05a1e4: ;
label_0x05a2d8: ;
label_0x05a3a0: ;
label_0x05a3a4: ;
    return;
}

// [0x05a3b4..0x05a4ac]
- (double)telegramExtraHeightForInfo:(id)telegramExtraHeightForInfo {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    double d0 = 0.0;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    if (!telegramExtraHeightForInfo) goto label_0x05a40c;
    r2 = DYMsg(telegramExtraHeightForInfo, @selector(objectForKeyedSubscript:), @"normal");
    r3 = DYMsg(r2, @selector(boolValue));
    if (!r3) goto label_0x05a498;

label_0x05a40c: ;
    r4 = DYMsg(r1, @selector(telegramMessageSpacing));
    r5 = DYMsg(r1, @selector(telegramGroupHeaderEnabled));
    if (!r5) goto label_0x05a498;
    r6 = DYMsg(r1, @selector(telegramAvatarAlign));
    if (!r6) goto label_0x05a434;
    r7 = DYMsg(r1, @selector(telegramAvatarAlign));
    if (r7 != 3) goto label_0x05a468;

label_0x05a434: ;
    if (!telegramExtraHeightForInfo) goto label_0x05a45c;
    r8 = DYMsg(telegramExtraHeightForInfo, @selector(objectForKeyedSubscript:), @"groupEnd");
    r9 = DYMsg(r8, @selector(boolValue));
    if (!r9) goto label_0x05a498;
    r10 = DYMsg(r1, @selector(telegramGroupSpacing));
    goto label_0x05a494;

label_0x05a468: ;
    if (!telegramExtraHeightForInfo) goto label_0x05a490;
    r11 = DYMsg(telegramExtraHeightForInfo, @selector(objectForKeyedSubscript:), @"groupStart");
    r12 = DYMsg(r11, @selector(boolValue));
    if (!r12) goto label_0x05a498;
    r13 = DYMsg(r1, @selector(telegramGroupSpacing));

label_0x05a494: ;
    return d0;

label_0x05a45c: ;
label_0x05a490: ;
label_0x05a498: ;
    return (double)DYVal();
}

// [0x05a4ac..0x05a554]
- (double)telegramExtraHeightForIndexPath:(id)telegramExtraHeightForIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!telegramExtraHeightForIndexPath) goto label_0x05a528;
    r1 = DYMsg(telegramExtraHeightForIndexPath, @selector(section));
    r2 = DYMsg(telegramExtraHeightForIndexPath, @selector(row));
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld:%ld");
    r4 = DYMsg(self, @selector(telegramRowInfo));
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), r3);
    r6 = DYMsg(self, @selector(telegramExtraHeightForInfo:), r5);
    goto label_0x05a534;
    r7 = DYMsg(self, @selector(telegramExtraHeightForInfo:), 0);
    return telegramExtraHeightForIndexPath;

label_0x05a528: ;
label_0x05a534: ;
    return (double)DYVal();
}

// [0x05a554..0x05aaa8]
- (void)noteTelegramRowAtIndexPath:(id)noteTelegramRowAtIndexPath sender:(id)sender timestamp:(double)timestamp groupStart:(BOOL)groupStart groupEnd:(BOOL)groupEnd normal:(BOOL)normal table:(id)table {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46;
    DYVal local_0x40, local_0x70, local_0xa0, local_0xa8, local_0xb0;
    DYVal stack_chk_guard, v29;
    double d0 = 0.0, d10 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!noteTelegramRowAtIndexPath) goto label_0x05aa88;
    r1 = DYMsg(noteTelegramRowAtIndexPath, @selector(section));
    r2 = DYMsg(noteTelegramRowAtIndexPath, @selector(row));
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld:%ld");
    r4 = DYMsg(self, @selector(telegramRowInfo));
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), r3);
    r6 = DYMsg(self, @selector(telegramExtraHeightForInfo:), r5);
    r7 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), noteTelegramRowAtIndexPath);
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), timestamp);
    r9 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), groupStart);
    r10 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), groupEnd);
    r11 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xa8), &local_0xb0, 5);
    r12 = DYMsg(self, @selector(telegramRowInfo));
    r13 = DYMsg(r12, @selector(setObject:forKeyedSubscript:), r11, r3);
    r14 = DYMsg(self, @selector(telegramExtraHeightForInfo:), r11);
    r15 = DYMsg(noteTelegramRowAtIndexPath, @selector(row));
    if (r15 < 1) goto label_0x05a82c;
    r16 = DYMsg(noteTelegramRowAtIndexPath, @selector(section));
    r17 = DYMsg(noteTelegramRowAtIndexPath, @selector(row));
    r18 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld:%ld");
    r19 = DYMsg(self, @selector(telegramRowInfo));
    r20 = DYMsg(r19, @selector(objectForKeyedSubscript:), r18);
    if (!r20) goto label_0x05a9e0;
    r21 = DYMsg(r20, @selector(objectForKeyedSubscript:), @"normal");
    r22 = DYMsg(r21, @selector(boolValue));
    if (!r22) goto label_0x05a9e0;
    r23 = DYMsg(r20, @selector(objectForKeyedSubscript:), @"ts");
    r24 = DYMsg(r23, @selector(doubleValue));
    if (!groupEnd) goto label_0x05a840;
    r25 = DYMsg(r20, @selector(objectForKeyedSubscript:), @"sender");
    r26 = DYMsg(r25, @selector(isEqualToString:), ((sender == 0) ? DYVal(@"" ) : DYVal(sender)));
    if (!r26) goto label_0x05a84c;
    if (d8 <= 0.0) goto label_0x05a850;
    if (d9 <= 0.0) goto label_0x05a850;
    goto label_0x05a850;

label_0x05a82c: ;
    if (!normal) goto label_0x05aa7c;
    if (d10 >= 0.5) goto label_0x05a9f4;
    goto label_0x05aa7c;

label_0x05a840: ;
    goto label_0x05a858;

label_0x05a84c: ;

label_0x05a850: ;

label_0x05a858: ;
    r27 = DYMsg(normal, @selector(objectForKeyedSubscript:), @"groupEnd");
    r28 = DYMsg(r27, @selector(boolValue));
    if (1 == r28) goto label_0x05a9e0;
    r29 = DYMsg(normal, @selector(mutableCopy));
    r30 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), 1);
    r31 = DYMsg(r29, @selector(setObject:forKeyedSubscript:), r30, @"groupEnd");
    r32 = DYMsg(self, @selector(telegramExtraHeightForInfo:), normal);
    r33 = DYMsg(self, @selector(telegramRowInfo));
    r34 = DYMsg(r33, @selector(setObject:forKeyedSubscript:), r29, r18);
    r35 = DYMsg(self, @selector(telegramExtraHeightForInfo:), r29);
    if (!normal) goto label_0x05a940;
    r36 = DYMsg(noteTelegramRowAtIndexPath, @selector(row));
    r37 = DYMsg(noteTelegramRowAtIndexPath, @selector(section));
    r38 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForRow:inSection:), (r36 - 1), r37);
    r39 = DYMsg(normal, @selector(cellForRowAtIndexPath:), r38);
    goto label_0x05a944;

label_0x05a940: ;
    r40 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r41 = DYMsg(r40, @selector(telegramAvatarAlign));
    if (!0) goto label_0x05a9d4;
    if (r41 == 3) goto label_0x05a970;
    if (r41) goto label_0x05a9d4;

label_0x05a970: ;
    *&local_0xa8 = /* weak */ self;
    *&local_0xa0 = /* weak */ 0;
    r42 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x70);
    if (!normal) goto label_0x05aa7c;
    if (!((d0 >= 0.5) & 1)) goto label_0x05aa7c;

label_0x05a9f4: ;
    r43 = DYMsg(normal, @selector(window));
    if (!r43) goto label_0x05aa7c;
    r44 = DYMsg(self, @selector(telegramHeightRefreshScheduled));
    if ((r44 & 1)) goto label_0x05aa7c;
    r45 = DYMsg(self, @selector(setTelegramHeightRefreshScheduled:), 1);
    *&local_0xa8 = /* weak */ self;
    *&local_0xa0 = /* weak */ normal;
    r46 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x40, 1);
    if (stack_chk_guard != 0x74b298) goto label_0x05aaa4;
    return;

label_0x05aaa4: ;

label_0x05a944: ;
label_0x05a9d4: ;
label_0x05a9e0: ;
label_0x05aa7c: ;
label_0x05aa88: ;
    return;
}

// [0x05aaa8..0x05aad4]
- (void)handleConfigChanged {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);
    return;
}

// [0x05aad4..0x05ab1c]
- (void)scheduleRefresh {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    r1 = DYMsg(self, @selector(syncScheduled));
    if ((r1 & 1)) goto label_0x05ab14;
    r2 = DYMsg(self, @selector(setSyncScheduled:), 1);
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, 1);

label_0x05ab14: ;
    return;
}

// [0x05ab1c..0x05ac78]
- (id)resolvedMessageListVC {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(messageListVC));
    if (!r1) goto label_0x05ab60;
    r2 = DYMsg(self, @selector(messageListVC));
    goto label_0x05ac60;

label_0x05ab60: ;
    r3 = DYMsg(self, @selector(baseVC));
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r3, @[@"messageListVC"]);
    r5 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, r3, @[@"messageListVC"]);
    if (!(r6 & 1)) goto label_0x05abc4;
    r7 = DYMsg(self, @selector(setMessageListVC:), r4);
    r8 = DYMsg(self, @selector(messageListVC));
    goto label_0x05ac5c;
    r9 = DYMsg(self, @selector(baseVC));
    r10 = DYMsg(r9, @selector(childViewControllers));
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r11) goto label_0x05ac40;

label_0x05abfc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x05ac0c;
    r12 = DYCallSDK(objc_enumerationMutation, r10);
    r13 = DYMsg((*DYVal(v8))[0], @selector(class));
    r14 = DYCallSDK(NSStringFromClass, r13);
    r15 = DYMsg(r14, @selector(containsString:), @"MessageListViewController");
    if ((r15 & 1)) goto label_0x05ac4c;
    if ((0 + 1) < r11) goto label_0x05ac00;
    r16 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r16) goto label_0x05abfc;
    goto label_0x05ac5c;
    r17 = DYMsg(self, @selector(setMessageListVC:), 0);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x05ac74;
    return 0;

label_0x05ac74: ;

label_0x05abc4: ;
label_0x05ac00: ;
label_0x05ac0c: ;
label_0x05ac40: ;
label_0x05ac4c: ;
label_0x05ac5c: ;
label_0x05ac60: ;
    return (id)DYVal();
}

// [0x05ac78..0x05ae24]
- (id)resolvedInputVC {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(inputVC));
    if (!r1) goto label_0x05acbc;
    r2 = DYMsg(self, @selector(inputVC));
    goto label_0x05ae0c;

label_0x05acbc: ;
    r3 = DYMsg(self, @selector(baseVC));
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r3, @[@"inputVC", @"getInputViewController"]);
    if (r4) goto label_0x05ad44;
    r5 = DYMsg(self, @selector(messageListVC));
    if (!r5) goto label_0x05ad44;
    r6 = DYMsg(self, @selector(messageListVC));
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r6, @[@"getInputViewController", @"inputVC"]);
    r8 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8, r6, @[@"getInputViewController", @"inputVC"]);
    if (!(r9 & 1)) goto label_0x05ad70;
    r10 = DYMsg(self, @selector(setInputVC:), r7);
    r11 = DYMsg(self, @selector(inputVC));
    goto label_0x05ae08;
    r12 = DYMsg(self, @selector(baseVC));
    r13 = DYMsg(r12, @selector(childViewControllers));
    r14 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r14) goto label_0x05adec;

label_0x05ada8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x05adb8;
    r15 = DYCallSDK(objc_enumerationMutation, r13);
    r16 = DYMsg((*DYVal(v8))[0], @selector(class));
    r17 = DYCallSDK(NSStringFromClass, r16);
    r18 = DYMsg(r17, @selector(containsString:), @"InputViewController");
    if ((r18 & 1)) goto label_0x05adf8;
    if ((0 + 1) < r14) goto label_0x05adac;
    r19 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r19) goto label_0x05ada8;
    goto label_0x05ae08;
    r20 = DYMsg(self, @selector(setInputVC:), 0);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x05ae20;
    return 0;

label_0x05ae20: ;

label_0x05ad44: ;
label_0x05ad70: ;
label_0x05adac: ;
label_0x05adb8: ;
label_0x05adec: ;
label_0x05adf8: ;
label_0x05ae08: ;
label_0x05ae0c: ;
    return (id)DYVal();
}

// [0x05ae24..0x05af34]
- (id)resolvedTableView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(resolvedMessageListVC));
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"tableView"]);
    r3 = DYMsg(objc_getClass("UITableView"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, r1, @[@"tableView"]);
    if (!(r4 & 1)) goto label_0x05ae8c;
    goto label_0x05af08;

label_0x05ae8c: ;
    if (!r1) goto label_0x05af04;
    r5 = DYMsg(r1, @selector(isViewLoaded));
    if (!r5) goto label_0x05af04;
    r6 = DYMsg(r1, @selector(view));
    r7 = DYMsg(r6, @selector(subviews));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r8) goto label_0x05af00;

label_0x05aec8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x05aed8;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = DYMsg(objc_getClass("UITableView"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r10);
    if ((r11 & 1)) goto label_0x05af24;
    if ((0 + 1) < r8) goto label_0x05aecc;
    r12 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r12) goto label_0x05aec8;

label_0x05af04: ;
    if (stack_chk_guard != v8) goto label_0x05af30;
    return 0;
    goto label_0x05af08;

label_0x05af30: ;

label_0x05aecc: ;
label_0x05aed8: ;
label_0x05af00: ;
label_0x05af08: ;
label_0x05af24: ;
    return (id)DYVal();
}

// [0x05af34..0x05b058]
- (id)findNativeChatBackgroundImageViewIn:(id)findNativeChatBackgroundImageViewIn depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v0, v30, v8;
    if (!findNativeChatBackgroundImageViewIn) goto label_0x05b03c;
    if (((depth >> 63) & 1)) goto label_0x05b03c;
    r1 = DYMsg(findNativeChatBackgroundImageViewIn, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, v30, findNativeChatBackgroundImageViewIn, depth);
    r3 = DYMsg(r2, @selector(isEqualToString:), @"AWEIMMessageListBackgroundView");
    if (!r3) goto label_0x05af98;
    r4 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, findNativeChatBackgroundImageViewIn, r4, @"AWEIMMessageListBackgroundView", depth);
    if (!(r5 & 1)) goto label_0x05af98;
    goto label_0x05b038;

label_0x05af98: ;
    if (!depth) goto label_0x05b02c;
    r6 = DYMsg(findNativeChatBackgroundImageViewIn, @selector(subviews));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r7) goto label_0x05b028;

label_0x05afcc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x05afdc;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = DYMsg((*DYVal(v8))[0], @selector(tag));
    if (r9 == 0xf0425) goto label_0x05b014;
    r10 = DYMsg((*DYVal(v8))[0], @selector(tag));
    if (r10 == (0xf0425 + 1)) goto label_0x05b014;
    r11 = DYMsg(self, @selector(findNativeChatBackgroundImageViewIn:depth:), (*DYVal(v8))[0], (depth - 1));
    if (r11) goto label_0x05b034;
    if ((0 + 1) < r7) goto label_0x05afd0;
    r12 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r12) goto label_0x05afcc;

label_0x05b02c: ;
    goto label_0x05b038;
    if (stack_chk_guard != v8) goto label_0x05b054;
    return v0;

label_0x05b054: ;

label_0x05afd0: ;
label_0x05afdc: ;
label_0x05b014: ;
label_0x05b028: ;
label_0x05b034: ;
label_0x05b038: ;
label_0x05b03c: ;
    return (id)DYVal();
}

// [0x05b058..0x05b1cc]
- (id)findNativeNaviBarViewIn:(id)findNativeNaviBarViewIn depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0;
    if (!findNativeNaviBarViewIn) goto label_0x05b0c8;
    if (((depth >> 63) & 1)) goto label_0x05b0c8;
    r1 = DYMsg(findNativeNaviBarViewIn, @selector(tag));
    if (r1 == 0xf0425) goto label_0x05b0c4;
    r2 = DYMsg(findNativeNaviBarViewIn, @selector(tag));
    if (r2 == (0xf0425 + 1)) goto label_0x05b0c4;
    r3 = DYMsg(findNativeNaviBarViewIn, @selector(tag));
    if (r3 == (0xf0425 + 2)) goto label_0x05b0c4;
    r4 = DYMsg(findNativeNaviBarViewIn, @selector(tag));
    if (r4 != (0xf0425 + 3)) goto label_0x05b0e0;

label_0x05b0c4: ;
    if (stack_chk_guard != v8) goto label_0x05b1c8;
    return 0;
    r5 = DYMsg(findNativeNaviBarViewIn, @selector(class));
    r6 = DYCallSDK(NSStringFromClass, r5);
    r7 = DYMsg(r6, @selector(containsString:), @"NavigationBar");
    if ((r7 & 1)) goto label_0x05b11c;
    r8 = DYMsg(r6, @selector(containsString:), @"NaviBar");
    if ((r8 & 1)) goto label_0x05b11c;
    r9 = DYMsg(r6, @selector(isEqualToString:), @"AWEIMMessageListNaviBarTitleView");
    if (!r9) goto label_0x05b144;
    r10 = DYMsg(findNativeNaviBarViewIn, @selector(bounds));
    r11 = DYCallSDK(CGRectGetHeight, r10, @"AWEIMMessageListNaviBarTitleView");
    if (d0 < 32) goto label_0x05b144;
    r12 = DYMsg(findNativeNaviBarViewIn, @selector(bounds));
    r13 = DYCallSDK(CGRectGetHeight, r12, @"AWEIMMessageListNaviBarTitleView");
    if (d0 <= 130) goto label_0x05b1b8;

label_0x05b144: ;
    if (!depth) goto label_0x05b1a8;
    r14 = DYMsg(findNativeNaviBarViewIn, @selector(subviews));
    r15 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r15) goto label_0x05b1a4;

label_0x05b168: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x05b178;
    r16 = DYCallSDK(objc_enumerationMutation, r14);
    r17 = DYMsg(self, @selector(findNativeNaviBarViewIn:depth:), (*DYVal(v8))[0], (depth - 1));
    if (r17) goto label_0x05b1b0;
    if ((0 + 1) < r15) goto label_0x05b16c;
    r18 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r18) goto label_0x05b168;

label_0x05b1a8: ;
    goto label_0x05b1c0;
    goto label_0x05b1c0;
    goto label_0x05b0c8;

label_0x05b1c8: ;

label_0x05b0c8: ;
label_0x05b0e0: ;
label_0x05b11c: ;
label_0x05b16c: ;
label_0x05b178: ;
label_0x05b1a4: ;
label_0x05b1b0: ;
label_0x05b1b8: ;
label_0x05b1c0: ;
    return (id)DYVal();
}

// [0x05b1cc..0x05b674]
- (void)applyNativeNaviBarMaskState {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61;
    DYVal local_0x20, local_0x60, local_0xa8;
    DYVal stack_chk_guard, v29, v30, v8, w8;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(baseVC));
    if (!r1) goto label_0x05b658;
    r2 = DYMsg(r1, @selector(isViewLoaded));
    if (!r2) goto label_0x05b658;
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(chatStyle));
    if (r4 != 2) goto label_0x05b230;
    r5 = hook_or_fn_0x06fc8c(r4, v30);
    goto label_0x05b234;

label_0x05b230: ;

label_0x05b234: ;
    r6 = DYMsg(r3, @selector(chatGlassEnabled));
    if ((r6 & 1)) goto label_0x05b250;
    if (0) goto label_0x05b250;
    goto label_0x05b25c;
    r7 = DYMsg(self, @selector(isMultiselectMode));

label_0x05b25c: ;
    r8 = DYMsg(self, @selector(naviBarComponent));
    if (!r8) goto label_0x05b454;
    r9 = DYMsg(self, @selector(naviBarComponent));
    r10 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r9, @[@"naviBar"]);
    r11 = DYMsg(objc_getClass("UIView"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11, r9, @[@"naviBar"]);
    if (!(r12 & 1)) goto label_0x05b31c;
    r13 = DYMsg(self, @selector(maskedPageChrome));
    if (r13) goto label_0x05b2f8;
    r14 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    r15 = DYMsg(self, @selector(setMaskedPageChrome:), r14);

label_0x05b2f8: ;
    r16 = DYMsg(self, @selector(maskedPageChrome));
    r17 = DYMsg(r16, @selector(addObject:), r10);
    r18 = hook_or_fn_0x0732ec(r10, w8, r10);

label_0x05b31c: ;
    r19 = DYMsg(@[@"stableLeftContainerView", @"stableTitleContainerView", @"stableRightContainerView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xf0), 16);
    if (!r19) goto label_0x05b448;

label_0x05b344: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x05b35c;
    r20 = DYCallSDK(objc_enumerationMutation, @[@"stableLeftContainerView", @"stableTitleContainerView", @"stableRightContainerView"]);

label_0x05b35c: ;
    r21 = DYMsg(self, @selector(naviBarComponent));
    r22 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xf8), 1);
    r23 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r21, r22);
    r24 = DYMsg(objc_getClass("UIView"), @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, r23, r24, r21, r22);
    if (!(r25 & 1)) goto label_0x05b424;
    r26 = DYMsg(self, @selector(maskedPageChrome));
    if (r26) goto label_0x05b3fc;
    r27 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    r28 = DYMsg(self, @selector(setMaskedPageChrome:), r27);

label_0x05b3fc: ;
    r29 = DYMsg(self, @selector(maskedPageChrome));
    r30 = DYMsg(r29, @selector(addObject:), r23);
    r31 = hook_or_fn_0x0732ec(r23, w8, r23);
    if ((0 + 1) < r19) goto label_0x05b348;
    r32 = DYMsg(@[@"stableLeftContainerView", @"stableTitleContainerView", @"stableRightContainerView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xf0), 16);
    if (r32) goto label_0x05b344;
    if ((1 & 1)) goto label_0x05b4dc;

label_0x05b454: ;
    r33 = DYMsg(r1, @selector(view));
    r34 = DYMsg(self, @selector(findNativeNaviBarViewIn:depth:), r33, 5);
    if (!r34) goto label_0x05b4d8;
    r35 = DYMsg(self, @selector(maskedPageChrome));
    if (r35) goto label_0x05b4b4;
    r36 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    r37 = DYMsg(self, @selector(setMaskedPageChrome:), r36);

label_0x05b4b4: ;
    r38 = DYMsg(self, @selector(maskedPageChrome));
    r39 = DYMsg(r38, @selector(addObject:), r34);
    r40 = hook_or_fn_0x0732ec(r34, w8, r34);
    r41 = DYMsg(r1, @selector(view));
    r42 = DYMsg(r41, @selector(subviews));
    r43 = DYMsg(r42, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa8, 16);
    if (!r43) goto label_0x05b64c;

label_0x05b530: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x05b540;
    r44 = DYCallSDK(objc_enumerationMutation, r42);

label_0x05b540: ;
    r45 = DYMsg(self, @selector(telegramOverlay));
    if (v8[0] == r45) goto label_0x05b630;
    r46 = DYMsg(self, @selector(editorialNavBar));
    if (v8[0] == r46) goto label_0x05b634;
    r47 = DYMsg(v8[0], @selector(class));
    r48 = DYCallSDK(NSStringFromClass, r47);
    r49 = DYMsg(r48, @selector(containsString:), @"NavigationBar");
    if (!(r49 & 1)) goto label_0x05b5fc;

label_0x05b5a0: ;
    r50 = DYMsg(self, @selector(maskedPageChrome));
    if (r50) goto label_0x05b5d4;
    r51 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    r52 = DYMsg(self, @selector(setMaskedPageChrome:), r51);

label_0x05b5d4: ;
    r53 = DYMsg(self, @selector(maskedPageChrome));
    r54 = DYMsg(r53, @selector(addObject:), v8[0]);
    r55 = hook_or_fn_0x0732ec(v8[0], w8, v8[0]);
    goto label_0x05b630;

label_0x05b5fc: ;
    r56 = DYMsg(r48, @selector(containsString:), @"NaviBar");
    if (!r56) goto label_0x05b630;
    r57 = DYMsg(v8[0], @selector(frame));
    r58 = DYCallSDK(CGRectGetMinY, r57, @"NaviBar");
    if (d0 > d8) goto label_0x05b630;
    r59 = DYMsg(v8[0], @selector(frame));
    r60 = DYCallSDK(CGRectGetHeight, r59, @"NaviBar");
    if (d0 <= d9) goto label_0x05b5a0;
    if ((0 + 1) < r43) goto label_0x05b534;
    r61 = DYMsg(r42, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa8, 16);
    if (r61) goto label_0x05b530;
    if (stack_chk_guard != v8) goto label_0x05b670;
    return;

label_0x05b670: ;

label_0x05b250: ;
label_0x05b348: ;
label_0x05b424: ;
label_0x05b448: ;
label_0x05b4d8: ;
label_0x05b4dc: ;
label_0x05b534: ;
label_0x05b630: ;
label_0x05b634: ;
label_0x05b64c: ;
label_0x05b658: ;
    return;
}

// [0x05b674..0x05bb90]
- (void)layoutTopTip:(id)layoutTopTip {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67;
    DYVal local_0x30, local_0x60, local_0xc0;
    DYVal v29, v3;
    double d0 = 0.0, d1 = 0.0, d12 = 0.0;
    r1 = DYMsg(self, @selector(nativeTopTip));
    if (layoutTopTip == r1) goto label_0x05b710;
    r2 = DYMsg(self, @selector(movedTopTip));
    if (!r2) goto label_0x05b710;
    if (!r1) goto label_0x05b6c8;
    r3 = DYMsg(r1, @selector(transform));
    goto label_0x05b6d4;

label_0x05b6c8: ;
    r4 = DYMsg(self, @selector(appliedTopTipTransform));
    r5 = DYCallSDK(CGAffineTransformEqualToTransform, (v29 - 0xc0), &local_0xc0);
    if (!r5) goto label_0x05b708;
    r6 = DYMsg(self, @selector(nativeTopTipTransform));
    r7 = DYMsg(r1, @selector(setTransform:), (v29 - 0xc0));
    r8 = DYMsg(self, @selector(setMovedTopTip:), 0);
    r9 = DYMsg(self, @selector(setNativeTopTip:), layoutTopTip);
    r10 = DYMsg(self, @selector(baseVC));
    r11 = DYMsg(r10, @selector(viewIfLoaded));
    r12 = DYMsg(layoutTopTip, @selector(superview));
    if (!r12) goto label_0x05bb78;
    r13 = DYMsg(self, @selector(editorialNavBar));
    r14 = DYMsg(r13, @selector(superview));
    if (r14 == r11) goto label_0x05b790;
    goto label_0x05b7b4;

label_0x05b790: ;
    r15 = DYMsg(self, @selector(editorialNavBar));
    r16 = DYMsg(r15, @selector(isHidden));
    if (!(r16 & 1)) goto label_0x05b884;

label_0x05b7b4: ;
    r17 = DYMsg(self, @selector(chatDetailComponent));
    r18 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r17, @[@"chatDetailButton"]);
    if (!r18) goto label_0x05b7fc;
    goto label_0x05b830;

label_0x05b7fc: ;
    r19 = DYMsg(self, @selector(naviBarComponent));
    r20 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r19, @[@"stableRightContainerView"]);
    r21 = DYMsg(objc_getClass("UIView"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, r20, r21, r19, @[@"stableRightContainerView"]);
    if (!(r22 & 1)) goto label_0x05b8bc;
    r23 = DYMsg(r20, @selector(window));
    r24 = DYMsg(r11, @selector(window));
    if (r23 != r24) goto label_0x05b8bc;
    r25 = DYMsg(r20, @selector(bounds));
    r26 = DYMsg(r20, @selector(convertRect:toView:), r12, @[@"stableRightContainerView"]);
    goto label_0x05b8b8;

label_0x05b884: ;
    r27 = DYMsg(self, @selector(editorialNavBar));
    r28 = DYMsg(r27, @selector(layoutIfNeeded));
    r29 = DYMsg(self, @selector(editorialNavBar));
    r30 = DYMsg(r29, @selector(avatarFrameInView:), r12);
    if (!layoutTopTip) goto label_0x05b8d0;
    r31 = DYMsg(layoutTopTip, @selector(transform));
    goto label_0x05b8dc;

label_0x05b8d0: ;

label_0x05b8dc: ;
    r32 = DYMsg(self, @selector(movedTopTip));
    if (!r32) goto label_0x05b900;
    r33 = DYMsg(self, @selector(appliedTopTipTransform));
    r34 = DYCallSDK(CGAffineTransformEqualToTransform, &local_0x60, &local_0xc0);
    if ((r34 & 1)) goto label_0x05b920;

label_0x05b900: ;
    r35 = DYMsg(self, @selector(setNativeTopTipTransform:), &local_0xc0);
    r36 = DYMsg(self, @selector(setMovedTopTip:), 0);

label_0x05b920: ;
    r37 = DYMsg(self, @selector(nativeTopTipTransform));
    r38 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r39 = DYMsg(r38, @selector(chatGlassEnabled));
    if (!(r39 & 1)) goto label_0x05bae4;
    r40 = DYMsg(r11, @selector(window));
    if (!r40) goto label_0x05bae4;
    r41 = DYMsg(layoutTopTip, @selector(window));
    r42 = DYMsg(r11, @selector(window));
    if (r41 != r42) goto label_0x05bad8;
    r43 = DYMsg(self, @selector(isMultiselectMode));
    if ((r43 & 1)) goto label_0x05bad8;
    r44 = DYMsg(layoutTopTip, @selector(isHidden));
    if ((r44 & 1)) goto label_0x05bad8;
    r45 = DYCallSDK(CGRectIsEmpty, r44);
    if ((r45 & 1)) goto label_0x05bad8;
    r46 = DYMsg(layoutTopTip, @selector(bounds));
    r47 = DYCallSDK(CGRectGetWidth, r46);
    if (d0 <= 0.0) goto label_0x05bad8;
    r48 = DYMsg(layoutTopTip, @selector(bounds));
    r49 = DYCallSDK(CGRectGetHeight, r48);
    if (d12 <= 0.0) goto label_0x05bae8;
    r50 = DYMsg(r11, @selector(bounds));
    r51 = DYMsg(r11, @selector(safeAreaInsets));
    r52 = DYMsg(r11, @selector(convertRect:toView:), r12, v3);
    r53 = DYMsg(layoutTopTip, @selector(bounds));
    r54 = DYMsg(layoutTopTip, @selector(convertRect:toView:), r12, v3);
    r55 = DYCallSDK(CGRectGetMaxX, r54, r12);
    r56 = DYCallSDK(CGRectGetMaxX, r55, r12);
    r57 = DYCallSDK(CGRectGetMinX, r56, r12);
    r58 = DYCallSDK(CGRectGetWidth, r57, r12);
    r59 = DYCallSDK(CGRectGetMaxY, r58, r12);
    r60 = DYCallSDK(CGRectGetMinX, r59, r12);
    r61 = DYCallSDK(CGRectGetMinY, r60, r12);
    goto label_0x05bae8;

label_0x05bae8: ;
    r62 = DYMsg(self, @selector(nativeTopTipTransform));
    r63 = DYCallSDK(CGAffineTransformEqualToTransform, &local_0x30, &local_0x60);
    if ((r63 & 1)) goto label_0x05bb2c;
    if (d1 > 0.25) goto label_0x05bb2c;
    if (d1 <= 0.25) goto label_0x05bb78;

label_0x05bb2c: ;
    r64 = DYMsg(self, @selector(setAppliedTopTipTransform:), &local_0x60);
    r65 = DYMsg(self, @selector(setMovedTopTip:), &local_0x60);
    r66 = DYCallSDK(CGAffineTransformEqualToTransform, &local_0x60, &local_0x30, &local_0x60);
    if ((r66 & 1)) goto label_0x05bb78;
    r67 = DYMsg(layoutTopTip, @selector(setTransform:), &local_0x60);
    return;

label_0x05b6d4: ;
label_0x05b708: ;
label_0x05b710: ;
label_0x05b830: ;
label_0x05b8b8: ;
label_0x05b8bc: ;
label_0x05bad8: ;
label_0x05bae4: ;
label_0x05bb78: ;
    return;
}

// [0x05bb90..0x05bc90]
- (void)clearNativePageBackground:(id)clearNativePageBackground {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    if (!clearNativePageBackground) goto label_0x05bc84;
    r1 = DYMsg(clearNativePageBackground, @selector(backgroundColor));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(isEqual:), r2);
    if ((r3 & 1)) goto label_0x05bc84;
    r4 = DYMsg(self, @selector(nativePageBackgrounds));
    if (r4) goto label_0x05bc18;
    r5 = DYMsg(objc_getClass("NSMapTable"), @selector(weakToStrongObjectsMapTable));
    r6 = DYMsg(self, @selector(setNativePageBackgrounds:), r5);

label_0x05bc18: ;
    r7 = DYMsg(self, @selector(nativePageBackgrounds));
    r8 = DYMsg(clearNativePageBackground, @selector(backgroundColor));
    if (r8) goto label_0x05bc54;
    r9 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x05bc54: ;
    r10 = DYMsg(r7, @selector(setObject:forKey:), r9, clearNativePageBackground);
    if (r8) goto label_0x05bc64;
    r11 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r12 = DYMsg(clearNativePageBackground, @selector(setBackgroundColor:), r11);

label_0x05bc84: ;
    return;

label_0x05bc64: ;
    return;
}

// [0x05bc90..0x05c0b4]
- (void)restoreNativePageAppearance {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63;
    DYVal local_0x10, local_0x110, local_0x150, local_0x1d0, local_0x250, local_0x2d0, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(self, @selector(nativePageBackgrounds));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, (v29 - 0x100), 16);
    if (!r2) goto label_0x05bd8c;

label_0x05bcd8: ;

label_0x05bcdc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x05bcec;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x05bcec: ;
    r4 = DYMsg(self, @selector(nativePageBackgrounds));
    r5 = DYMsg(r4, @selector(objectForKey:), v8[0]);
    r6 = DYMsg(v8[0], @selector(backgroundColor));
    r7 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r8 = DYMsg(r6, @selector(isEqual:), r7);
    if (!r8) goto label_0x05bd6c;
    r9 = DYMsg(objc_getClass("NSNull"), @selector(null));
    r10 = DYMsg(v8[0], @selector(setBackgroundColor:), ((r5 == r9) ? DYVal(0 ) : DYVal(r5)));
    if ((0 + 1) < r2) goto label_0x05bcdc;
    r11 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, (v29 - 0x100), 16);
    if (r11) goto label_0x05bcd8;
    r12 = DYMsg(self, @selector(nativePageHidden));
    r13 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x2d0, 16);
    if (!r13) goto label_0x05be28;

label_0x05bdb8: ;

label_0x05bdbc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x05bdcc;
    r14 = DYCallSDK(objc_enumerationMutation, r12);

label_0x05bdcc: ;
    r15 = DYMsg(v8[0], @selector(isHidden));
    if (!r15) goto label_0x05be10;
    r16 = DYMsg(self, @selector(nativePageHidden));
    r17 = DYMsg(r16, @selector(objectForKey:), v8[0]);
    r18 = DYMsg(r17, @selector(boolValue));
    r19 = DYMsg(v8[0], @selector(setHidden:), r18);
    if ((0 + 1) < r13) goto label_0x05bdbc;
    r20 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x2d0, 16);
    if (r20) goto label_0x05bdb8;
    r21 = DYMsg(self, @selector(nativePageClipping));
    r22 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x250, 16);
    if (!r22) goto label_0x05bebc;

label_0x05be54: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x05be64;
    r23 = DYCallSDK(objc_enumerationMutation, r21);
    r24 = DYMsg((*DYVal(v8))[0], @selector(clipsToBounds));
    if ((r24 & 1)) goto label_0x05bea4;
    r25 = DYMsg(self, @selector(nativePageClipping));
    r26 = DYMsg(r25, @selector(objectForKey:), (*DYVal(v8))[0]);
    r27 = DYMsg(r26, @selector(boolValue));
    r28 = DYMsg((*DYVal(v8))[0], @selector(setClipsToBounds:), r27);
    if ((0 + 1) < r22) goto label_0x05be58;
    r29 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x250, 16);
    if (r29) goto label_0x05be54;
    r30 = DYMsg(self, @selector(nativePageFrames));
    r31 = DYMsg(r30, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x1d0, 16);
    if (!r31) goto label_0x05bfa0;

label_0x05bee8: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x05bef8;
    r32 = DYCallSDK(objc_enumerationMutation, r30);
    r33 = DYMsg(self, @selector(nativePageFrames));
    r34 = DYMsg(r33, @selector(objectForKey:), (*DYVal(v8))[0]);
    r35 = DYMsg(self, @selector(appliedPageFrames));
    r36 = DYMsg(r35, @selector(objectForKey:), (*DYVal(v8))[0]);
    if (!r36) goto label_0x05bf64;
    r37 = DYMsg((*DYVal(v8))[0], @selector(frame));
    r38 = DYMsg(r36, @selector(CGRectValue));
    r39 = DYCallSDK(CGRectEqualToRect, r38, (*DYVal(v8))[0]);
    if (!r39) goto label_0x05bf64;
    r40 = DYMsg(r34, @selector(CGRectValue));
    r41 = DYMsg((*DYVal(v8))[0], @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x05bf64: ;
    r42 = DYMsg((*DYVal(v8))[0], @selector(superview));
    r43 = DYMsg(r42, @selector(setNeedsLayout));
    if ((0 + 1) < r31) goto label_0x05beec;
    r44 = DYMsg(r30, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x1d0, 16);
    if (r44) goto label_0x05bee8;
    r45 = DYMsg(self, @selector(maskedPageChrome));
    r46 = DYMsg(r45, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x150, 16);
    if (!r46) goto label_0x05bff8;

label_0x05bfc4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x05bfd4;
    r47 = DYCallSDK(objc_enumerationMutation, r45);
    r48 = hook_or_fn_0x0732ec((*DYVal(v8))[0], 0);
    if ((0 + 1) < r46) goto label_0x05bfc8;
    r49 = DYMsg(r45, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x150, 16);
    if (r49) goto label_0x05bfc4;
    r50 = DYMsg(self, @selector(nativePageBackgrounds));
    r51 = DYMsg(r50, @selector(removeAllObjects));
    r52 = DYMsg(self, @selector(nativePageClipping));
    r53 = DYMsg(r52, @selector(removeAllObjects));
    r54 = DYMsg(self, @selector(nativePageFrames));
    r55 = DYMsg(r54, @selector(removeAllObjects));
    r56 = DYMsg(self, @selector(appliedPageFrames));
    r57 = DYMsg(r56, @selector(removeAllObjects));
    r58 = DYMsg(self, @selector(setNativeNavTopOffset:), &local_0x10);
    r59 = DYMsg(self, @selector(setNativeTableBottomGap:), &local_0x10);
    r60 = DYMsg(self, @selector(nativePageHidden));
    r61 = DYMsg(r60, @selector(removeAllObjects));
    r62 = DYMsg(self, @selector(maskedPageChrome));
    r63 = DYMsg(r62, @selector(removeAllObjects));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x05c0b0;
    return;

label_0x05c0b0: ;

label_0x05bd6c: ;
label_0x05bd8c: ;
label_0x05be10: ;
label_0x05be28: ;
label_0x05be58: ;
label_0x05be64: ;
label_0x05bea4: ;
label_0x05bebc: ;
label_0x05beec: ;
label_0x05bef8: ;
label_0x05bfa0: ;
label_0x05bfc8: ;
label_0x05bfd4: ;
label_0x05bff8: ;
    return;
}

// [0x05c0b4..0x05c134]
- (void)enableFullBleedForView:(id)enableFullBleedForView {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(enableFullBleedForView, @selector(clipsToBounds));
    if (!r1) goto label_0x05c128;
    r2 = DYMsg(self, @selector(nativePageClipping));
    if (r2) goto label_0x05c104;
    r3 = DYMsg(objc_getClass("NSMapTable"), @selector(weakToStrongObjectsMapTable));
    r4 = DYMsg(self, @selector(setNativePageClipping:), r3);

label_0x05c104: ;
    r5 = DYMsg(self, @selector(nativePageClipping));
    r6 = DYMsg(r5, @selector(setObject:forKey:), kCFBooleanTrue, enableFullBleedForView);
    r7 = DYMsg(enableFullBleedForView, @selector(setClipsToBounds:), 0);

label_0x05c128: ;
    return;
}

// [0x05c134..0x05c280]
- (void)setFullBleedFrame:(CGRect)fullBleedFrame forView:(id)forView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v2, v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(fullBleedFrame, @selector(frame));
    r2 = DYCallSDK(CGRectEqualToRect, r1, v30, fullBleedFrame, forView);
    if ((r2 & 1)) goto label_0x05c274;
    r3 = DYMsg(self, @selector(nativePageFrames));
    if (r3) goto label_0x05c1bc;
    r4 = DYMsg(objc_getClass("NSMapTable"), @selector(weakToStrongObjectsMapTable));
    r5 = DYMsg(self, @selector(setNativePageFrames:), r4);
    r6 = DYMsg(objc_getClass("NSMapTable"), @selector(weakToStrongObjectsMapTable));
    r7 = DYMsg(self, @selector(setAppliedPageFrames:), r6);

label_0x05c1bc: ;
    r8 = DYMsg(self, @selector(appliedPageFrames));
    r9 = DYMsg(r8, @selector(objectForKey:), fullBleedFrame);
    if (!r9) goto label_0x05c1f8;
    r10 = DYMsg(r9, @selector(CGRectValue));
    r11 = DYCallSDK(CGRectEqualToRect, r10, fullBleedFrame);
    if ((r11 & 1)) goto label_0x05c230;

label_0x05c1f8: ;
    r12 = DYMsg(self, @selector(nativePageFrames));
    r13 = DYMsg(objc_getClass("NSValue"), @selector(valueWithCGRect:), v2);
    r14 = DYMsg(r12, @selector(setObject:forKey:), r13, fullBleedFrame);

label_0x05c230: ;
    r15 = DYMsg(self, @selector(appliedPageFrames));
    r16 = DYMsg(objc_getClass("NSValue"), @selector(valueWithCGRect:), v2);
    r17 = DYMsg(r15, @selector(setObject:forKey:), r16, fullBleedFrame);
    r18 = DYMsg(fullBleedFrame, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x05c274: ;
    return;
}

// [0x05c280..0x05d08c]
- (void)attachAndRefresh {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160;
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185;
    DYVal local_0x120, local_0x148, local_0x170, local_0x198, local_0x1c0, local_0x1e8, local_0x1f0, local_0x230, local_0x2b0, local_0x50, local_0x90, local_0xd0;
    DYVal local_0xf8;
    DYVal stack_chk_guard, v0, v2, v29, v8, w8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(baseVC));
    if (!r1) goto label_0x05cff4;
    r2 = DYMsg(r1, @selector(isViewLoaded));
    if (!r2) goto label_0x05cff4;
    r3 = DYMsg(r1, @selector(view));
    r4 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r5 = DYMsg(r4, @selector(chatGlassEnabled));
    r6 = DYMsg(self, @selector(resolvedMessageListVC));
    if (!r6) goto label_0x05c320;
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r6, @[@"isMultiselect"], 0);
    r8 = DYMsg(self, @selector(setIsMultiselectMode:), r7);

label_0x05c320: ;
    r9 = DYMsg(self, @selector(backgroundView));
    if (!(r5 & 1)) goto label_0x05c3a8;
    if (!r9) goto label_0x05c514;
    r10 = DYMsg(self, @selector(backgroundView));
    r11 = DYMsg(r10, @selector(superview));
    if (r11 == r3) goto label_0x05c5b0;
    r12 = DYMsg(self, @selector(backgroundView));
    r13 = DYMsg(r3, @selector(insertSubview:atIndex:), r12, 0);
    goto label_0x05c610;
    r14 = DYMsg(r11, @selector(setHidden:), 1);
    r15 = DYMsg(self, @selector(editorialNavBar));
    r16 = DYMsg(r15, @selector(setHidden:), 1);
    r17 = DYMsg(self, @selector(telegramOverlay));
    r18 = DYMsg(r17, @selector(setHidden:), 1);
    r19 = DYMsg(self, @selector(telegramOverlay));
    r20 = DYMsg(r19, @selector(restoreStreakView));
    r21 = DYMsg(self, @selector(topFadeView));
    r22 = DYMsg(r21, @selector(setHidden:), 1);
    r23 = DYMsg(self, @selector(restoreNativePageAppearance));
    r24 = DYMsg(self, @selector(applyNativeNaviBarMaskState));
    r25 = DYMsg(self, @selector(restorePushGuideBannersInView:depth:), r3, 9);
    r26 = DYMsg(self, @selector(groupTabsBar));
    r27 = DYMsg(self, @selector(effectiveLightBackdrop));
    r28 = hook_or_fn_0x073c34(r26, r27, r3, 9);
    r29 = DYMsg(self, @selector(polishInputBar));
    r30 = DYMsg(self, @selector(resolvedTableView));
    r31 = DYMsg(r30, @selector(tableHeaderView));
    r32 = DYMsg(self, @selector(restoreHiddenAvatarsAndBubblesIn:depth:), r31, 7);
    r33 = hook_or_fn_0x06fc8c(r31, r27, r31, 7);
    if (!r33) goto label_0x05c49c;
    r34 = DYMsg(self, @selector(syncBackdropAndContrast));

label_0x05c49c: ;
    r35 = DYMsg(self, @selector(layoutOverlays));
    r36 = DYMsg(r30, @selector(visibleCells));
    r37 = DYMsg(r36, @selector(countByEnumeratingWithState:objects:count:), &local_0x1f0, (v29 - 0x100), 16);
    if (!r37) goto label_0x05cfdc;

label_0x05c4d4: ;

label_0x05c4d8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x05c4e8;
    r38 = DYCallSDK(objc_enumerationMutation, r36);

label_0x05c4e8: ;
    r39 = DYMsg(self, @selector(polishMessageCell:), v8[0]);
    if ((0 + 1) < r37) goto label_0x05c4d8;
    r40 = DYMsg(r36, @selector(countByEnumeratingWithState:objects:count:), &local_0x1f0, (v29 - 0x100), 16);
    if (r40) goto label_0x05c4d4;
    goto label_0x05cfdc;

label_0x05c514: ;
    r41 = DYMsg(r36, @selector(bounds));
    r42 = DYMsg(DYMsg(objc_getClass("TKKSBackgroundView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r43 = DYMsg(r42, @selector(setTag:), 0xf0425);
    r44 = DYMsg(r42, @selector(setWallpaperScope:), 3);
    r45 = DYMsg(r42, @selector(setUserInteractionEnabled:), 0);
    *&local_0x1e8 = /* weak */ self;
    r46 = DYMsg(r42, @selector(setOnBackdropLuminanceChanged:), &local_0x1c0);
    r47 = DYMsg(self, @selector(setBackgroundView:), r42);
    r48 = DYMsg(r36, @selector(insertSubview:atIndex:), r42, 0);
    goto label_0x05c614;

label_0x05c5b0: ;
    r49 = DYMsg(&local_0x1c0, @selector(subviews));
    r50 = DYMsg(r49, @selector(firstObject));
    r51 = DYMsg(self, @selector(backgroundView));
    if (r50 == r51) goto label_0x05c614;
    r52 = DYMsg(self, @selector(backgroundView));
    r53 = DYMsg(&local_0x1c0, @selector(sendSubviewToBack:), r52);

label_0x05c614: ;
    r54 = DYMsg(self, @selector(backgroundView));
    r55 = DYMsg(r54, @selector(reloadFromConfig));
    r56 = DYMsg(self, @selector(topFadeView));
    if (!(r56 == 0)) goto label_0x05c6dc;
    r57 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r58 = DYMsg(r57, @selector(setTag:), ((0 + 1) + 3));
    r59 = DYMsg(r57, @selector(setUserInteractionEnabled:), 0);
    r60 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    r61 = DYMsg(r60, @selector(setStartPoint:), 0);
    r62 = DYMsg(r60, @selector(setEndPoint:), 0);
    r63 = DYMsg(r57, @selector(layer));
    r64 = DYMsg(r63, @selector(addSublayer:), r60);
    r65 = DYMsg(self, @selector(setTopFadeView:), r57);
    r66 = DYMsg(self, @selector(setTopFadeGradient:), r60);
    r67 = DYMsg(&local_0x1c0, @selector(addSubview:), r57);

label_0x05c6dc: ;
    r68 = DYMsg(self, @selector(editorialNavBar));
    if ((r68 == 0)) goto label_0x05c750;
    r69 = DYMsg(self, @selector(editorialNavBar));
    r70 = DYMsg(r69, @selector(superview));
    if (((r70 == &local_0x1c0) & 1)) goto label_0x05c834;
    r71 = DYMsg(self, @selector(editorialNavBar));
    r72 = DYMsg(&local_0x1c0, @selector(addSubview:), r71);
    goto label_0x05c830;

label_0x05c750: ;
    r73 = DYMsg(DYMsg(objc_getClass("TKKSChatEditorialNavBar"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r74 = DYMsg(r73, @selector(setTag:), ((0 + 1) + 1));
    *&local_0x1e8 = /* weak */ self;
    r75 = DYMsg(r73, @selector(setOnTapBack:), &local_0x198);
    r76 = DYMsg(r73, @selector(setOnTapCall:), &local_0x170);
    r77 = DYMsg(r73, @selector(setOnTapAvatarDetail:), &local_0x148);
    r78 = DYMsg(self, @selector(setEditorialNavBar:), r73);
    r79 = DYMsg(&local_0x1c0, @selector(addSubview:), r73);

label_0x05c834: ;
    r80 = DYMsg(r6, @selector(viewIfLoaded));
    r81 = DYMsg(self, @selector(clearNativePageBackground:), r80);
    r82 = DYMsg(self, @selector(resolvedTableView));
    if (!r82) goto label_0x05c97c;
    r83 = DYMsg(self, @selector(clearNativePageBackground:), r82);
    r84 = DYMsg(r82, @selector(backgroundView));
    if (!r84) goto label_0x05c93c;
    r85 = DYMsg(r82, @selector(backgroundView));
    r86 = DYMsg(r85, @selector(isHidden));
    if ((r86 & 1)) goto label_0x05c93c;
    r87 = DYMsg(self, @selector(nativePageHidden));
    if (!(r87 == 0)) goto label_0x05c8ec;
    r88 = DYMsg(objc_getClass("NSMapTable"), @selector(weakToStrongObjectsMapTable));
    r89 = DYMsg(self, @selector(setNativePageHidden:), r88);

label_0x05c8ec: ;
    r90 = DYMsg(self, @selector(nativePageHidden));
    r91 = DYMsg(r82, @selector(backgroundView));
    r92 = DYMsg(r90, @selector(setObject:forKey:), kCFBooleanFalse, r91);
    r93 = DYMsg(r82, @selector(backgroundView));
    r94 = DYMsg(r93, @selector(setHidden:), 1);

label_0x05c93c: ;
    r95 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r6, @[@"emptyBackgroundView"]);
    r96 = DYMsg(objc_getClass("UIView"), @selector(class));
    r97 = DYCallSDK(objc_opt_isKindOfClass, r95, r96, r6, @[@"emptyBackgroundView"]);
    if (!(r97 & 1)) goto label_0x05c978;
    r98 = DYMsg(self, @selector(clearNativePageBackground:), r95);

label_0x05c97c: ;
    r99 = DYMsg(r4, @selector(chatStyle));
    if (r99 != 2) goto label_0x05c9b0;
    r100 = DYMsg(self, @selector(telegramOverlay));
    if ((r100 == 0)) goto label_0x05ca40;

label_0x05c9b0: ;
    r101 = DYMsg(self, @selector(telegramOverlay));
    if (!r101) goto label_0x05ca1c;
    r102 = DYMsg(self, @selector(telegramOverlay));
    r103 = DYMsg(r102, @selector(superview));
    if (((r103 == &local_0x1c0) & 1)) goto label_0x05ca1c;
    r104 = DYMsg(self, @selector(telegramOverlay));
    r105 = DYMsg(&local_0x1c0, @selector(addSubview:), r104);

label_0x05ca1c: ;
    if (r99 == 2) goto label_0x05cb1c;
    r106 = DYMsg(self, @selector(telegramOverlay));
    r107 = DYMsg(r106, @selector(setHidden:), 1);
    goto label_0x05cb44;

label_0x05ca40: ;
    r108 = DYMsg(&local_0x1c0, @selector(bounds));
    r109 = DYMsg(DYMsg(objc_getClass("TKKSChatTelegramOverlayView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    *&local_0x1e8 = /* weak */ self;
    r110 = DYMsg(r109, @selector(setOnTapBack:), &local_0x120);
    r111 = DYMsg(r109, @selector(setOnTapCall:), &local_0xf8);
    r112 = DYMsg(r109, @selector(setOnTapDetail:), &local_0xd0);
    r113 = DYMsg(self, @selector(setTelegramOverlay:), r109);
    r114 = DYMsg(&local_0x1c0, @selector(addSubview:), r109);

label_0x05cb1c: ;
    r115 = DYMsg(v0, @selector(isMultiselectMode));
    r116 = DYMsg(self, @selector(telegramOverlay));
    r117 = DYMsg(r116, @selector(setHidden:), r115);
    r118 = DYMsg(self, @selector(isMultiselectMode));
    if (!(r118 & 1)) goto label_0x05cb60;

label_0x05cb44: ;
    r119 = DYMsg(self, @selector(telegramOverlay));
    r120 = DYMsg(r119, @selector(restoreStreakView));
    goto label_0x05cb74;

label_0x05cb60: ;
    r121 = DYMsg(self, @selector(telegramOverlay));
    r122 = DYMsg(r121, @selector(refreshAppearance));

label_0x05cb74: ;
    r123 = DYMsg(self, @selector(isMultiselectMode));
    r124 = DYMsg(self, @selector(editorialNavBar));
    r125 = DYMsg(r124, @selector(setHidden:), v2);
    r126 = DYMsg(self, @selector(topFadeView));
    r127 = DYMsg(r126, @selector(setHidden:), 1);
    r128 = DYMsg(self, @selector(applyNativeNaviBarMaskState));
    r129 = DYMsg(self, @selector(isMultiselectMode));
    if (!(r129 & 1)) goto label_0x05cbd8;
    goto label_0x05cbe8;

label_0x05cbd8: ;
    r130 = DYMsg(&local_0x1c0, @selector(subviews));
    r131 = DYMsg(r130, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x2b0, 16);
    if (!r131) goto label_0x05ce84;

label_0x05cc30: ;

label_0x05cc34: ;
    if ((*DYVal(v8)) == (*((r99 != 2) ? w8 : (0 + 1)))) goto label_0x05cc44;
    r132 = DYCallSDK(objc_enumerationMutation, r130);

label_0x05cc44: ;
    r133 = DYMsg(self, @selector(backgroundView));
    if (v8[0] == r133) goto label_0x05ce64;
    r134 = DYMsg(self, @selector(editorialNavBar));
    if (v8[0] == r134) goto label_0x05ce44;
    r135 = DYMsg(self, @selector(topFadeView));
    if (v8[0] == r135) goto label_0x05ce4c;
    r136 = DYMsg(self, @selector(timelineAxisLine));
    if (v8[0] == r136) goto label_0x05ce58;
    r137 = DYMsg(self, @selector(telegramOverlay));
    if ((((v8[0] != r137) ? (r6 == 0) : (0 + 1)) & 1)) goto label_0x05cd04;
    r138 = DYMsg(r6, @selector(view));
    if (((v8[0] == r138) & 1)) goto label_0x05ce68;
    r139 = DYMsg(v8[0], @selector(frame));
    r140 = DYCallSDK(CGRectGetMinY, r139);
    if (d0 > d9) goto label_0x05ce68;
    r141 = DYMsg(v8[0], @selector(frame));
    r142 = DYCallSDK(CGRectGetHeight, r141);
    if (d0 < 32) goto label_0x05ce68;
    r143 = DYMsg(v8[0], @selector(frame));
    r144 = DYCallSDK(CGRectGetHeight, r143);
    if (d0 > d10) goto label_0x05ce68;
    r145 = DYMsg(v8[0], @selector(frame));
    r146 = DYCallSDK(CGRectGetWidth, r145);
    r147 = DYMsg(r3, @selector(bounds));
    if (d8 < (d2 * d11)) goto label_0x05ce68;
    r148 = DYMsg(v8[0], @selector(class));
    r149 = DYCallSDK(NSStringFromClass, r148);
    r150 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r151 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r150);
    if ((r151 & 1)) goto label_0x05cddc;
    r152 = DYMsg(r149, @selector(containsString:), @"Navi");
    if ((r152 & 1)) goto label_0x05cddc;
    r153 = DYMsg(r149, @selector(containsString:), @"NavigationBar");
    if ((r153 & 1)) goto label_0x05cddc;
    r154 = DYMsg(r149, @selector(containsString:), @"NavBar");
    if ((r154 & 1)) goto label_0x05cddc;
    r155 = DYMsg(r149, @selector(containsString:), @"TopBar");
    if (!r155) goto label_0x05ce64;

label_0x05cddc: ;
    r156 = DYMsg(self, @selector(maskedPageChrome));
    if (!(r156 == 0)) goto label_0x05ce18;
    r157 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    r158 = DYMsg(self, @selector(setMaskedPageChrome:), r157);

label_0x05ce18: ;
    r159 = DYMsg(self, @selector(maskedPageChrome));
    r160 = DYMsg(r159, @selector(addObject:), v8[0]);
    r161 = hook_or_fn_0x0732ec(v8[0], ((r99 != 2) ? w8 : (0 + 1)), v8[0]);
    goto label_0x05ce64;
    goto label_0x05ce64;
    goto label_0x05ce64;
    if ((0 + 1) < r131) goto label_0x05cc34;
    r162 = DYMsg(r130, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x2b0, 16);
    if (r162) goto label_0x05cc30;
    r163 = DYMsg(r4, @selector(chatHidePushGuide));
    if (!r163) goto label_0x05cea8;
    r164 = DYMsg(self, @selector(hidePushGuideBannersInView:depth:), r3, 9);
    goto label_0x05ceb8;

label_0x05cea8: ;
    r165 = DYMsg(self, @selector(restorePushGuideBannersInView:depth:), r3, 9);

label_0x05ceb8: ;
    r166 = DYMsg(self, @selector(syncBackdropAndContrast));
    r167 = DYMsg(self, @selector(syncHeaderData));
    r168 = DYMsg(self, @selector(applyNativeTimeHeadersHidden));
    r169 = DYMsg(self, @selector(layoutOverlays));
    r170 = DYMsg(self, @selector(polishInputBar));
    if (((r82 == 0) & 1)) goto label_0x05d00c;
    r171 = DYMsg(r82, @selector(tableHeaderView));
    if (!r171) goto label_0x05cf54;
    r172 = hook_or_fn_0x06fc8c(r171);
    if (!r172) goto label_0x05cf54;
    r173 = DYMsg(r82, @selector(tableHeaderView));
    r174 = DYMsg(self, @selector(effectiveLightBackdrop));
    r175 = DYMsg(r82, @selector(bounds));
    r176 = DYCallSDK(CGRectGetWidth, r175);
    r177 = DYMsg(self, @selector(styleBubblesAndTextIn:isFromMe:isLight:cellWidth:isMediaCell:bubbleTone:depth:), r173, 0, r174, 0, 0, 6, r82);
    goto label_0x05cf70;

label_0x05cf54: ;
    r178 = DYMsg(r82, @selector(tableHeaderView));
    r179 = DYMsg(self, @selector(restoreHiddenAvatarsAndBubblesIn:depth:), r178, 7);
    r180 = DYMsg(r82, @selector(visibleCells));
    r181 = DYMsg(r180, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x230, 16);
    if (!r181) goto label_0x05cfdc;

label_0x05cfa0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x05cfb0;
    r182 = DYCallSDK(objc_enumerationMutation, r180);

label_0x05cfb0: ;
    r183 = DYMsg(self, @selector(polishMessageCell:), v8[0]);
    if ((0 + 1) < r181) goto label_0x05cfa4;
    r184 = DYMsg(r180, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x230, 16);
    if (r184) goto label_0x05cfa0;
    if (stack_chk_guard != v8) goto label_0x05d014;
    return;

label_0x05d00c: ;
    goto label_0x05cfe0;

label_0x05d014: ;
    goto label_0x05d02c;
    goto label_0x05d034;
    goto label_0x05d038;

label_0x05d02c: ;
    goto label_0x05d088;
    goto label_0x05d05c;
    goto label_0x05d064;
    goto label_0x05d068;
    goto label_0x05d074;

label_0x05d05c: ;
    goto label_0x05d088;

label_0x05d074: ;
    goto label_0x05d088;
    r185 = __Unwind_Resume(&local_0x1e8);

label_0x05c3a8: ;
label_0x05c610: ;
label_0x05c830: ;
label_0x05c978: ;
label_0x05cbe8: ;
label_0x05cd04: ;
label_0x05ce44: ;
label_0x05ce4c: ;
label_0x05ce58: ;
label_0x05ce64: ;
label_0x05ce68: ;
label_0x05ce84: ;
label_0x05cf70: ;
label_0x05cfa4: ;
label_0x05cfdc: ;
label_0x05cfe0: ;
label_0x05cff4: ;
label_0x05d034: ;
label_0x05d038: ;
label_0x05d064: ;
label_0x05d068: ;
label_0x05d088: ;
    return;
}

// [0x05d08c..0x05e768]
- (void)layoutOverlays {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160;
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240;
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272;
    DYVal r273, r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288;
    DYVal r289, r290, r291, r292, r293, r294, r295, r296, r297, r298;
    DYVal v0, v2, v3;
    double d0 = 0.0, d1 = 0.0, d11 = 0.0, d12 = 0.0, d14 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(self, @selector(baseVC));
    if (!r1) goto label_0x05db24;
    r2 = DYMsg(r1, @selector(isViewLoaded));
    if (!r2) goto label_0x05db24;
    r3 = DYMsg(r1, @selector(view));
    r4 = DYMsg(r3, @selector(bounds));
    if (d2 > 40) goto label_0x05db20;
    r5 = DYMsg(self, @selector(backgroundView));
    r6 = DYMsg(r5, @selector(setFrame:), CGRectMake(80, d1, d2, d3));
    r7 = DYMsg(r3, @selector(safeAreaInsets));
    if (80 <= 10) goto label_0x05d12c;
    r8 = DYMsg(r3, @selector(safeAreaInsets));
    goto label_0x05d130;

label_0x05d130: ;
    r9 = DYMsg(self, @selector(editorialNavBar));
    r10 = DYMsg(r9, @selector(setFrame:), CGRectMake(0.0, d1, d2, d3));
    r11 = DYMsg(self, @selector(topFadeView));
    r12 = DYMsg(r11, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r13 = DYMsg(self, @selector(topFadeView));
    r14 = DYMsg(r13, @selector(bounds));
    r15 = DYMsg(self, @selector(topFadeGradient));
    r16 = DYMsg(r15, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r17 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r18 = DYMsg(r17, @selector(chatGlassEnabled));
    if (!r18) goto label_0x05d22c;
    r19 = DYMsg(r17, @selector(chatTopMistEnabled));
    if (!r19) goto label_0x05d22c;
    r20 = DYMsg(self, @selector(topFeatherMist));
    if (r20) goto label_0x05d224;
    r21 = DYMsg(DYMsg(objc_getClass("TKKSFeatherMistView"), @selector(alloc)), @selector(initWithBottom:), 0);
    r22 = DYMsg(self, @selector(setTopFeatherMist:), r21);

label_0x05d224: ;
    goto label_0x05d230;

label_0x05d22c: ;

label_0x05d230: ;
    r23 = DYMsg(self, @selector(topFeatherMist));
    if (!r23) goto label_0x05d414;
    r24 = DYMsg(self, @selector(topFeatherMist));
    r25 = DYMsg(r24, @selector(setHidden:), r23);
    if ((r23 & 1)) goto label_0x05d414;
    r26 = DYMsg(r17, @selector(chatTopMistRange));
    r27 = DYMsg(self, @selector(topFeatherMist));
    r28 = DYMsg(r27, @selector(frame));
    r29 = DYCallSDK(CGRectEqualToRect, r28, r23);
    if ((r29 & 1)) goto label_0x05d2b8;
    r30 = DYMsg(self, @selector(topFeatherMist));
    r31 = DYMsg(r30, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r32 = DYMsg(self, @selector(effectiveLightBackdrop));
    r33 = DYMsg(self, @selector(topFeatherMist));
    r34 = DYMsg(r33, @selector(setLightBackdrop:), r32);
    r35 = DYMsg(self, @selector(backgroundView));
    r36 = DYMsg(r35, @selector(hasActiveBackdropImage));
    r37 = DYMsg(self, @selector(topFeatherMist));
    r38 = DYMsg(r37, @selector(setHasWallpaper:), r36);
    r39 = DYMsg(r17, @selector(chatTopMistIntensity));
    r40 = DYMsg(self, @selector(topFeatherMist));
    r41 = DYMsg(r40, @selector(setIntensity:), r36);
    r42 = DYMsg(self, @selector(topFeatherMist));
    r43 = DYMsg(r42, @selector(refreshAppearance));
    r44 = DYMsg(self, @selector(editorialNavBar));
    if (!r44) goto label_0x05d390;
    r45 = DYMsg(self, @selector(editorialNavBar));
    r46 = DYMsg(r45, @selector(superview));
    if (r46 == r3) goto label_0x05d3dc;

label_0x05d390: ;
    r47 = DYMsg(self, @selector(topFeatherMist));
    r48 = DYMsg(r47, @selector(superview));
    if (r48 == r3) goto label_0x05d414;
    r49 = DYMsg(self, @selector(topFeatherMist));
    r50 = DYMsg(r3, @selector(addSubview:), r49);
    goto label_0x05d410;

label_0x05d3dc: ;
    r51 = DYMsg(self, @selector(topFeatherMist));
    r52 = DYMsg(self, @selector(editorialNavBar));
    r53 = DYMsg(r3, @selector(insertSubview:belowSubview:), r51, r52);

label_0x05d414: ;
    r54 = DYMsg(r17, @selector(chatGlassEnabled));
    if (!r54) goto label_0x05d434;
    r55 = DYMsg(r17, @selector(chatBottomMistEnabled));
    if (!r55) goto label_0x05d434;
    r56 = DYMsg(self, @selector(usesNativeKeyboardLayout));
    if (!(r56 & 1)) goto label_0x05d718;

label_0x05d434: ;

label_0x05d438: ;
    r57 = DYMsg(self, @selector(bottomFeatherMist));
    if (!r57) goto label_0x05d7d4;
    r58 = DYMsg(self, @selector(bottomFeatherMist));
    r59 = DYMsg(r58, @selector(setHidden:), r57);
    if ((r57 & 1)) goto label_0x05d7d4;
    r60 = DYMsg(r17, @selector(chatBottomMistRange));
    r61 = DYMsg(self, @selector(bottomFeatherMist));
    r62 = DYMsg(r61, @selector(frame));
    r63 = DYCallSDK(CGRectEqualToRect, r62, r57);
    if ((r63 & 1)) goto label_0x05d4d4;
    r64 = DYMsg(self, @selector(bottomFeatherMist));
    r65 = DYMsg(r64, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r66 = DYMsg(self, @selector(effectiveLightBackdrop));
    r67 = DYMsg(self, @selector(bottomFeatherMist));
    r68 = DYMsg(r67, @selector(setLightBackdrop:), r66);
    r69 = DYMsg(self, @selector(backgroundView));
    r70 = DYMsg(r69, @selector(hasActiveBackdropImage));
    r71 = DYMsg(self, @selector(bottomFeatherMist));
    r72 = DYMsg(r71, @selector(setHasWallpaper:), r70);
    r73 = DYMsg(r17, @selector(chatBottomMistIntensity));
    r74 = DYMsg(self, @selector(bottomFeatherMist));
    r75 = DYMsg(r74, @selector(setIntensity:), r70);
    r76 = DYMsg(self, @selector(bottomFeatherMist));
    r77 = DYMsg(r76, @selector(refreshAppearance));
    r78 = DYMsg(self, @selector(quickActionBar));
    if (!r78) goto label_0x05d5ec;

label_0x05d57c: ;
    r79 = DYMsg(r78, @selector(superview));
    if (!r79) goto label_0x05d5d0;
    r80 = DYMsg(r78, @selector(superview));
    if (r80 == r3) goto label_0x05d5d0;
    r81 = DYMsg(r78, @selector(superview));
    if (!r81) goto label_0x05d5ec;
    goto label_0x05d57c;

label_0x05d5d0: ;
    r82 = DYMsg(r81, @selector(superview));
    if (r82 == r3) goto label_0x05d738;

label_0x05d5ec: ;
    r83 = DYMsg(self, @selector(resolvedInputVC));
    r84 = DYMsg(r83, @selector(viewIfLoaded));

label_0x05d60c: ;
    if (!v0) goto label_0x05d680;
    r85 = DYMsg(v0, @selector(superview));
    if (!r85) goto label_0x05d664;
    r86 = DYMsg(v0, @selector(superview));
    if (r86 == r3) goto label_0x05d664;
    r87 = DYMsg(v0, @selector(superview));
    goto label_0x05d60c;

label_0x05d664: ;
    r88 = DYMsg(v0, @selector(superview));
    if (r88 == r3) goto label_0x05d744;
    r89 = DYMsg(self, @selector(editorialNavBar));
    if (!r89) goto label_0x05d6cc;
    r90 = DYMsg(self, @selector(editorialNavBar));
    r91 = DYMsg(r90, @selector(superview));
    if (r91 == r3) goto label_0x05d794;

label_0x05d6cc: ;
    r92 = DYMsg(self, @selector(bottomFeatherMist));
    r93 = DYMsg(r92, @selector(superview));
    if (r93 == r3) goto label_0x05d76c;
    r94 = DYMsg(self, @selector(bottomFeatherMist));
    r95 = DYMsg(r3, @selector(addSubview:), r94);
    goto label_0x05d7c4;

label_0x05d718: ;
    r96 = DYMsg(self, @selector(bottomFeatherMist));
    if (!r96) goto label_0x05d774;
    goto label_0x05d438;
    goto label_0x05d74c;

label_0x05d74c: ;
    r97 = DYMsg(self, @selector(bottomFeatherMist));
    r98 = DYMsg(r3, @selector(insertSubview:belowSubview:), r97, r96);
    goto label_0x05d7c8;

label_0x05d76c: ;
    goto label_0x05d7cc;

label_0x05d774: ;
    r99 = DYMsg(DYMsg(r91[0x30], @selector(alloc)), @selector(initWithBottom:), 1);
    r100 = DYMsg(self, @selector(setBottomFeatherMist:), r99);
    goto label_0x05d438;

label_0x05d794: ;
    r101 = DYMsg(self, @selector(bottomFeatherMist));
    r102 = DYMsg(self, @selector(editorialNavBar));
    r103 = DYMsg(r3, @selector(insertSubview:belowSubview:), r101, r102);

label_0x05d7c4: ;

label_0x05d7d4: ;
    r104 = DYMsg(self, @selector(quickActionBar));
    if (!r104) goto label_0x05d838;
    r105 = DYMsg(self, @selector(quickActionBar));
    r106 = DYMsg(r17, @selector(chatGlassEnabled));
    if (!r106) goto label_0x05d820;
    r107 = DYMsg(r17, @selector(chatQuickActionGlassEnabled));
    if (!r107) goto label_0x05d820;
    r108 = hook_or_fn_0x074bb0(r107);
    goto label_0x05d824;

label_0x05d820: ;
    r109 = DYMsg(self, @selector(effectiveLightBackdrop));
    r110 = hook_or_fn_0x074bfc(r105, 0, r109);

label_0x05d838: ;
    r111 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r112 = DYMsg(self, @selector(resolvedMessageListVC));
    r113 = DYMsg(self, @selector(resolvedTableView));
    r114 = DYMsg(r111, @selector(chatGlassEnabled));
    if (!r114) goto label_0x05d88c;
    r115 = DYMsg(self, @selector(isMultiselectMode));
    if (r112) goto label_0x05d894;
    goto label_0x05d948;

label_0x05d88c: ;
    if (!r112) goto label_0x05d948;
    r116 = DYMsg(r112, @selector(isViewLoaded));
    if (!r116) goto label_0x05d948;
    if (!r113) goto label_0x05d948;
    r117 = DYMsg(self, @selector(isGuardingCallList));
    if ((r117 & 1)) goto label_0x05d94c;
    r118 = DYMsg(self, @selector(nativeTailAfterKeyboard));
    if ((r118 & 1)) goto label_0x05d94c;
    r119 = DYMsg(self, @selector(usesNativeKeyboardLayout));
    if ((r119 & 1)) goto label_0x05d94c;
    if (!0) goto label_0x05db44;
    r120 = DYMsg(r112, @selector(view));
    r121 = DYMsg(self, @selector(enableFullBleedForView:), r120);
    r122 = DYMsg(self, @selector(enableFullBleedForView:), r113);
    r123 = DYMsg(r112, @selector(view));
    r124 = DYMsg(r123, @selector(frame));
    r125 = DYMsg(r112, @selector(view));
    r126 = DYMsg(r125, @selector(superview));
    if (r126 > r3) goto label_0x05db5c;
    goto label_0x05db90;

label_0x05d948: ;
    if (!r113) goto label_0x05d9ac;

label_0x05d94c: ;
    r127 = DYMsg(self, @selector(appliedExtraTableBottom));
    if (d0 <= 0.5) goto label_0x05d9ac;
    r128 = DYMsg(self, @selector(appliedExtraTableBottom));
    r129 = DYMsg(r113, @selector(contentInset));
    r130 = DYMsg(r113, @selector(setContentInset:), v2);
    r131 = DYMsg(r113, @selector(verticalScrollIndicatorInsets));
    r132 = DYMsg(r113, @selector(setVerticalScrollIndicatorInsets:), v2);
    r133 = DYMsg(self, @selector(setAppliedExtraTableBottom:), v2);
    r134 = DYMsg(self, @selector(setNativeTableBottomGap:), v2);

label_0x05d9ac: ;
    r135 = DYMsg(self, @selector(editorialNavBar));
    r136 = DYMsg(r135, @selector(superview));
    if (r136 == r3) goto label_0x05d9e0;
    goto label_0x05da3c;

label_0x05d9e0: ;
    r137 = DYMsg(self, @selector(editorialNavBar));
    r138 = DYMsg(r137, @selector(isHidden));
    if ((r138 & 1)) goto label_0x05da40;
    r139 = DYMsg(self, @selector(applyNativeNaviBarMaskState));
    r140 = DYMsg(self, @selector(topFadeView));
    r141 = DYMsg(r140, @selector(setHidden:), 1);
    r142 = DYMsg(self, @selector(editorialNavBar));
    r143 = DYMsg(r3, @selector(bringSubviewToFront:), r142);

label_0x05da40: ;
    r144 = DYMsg(self, @selector(telegramOverlay));
    r145 = DYMsg(r144, @selector(superview));
    if (r145 == r3) goto label_0x05da74;
    goto label_0x05dae8;

label_0x05da74: ;
    r146 = DYMsg(self, @selector(telegramOverlay));
    r147 = DYMsg(r146, @selector(isHidden));
    if ((r147 & 1)) goto label_0x05daec;
    r148 = DYMsg(self, @selector(applyNativeNaviBarMaskState));
    r149 = DYMsg(self, @selector(topFadeView));
    r150 = DYMsg(r149, @selector(setHidden:), 1);
    r151 = DYMsg(self, @selector(telegramOverlay));
    r152 = DYMsg(r151, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r153 = DYMsg(self, @selector(telegramOverlay));
    r154 = DYMsg(r3, @selector(bringSubviewToFront:), r153);

label_0x05daec: ;
    r155 = DYMsg(self, @selector(syncTimelineAxis));
    r156 = DYMsg(self, @selector(nativeTopTip));
    r157 = DYMsg(self, @selector(layoutTopTip:), r156);

label_0x05db24: ;
    return;

label_0x05db44: ;
    r158 = DYMsg(self, @selector(setNativeTableBottomGap:), v2);
    goto label_0x05e414;

label_0x05db5c: ;
    if (d15 <= 160) goto label_0x05db90;
    r159 = DYMsg(self, @selector(didShowChat));
    if (!r159) goto label_0x05dcd4;
    r160 = hook_or_fn_0x072d64(r113, r3);
    goto label_0x05dcd8;

label_0x05db90: ;
    r161 = DYMsg(r112, @selector(view));
    r162 = DYMsg(r161, @selector(superview));
    if (!r162) goto label_0x05dda4;
    r163 = DYMsg(r112, @selector(view));
    r164 = DYMsg(r163, @selector(superview));
    if (r164 == r3) goto label_0x05dd98;
    r165 = DYMsg(r112, @selector(view));
    r166 = DYMsg(r165, @selector(superview));
    r167 = DYMsg(r166, @selector(superview));
    if (r167 != r3) goto label_0x05dd88;
    r168 = DYMsg(r112, @selector(view));
    r169 = DYMsg(r168, @selector(superview));
    r170 = DYMsg(r169, @selector(frame));
    if (d1 <= 4) goto label_0x05dd78;
    r171 = DYMsg(r112, @selector(view));
    r172 = DYMsg(r171, @selector(superview));
    r173 = DYMsg(r172, @selector(frame));
    if (d12 <= 160) goto label_0x05dda8;
    r174 = DYMsg(self, @selector(didShowChat));
    if (!r174) goto label_0x05e694;
    r175 = hook_or_fn_0x072d64(r113, r3);
    goto label_0x05e698;

label_0x05dcd4: ;
    r176 = DYMsg(self, @selector(setNativeNavTopOffset:), v2);
    r177 = DYMsg(r112, @selector(view));
    r178 = DYMsg(self, @selector(setFullBleedFrame:forView:), r177, v3);
    r179 = DYMsg(r113, @selector(frame));
    r180 = DYMsg(r113, @selector(superview));
    r181 = DYMsg(r112, @selector(view));
    if (r180 == r181) goto label_0x05dd5c;

label_0x05dd50: ;
    goto label_0x05def8;

label_0x05dd5c: ;
    if (d15 <= 1) goto label_0x05de70;
    goto label_0x05dea4;

label_0x05dd88: ;

label_0x05dd98: ;

label_0x05dda8: ;
    r182 = DYMsg(r113, @selector(superview));
    r183 = DYMsg(r112, @selector(view));
    if (r182 != r183) goto label_0x05de1c;
    r184 = DYMsg(r113, @selector(frame));
    if (d1 <= 4) goto label_0x05de1c;
    r185 = DYMsg(r113, @selector(frame));
    if (d12 <= 160) goto label_0x05de24;
    r186 = DYMsg(self, @selector(didShowChat));
    if (!r186) goto label_0x05ded4;
    r187 = hook_or_fn_0x072d64(r113, r3);
    goto label_0x05ded8;

label_0x05de24: ;
    r188 = DYMsg(self, @selector(nativeNavTopOffset));
    if (d0 <= 4) goto label_0x05de44;
    r189 = DYMsg(self, @selector(nativeNavTopOffset));
    goto label_0x05de58;

label_0x05de44: ;
    r190 = DYMsg(v0, @selector(appliedExtraTableTop));
    if (d0 <= 0.5) goto label_0x05de64;
    r191 = DYMsg(self, @selector(appliedExtraTableTop));

label_0x05de58: ;
    goto label_0x05def8;

label_0x05de64: ;
    goto label_0x05def8;

label_0x05de70: ;
    r192 = DYMsg(r112, @selector(view));
    r193 = DYMsg(r192, @selector(bounds));
    if (d14 <= 1) goto label_0x05def8;

label_0x05dea4: ;
    r194 = DYMsg(r112, @selector(view));
    r195 = DYMsg(r194, @selector(bounds));
    r196 = DYMsg(self, @selector(setFullBleedFrame:forView:), r113, v3);
    goto label_0x05def8;

label_0x05ded4: ;
    r197 = DYMsg(r113, @selector(frame));
    r198 = DYMsg(self, @selector(setNativeNavTopOffset:), v2);
    r199 = DYMsg(r113, @selector(frame));
    r200 = DYMsg(self, @selector(setFullBleedFrame:forView:), r113, v3);

label_0x05def8: ;
    r201 = DYMsg(self, @selector(resolvedInputVC));
    r202 = DYMsg(r201, @selector(viewIfLoaded));
    if (!r202) goto label_0x05df90;
    r203 = DYMsg(r202, @selector(window));
    r204 = DYMsg(r3, @selector(window));
    if (r203 != r204) goto label_0x05df90;
    r205 = DYMsg(r202, @selector(superview));
    r206 = DYMsg(r202, @selector(frame));
    r207 = DYMsg(r205, @selector(convertPoint:toView:), r3, v3);
    if (d12 > (d11 + -210)) goto label_0x05e17c;

label_0x05df90: ;
    r208 = DYMsg(r112, @selector(view));
    r209 = DYMsg(r208, @selector(superview));
    r210 = DYMsg(r112, @selector(view));
    if (r209 == r3) goto label_0x05e024;
    r211 = DYMsg(r210, @selector(superview));
    if (!r211) goto label_0x05e030;
    r212 = DYMsg(r112, @selector(view));
    r213 = DYMsg(r212, @selector(superview));
    r214 = DYMsg(r213, @selector(superview));
    if (r214 == r3) goto label_0x05e038;
    goto label_0x05e06c;

label_0x05e024: ;
    goto label_0x05e080;

label_0x05e030: ;
    goto label_0x05e07c;

label_0x05e038: ;
    r215 = DYMsg(r112, @selector(view));
    r216 = DYMsg(r215, @selector(superview));

label_0x05e06c: ;

label_0x05e07c: ;
    if (!r216) goto label_0x05e0e4;
    r217 = DYMsg(r216, @selector(frame));
    r218 = DYCallSDK(CGRectGetMaxY, r217);
    if ((d11 - d0) <= 20) goto label_0x05e0ec;
    if ((d11 - d0) <= 220) goto label_0x05e0ec;
    r219 = DYMsg(self, @selector(didShowChat));
    if (!r219) goto label_0x05e190;
    if (0) goto label_0x05e194;
    r220 = hook_or_fn_0x072d64(r113, r3);
    goto label_0x05e194;

label_0x05e0e4: ;
    goto label_0x05e104;

label_0x05e0ec: ;
    if (d14 <= 4) goto label_0x05e10c;
    r221 = DYMsg(self, @selector(setNativeTableBottomGap:), v2);

label_0x05e104: ;
    goto label_0x05e40c;
    r222 = DYMsg(self, @selector(foldedDockTopInChatView:), r3);
    if (!r202) goto label_0x05e2d0;
    if (d14 <= 10) goto label_0x05e2d0;
    r223 = DYMsg(r202, @selector(window));
    r224 = DYMsg(r3, @selector(window));
    if (r223 == r224) goto label_0x05e260;
    goto label_0x05e2d0;

label_0x05e17c: ;
    r225 = DYMsg(self, @selector(setNativeTableBottomGap:), v2);
    goto label_0x05e410;

label_0x05e190: ;
    r226 = DYMsg(self, @selector(setNativeTableBottomGap:), v2);
    r227 = DYMsg(r224, @selector(frame));
    r228 = DYMsg(self, @selector(setFullBleedFrame:forView:), r224, v3);
    r229 = DYMsg(r112, @selector(view));
    if (r224 == r229) goto label_0x05e200;
    r230 = DYMsg(r224, @selector(bounds));
    r231 = DYMsg(r112, @selector(view));
    r232 = DYMsg(self, @selector(setFullBleedFrame:forView:), r231, v3);

label_0x05e200: ;
    r233 = DYMsg(r113, @selector(superview));
    r234 = DYMsg(r112, @selector(view));
    if (r233 != r234) goto label_0x05e254;
    r235 = DYMsg(r112, @selector(view));
    r236 = DYMsg(r235, @selector(bounds));
    r237 = DYMsg(self, @selector(setFullBleedFrame:forView:), r113, v3);

label_0x05e254: ;
    goto label_0x05e40c;
    r238 = DYMsg(0, @selector(isHidden));
    if ((r238 & 1)) goto label_0x05e2d0;
    r239 = DYMsg(r202, @selector(superview));
    r240 = DYMsg(r202, @selector(frame));
    r241 = DYMsg(r239, @selector(convertPoint:toView:), r3, v3);

label_0x05e2d0: ;
    r242 = DYMsg(self, @selector(quickActionBar));
    if (!r242) goto label_0x05e368;
    r243 = DYMsg(self, @selector(quickActionBar));
    r244 = DYMsg(r243, @selector(window));
    r245 = DYMsg(r3, @selector(window));
    if (r244 == r245) goto label_0x05e334;
    goto label_0x05e360;

label_0x05e334: ;
    r246 = DYMsg(self, @selector(quickActionBar));
    r247 = DYMsg(r246, @selector(isHidden));
    if (!(r247 & 1)) goto label_0x05e5ec;

label_0x05e360: ;

label_0x05e368: ;
    r248 = DYMsg(self, @selector(nativeTableBottomGap));
    r249 = DYMsg(r113, @selector(superview));
    r250 = DYMsg(r112, @selector(view));
    if (r249 == r250) goto label_0x05e3a8;
    goto label_0x05e400;
    r251 = DYMsg(r113, @selector(frame));
    r252 = DYCallSDK(CGRectGetHeight, r251);
    r253 = DYMsg(r112, @selector(view));
    r254 = DYMsg(r253, @selector(bounds));
    r255 = DYCallSDK(CGRectGetHeight, r254);
    if (d12 <= 1) goto label_0x05e404;
    r256 = DYMsg(r112, @selector(view));
    r257 = DYMsg(r256, @selector(bounds));
    r258 = DYMsg(self, @selector(setFullBleedFrame:forView:), r113, v3);

label_0x05e404: ;

label_0x05e414: ;
    r259 = DYMsg(self, @selector(appliedExtraTableTop));
    r260 = DYMsg(self, @selector(appliedExtraTableBottom));
    if (d15 <= 0.5) goto label_0x05e5d8;
    r261 = DYMsg(self, @selector(didShowChat));
    if (!r261) goto label_0x05e468;
    if (d14) goto label_0x05e468;
    r262 = hook_or_fn_0x072d64(r113, r3);

label_0x05e468: ;
    r263 = DYMsg(r113, @selector(contentInset));
    r264 = DYMsg(self, @selector(resolvedInputVC));
    r265 = DYCallSDK(objc_getAssociatedObject, r264, g_data_0x88b1b8);
    if (d15 <= 0.5) goto label_0x05e53c;
    r266 = DYMsg(r265, @selector(hasAppliedTailTopInset));
    if (!r266) goto label_0x05e53c;
    r267 = DYMsg(r265, @selector(spacingTable));
    if (r267 == r113) goto label_0x05e4f0;
    goto label_0x05e53c;

label_0x05e4f0: ;
    r268 = DYMsg(r265, @selector(appliedTailTopInset));
    if (d1 > 0.5) goto label_0x05e53c;
    r269 = DYMsg(r265, @selector(nativeTailTopInset));
    r270 = DYMsg(r265, @selector(setNativeTailTopInset:), v2);
    r271 = DYMsg(r265, @selector(setAppliedTailTopInset:), v2);

label_0x05e53c: ;
    r272 = DYMsg(r113, @selector(setContentInset:), v2);
    r273 = DYMsg(r113, @selector(verticalScrollIndicatorInsets));
    r274 = DYMsg(r113, @selector(setVerticalScrollIndicatorInsets:), v2);
    r275 = DYMsg(self, @selector(setAppliedExtraTableTop:), v2);
    r276 = DYMsg(self, @selector(setAppliedExtraTableBottom:), v2);

label_0x05e5d8: ;
    if (!r262) goto label_0x05e5e4;
    r277 = (r262[0x10])(r262);
    goto label_0x05d9ac;

label_0x05e5ec: ;
    r278 = DYMsg(r253[0xd70], @selector(shared));
    r279 = DYMsg(r278, @selector(chatHideQuickActionBar));
    if ((r279 & 1)) goto label_0x05e368;
    r280 = DYMsg(self, @selector(quickActionBar));
    r281 = DYMsg(self, @selector(quickActionBar));
    r282 = DYMsg(r281, @selector(bounds));
    r283 = DYMsg(r280, @selector(convertRect:toView:), r3, v3);
    goto label_0x05e368;

label_0x05e694: ;

label_0x05e698: ;
    r284 = DYMsg(r112, @selector(view));
    r285 = DYMsg(r284, @selector(superview));
    r286 = DYMsg(self, @selector(enableFullBleedForView:), r285);
    r287 = DYMsg(r285, @selector(frame));
    r288 = DYMsg(self, @selector(setNativeNavTopOffset:), r285);
    r289 = DYMsg(r285, @selector(frame));
    r290 = DYMsg(self, @selector(setFullBleedFrame:forView:), r285, v3);
    r291 = DYMsg(r285, @selector(bounds));
    r292 = DYMsg(r112, @selector(view));
    r293 = DYMsg(self, @selector(setFullBleedFrame:forView:), r292, v3);
    r294 = DYMsg(r113, @selector(superview));
    r295 = DYMsg(r112, @selector(view));
    if (r294 != r295) goto label_0x05e760;
    r296 = DYMsg(r112, @selector(view));
    r297 = DYMsg(r296, @selector(bounds));
    r298 = DYMsg(self, @selector(setFullBleedFrame:forView:), r113, v3);

label_0x05e760: ;
    goto label_0x05dd50;

label_0x05d12c: ;
label_0x05d2b8: ;
label_0x05d410: ;
label_0x05d4d4: ;
label_0x05d680: ;
label_0x05d738: ;
label_0x05d744: ;
label_0x05d7c8: ;
label_0x05d7cc: ;
label_0x05d824: ;
label_0x05d894: ;
label_0x05da3c: ;
label_0x05dae8: ;
label_0x05db20: ;
label_0x05dcd8: ;
label_0x05dd78: ;
label_0x05dda4: ;
label_0x05de1c: ;
label_0x05ded8: ;
label_0x05e080: ;
label_0x05e10c: ;
label_0x05e194: ;
label_0x05e260: ;
label_0x05e3a8: ;
label_0x05e400: ;
label_0x05e40c: ;
label_0x05e410: ;
label_0x05e5e4: ;
    return;
}

// [0x05e768..0x05ee4c]
- (void)syncTimelineAxis {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93;
    DYVal local_0x18;
    DYVal stack_chk_guard, v2, v22, v3, v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(baseVC));
    r2 = DYMsg(r1, @selector(viewIfLoaded));
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = hook_or_fn_0x06fc8c(r3, v30);
    if (!r4) goto label_0x05e7e8;
    r5 = DYMsg(r3, @selector(chatStyle));
    if (r5) goto label_0x05e7e8;
    r6 = DYMsg(r3, @selector(chatShowTimelineAxisLine));
    if (!r6) goto label_0x05e7e8;
    r7 = DYMsg(self, @selector(isMultiselectMode));
    goto label_0x05e7ec;

label_0x05e7e8: ;

label_0x05e7ec: ;
    r8 = DYMsg(self, @selector(timelineAxisLine));
    r9 = DYMsg(r8, @selector(setHidden:), v22);
    if ((v22 & 1)) goto label_0x05ee30;
    if (!r2) goto label_0x05ee30;
    r10 = DYMsg(self, @selector(resolvedMessageListVC));
    r11 = DYMsg(r10, @selector(viewIfLoaded));
    r12 = DYMsg(self, @selector(resolvedTableView));
    r13 = DYMsg(r3, @selector(chatGlassEnabled));
    if (!r13) goto label_0x05e920;
    if (!((r11 == 0) ? DYVal(r2 ) : DYVal(r11))) goto label_0x05e938;

label_0x05e860: ;
    r14 = DYMsg(self, @selector(timelineAxisLine));
    if (r14) goto label_0x05e8e8;
    r15 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r16 = DYMsg(self, @selector(setTimelineAxisLine:), r15);
    r17 = DYMsg(self, @selector(timelineAxisLine));
    r18 = DYMsg(r17, @selector(setTag:), 0xf0427);
    r19 = DYMsg(self, @selector(timelineAxisLine));
    r20 = DYMsg(r19, @selector(setUserInteractionEnabled:), 0);
    r21 = DYMsg(self, @selector(timelineAxisLine));
    r22 = DYMsg(r21, @selector(setAccessibilityElementsHidden:), 1);

label_0x05e8e8: ;
    r23 = DYMsg(self, @selector(timelineAxisLine));
    r24 = DYMsg(r23, @selector(superview));
    if (r24 == ((r11 == 0) ? DYVal(r2 ) : DYVal(r11))) goto label_0x05e944;
    goto label_0x05e99c;

label_0x05e920: ;
    r25 = DYMsg(r12, @selector(superview));
    if (r25) goto label_0x05e860;
    goto label_0x05ee2c;

label_0x05e944: ;
    r26 = DYMsg(self, @selector(timelineAxisLine));
    r27 = DYMsg(r26, @selector(layer));
    r28 = DYMsg(r27, @selector(zPosition));
    r29 = DYMsg(r3, @selector(chatGlassEnabled));
    if (d8 == d9) goto label_0x05ea1c;
    r30 = DYMsg(r3, @selector(chatGlassEnabled));
    if ((r30 & 1)) goto label_0x05e9c0;
    r31 = DYMsg(r12, @selector(superview));
    if (r31 == r25) goto label_0x05eb40;

label_0x05e9c0: ;
    r32 = DYMsg(self, @selector(timelineAxisLine));
    r33 = DYMsg(r25, @selector(insertSubview:atIndex:), r32, 0);
    r34 = DYMsg(r3, @selector(chatGlassEnabled));
    r35 = DYMsg(self, @selector(timelineAxisLine));
    r36 = DYMsg(r35, @selector(layer));
    r37 = DYMsg(r36, @selector(setZPosition:), r32);

label_0x05ea1c: ;
    r38 = DYMsg(self, @selector(effectiveLightBackdrop));
    r39 = DYMsg(self, @selector(effectiveLightBackdrop));
    r40 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r41 = DYMsg(self, @selector(timelineAxisLine));
    r42 = DYMsg(r41, @selector(setBackgroundColor:), r40);
    r43 = DYMsg(r3, @selector(chatGlassEnabled));
    if (!r43) goto label_0x05eab0;
    r44 = DYMsg(r2, @selector(safeAreaInsets));
    r45 = DYMsg(r2, @selector(convertPoint:toView:), r25, v3);
    goto label_0x05eac4;
    r46 = DYMsg(r12, @selector(bounds));
    r47 = DYMsg(r12, @selector(convertRect:toView:), r25, v3);
    r48 = DYCallSDK(CGRectGetMinY, r47, r25);
    r49 = DYMsg(r25, @selector(bounds));
    r50 = DYMsg(self, @selector(resolvedInputVC));
    if (!r50) goto label_0x05ebfc;
    r51 = DYMsg(r50, @selector(isViewLoaded));
    if (!r51) goto label_0x05ebfc;
    r52 = DYMsg(r50, @selector(view));
    r53 = DYMsg(r52, @selector(window));
    r54 = DYMsg(r25, @selector(window));
    if (r53 == r54) goto label_0x05eb60;
    goto label_0x05ebf8;

label_0x05eb40: ;
    r55 = DYMsg(self, @selector(timelineAxisLine));
    r56 = DYMsg(r25, @selector(insertSubview:aboveSubview:), r55, r12);
    goto label_0x05e9d8;

label_0x05eb60: ;
    r57 = DYMsg(r55, @selector(view));
    r58 = DYMsg(r57, @selector(superview));
    r59 = DYMsg(r55, @selector(view));
    r60 = DYMsg(r59, @selector(frame));
    r61 = DYMsg(r58, @selector(convertPoint:toView:), r25, v3);
    if (d9 <= (d8 + 40)) goto label_0x05ebf0;
    r62 = DYMsg(r25, @selector(bounds));
    if (d9 <= d3) goto label_0x05ebfc;
    goto label_0x05ebfc;

label_0x05ebf0: ;

label_0x05ebf8: ;

label_0x05ebfc: ;
    r63 = DYMsg(r3, @selector(chatTimelineSide));
    if (r63 != 1) goto label_0x05ec30;
    r64 = DYMsg(r25, @selector(bounds));
    goto label_0x05ec34;

label_0x05ec34: ;
    r65 = DYMsg(self, @selector(timelineAxisLine));
    r66 = DYMsg(r65, @selector(setFrame:), CGRectMake(d0, d1, 1, d3));
    r67 = DYMsg(self, @selector(timelineAxisLine));
    r68 = DYCallSDK(objc_getAssociatedObject, r67, g_data_0x88a278);
    if (r68) goto label_0x05ede8;
    r69 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    r70 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r71 = DYMsg(r70, @selector(CGColor));
    r72 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r73 = DYMsg(r72, @selector(CGColor));
    r74 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r75 = DYMsg(r74, @selector(CGColor));
    r76 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r77 = DYMsg(r76, @selector(CGColor));
    r78 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x18, 4);
    r79 = DYMsg(r69, @selector(setColors:), r78);
    r80 = DYMsg(r69, @selector(setLocations:), @[@(0.0), @(0.1), @(0.88), @(1.0)]);
    r81 = DYMsg(r69, @selector(setStartPoint:), @[@(0.0), @(0.1), @(0.88), @(1.0)]);
    r82 = DYMsg(r69, @selector(setEndPoint:), @[@(0.0), @(0.1), @(0.88), @(1.0)]);
    r83 = DYMsg(self, @selector(timelineAxisLine));
    r84 = DYMsg(r83, @selector(layer));
    r85 = DYMsg(r84, @selector(setMask:), r69);
    r86 = DYMsg(self, @selector(timelineAxisLine));
    r87 = DYCallSDK(objc_setAssociatedObject, r86, g_data_0x88a278, r69, 1);
    r88 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r89 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r90 = DYMsg(self, @selector(timelineAxisLine));
    r91 = DYMsg(r90, @selector(bounds));
    r92 = DYMsg(r69, @selector(setFrame:), CGRectMake(0.5, 1, 1, d3));
    r93 = DYMsg(objc_getClass("CATransaction"), @selector(commit));

label_0x05ee2c: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x05ee48;
    return;

label_0x05ee48: ;

label_0x05e938: ;
label_0x05e99c: ;
label_0x05e9d8: ;
label_0x05eab0: ;
label_0x05eac4: ;
label_0x05ec30: ;
label_0x05ede8: ;
label_0x05ee30: ;
    return;
}

// [0x05ee4c..0x05f2b4]
- (void)syncBackdropAndContrast {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59;
    DYVal v0, v2, v3, v4, v5;
    double d8 = 0.0;
    r1 = DYMsg(self, @selector(baseVC));
    if (!r1) goto label_0x05f278;
    r2 = DYMsg(r1, @selector(isViewLoaded));
    if (!r2) goto label_0x05f278;
    r3 = DYMsg(self, @selector(bgComponent));
    if (r3) goto label_0x05eee4;
    r4 = DYMsg(self, @selector(resolvedMessageListVC));
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r4, @[@"backgroundService"]);
    if (!r5) goto label_0x05efc0;
    r6 = DYMsg(self, @selector(setBgComponent:), r5);

label_0x05eee4: ;
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r5, @[@"currentInfo"]);
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r7, @[@"hasBackgroundImage"], 0);
    r9 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r7, @[@"backgroundImageIsBright"], 0);
    r10 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r5, @[@"backgroundImgView"]);
    r11 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11, r5, @[@"backgroundImgView"]);
    if (!(r12 & 1)) goto label_0x05efac;
    r13 = DYMsg(r10, @selector(image));
    if (!r13) goto label_0x05efb0;
    r14 = DYMsg(r10, @selector(image));
    r15 = DYMsg(r10, @selector(isHidden));
    if ((r15 & 1)) goto label_0x05efb0;
    r16 = DYMsg(r10, @selector(alpha));
    goto label_0x05efb0;

label_0x05efac: ;
    if (!0) goto label_0x05efc8;
    goto label_0x05f020;

label_0x05efc8: ;
    r17 = DYMsg(r1, @selector(view));
    r18 = DYMsg(self, @selector(findNativeChatBackgroundImageViewIn:depth:), r17, 6);
    if (!r18) goto label_0x05f018;
    r19 = DYMsg(r18, @selector(image));
    if (!r19) goto label_0x05f014;
    r20 = DYMsg(r18, @selector(isHidden));
    if (!r20) goto label_0x05f284;

label_0x05f018: ;

label_0x05f020: ;
    r21 = DYMsg(self, @selector(setHasNativeSingleChatBg:), 0);
    if (!0) goto label_0x05f080;
    r22 = DYMsg(self, @selector(backgroundView));
    r23 = DYMsg(r22, @selector(setHidden:), 1);
    if (!0) goto label_0x05f180;
    r24 = hook_or_fn_0x13f624(0, 0, 1);
    r25 = DYMsg(self, @selector(setEffectiveLuminance:), 1);
    r26 = DYMsg(self, @selector(setEffectiveLightBackdrop:), (d8 >= 0.58));
    goto label_0x05f1a4;

label_0x05f080: ;
    r27 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r28 = DYMsg(r27, @selector(chatGlassEnabled));
    r29 = DYMsg(self, @selector(backgroundView));
    r30 = DYMsg(r29, @selector(setHidden:), v2);
    r31 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r32 = DYMsg(r31, @selector(chatGlassEnabled));
    if (!r32) goto label_0x05f0f4;
    r33 = DYMsg(self, @selector(backgroundView));
    r34 = DYMsg(r33, @selector(isLightBackdrop));
    goto label_0x05f120;

label_0x05f0f4: ;
    r35 = DYMsg(r1, @selector(view));
    r36 = DYMsg(r35, @selector(traitCollection));
    r37 = DYMsg(r36, @selector(userInterfaceStyle));

label_0x05f120: ;
    r38 = DYMsg(self, @selector(setEffectiveLightBackdrop:), v2);
    if (!(r32 & 1)) goto label_0x05f14c;
    r39 = DYMsg(self, @selector(backgroundView));
    r40 = DYMsg(r39, @selector(bodyLuminance));
    goto label_0x05f16c;
    r41 = DYMsg(self, @selector(effectiveLightBackdrop));

label_0x05f16c: ;
    r42 = DYMsg(self, @selector(setEffectiveLuminance:), v2);
    if (!r32) goto label_0x05f1a4;
    goto label_0x05f1a4;
    r43 = DYMsg(self, @selector(setEffectiveLightBackdrop:), r32);
    r44 = DYMsg(self, @selector(setEffectiveLuminance:), r32);
    r45 = DYMsg(self, @selector(effectiveLightBackdrop));
    r46 = DYMsg(self, @selector(editorialNavBar));
    r47 = DYMsg(self, @selector(effectiveLuminance));
    r48 = DYMsg(r46, @selector(setLightBackdrop:backdropLuminance:), r45, v3);
    r49 = DYMsg(self, @selector(groupTabsBar));
    r50 = hook_or_fn_0x073c34(r49, r45, r45);
    if (!r45) goto label_0x05f224;
    r51 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r45, v3, v4, v5);
    goto label_0x05f238;

label_0x05f224: ;
    r52 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r53 = DYMsg(self, @selector(timelineAxisLine));
    r54 = DYMsg(r53, @selector(setBackgroundColor:), r52);
    r55 = DYMsg(self, @selector(topFadeView));
    r56 = DYMsg(r55, @selector(setHidden:), 1);
    r57 = DYMsg(r1, @selector(setNeedsStatusBarAppearanceUpdate));

label_0x05f278: ;
    return;
    r58 = DYMsg(r33, @selector(alpha));
    if (d8 <= 0.05) goto label_0x05f018;
    r59 = DYMsg(r33, @selector(image));
    goto label_0x05f01c;

label_0x05efb0: ;
label_0x05efc0: ;
label_0x05f014: ;
label_0x05f01c: ;
label_0x05f14c: ;
label_0x05f180: ;
label_0x05f1a4: ;
label_0x05f238: ;
label_0x05f284: ;
    return;
}

// [0x05f2b4..0x0600bc]
- (void)syncHeaderData {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151;
    DYVal local_0x130, local_0x170, local_0x180, local_0x200, local_0x210, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v10, v29, v8, v9, w8;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(editorialNavBar));
    if (!r1) goto label_0x060030;
    r2 = DYMsg(self, @selector(baseVC));
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"conversation"]);
    if (!r3) goto label_0x05f330;
    goto label_0x05f36c;

label_0x05f330: ;
    r4 = DYMsg(self, @selector(resolvedMessageListVC));
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r4, @[@"conversation"]);
    r6 = DYMsg(self, @selector(titleNameComponent));
    if (!r6) goto label_0x05f3e0;
    r7 = DYMsg(self, @selector(titleNameComponent));
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r7, @[@"titleLabel"]);
    r9 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9, r7, @[@"titleLabel"]);
    if (!(r10 & 1)) goto label_0x05f3e8;
    r11 = DYMsg(r8, @selector(text));
    goto label_0x05f3ec;

label_0x05f3e0: ;
    goto label_0x05f3f0;

label_0x05f3e8: ;
    r12 = DYMsg(0, @selector(length));
    if (r12) goto label_0x05f420;
    if (!r5) goto label_0x05f420;
    r13 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r5, @[@"name", @"alias", @"liveCustomServiceConName"]);

label_0x05f420: ;
    r14 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r5, @[@"peerUser"]);
    r15 = DYMsg(r13, @selector(length));
    if (r15) goto label_0x05f470;
    if (!r14) goto label_0x05f470;
    r16 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r14, @[@"alias", @"nickname", @"name"]);

label_0x05f470: ;
    r17 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r5, @[@"peerUserID"]);
    r18 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r5, @[@"type"], 0);
    r19 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r5, @[@"participantsCount", @"participantCount", @"memberCount"], 0);
    r20 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r5, @[@"groupOwner"]);
    r21 = DYMsg(r17, @selector(length));
    if (!r21) goto label_0x05f4ec;
    goto label_0x05f518;

label_0x05f4ec: ;
    if (0 <= 2) goto label_0x05f4fc;
    goto label_0x05f518;

label_0x05f4fc: ;
    if (r18 == 3) goto label_0x05f518;
    if (r18 == 0x64) goto label_0x05f518;

label_0x05f518: ;
    r22 = DYMsg(self, @selector(setIsGroupChat:), (r20 != 0));
    r23 = DYMsg(r16, @selector(length));
    if (!r23) goto label_0x05f538;
    r24 = DYMsg(self, @selector(setCachedPeerTitle:), r16);

label_0x05f538: ;
    if (!r5) goto label_0x05f634;
    r25 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r5, @[@"identifier", @"conversationID", @"conversationId", @"sessionID"]);
    r26 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r27 = DYMsg(r25, @selector(length));
    if (!r27) goto label_0x05f5a8;
    r28 = DYMsg(r26, @selector(lastVisitedChatSessionID));
    r29 = DYMsg(r28, @selector(isEqualToString:), r25);
    if ((r29 & 1)) goto label_0x05f5a8;
    r30 = DYMsg(r26, @selector(setLastVisitedChatSessionID:), r25);
    r31 = DYMsg(r17, @selector(length));
    if (!r31) goto label_0x05f5e0;
    r32 = DYMsg(r26, @selector(lastVisitedChatPeerUID));
    r33 = DYMsg(r32, @selector(isEqualToString:), r17);
    if ((r33 & 1)) goto label_0x05f5e0;
    r34 = DYMsg(r26, @selector(setLastVisitedChatPeerUID:), r17);
    r35 = DYMsg(r16, @selector(length));
    if (!r35) goto label_0x05f60c;
    r36 = DYMsg(r26, @selector(lastVisitedChatTitle));
    r37 = DYMsg(r36, @selector(isEqualToString:), r16);
    if ((r37 & 1)) goto label_0x05f60c;
    r38 = DYMsg(r26, @selector(setLastVisitedChatTitle:), r16);

label_0x05f60c: ;
    r39 = DYMsg(r26, @selector(setLastVisitedChatConvType:), (((r20 != 0) == 0) ? 1 : (1 + 1)));

label_0x05f634: ;
    if (!((r20 != 0) & 1)) goto label_0x05f650;
    goto label_0x05f990;

label_0x05f650: ;
    r40 = DYMsg(self, @selector(consecutiveComponent));
    if (!r40) goto label_0x05f7cc;
    r41 = DYMsg(self, @selector(consecutiveComponent));
    r42 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r41, @[@"consecutiveChatModel"]);
    r43 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r42, @[@"chatDays", @"days"], 0);
    r44 = DYMsg(self, @selector(consecutiveComponent));
    r45 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r44, @[@"naviBarTitleCustomView"]);
    r46 = DYMsg(objc_getClass("UIView"), @selector(class));
    r47 = DYCallSDK(objc_opt_isKindOfClass, r45, r46, r44, @[@"naviBarTitleCustomView"]);
    if (!(r47 & 1)) goto label_0x05f7d8;
    r48 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r45);
    r49 = DYMsg(r48, @selector(count));
    if (0 >= r49) goto label_0x05f7ec;
    r50 = DYMsg(r48, @selector(objectAtIndexedSubscript:), 0);
    r51 = DYMsg(r50, @selector(class));
    r52 = DYCallSDK(NSStringFromClass, r51, r46, 0, @[@"naviBarTitleCustomView"]);
    r53 = DYMsg(r52, @selector(isEqualToString:), @"AWEIMStreakFlameView");
    if (r53) goto label_0x05f7e0;
    r54 = DYMsg(r50, @selector(subviews));
    r55 = DYMsg(r54, @selector(countByEnumeratingWithState:objects:count:), &local_0x130, (v29 - 0xf0), 16);
    if (!r55) goto label_0x05f7bc;

label_0x05f784: ;

label_0x05f788: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x05f798;
    r56 = DYCallSDK(objc_enumerationMutation, r54);

label_0x05f798: ;
    r57 = DYMsg(r48, @selector(addObject:), v8[0]);
    if ((0 + 1) < r55) goto label_0x05f788;
    r58 = DYMsg(r54, @selector(countByEnumeratingWithState:objects:count:), &local_0x130, (v29 - 0xf0), 16);
    if (r58) goto label_0x05f784;

label_0x05f7bc: ;
    goto label_0x05f718;

label_0x05f7cc: ;
    goto label_0x05f920;

label_0x05f7d8: ;
    goto label_0x05f914;
    r59 = DYMsg(self, @selector(setNativeStreakFlameView:), r50);

label_0x05f7ec: ;
    if (r43 > 0) goto label_0x05f804;
    r60 = hook_or_fn_0x073b2c(r45, 4);

label_0x05f804: ;
    r61 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r45);
    r62 = DYMsg(r61, @selector(count));
    if (0 >= r62) goto label_0x05f900;
    r63 = DYMsg(r61, @selector(objectAtIndexedSubscript:), 0);
    r64 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r65 = DYCallSDK(objc_opt_isKindOfClass, r63, r64, 0);
    if (!(r65 & 1)) goto label_0x05f890;
    r66 = DYMsg(r63, @selector(image));
    if (!r66) goto label_0x05f88c;
    r67 = DYMsg(r66, @selector(size));
    if (d0 < 8) goto label_0x05f88c;
    r68 = DYMsg(r66, @selector(size));
    if (d0 <= 40) goto label_0x0600a8;
    r69 = DYMsg(r63, @selector(subviews));
    r70 = DYMsg(r69, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x210, 16);
    if (!r70) goto label_0x05f8f0;

label_0x05f8bc: ;
    if ((*DYVal(v8)) == ((*DYVal(0x4044000000000000)))) goto label_0x05f8cc;
    r71 = DYCallSDK(objc_enumerationMutation, r69);

label_0x05f8cc: ;
    r72 = DYMsg(r61, @selector(addObject:), v8[0]);
    if ((0 + 1) < r70) goto label_0x05f8c0;
    r73 = DYMsg(r69, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x210, 16);
    if (r73) goto label_0x05f8bc;

label_0x05f8f0: ;
    goto label_0x05f824;

label_0x05f900: ;

label_0x05f920: ;
    if (v8 > 0) goto label_0x05f950;
    if (!r5) goto label_0x05f950;
    r74 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r5, @[@"consecutiveChatDays", @"streakDays"], 0);
    if (r74 <= 0) goto label_0x05f958;
    goto label_0x05f990;

label_0x05f950: ;
    goto label_0x05f990;

label_0x05f958: ;
    r75 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r5, @[@"consecutiveChatInfo", @"streakInfo"]);
    r76 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r75, @[@"chatDays", @"consecutiveChatDays", @"days", @"count"], 0);

label_0x05f990: ;
    r77 = DYMsg(self, @selector(backComponent));
    if (!r77) goto label_0x05f9f8;
    r78 = DYMsg(self, @selector(backComponent));
    r79 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r78, @[@"backAndUnreadCountViewIfLoaded", @"backAndUnreadCountView"]);
    r80 = DYMsg(objc_getClass("UIView"), @selector(class));
    r81 = DYCallSDK(objc_opt_isKindOfClass, r79, r80, r78, @[@"backAndUnreadCountViewIfLoaded", @"backAndUnreadCountView"]);
    if (!(r81 & 1)) goto label_0x05fa00;
    r82 = hook_or_fn_0x073b2c(r79, 4, r78, @[@"backAndUnreadCountViewIfLoaded", @"backAndUnreadCountView"]);
    goto label_0x05fa04;

label_0x05f9f8: ;
    goto label_0x05fa08;

label_0x05fa00: ;

label_0x05fa08: ;
    r83 = DYMsg(self, @selector(titleAvatarComponent));
    if (!r83) goto label_0x05fa7c;
    r84 = DYMsg(self, @selector(titleAvatarComponent));
    r85 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r84, @[@"avatarImageView"]);
    r86 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r87 = DYCallSDK(objc_opt_isKindOfClass, r85, r86, r84, @[@"avatarImageView"]);
    if (!(r87 & 1)) goto label_0x05fa8c;
    r88 = DYMsg(r85, @selector(image));
    goto label_0x05fa90;

label_0x05fa7c: ;
    goto label_0x05fb28;

label_0x05fa8c: ;
    r89 = DYMsg(self, @selector(titleAvatarComponent));
    r90 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r89, @[@"onlineDotView", @"onlineView"]);
    r91 = DYMsg(objc_getClass("UIView"), @selector(class));
    r92 = DYCallSDK(objc_opt_isKindOfClass, r90, r91, r89, @[@"onlineDotView", @"onlineView"]);
    if (!(r92 & 1)) goto label_0x05fb08;
    r93 = DYMsg(r90, @selector(isHidden));
    if ((r93 & 1)) goto label_0x05fb14;
    r94 = DYMsg(r90, @selector(alpha));
    if (d0 <= 0.05) goto label_0x05fb14;
    r95 = DYMsg(r90, @selector(bounds));
    r96 = DYCallSDK(CGRectGetWidth, r95, r91, r89, @[@"onlineDotView", @"onlineView"]);
    goto label_0x05fb18;

label_0x05fb08: ;
    goto label_0x05fb1c;

label_0x05fb14: ;

label_0x05fb28: ;
    r97 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r5, @[@"avatar"]);
    r98 = hook_or_fn_0x0708f8(r97, r5, @[@"avatar"]);
    if (!r98) goto label_0x05fb68;
    goto label_0x05fba4;

label_0x05fb68: ;
    r99 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r14, @[@"avatarThumb", @"avatarMedium", @"avatarURLModel", @"avatarURL"]);
    r100 = hook_or_fn_0x0708f8(r99, r14, @[@"avatarThumb", @"avatarMedium", @"avatarURLModel", @"avatarURL"]);

label_0x05fba4: ;
    if ((((r19 >= 1) ? w8 : (0 + 1)) & 1)) goto label_0x05fbe8;
    r101 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld 位成员");
    goto label_0x05fc00;

label_0x05fbe8: ;

label_0x05fc00: ;
    r102 = DYMsg(self, @selector(voipComponent));
    if (!r102) goto label_0x05fc84;
    r103 = DYMsg(self, @selector(voipComponent));
    r104 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r103, @[@"voipEntranceView", @"naviBarView"]);
    r105 = DYMsg(self, @selector(voipComponent));
    r106 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r105, @[@"p_isEntranceShowing"], 0);
    if (!(r106 & 1)) goto label_0x05fc8c;

label_0x05fc78: ;
    goto label_0x05fcb4;

label_0x05fc84: ;
    goto label_0x05fcb8;
    r107 = DYMsg(objc_getClass("UIView"), @selector(class));
    r108 = DYCallSDK(objc_opt_isKindOfClass, r104, r107);
    if (!(r108 & 1)) goto label_0x05fcb0;
    r109 = DYMsg(r104, @selector(isHidden));
    if ((r109 & 1)) goto label_0x05fcb0;
    r110 = DYMsg(r104, @selector(alpha));
    if (d0 > 0.05) goto label_0x05fc78;

label_0x05fcb0: ;

label_0x05fcb8: ;
    r111 = DYMsg(self, @selector(setCachedPeerAvatarImage:), 0);
    r112 = DYMsg(r100, @selector(length));
    if (!r112) goto label_0x05fcd4;
    r113 = DYMsg(self, @selector(setCachedPeerAvatarURL:), r100);

label_0x05fcd4: ;
    if (((r20 != 0) & 1)) goto label_0x05ff58;
    r114 = DYMsg(self, @selector(nativeStreakFlameView));
    if (!r114) goto label_0x05fd1c;
    r115 = DYMsg(self, @selector(nativeStreakFlameView));
    r116 = DYMsg(r115, @selector(window));
    if (r116) goto label_0x05ff58;

label_0x05fd1c: ;
    r117 = DYMsg(self, @selector(baseVC));
    r118 = DYMsg(r117, @selector(viewIfLoaded));
    if (!r118) goto label_0x05ff54;
    r119 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x200, 2);
    r120 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r119);
    r121 = DYMsg(r120, @selector(count));
    if (!r121) goto label_0x05ff48;
    if (0 > 0x31f) goto label_0x05ff48;
    r122 = DYMsg(r120, @selector(lastObject));
    r123 = DYMsg(r120, @selector(removeLastObject));
    r124 = DYMsg(r122, @selector(objectAtIndexedSubscript:), 0);
    r125 = DYMsg(r122, @selector(objectAtIndexedSubscript:), 1);
    r126 = DYMsg(r125, @selector(integerValue));
    r127 = DYMsg(self, @selector(telegramOverlay));
    if (r124 == r127) goto label_0x05ff14;
    r128 = DYMsg(objc_getClass("UITableView"), @selector(class));
    r129 = DYCallSDK(objc_opt_isKindOfClass, r124, r128, 1, 2);
    if ((r129 & 1)) goto label_0x05ff20;
    r130 = DYMsg(r124, @selector(class));
    r131 = DYCallSDK(NSStringFromClass, r130, r128, 1, 2);
    r132 = DYMsg(r131, @selector(isEqualToString:), @"AWEIMStreakFlameView");
    if (r132) goto label_0x05ff30;
    if (r126 > 8) goto label_0x05ff20;
    r133 = DYMsg(r124, @selector(subviews));
    r134 = DYMsg(r133, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x180, 16);
    if (!r134) goto label_0x05ff18;

label_0x05fe90: ;

label_0x05fe94: ;
    if ((*DYVal(v8)) == objc_getClass("TKKSChatBackingState")) goto label_0x05fea4;
    r135 = DYCallSDK(objc_enumerationMutation, r133);

label_0x05fea4: ;
    r136 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), (r126 + 1));
    r137 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x170, 2);
    r138 = DYMsg(r120, @selector(addObject:), r137);
    if ((0 + 1) < r134) goto label_0x05fe94;
    r139 = DYMsg(r133, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x180, 16);
    if (r139) goto label_0x05fe90;
    goto label_0x05ff18;

label_0x05ff14: ;

label_0x05ff20: ;
    goto label_0x05fda0;

label_0x05ff30: ;
    r140 = DYMsg((0 + 1), @selector(setNativeStreakFlameView:), r139);

label_0x05ff58: ;
    r141 = DYMsg((0 + 1), @selector(telegramOverlay));
    if (!r141) goto label_0x05ff94;
    r142 = DYMsg((0 + 1), @selector(telegramOverlay));
    r143 = DYMsg(r142, @selector(isHidden));
    if (!(r143 & 1)) goto label_0x060044;

label_0x05ff94: ;
    r144 = DYMsg((0 + 1), @selector(telegramOverlay));
    r145 = DYMsg(r144, @selector(restoreStreakView));

label_0x05ffac: ;
    r146 = DYMsg((0 + 1), @selector(editorialNavBar));
    r147 = DYMsg(r146, @selector(updateWithTitle:subtitle:streakDays:streakIcon:unreadCount:avatarImage:avatarURL:isOnline:showCallButton:), ((r16 == 0) ? DYVal(@"聊天" ) : DYVal(r16)), r120, r76, @selector(iconOnlyMode), r143, r137, 0, v9, v10);
    r148 = DYMsg((0 + 1), @selector(polishInputBar));
    if (stack_chk_guard != 0) goto label_0x0600b8;
    return;

label_0x060044: ;
    r149 = DYMsg((0 + 1), @selector(telegramOverlay));
    if (!((r20 != 0) & 1)) goto label_0x060070;
    goto label_0x060084;

label_0x060070: ;
    r150 = DYMsg((0 + 1), @selector(nativeStreakFlameView));
    r151 = DYMsg(r149, @selector(updateWithTitle:avatarImage:avatarURL:showCallButton:streakView:), ((r16 == 0) ? DYVal(@"聊天" ) : DYVal(r16)), r137, r100, 0, r150);
    if (((r20 != 0) & 1)) goto label_0x05ffac;
    goto label_0x05ffac;
    goto label_0x05f904;

label_0x0600b8: ;

label_0x05f36c: ;
label_0x05f3ec: ;
label_0x05f3f0: ;
label_0x05f5a8: ;
label_0x05f5e0: ;
label_0x05f718: ;
label_0x05f7e0: ;
label_0x05f824: ;
label_0x05f88c: ;
label_0x05f890: ;
label_0x05f8c0: ;
label_0x05f904: ;
label_0x05f914: ;
label_0x05fa04: ;
label_0x05fa90: ;
label_0x05fb18: ;
label_0x05fb1c: ;
label_0x05fc8c: ;
label_0x05fcb4: ;
label_0x05fda0: ;
label_0x05ff18: ;
label_0x05ff48: ;
label_0x05ff54: ;
label_0x060030: ;
label_0x060084: ;
label_0x0600a8: ;
    return;
}

// [0x0600bc..0x060214]
- (BOOL)canRecoverFoldedInput:(id)canRecoverFoldedInput inChatView:(id)inChatView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(inChatView, @selector(window));
    if (!r1) goto label_0x0601b0;
    r2 = DYMsg(canRecoverFoldedInput, @selector(isViewLoaded));
    if (!r2) goto label_0x0601b0;
    r3 = DYMsg(canRecoverFoldedInput, @selector(view));
    if (r3 == inChatView) goto label_0x060170;
    r4 = DYMsg(canRecoverFoldedInput, @selector(view));
    r5 = DYMsg(r4, @selector(isDescendantOfView:), inChatView);
    if (!r5) goto label_0x06016c;
    r6 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r7 = DYMsg(r6, @selector(chatGlassEnabled));
    if (!r7) goto label_0x060168;
    r8 = DYMsg(self, @selector(isMultiselectMode));
    if (!(r8 & 1)) goto label_0x06017c;
    goto label_0x0601b8;

label_0x060170: ;
    goto label_0x0601b4;
    r9 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), canRecoverFoldedInput, @[@"textView"]);
    r10 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), canRecoverFoldedInput, @[@"keyboardShowing"], 0);
    if (!(r10 & 1)) goto label_0x0601cc;

label_0x0601b0: ;
    return 0;

label_0x0601cc: ;
    r11 = hook_or_fn_0x07132c(r9);
    r12 = DYMsg(r11, @selector(isFirstResponder));
    if ((r12 & 1)) goto label_0x060170;
    r13 = DYMsg(objc_getClass("UIResponder"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r9, r13);
    if (!(r14 & 1)) goto label_0x06020c;
    r15 = DYMsg(r9, @selector(isFirstResponder));
    goto label_0x060174;

label_0x06020c: ;
    goto label_0x060174;

label_0x060168: ;
label_0x06016c: ;
label_0x060174: ;
label_0x06017c: ;
label_0x0601b4: ;
label_0x0601b8: ;
    return (BOOL)DYVal();
}

// [0x060214..0x0602b8]
- (id)foldedBarViewForInput:(id)foldedBarViewForInput {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), foldedBarViewForInput, @[@"inputBarElementContainer", @"inputBarContainer"]);
    r2 = DYMsg(objc_getClass("UIView"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, foldedBarViewForInput, @[@"inputBarElementContainer", @"inputBarContainer"]);
    if (!(r3 & 1)) goto label_0x060290;
    r4 = DYMsg(foldedBarViewForInput, @selector(view));
    r5 = DYMsg(r1, @selector(isDescendantOfView:), r4);
    if (!(r5 & 1)) goto label_0x06028c;
    r6 = DYMsg(r1, @selector(bounds));
    r7 = DYCallSDK(CGRectIsEmpty, r6, r2, r4, @[@"inputBarElementContainer", @"inputBarContainer"]);
    if ((r7 & 1)) goto label_0x060290;
    goto label_0x0602a4;

label_0x060290: ;
    r8 = DYMsg(foldedBarViewForInput, @selector(view));
    return r8;

label_0x06028c: ;
label_0x0602a4: ;
    return (id)DYVal();
}

// [0x0602b8..0x06060c]
- (double)foldedDockTopInChatView:(id)foldedDockTopInChatView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42;
    DYVal v3, v30;
    double d0 = 0.0, d13 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(resolvedInputVC));
    r2 = DYMsg(self, @selector(canRecoverFoldedInput:inChatView:), r1, foldedDockTopInChatView);
    if (!r2) goto label_0x060320;
    r3 = hook_or_fn_0x0713a4(r1, v30, r1, foldedDockTopInChatView);
    if ((r3 & 1)) goto label_0x060320;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r1, @[@"currentInputType"], -1);
    if (!r4) goto label_0x060350;
    return foldedDockTopInChatView;
    r5 = DYCallSDK(objc_getAssociatedObject, r1, g_data_0x88b1b8, r1, @[@"currentInputType"]);
    r6 = DYMsg(self, @selector(foldedBarViewForInput:), r1);
    r7 = DYMsg(r5, @selector(mainGlass));
    r8 = DYMsg(r7, @selector(isHidden));
    if ((r8 & 1)) goto label_0x0603f8;
    r9 = DYMsg(r7, @selector(window));
    r10 = DYMsg(foldedDockTopInChatView, @selector(window));
    if (r9 == r10) goto label_0x0603c4;
    goto label_0x0603f8;
    r11 = DYMsg(r7, @selector(bounds));
    r12 = DYCallSDK(CGRectGetHeight, r11, g_data_0x88b1b8, r1, @[@"currentInputType"]);
    if (nan <= 1) goto label_0x0603f8;
    r13 = DYMsg(r5, @selector(hasFoldedTail));
    if (!r13) goto label_0x060478;
    goto label_0x0603bc;
    r14 = DYMsg(r7, @selector(bounds));
    r15 = DYMsg(r7, @selector(convertRect:toView:), foldedDockTopInChatView, @[@"currentInputType"]);
    r16 = DYMsg(foldedDockTopInChatView, @selector(bounds));
    r17 = DYCallSDK(CGRectGetMaxY, r16, g_data_0x88b1b8, foldedDockTopInChatView, @[@"currentInputType"]);
    r18 = DYCallSDK(CGRectGetMaxY, r17, g_data_0x88b1b8, foldedDockTopInChatView, @[@"currentInputType"]);
    r19 = DYCallSDK(CGRectGetHeight, r18, g_data_0x88b1b8, foldedDockTopInChatView, @[@"currentInputType"]);
    if (1 > 34) goto label_0x060478;
    r20 = DYCallSDK(CGRectGetHeight, r19, g_data_0x88b1b8, foldedDockTopInChatView, @[@"currentInputType"]);
    if (1 > 180) goto label_0x060478;
    r21 = DYCallSDK(CGRectGetWidth, r20, g_data_0x88b1b8, foldedDockTopInChatView, @[@"currentInputType"]);
    r22 = DYMsg(foldedDockTopInChatView, @selector(bounds));
    r23 = DYCallSDK(CGRectGetWidth, r22, g_data_0x88b1b8, foldedDockTopInChatView, @[@"currentInputType"]);
    if (nan <= (1 * 0.6)) goto label_0x06048c;
    goto label_0x060324;
    r24 = DYCallSDK(CGRectGetMinY, r5, g_data_0x88b1b8, foldedDockTopInChatView, @[@"currentInputType"]);
    r25 = DYMsg(self, @selector(quickActionBar));
    r26 = DYMsg(r25, @selector(window));
    r27 = DYMsg(foldedDockTopInChatView, @selector(window));
    if (r26 != r27) goto label_0x0605fc;
    r28 = DYMsg(r25, @selector(isDescendantOfView:), foldedDockTopInChatView);
    if (!r28) goto label_0x0605fc;
    r29 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r30 = DYMsg(r29, @selector(chatHideQuickActionBar));
    if ((r30 & 1)) goto label_0x060604;
    if (!r25) goto label_0x06054c;

label_0x060514: ;
    if (r25 == foldedDockTopInChatView) goto label_0x06054c;
    r31 = DYMsg(r25, @selector(isHidden));
    if ((r31 & 1)) goto label_0x060600;
    r32 = DYMsg(r25, @selector(alpha));
    if (d0 > d13) goto label_0x060600;
    r33 = DYMsg(r25, @selector(superview));
    if (r33) goto label_0x060514;
    r34 = DYMsg(r25, @selector(bounds));
    r35 = DYMsg(r25, @selector(convertRect:toView:), foldedDockTopInChatView, v3);
    r36 = DYCallSDK(CGRectGetHeight, r35, foldedDockTopInChatView);
    if (d0 > 16) goto label_0x060604;
    r37 = DYCallSDK(CGRectGetWidth, r36, foldedDockTopInChatView);
    if (d0 <= 72) goto label_0x060604;
    r38 = DYCallSDK(CGRectGetMinY, r37, foldedDockTopInChatView);
    if (d0 <= d8) goto label_0x060604;
    r39 = DYCallSDK(CGRectGetMaxY, r38, foldedDockTopInChatView);
    if (d0 <= (d8 + -90)) goto label_0x060604;
    r40 = DYCallSDK(CGRectGetMaxY, r39, foldedDockTopInChatView);
    r41 = DYCallSDK(CGRectGetMaxY, r40, foldedDockTopInChatView);
    if ((d8 + -90) > d0) goto label_0x060604;
    r42 = DYCallSDK(CGRectGetMinY, r41, foldedDockTopInChatView);
    goto label_0x060604;
    goto label_0x06047c;

label_0x060320: ;
label_0x060324: ;
label_0x060350: ;
label_0x0603bc: ;
label_0x0603c4: ;
label_0x0603f8: ;
label_0x060478: ;
label_0x06047c: ;
label_0x06048c: ;
label_0x06054c: ;
label_0x0605fc: ;
label_0x060600: ;
label_0x060604: ;
    return (double)DYVal();
}

// [0x06060c..0x0606a8]
- (double)extraListHeightForNativeBottom:(double)extraListHeightForNativeBottom {
    DYVal r1, r2, r3;
    DYVal v8;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(baseVC));
    r2 = DYMsg(r1, @selector(viewIfLoaded));
    r3 = DYMsg(self, @selector(foldedDockTopInChatView:), r2);
    if (v8 > 9218868437227405311) goto label_0x0606a0;
    if (d8 > (d9 + 3)) goto label_0x0606a0;

label_0x0606a0: ;
    return d0;
}

// [0x0606a8..0x060890]
- (void)captureInputBeforePop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal v30;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(popRecoveryToken));
    if (r1) goto label_0x06087c;
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(chatGlassEnabled));
    if (!r3) goto label_0x060888;
    r4 = DYMsg(self, @selector(baseVC));
    r5 = DYMsg(r4, @selector(viewIfLoaded));
    r6 = DYMsg(self, @selector(resolvedInputVC));
    r7 = DYMsg(self, @selector(canRecoverFoldedInput:inChatView:), r6, r5);
    if (!r7) goto label_0x060878;
    r8 = DYMsg(self, @selector(foldedBarViewForInput:), r6);
    r9 = DYMsg(r8, @selector(bounds));
    r10 = DYMsg(r8, @selector(convertRect:toView:), r5, r5);
    r11 = DYMsg(r5, @selector(bounds));
    r12 = DYCallSDK(CGRectGetMaxY, r11, v30, r5, r5);
    r13 = DYCallSDK(CGRectGetMaxY, r12, v30, r5, r5);
    r14 = DYCallSDK(CGRectIsEmpty, r13, v30, r5, r5);
    if ((r14 & 1)) goto label_0x060874;
    if (d0 > 96) goto label_0x060874;
    r15 = DYCallSDK(CGRectGetHeight, r14, v30, r5, r5);
    if (d0 > 140) goto label_0x060874;
    r16 = DYMsg(DYMsg(objc_getClass("NSObject"), @selector(alloc)), @selector(init));
    r17 = DYMsg(self, @selector(setPopRecoveryToken:), r16);
    r18 = DYMsg(self, @selector(popGeneration));
    r19 = DYMsg(self, @selector(setPopGeneration:), (r18 + 1));
    r20 = DYMsg(r6, @selector(view));
    r21 = DYMsg(self, @selector(setPrePopInputView:), r20);
    r22 = DYMsg(self, @selector(setPrePopBarView:), r8);
    r23 = DYMsg(r6, @selector(view));
    r24 = DYMsg(r6, @selector(view));
    r25 = DYMsg(r24, @selector(bounds));
    r26 = DYMsg(r23, @selector(convertRect:toView:), r5, r5);
    r27 = DYMsg(self, @selector(setPrePopInputRect:), r5);
    r28 = DYMsg(self, @selector(setPrePopBarRect:), r5);
    r29 = DYMsg(r5, @selector(bounds));
    r30 = DYMsg(self, @selector(setPrePopChatBounds:), r5);
    r31 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r6, @[@"currentInputType"], -1);
    r32 = DYMsg(self, @selector(setPrePopInputType:), r31);
    r33 = DYMsg(self, @selector(resolvedTableView));
    r34 = hook_or_fn_0x072d64(r33, r5, r31, @[@"currentInputType"]);
    r35 = DYMsg(self, @selector(setPrePopListPosition:), r34);

label_0x06087c: ;
    return;

label_0x060888: ;
    return;

label_0x060874: ;
label_0x060878: ;
    return;
}

// [0x060890..0x06091c]
- (void)watchPopGesture:(id)watchPopGesture {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(popRecoveryToken));
    if (!r1) goto label_0x060910;
    r2 = DYMsg(self, @selector(popGesture));
    if (r2 == watchPopGesture) goto label_0x060910;
    r3 = DYMsg(self, @selector(popGesture));
    r4 = DYMsg(r3, @selector(removeTarget:action:), self, @selector(popGestureDidChange:));
    r5 = DYMsg(self, @selector(setPopGesture:), watchPopGesture);
    r6 = DYMsg(watchPopGesture, @selector(addTarget:action:), self, @selector(popGestureDidChange:));

label_0x060910: ;
    return;
}

// [0x06091c..0x0609d4]
- (void)popGestureDidChange:(id)popGestureDidChange {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal v29;
    r1 = DYMsg(popGestureDidChange, @selector(state));
    if (r1 == 3) goto label_0x060958;
    r2 = DYMsg(popGestureDidChange, @selector(state));
    if (r2 == 4) goto label_0x060958;
    r3 = DYMsg(popGestureDidChange, @selector(state));
    if (r3 != 5) goto label_0x0609c8;
    r4 = DYMsg(popGestureDidChange, @selector(removeTarget:action:), self, _cmd);
    r5 = DYMsg(self, @selector(setPopGesture:), 0);
    r6 = DYMsg(self, @selector(popRecoveryToken));
    if (!r6) goto label_0x0609c4;
    *(v29 - 0x28) = /* weak */ self;
    r7 = DYCallSDK(dispatch_time, 0, 0x1ad27480, 0);
    r8 = DYCallSDK(dispatch_after, r7, dispatch_main_q, &local_0x8);
    return;

label_0x060958: ;
label_0x0609c4: ;
label_0x0609c8: ;
    return;
}

// [0x0609d4..0x060a58]
- (void)movePopView:(id)movePopView inChatView:(id)inChatView down:(double)down {
    DYVal r1, r2, r3, r4, r5;
    double d8 = 0.0;
    r1 = DYMsg(movePopView, @selector(superview));
    if (d8 == 1) goto label_0x060a44;
    r2 = DYMsg(inChatView, @selector(convertPoint:toView:), r1, inChatView);
    r3 = DYMsg(inChatView, @selector(convertPoint:toView:), r1, inChatView);
    r4 = DYMsg(movePopView, @selector(center));
    r5 = DYMsg(movePopView, @selector(setCenter:), r1);
    return;

label_0x060a44: ;
    return;
}

// [0x060a58..0x060b44]
- (BOOL)isShowingChatAfterPop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(self, @selector(baseVC));
    r2 = DYMsg(r1, @selector(viewIfLoaded));
    r3 = DYMsg(r2, @selector(window));
    if (!r3) goto label_0x060ab0;
    r4 = DYMsg(r2, @selector(isHidden));
    if ((r4 & 1)) goto label_0x060ab0;
    r5 = DYMsg(r1, @selector(isMovingFromParentViewController));
    if (!(r5 & 1)) goto label_0x060acc;

label_0x060ab0: ;
    return 0;
    r6 = DYMsg(r1, @selector(isBeingDismissed));
    if (!(r6 & 1)) goto label_0x060ae0;
    goto label_0x060ab8;

label_0x060ae0: ;
    r7 = DYMsg(r1, @selector(navigationController));
    r8 = DYMsg(r7, @selector(topViewController));
    if (!r8) goto label_0x060ab4;
    if (r8 == r1) goto label_0x060ab4;
    r9 = DYMsg(r8, @selector(viewIfLoaded));
    if (!r9) goto label_0x060b38;
    r10 = DYMsg(r2, @selector(isDescendantOfView:), r9);
    if ((r10 & 1)) goto label_0x060b3c;

label_0x060b38: ;
    goto label_0x060ab4;

label_0x060ab4: ;
label_0x060ab8: ;
label_0x060acc: ;
label_0x060b3c: ;
    return (BOOL)DYVal();
}

// [0x060b44..0x060f08]
- (void)finishPopWithToken:(id)token cancelled:(BOOL)cancelled {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x48, local_0x98, local_0xa0;
    DYVal v3;
    double d0 = 0.0, d10 = 0.0, d9 = 0.0;
    if (!token) goto label_0x060ee8;
    r1 = DYMsg(self, @selector(popRecoveryToken));
    if (token != r1) goto label_0x060ee8;
    r2 = DYMsg(self, @selector(prePopInputView));
    r3 = DYMsg(self, @selector(prePopBarView));
    r4 = DYMsg(self, @selector(prePopInputRect));
    r5 = DYMsg(self, @selector(prePopBarRect));
    r6 = DYMsg(self, @selector(prePopChatBounds));
    r7 = DYMsg(self, @selector(prePopInputType));
    r8 = DYMsg(self, @selector(popGeneration));
    r9 = DYMsg(self, @selector(prePopListPosition));
    r10 = DYMsg(self, @selector(popGesture));
    r11 = DYMsg(r10, @selector(removeTarget:action:), self, @selector(popGestureDidChange:));
    r12 = DYMsg(self, @selector(setPopGesture:), 0);
    r13 = DYMsg(self, @selector(setPopRecoveryToken:), 0);
    r14 = DYMsg(self, @selector(setCustomPopContext:), 0);
    r15 = DYMsg(self, @selector(setObservingUIKitPop:), 0);
    r16 = DYMsg(self, @selector(setPrePopInputView:), 0);
    r17 = DYMsg(self, @selector(setPrePopBarView:), 0);
    r18 = DYMsg(self, @selector(setPrePopListPosition:), 0);
    if (!cancelled) goto label_0x060edc;
    r19 = DYMsg(self, @selector(isShowingChatAfterPop));
    if (!r19) goto label_0x060edc;
    r20 = DYMsg(self, @selector(baseVC));
    r21 = DYMsg(r20, @selector(viewIfLoaded));
    r22 = DYMsg(self, @selector(resolvedInputVC));
    r23 = DYMsg(self, @selector(canRecoverFoldedInput:inChatView:), r22, r21);
    if (!r23) goto label_0x060ed4;
    r24 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r22, @[@"currentInputType"], -1);
    r25 = DYMsg(r22, @selector(view));
    if (r2 == r25) goto label_0x060ce4;
    goto label_0x060ed4;

label_0x060ce4: ;
    r26 = DYMsg(r21, @selector(bounds));
    if (d9 != d10) goto label_0x060ed4;
    r27 = DYMsg(self, @selector(foldedBarViewForInput:), r22);
    if (r3 != r27) goto label_0x060ed0;
    r28 = DYMsg(r27, @selector(bounds));
    r29 = DYMsg(r27, @selector(convertRect:toView:), r21, v3);
    r30 = DYCallSDK(CGRectGetMaxY, r29, r21);
    r31 = DYCallSDK(CGRectGetMaxY, r30, r21);
    if ((d10 - d0) <= 1) goto label_0x060e3c;
    r32 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0xa0);

label_0x060e3c: ;
    if (!r9) goto label_0x060ed0;
    *&local_0x98 = /* weak */ self;
    r33 = (DYVal(&local_0x48[0x10]))(&local_0x48, &local_0x98);
    r34 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x48);
    return;
    r35 = __Unwind_Resume(token, &local_0x48);

label_0x060ed0: ;
label_0x060ed4: ;
label_0x060edc: ;
label_0x060ee8: ;
    return;
}

// [0x060f08..0x061064]
- (void)triggerNativeBack {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    r1 = DYMsg(self, @selector(backComponent));
    if (!r1) goto label_0x060fb4;
    r2 = DYMsg(self, @selector(backComponent));
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerformVoid:selectorName:), r2, @"p_didClickBackAndUnreadCountView");
    if (!(r3 & 1)) goto label_0x060f68;
    return;

label_0x060f68: ;
    r4 = DYCallSDK(NSSelectorFromString, @"backWithCompletion:");
    r5 = DYMsg(self, @selector(backComponent));
    r6 = DYCallSDK(objc_opt_respondsToSelector, r5, r4);
    if (!(r6 & 1)) goto label_0x060fb4;
    r7 = DYMsg(self, @selector(backComponent));
    r8 = DYMsg(r7, r4, 0);
    goto label_0x061058;

label_0x060fb4: ;
    r9 = DYMsg(self, @selector(baseVC));
    r10 = DYMsg(r9, @selector(navigationController));
    if (!r10) goto label_0x061010;
    r11 = DYMsg(r10, @selector(viewControllers));
    r12 = DYMsg(r11, @selector(count));
    if (r12 < 2) goto label_0x061010;
    r13 = DYMsg(r10, @selector(popViewControllerAnimated:), 1);
    goto label_0x061058;

label_0x061010: ;
    r14 = DYMsg(self, @selector(baseVC));
    r15 = DYMsg(r14, @selector(presentingViewController));
    if (!r15) goto label_0x061058;
    r16 = DYMsg(self, @selector(baseVC));
    r17 = DYMsg(r16, @selector(dismissViewControllerAnimated:completion:), 1, 0);

label_0x061058: ;
    return;
}

// [0x061064..0x061124]
- (BOOL)isGuardingCallList {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d2 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(callListGuardToken));
    if (!r1) goto label_0x061114;
    r2 = DYMsg(self, @selector(baseVC));
    r3 = DYMsg(r2, @selector(viewIfLoaded));
    r4 = DYMsg(self, @selector(resolvedInputVC));
    r5 = DYMsg(self, @selector(guardedCallRootSize));
    r6 = DYMsg(r3, @selector(bounds));
    if (d8 != d2) goto label_0x061104;
    r7 = DYMsg(self, @selector(canRecoverFoldedInput:inChatView:), r4, r3);
    if (!r7) goto label_0x061104;
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r4, @[@"currentInputType"], -1);
    goto label_0x061108;

label_0x061104: ;
    goto label_0x061118;

label_0x061114: ;

label_0x061118: ;
    return 0;

label_0x061108: ;
    return (BOOL)DYVal();
}

// [0x061124..0x061180]
- (void)restoreCallListAnchor {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(isGuardingCallList));
    if (!r1) goto label_0x061178;
    r2 = DYMsg(self, @selector(callListAnchor));
    if (!r2) goto label_0x061178;
    r3 = DYMsg(self, @selector(callListAnchor));
    r4 = (r3[0x10])(r3, _cmd);
    return;

label_0x061178: ;
    return;
}

// [0x061180..0x061398]
- (void)beginCallListGuardWithAnchor:(id /* block */)anchor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x38, local_0x8;
    DYVal v2, v3;
    r1 = DYMsg(self, @selector(baseVC));
    r2 = DYMsg(r1, @selector(viewIfLoaded));
    r3 = DYMsg(self, @selector(resolvedInputVC));
    r4 = DYMsg(self, @selector(didShowChat));
    if (!r4) goto label_0x061368;
    r5 = DYMsg(self, @selector(canRecoverFoldedInput:inChatView:), r3, r2);
    if (!r5) goto label_0x061368;
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r3, @[@"currentInputType"], -1);
    if (r6) goto label_0x061368;
    r7 = DYMsg(self, @selector(resolvedTableView));
    if (!anchor) goto label_0x061224;
    if (anchor) goto label_0x06126c;
    goto label_0x061360;

label_0x061224: ;
    r8 = DYMsg(self, @selector(callListAnchor));
    if (!r8) goto label_0x06124c;
    goto label_0x061264;
    r9 = hook_or_fn_0x072d64(r7, r2);
    if (!r9) goto label_0x061360;

label_0x06126c: ;
    r10 = DYMsg(self, @selector(isGuardingCallList));
    if (!(r10 & 1)) goto label_0x0612ec;
    r11 = DYMsg(r2, @selector(bounds));
    r12 = DYMsg(self, @selector(setGuardedCallRootSize:), v2);
    r13 = DYMsg(self, @selector(setCallListAnchor:), r9);
    r14 = DYMsg(DYMsg(objc_getClass("NSObject"), @selector(alloc)), @selector(init));
    r15 = DYMsg(self, @selector(setCallListGuardToken:), r14);
    *&local_0x38 = /* weak */ self;
    r16 = DYCallSDK(dispatch_time, 0, 0x26be3680, r14);
    r17 = DYCallSDK(dispatch_after, r16, dispatch_main_q, &local_0x8);
    goto label_0x061360;

label_0x0612ec: ;
    r18 = DYMsg(r16, @selector(resolvedMessageListVC));
    r19 = DYMsg(r18, @selector(viewIfLoaded));
    if (!r19) goto label_0x06135c;
    r20 = DYMsg(r19, @selector(window));
    r21 = DYMsg(r2, @selector(window));
    if (r20 == r21) goto label_0x061348;
    goto label_0x06135c;
    r22 = DYMsg(r19, @selector(bounds));
    r23 = DYCallSDK(CGRectIsEmpty, r22);
    if (!(r23 & 1)) goto label_0x06137c;
    return;
    r24 = DYMsg(r19, @selector(bounds));
    r25 = DYMsg(r19, @selector(convertRect:toView:), r2, v3);
    r26 = DYMsg(r16, @selector(setGuardedCallListFrame:), r2);
    goto label_0x061278;

label_0x06124c: ;
label_0x061264: ;
label_0x061278: ;
label_0x061348: ;
label_0x06135c: ;
label_0x061360: ;
label_0x061368: ;
label_0x06137c: ;
    return;
}

// [0x061398..0x0614d4]
- (void)triggerNativeCall {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    r1 = DYMsg(self, @selector(voipComponent));
    if (!r1) goto label_0x06149c;
    r2 = DYMsg(self, @selector(voipComponent));
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"voipEntranceView", @"naviBarView"]);
    r4 = DYMsg(objc_getClass("UIView"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, r2, @[@"voipEntranceView", @"naviBarView"]);
    if (!(r5 & 1)) goto label_0x061490;
    r6 = DYMsg(self, @selector(callMenuGeneration));
    r7 = DYMsg(self, @selector(setCallMenuGeneration:), (r6 + 1));
    r8 = DYMsg(self, @selector(beginCallListGuardWithAnchor:), 0);
    (*DYVal(0x88b950)) = /* weak */ self;
    r9 = hook_or_fn_0x070c14(r3, 4, 0, @[@"voipEntranceView", @"naviBarView"]);
    if ((r9 & 1)) goto label_0x061474;
    r10 = DYMsg(self, @selector(voipComponent));
    r11 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerform:selectorName:withObject:), r10, @"showVoipPopViewWithVoipEntranceView:", r3);

label_0x061474: ;

label_0x061478: ;
    (*DYVal(0x88b950)) = /* weak */ (*DYVal(0x88b950));
    r12 = DYMsg(self, @selector(restoreCallListAnchor));
    if (0) goto label_0x0614a4;

label_0x061490: ;
    return;

label_0x06149c: ;
    return;

label_0x0614a4: ;
    r13 = DYCallSDK(objc_exception_rethrow);
    goto label_0x0614bc;
    if (!0) goto label_0x0614c0;

label_0x0614bc: ;
    r14 = DYCallSDK(objc_end_catch);
    r15 = __Unwind_Resume(r13);
    r16 = DYCallSDK(objc_terminate, r15);
    r17 = DYCallSDK(objc_begin_catch, r16);
    goto label_0x061478;

label_0x0614c0: ;
    return;
}

// [0x0614d4..0x061654]
- (void)triggerNativeChatDetail {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    r1 = DYMsg(self, @selector(chatDetailComponent));
    if (!r1) goto label_0x0615c8;
    r2 = DYMsg(self, @selector(chatDetailComponent));
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"chatDetailButton", @"naviBarView"]);
    r4 = DYMsg(objc_getClass("UIView"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, r2, @[@"chatDetailButton", @"naviBarView"]);
    if (!(r5 & 1)) goto label_0x061558;
    r6 = hook_or_fn_0x070c14(r3, 3, r2, @[@"chatDetailButton", @"naviBarView"]);
    if ((r6 & 1)) goto label_0x061648;

label_0x061558: ;
    r7 = DYMsg(self, @selector(chatDetailComponent));
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerformVoid:selectorName:), r7, @"p_didClickNormalChatDetail");
    if ((r8 & 1)) goto label_0x061648;
    r9 = DYMsg(self, @selector(chatDetailComponent));
    r10 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerform:selectorName:withObject:), r9, @"p_didClickChatDetailButton:", r3);
    if (!(r10 & 1)) goto label_0x0615c8;
    return;

label_0x0615c8: ;
    r11 = DYMsg(self, @selector(naviBarComponent));
    r12 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r11, @[@"stableRightContainerView", @"naviBar"]);
    r13 = DYMsg(objc_getClass("UIView"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, r13, r11, @[@"stableRightContainerView", @"naviBar"]);
    if (!(r14 & 1)) goto label_0x061648;
    r15 = DYMsg(r12, @selector(subviews));
    r16 = DYMsg(r15, @selector(count));
    if (!r16) goto label_0x061644;
    r17 = DYMsg(r15, @selector(lastObject));
    r18 = hook_or_fn_0x070c14(r17, 3, r11, @[@"stableRightContainerView", @"naviBar"]);

label_0x061648: ;
    return;

label_0x061644: ;
    return;
}

// [0x061654..0x061790]
- (void)hidePushGuideBannersInView:(id)hidePushGuideBannersInView depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d2 = 0.0;
    if (!hidePushGuideBannersInView) goto label_0x061778;
    if (((depth >> 63) & 1)) goto label_0x061778;
    r1 = DYMsg(hidePushGuideBannersInView, @selector(tag));
    if (r1 == 0xf0425) goto label_0x061778;
    r2 = DYMsg(hidePushGuideBannersInView, @selector(tag));
    if (r2 == (0xf0425 + 1)) goto label_0x061778;
    r3 = DYMsg(hidePushGuideBannersInView, @selector(tag));
    if (r3 == (0xf0425 + 2)) goto label_0x061778;
    r4 = DYMsg(hidePushGuideBannersInView, @selector(tag));
    if (r4 == (0xf0425 + 3)) goto label_0x061778;
    r5 = DYMsg(objc_getClass("UITableView"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, hidePushGuideBannersInView, r5, hidePushGuideBannersInView, depth);
    if ((r6 & 1)) goto label_0x061778;
    r7 = DYMsg(hidePushGuideBannersInView, @selector(bounds));
    if (d2 > 200) goto label_0x061720;
    r8 = DYMsg(hidePushGuideBannersInView, @selector(frame));
    r9 = DYCallSDK(CGRectGetMinY, r8, r5, hidePushGuideBannersInView, depth);
    if (96 <= 220) goto label_0x061720;
    r10 = hook_or_fn_0x073440(hidePushGuideBannersInView, 3, hidePushGuideBannersInView, depth);
    if (!r10) goto label_0x061720;
    r11 = hook_or_fn_0x0732ec(hidePushGuideBannersInView, 1, hidePushGuideBannersInView, depth);
    goto label_0x061778;

label_0x061720: ;
    if (!depth) goto label_0x061778;
    r12 = DYMsg(hidePushGuideBannersInView, @selector(subviews));
    r13 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r13) goto label_0x061774;

label_0x061744: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x061754;
    r14 = DYCallSDK(objc_enumerationMutation, r12);
    r15 = DYMsg(self, @selector(hidePushGuideBannersInView:depth:), (*DYVal(v8))[0], (depth - 1));
    if ((0 + 1) < r13) goto label_0x061748;
    r16 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r16) goto label_0x061744;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x06178c;
    return;

label_0x06178c: ;

label_0x061748: ;
label_0x061754: ;
label_0x061774: ;
label_0x061778: ;
    return;
}

// [0x061790..0x061844]
- (void)restorePushGuideBannersInView:(id)restorePushGuideBannersInView depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!restorePushGuideBannersInView) goto label_0x06182c;
    if (((depth >> 63) & 1)) goto label_0x06182c;
    r1 = DYCallSDK(objc_getAssociatedObject, restorePushGuideBannersInView, g_data_0x88a280, restorePushGuideBannersInView, depth);
    if (!r1) goto label_0x0617d4;
    r2 = hook_or_fn_0x0732ec(restorePushGuideBannersInView, 0, restorePushGuideBannersInView, depth);

label_0x0617d4: ;
    if (!depth) goto label_0x06182c;
    r3 = DYMsg(restorePushGuideBannersInView, @selector(subviews));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x061828;

label_0x0617f8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x061808;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg(self, @selector(restorePushGuideBannersInView:depth:), (*DYVal(v8))[0], (depth - 1));
    if ((0 + 1) < r4) goto label_0x0617fc;
    r7 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x0617f8;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x061840;
    return;

label_0x061840: ;

label_0x0617fc: ;
label_0x061808: ;
label_0x061828: ;
label_0x06182c: ;
    return;
}

// [0x061844..0x061ab8]
- (void)clearOpaqueInputPillWrappersIn:(id)clearOpaqueInputPillWrappersIn depth:(NSInteger)depth dock:(id)dock panels:(id)panels {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x0, local_0x48, local_0x50, local_0x98;
    DYVal stack_chk_guard, v29, v8;
    double d2 = 0.0, d8 = 0.0;
    if (!clearOpaqueInputPillWrappersIn) goto label_0x061a94;
    if (((depth >> 63) & 1)) goto label_0x061a94;
    r1 = DYMsg(panels, @selector(containsObject:), clearOpaqueInputPillWrappersIn);
    if ((r1 & 1)) goto label_0x061a94;
    r2 = DYMsg(objc_getClass("TKKSGlassCardView"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, clearOpaqueInputPillWrappersIn, r2, clearOpaqueInputPillWrappersIn, depth);
    if ((r3 & 1)) goto label_0x061a94;
    r4 = DYMsg(clearOpaqueInputPillWrappersIn, @selector(tag));
    if ((r4 - 0xf0000) == 0x489) goto label_0x061a94;
    r5 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, clearOpaqueInputPillWrappersIn, r5, clearOpaqueInputPillWrappersIn, depth);
    if ((r6 & 1)) goto label_0x061a94;
    r7 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, clearOpaqueInputPillWrappersIn, r7, clearOpaqueInputPillWrappersIn, depth);
    if ((r8 & 1)) goto label_0x061a94;
    r9 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, clearOpaqueInputPillWrappersIn, r9, clearOpaqueInputPillWrappersIn, depth);
    if ((r10 & 1)) goto label_0x061a94;
    r11 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, clearOpaqueInputPillWrappersIn, r11, clearOpaqueInputPillWrappersIn, depth);
    if (!(r12 & 1)) goto label_0x061964;
    r13 = DYMsg(panels, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe8), 16);
    if (!r13) goto label_0x061938;

label_0x0618f8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x061908;
    r14 = DYCallSDK(objc_enumerationMutation, panels);

label_0x061908: ;
    r15 = DYMsg(v8[0], @selector(isDescendantOfView:), clearOpaqueInputPillWrappersIn);
    if ((r15 & 1)) goto label_0x061a8c;
    if ((0 + 1) < r13) goto label_0x0618fc;
    r16 = DYMsg(panels, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe8), 16);
    if (r16) goto label_0x0618f8;
    r17 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r18 = DYMsg(dock, @selector(setBackingForView:color:hide:clearBorder:), clearOpaqueInputPillWrappersIn, r17, 1, 0);
    goto label_0x061a90;
    r19 = DYMsg(clearOpaqueInputPillWrappersIn, @selector(bounds));
    if (d2 > 140) goto label_0x061a24;
    r20 = DYMsg(clearOpaqueInputPillWrappersIn, @selector(backgroundColor));
    if (!r20) goto label_0x061a20;
    r21 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    if (r20 == r21) goto label_0x061a1c;
    r22 = DYMsg(r20, @selector(getRed:green:blue:alpha:), 0, 0, 0, &local_0x48);
    if ((r22 & 1)) goto label_0x0619e4;
    r23 = DYMsg(r20, @selector(getWhite:alpha:), 0, &local_0x48);
    if (!r23) goto label_0x061a1c;

label_0x0619e4: ;
    if (d8 <= 0.05) goto label_0x061a20;
    r24 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r25 = DYMsg(dock, @selector(setBackingForView:color:hide:clearBorder:), clearOpaqueInputPillWrappersIn, r24, 0, 1);

label_0x061a24: ;
    if (!@selector(iconOnlyMode)) goto label_0x061a94;
    r26 = DYMsg(clearOpaqueInputPillWrappersIn, @selector(subviews));
    r27 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x98, 16);
    if (!r27) goto label_0x061a90;

label_0x061a50: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x061a60;
    r28 = DYCallSDK(objc_enumerationMutation, r26);
    r29 = DYMsg(r16, @selector(clearOpaqueInputPillWrappersIn:depth:dock:panels:), (*DYVal(v8))[0], (@selector(iconOnlyMode) - 1), dock, panels);
    if ((0 + 1) < r27) goto label_0x061a54;
    r30 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x98, 16);
    if (r30) goto label_0x061a50;
    goto label_0x061a90;

label_0x061a8c: ;
    if (stack_chk_guard != v8) goto label_0x061ab4;
    return;

label_0x061ab4: ;

label_0x0618fc: ;
label_0x061938: ;
label_0x061964: ;
label_0x061a1c: ;
label_0x061a20: ;
label_0x061a54: ;
label_0x061a60: ;
label_0x061a90: ;
label_0x061a94: ;
    return;
}

// [0x061ab8..0x062230]
- (void)applyTextViewExtraLeftPadding:(double)applyTextViewExtraLeftPadding rightPadding:(double)rightPadding caretCenter:(double)caretCenter textZone:(CGRect)textZone inHost:(id)inHost toTextViewWrapper:(id)toTextViewWrapper {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r27, r28, r29, r30, r31, r32, r33;
    DYVal r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49;
    DYVal r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65;
    DYVal r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77;
    DYVal local_0x140, local_0xa0, local_0xe0;
    double ftmp26 = 0.0;
    DYVal stack_chk_guard, v0, v2, v3, v8;
    double d0 = 0.0, d10 = 0.0, d11 = 0.0, d14 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("UIView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, rightPadding, r1, applyTextViewExtraLeftPadding, rightPadding);
    if (!(r2 & 1)) goto label_0x062210;
    r3 = hook_or_fn_0x07132c(rightPadding, r1, applyTextViewExtraLeftPadding, rightPadding);
    if (!r3) goto label_0x062078;
    r4 = DYCallSDK(objc_getAssociatedObject, r3, g_data_0x88b1c0, applyTextViewExtraLeftPadding, rightPadding);
    r5 = DYCallSDK(objc_getAssociatedObject, r3, g_data_0x88b1c8, applyTextViewExtraLeftPadding, rightPadding);
    r6 = DYMsg(r3, @selector(textContainerInset));
    if (!r4) goto label_0x061b78;
    r7 = DYMsg(r4, @selector(UIEdgeInsetsValue));
    if (!r5) goto label_0x061bd8;
    r8 = DYMsg(r5, @selector(UIEdgeInsetsValue));

label_0x061bd8: ;
    r9 = DYCallSDK(CGRectIsNull);
    if (!applyTextViewExtraLeftPadding) goto label_0x061c8c;
    if ((r9 & 1)) goto label_0x061c8c;
    r10 = DYMsg(r3, @selector(bounds));
    if (d2 <= 1) goto label_0x061c8c;
    r11 = DYMsg(applyTextViewExtraLeftPadding, @selector(convertRect:toView:), r3, v3);
    r12 = DYCallSDK(CGRectIsNull, r11, r3);
    if ((r12 & 1)) goto label_0x061c8c;
    r13 = DYCallSDK(CGRectGetMinX, r12, r3);
    r14 = DYMsg(r3, @selector(bounds));
    r15 = DYCallSDK(CGRectGetMaxX, r14, r3);
    r16 = DYMsg(r3, @selector(bounds));

label_0x061c8c: ;
    if (d11 > 9218868437227405311) goto label_0x061e00;
    r17 = DYMsg(r3, @selector(beginningOfDocument));
    if (!r17) goto label_0x061e00;
    r18 = DYMsg(r3, @selector(beginningOfDocument));
    r19 = DYMsg(r3, @selector(caretRectForPosition:), r18);
    r20 = hook_or_fn_0x071cec(r18, r18);
    if (!r20) goto label_0x061e00;
    r21 = DYMsg(r3, @selector(bounds));
    r22 = DYCallSDK(CGRectGetMinY, r21, r18);
    r23 = DYCallSDK(CGRectGetMinY, r22, r18);
    r24 = DYCallSDK(CGRectGetMaxY, r23, r18);
    r25 = DYCallSDK(CGRectGetMaxY, r24, r18);
    ftmp26 = ((((0.0 - d15) + ((((0.0 - d15) + 0.0) + 1) - ((0.0 - d15) + 0.0))) + -1) - ((0.0 - d15) + ((((0.0 - d15) + 0.0) + 1) - ((0.0 - d15) + 0.0))));
    if (d14 > (((0.0 - d15) + ((((0.0 - d15) + 0.0) + 1) - ((0.0 - d15) + 0.0))) + -1)) goto label_0x061e00;
    r27 = DYCallSDK(CGRectGetMidY, r25, r18);

label_0x061e00: ;
    if ((d10 + d8) == d10) goto label_0x061e98;
    r28 = DYMsg(objc_getClass("NSValue"), @selector(valueWithUIEdgeInsets:), v2);
    r29 = DYCallSDK(objc_setAssociatedObject, r3, g_data_0x88b1c0, r28, 1);
    r30 = DYMsg(objc_getClass("NSValue"), @selector(valueWithUIEdgeInsets:), r28);
    r31 = DYCallSDK(objc_setAssociatedObject, r3, g_data_0x88b1c8, r30, 1);
    goto label_0x061ea8;

label_0x061e98: ;
    r32 = DYCallSDK(objc_setAssociatedObject, r3, g_data_0x88b1c0, 0, 1);
    r33 = DYCallSDK(objc_setAssociatedObject, r3, g_data_0x88b1c8, 0, 1);

label_0x061ea8: ;
    if (d0 <= 0.5) goto label_0x061ef8;
    r34 = DYMsg(r3, @selector(setTextContainerInset:), v2);
    r35 = DYMsg(r3, @selector(setNeedsDisplay));

label_0x061ef8: ;
    r36 = DYCallSDK(NSSelectorFromString, @"placeholderParagraphStyle");
    r37 = DYCallSDK(NSSelectorFromString, @"setPlaceholderParagraphStyle:");
    r38 = DYCallSDK(objc_opt_respondsToSelector, r3, r37);
    if (!(r38 & 1)) goto label_0x062070;
    r39 = DYCallSDK(objc_opt_respondsToSelector, r3, r36);
    if (!(r39 & 1)) goto label_0x061f40;
    r40 = DYMsg(r3, r36, v2);
    goto label_0x061f44;

label_0x061f40: ;

label_0x061f44: ;
    r41 = DYMsg(objc_getClass("NSParagraphStyle"), @selector(class));
    r42 = DYCallSDK(objc_opt_isKindOfClass, 0, r41);
    if ((r42 & 1)) goto label_0x061f60;

label_0x061f60: ;
    r43 = DYMsg(0, @selector(firstLineHeadIndent));
    r44 = DYCallSDK(objc_getAssociatedObject, r3, g_data_0x88b1d0);
    if (r44) goto label_0x061fc0;
    if (d10 <= 0.5) goto label_0x061fc0;
    r45 = DYMsg(0, @selector(tailIndent));
    r46 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), 0.5);
    r47 = DYCallSDK(objc_setAssociatedObject, r3, g_data_0x88b1d0, r46, 1);

label_0x061fc0: ;
    if (!r46) goto label_0x061fe8;
    r48 = DYMsg(r46, @selector(doubleValue));
    if (d10 <= 0.5) goto label_0x061ff4;
    goto label_0x062004;
    r49 = DYMsg(0, @selector(tailIndent));
    goto label_0x062004;
    r50 = DYMsg(r46, @selector(doubleValue));
    r51 = DYCallSDK(objc_setAssociatedObject, r3, g_data_0x88b1d0, 0, 1);

label_0x062004: ;
    if (d0 > 0.5) goto label_0x062020;
    r52 = DYMsg(0, @selector(tailIndent));
    if (d0 <= 0.5) goto label_0x062068;

label_0x062020: ;
    if (!0) goto label_0x06202c;
    r53 = DYMsg(0, @selector(mutableCopy));
    goto label_0x062038;

label_0x06202c: ;
    r54 = DYMsg(DYMsg(objc_getClass("NSMutableParagraphStyle"), @selector(alloc)), @selector(init));

label_0x062038: ;
    r55 = DYMsg(v0, @selector(setFirstLineHeadIndent:), v2);
    r56 = DYMsg(v0, @selector(setHeadIndent:), v2);
    r57 = DYMsg(v0, @selector(setTailIndent:), v2);
    r58 = DYMsg(r3, r37, v0);
    r59 = DYMsg(r3, @selector(setNeedsDisplay));
    r60 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), rightPadding);
    r61 = DYMsg(r60, @selector(count));
    if (0 > r61) goto label_0x062200;
    r62 = DYMsg(r60, @selector(objectAtIndexedSubscript:), 0);
    r63 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r64 = DYCallSDK(objc_opt_isKindOfClass, r62, r63, 0);
    if (!(r64 & 1)) goto label_0x062188;
    r65 = DYMsg(r62, @selector(bounds));
    if (d3 <= 8) goto label_0x062188;
    r66 = DYMsg(r62, @selector(bounds));
    if (d3 > 36) goto label_0x062188;
    r67 = DYCallSDK(objc_getAssociatedObject, r62, g_data_0x88b1d8, 0);
    if (!r67) goto label_0x06211c;
    r68 = DYMsg(r67, @selector(doubleValue));
    goto label_0x062120;

label_0x06211c: ;

label_0x062120: ;
    if (d0 <= d10) goto label_0x062184;
    if (d8 <= d10) goto label_0x062144;
    r69 = DYCallSDK(CGAffineTransformMakeTranslation);
    goto label_0x062154;
    r70 = DYMsg(r62, @selector(setTransform:), &local_0xe0);
    r71 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), CGAffineTransformIdentity[0x20]);
    r72 = DYCallSDK(objc_setAssociatedObject, r62, g_data_0x88b1d8, r71, 1);
    r73 = DYMsg(r62, @selector(subviews));
    r74 = DYMsg(r73, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x140, 16);
    if (!r74) goto label_0x0621f0;

label_0x0621b4: ;

label_0x0621b8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0621c8;
    r75 = DYCallSDK(objc_enumerationMutation, r73);

label_0x0621c8: ;
    r76 = DYMsg(r60, @selector(addObject:), v8[0]);
    if ((0 + 1) < r74) goto label_0x0621b8;
    r77 = DYMsg(r73, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x140, 16);
    if (r77) goto label_0x0621b4;

label_0x0621f0: ;
    goto label_0x0620a8;
    if (stack_chk_guard != v8) goto label_0x06222c;
    return;

label_0x06222c: ;

label_0x061b78: ;
label_0x061fe8: ;
label_0x061ff4: ;
label_0x062068: ;
label_0x062070: ;
label_0x062078: ;
label_0x0620a8: ;
label_0x062144: ;
label_0x062154: ;
label_0x062184: ;
label_0x062188: ;
label_0x062200: ;
label_0x062210: ;
    return;
}

// [0x062230..0x06238c]
- (void)trackKeyboardTailInCurrentViewport {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v30;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(resolvedTableView));
    r2 = hook_or_fn_0x0728d0(r1, v30);
    r3 = DYMsg(r1, @selector(window));
    if (!r3) goto label_0x062290;
    if (!r2) goto label_0x062290;
    r4 = DYMsg(r1, @selector(isTracking));
    if ((r4 & 1)) goto label_0x062290;
    r5 = DYMsg(r1, @selector(isDragging));
    if (!(r5 & 1)) goto label_0x0622a4;
    return;
    r6 = DYMsg(r1, @selector(isDecelerating));
    if ((r6 & 1)) goto label_0x062294;
    r7 = DYMsg(r1, @selector(adjustedContentInset));
    r8 = DYMsg(r1, @selector(contentSize));
    r9 = DYMsg(r1, @selector(bounds));
    r10 = DYCallSDK(CGRectGetHeight, r9, v30);
    r11 = DYMsg(r1, @selector(rectForRowAtIndexPath:), r2);
    r12 = DYMsg(r1, @selector(cellForRowAtIndexPath:), r2);
    if (!r12) goto label_0x062320;
    r13 = DYCallSDK(CGRectGetMaxY, r12, v30, r2);
    r14 = DYMsg(r1, @selector(bounds));
    r15 = DYCallSDK(CGRectGetMaxY, r14, v30, r2);
    goto label_0x062324;

label_0x062320: ;
    r16 = DYMsg(r1, @selector(contentOffset));
    if (d0 <= 8) goto label_0x06233c;
    if ((1 & 1)) goto label_0x062294;

label_0x06233c: ;
    r17 = DYMsg(self, @selector(keyboardTailTable));
    if (r17 == r1) goto label_0x062294;
    r18 = DYMsg(self, @selector(stopKeepingKeyboardTail));
    r19 = DYMsg(self, @selector(setKeyboardTailTable:), r1);
    r20 = DYMsg(r1, @selector(panGestureRecognizer));
    r21 = DYMsg(r20, @selector(addTarget:action:), self, @selector(keyboardTailUserDidPan:));
    goto label_0x062290;

label_0x062290: ;
label_0x062294: ;
label_0x0622a4: ;
label_0x062324: ;
    return;
}

// [0x06238c..0x06254c]
- (void)releaseIdleTailForKeyboard {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x0;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(resolvedInputVC));
    r2 = DYCallSDK(objc_getAssociatedObject, r1, g_data_0x88b1b8);
    if (!r2) goto label_0x062530;
    r3 = DYMsg(r2, @selector(applyingTailLayout));
    if ((r3 & 1)) goto label_0x062530;
    r4 = DYMsg(self, @selector(checkedKeyboardTail));
    if ((r4 & 1)) goto label_0x0623fc;
    r5 = DYMsg(self, @selector(restoreKeyboardTail));
    if ((r5 & 1)) goto label_0x0623fc;
    r6 = DYMsg(self, @selector(setCheckedKeyboardTail:), 1);
    r7 = DYMsg(self, @selector(trackKeyboardTailInCurrentViewport));
    r8 = DYMsg(r2, @selector(setTailViewportViews:), 0);
    r9 = DYMsg(r2, @selector(setNativeTailViewportFrames:), 0);
    r10 = DYMsg(r2, @selector(setAppliedTailViewportFrames:), 0);
    r11 = DYMsg(r2, @selector(spacingTable));
    r12 = DYMsg(r11, @selector(contentInset));
    r13 = DYMsg(r2, @selector(hasAppliedBottomInset));
    if (!r13) goto label_0x06244c;
    r14 = DYMsg(r2, @selector(appliedBottomInset));
    if (d0 > 0.5) goto label_0x06244c;
    r15 = DYMsg(r2, @selector(nativeBottomInset));
    r16 = DYMsg(r2, @selector(hasAppliedTailTopInset));
    if (!r16) goto label_0x06246c;
    r17 = DYMsg(r2, @selector(appliedTailTopInset));
    if (d0 > 0.5) goto label_0x06246c;
    r18 = DYMsg(r2, @selector(nativeTailTopInset));
    r19 = DYMsg(r2, @selector(setHasAppliedBottomInset:), 0);
    r20 = DYMsg(r2, @selector(setHasAppliedTailTopInset:), 0);
    if (!r11) goto label_0x06252c;
    r21 = DYMsg(r11, @selector(contentInset));
    if (d8 == 0.5) goto label_0x06252c;
    r22 = DYMsg(self, @selector(baseVC));
    r23 = DYMsg(r22, @selector(viewIfLoaded));
    r24 = hook_or_fn_0x072d64(r11, r23, 0);
    r25 = DYMsg(r2, @selector(setApplyingTailLayout:), 1);
    r26 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x0);
    r27 = DYMsg(r2, @selector(setApplyingTailLayout:), 0);

label_0x062530: ;
    return;

label_0x0623fc: ;
label_0x06244c: ;
label_0x06246c: ;
label_0x06252c: ;
    return;
}

// [0x06254c..0x063414]
- (void)syncTableBottomSpacingForDock:(id)syncTableBottomSpacingForDock idle:(BOOL)idle {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160;
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178, r179, r180, r181;
    DYVal local_0x1a0, local_0x1e0, local_0x220, local_0x250, local_0x290, local_0x310, local_0x390, local_0xe0;
    DYVal stack_chk_guard, v0, v2, v3, v5, v6, v8, w8;
    double d0 = 0.0, d1 = 0.0, d14 = 0.0, d15 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!idle) goto label_0x06258c;
    r1 = DYMsg(self, @selector(applyingFoldedKeyboardLayout));
    if (syncTableBottomSpacingForDock) goto label_0x062594;
    goto label_0x062a60;

label_0x06258c: ;
    if (!syncTableBottomSpacingForDock) goto label_0x062a60;

label_0x062594: ;
    r2 = DYMsg(syncTableBottomSpacingForDock, @selector(applyingTailLayout));
    if ((r2 & 1)) goto label_0x062a60;
    r3 = DYMsg(self, @selector(isGuardingCallList));
    if ((r3 & 1)) goto label_0x062a60;
    r4 = DYMsg(self, @selector(popRecoveryToken));
    if (!(v8 & 1)) goto label_0x0625d8;
    if (!((r4 != 0) & 1)) goto label_0x0625f8;
    goto label_0x062a60;

label_0x0625d8: ;
    r5 = DYMsg(self, @selector(usesNativeKeyboardLayout));
    if ((r5 & 1)) goto label_0x0625cc;
    if (!idle) goto label_0x0625cc;
    r6 = DYMsg(self, @selector(nativeTailAfterKeyboard));
    if ((r6 & 1)) goto label_0x062a60;

label_0x0625f8: ;
    if ((idle & 1)) goto label_0x062794;
    r7 = DYMsg(syncTableBottomSpacingForDock, @selector(tailViewportViews));
    if (!r7) goto label_0x062784;
    r8 = DYMsg(syncTableBottomSpacingForDock, @selector(setApplyingTailLayout:), 1);
    r9 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r10 = DYMsg(syncTableBottomSpacingForDock, @selector(tailViewportViews));
    r11 = DYMsg(r10, @selector(allObjects));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x250, &local_0x390, 16);
    if (!r12) goto label_0x062704;

label_0x062684: ;

label_0x062688: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x062698;
    r13 = DYCallSDK(objc_enumerationMutation, r11);

label_0x062698: ;
    r14 = DYMsg(syncTableBottomSpacingForDock, @selector(appliedTailViewportFrames));
    r15 = DYMsg(r14, @selector(objectForKey:), v8[0]);
    if (!r15) goto label_0x0626e4;
    r16 = DYMsg(v8[0], @selector(frame));
    r17 = DYMsg(r15, @selector(CGRectValue));
    r18 = DYCallSDK(CGRectEqualToRect, r17, v8[0]);
    if (!r18) goto label_0x0626e4;
    r19 = DYMsg(r9, @selector(addObject:), v8[0]);
    if ((0 + 1) < r12) goto label_0x062688;
    r20 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x250, &local_0x390, 16);
    if (r20) goto label_0x062684;
    r21 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x220);
    r22 = DYMsg(syncTableBottomSpacingForDock, @selector(setTailViewportViews:), 0);
    r23 = DYMsg(syncTableBottomSpacingForDock, @selector(setNativeTailViewportFrames:), 0);
    r24 = DYMsg(syncTableBottomSpacingForDock, @selector(setAppliedTailViewportFrames:), 0);
    r25 = DYMsg(syncTableBottomSpacingForDock, @selector(setApplyingTailLayout:), 0);
    r26 = DYMsg(syncTableBottomSpacingForDock, @selector(hasAppliedBottomInset));
    if ((r26 & 1)) goto label_0x062794;
    r27 = DYMsg(syncTableBottomSpacingForDock, @selector(hasAppliedTailTopInset));
    if (!r27) goto label_0x062a60;

label_0x062794: ;
    r28 = DYMsg(self, @selector(resolvedTableView));
    r29 = DYMsg(self, @selector(restoreKeyboardTail));
    if (!r29) goto label_0x0627d4;
    r30 = DYMsg(self, @selector(keyboardTailTable));
    if (r30 == r28) goto label_0x0627d4;
    r31 = DYMsg(self, @selector(stopKeepingKeyboardTail));

label_0x0627d4: ;
    r32 = DYMsg(syncTableBottomSpacingForDock, @selector(spacingTable));
    if (r32 == r28) goto label_0x06286c;
    if (!r32) goto label_0x06285c;
    r33 = DYMsg(r32, @selector(contentInset));
    r34 = DYMsg(syncTableBottomSpacingForDock, @selector(hasAppliedBottomInset));
    if (!r34) goto label_0x062818;
    r35 = DYMsg(syncTableBottomSpacingForDock, @selector(appliedBottomInset));
    if (d0 > 0.5) goto label_0x062818;
    r36 = DYMsg(syncTableBottomSpacingForDock, @selector(nativeBottomInset));
    r37 = DYMsg(syncTableBottomSpacingForDock, @selector(hasAppliedTailTopInset));
    if (!r37) goto label_0x062838;
    r38 = DYMsg(syncTableBottomSpacingForDock, @selector(appliedTailTopInset));
    if (d0 > 0.5) goto label_0x062838;
    r39 = DYMsg(syncTableBottomSpacingForDock, @selector(nativeTailTopInset));
    r40 = DYMsg(r32, @selector(contentInset));
    if (0.5 == d8) goto label_0x06285c;
    r41 = DYMsg(r32, @selector(setContentInset:), v2);
    r42 = DYMsg(syncTableBottomSpacingForDock, @selector(setHasAppliedBottomInset:), 0);
    r43 = DYMsg(syncTableBottomSpacingForDock, @selector(setHasAppliedTailTopInset:), 0);

label_0x06286c: ;
    if (!r28) goto label_0x062a58;
    r44 = DYMsg(r28, @selector(contentInset));
    r45 = DYMsg(syncTableBottomSpacingForDock, @selector(hasAppliedBottomInset));
    if (!r45) goto label_0x0628a0;
    r46 = DYMsg(syncTableBottomSpacingForDock, @selector(appliedBottomInset));
    goto label_0x0628a4;

label_0x0628a0: ;
    r47 = DYMsg(syncTableBottomSpacingForDock, @selector(hasAppliedTailTopInset));
    if (!r47) goto label_0x0628c0;
    r48 = DYMsg(syncTableBottomSpacingForDock, @selector(appliedTailTopInset));
    goto label_0x0628c4;

label_0x0628c0: ;

label_0x0628c4: ;
    if (!0) goto label_0x0628d4;
    r49 = DYMsg(syncTableBottomSpacingForDock, @selector(nativeBottomInset));

label_0x0628d4: ;
    if (!0) goto label_0x0628e4;
    r50 = DYMsg(syncTableBottomSpacingForDock, @selector(nativeTailTopInset));

label_0x0628e4: ;
    r51 = DYMsg(r28, @selector(adjustedContentInset));
    r52 = DYMsg(r28, @selector(contentSize));
    r53 = DYMsg(r28, @selector(bounds));
    r54 = DYMsg(r28, @selector(contentOffset));
    if (!idle) goto label_0x062998;
    r55 = DYMsg(self, @selector(baseVC));
    r56 = DYMsg(r55, @selector(viewIfLoaded));
    r57 = DYMsg(r56, @selector(window));
    if (!r57) goto label_0x062a54;
    r58 = DYMsg(r28, @selector(window));
    r59 = DYMsg(r56, @selector(window));
    if (r58 == r59) goto label_0x0629dc;
    goto label_0x062a50;
    r60 = DYMsg(syncTableBottomSpacingForDock, @selector(setSpacingTable:), r28);
    r61 = DYMsg(syncTableBottomSpacingForDock, @selector(setHasAppliedBottomInset:), 0);
    r62 = DYMsg(syncTableBottomSpacingForDock, @selector(setHasAppliedTailTopInset:), 0);
    if ((d14 + (d15 - d3)) <= 0.5) goto label_0x062a58;
    r63 = DYMsg(r28, @selector(setContentInset:), 0);
    goto label_0x062a58;

label_0x0629dc: ;
    r64 = DYMsg(syncTableBottomSpacingForDock, @selector(mainGlass));
    r65 = DYMsg(r64, @selector(window));
    r66 = DYMsg(r56, @selector(window));
    if (r65 != r66) goto label_0x062a38;
    r67 = DYMsg(r28, @selector(isTracking));
    if ((r67 & 1)) goto label_0x062a38;
    r68 = DYMsg(r28, @selector(isDragging));
    if (!(r68 & 1)) goto label_0x062a78;

label_0x062a4c: ;
    if (stack_chk_guard != v8) goto label_0x062d7c;
    return;

label_0x062a78: ;
    r69 = DYMsg(r28, @selector(isDecelerating));
    if ((r69 & 1)) goto label_0x062a54;
    r70 = DYMsg(self, @selector(followsOutgoingTailInTable:), r28);
    if (!r70) goto label_0x062ad0;
    r71 = DYMsg(self, @selector(isDeferringOutgoingScroll));
    if (!(r69 & 1)) goto label_0x062a54;

label_0x062ad0: ;
    if (!0) goto label_0x062ae0;
    r72 = DYMsg(self, @selector(keyboardFoldedDockTop));
    goto label_0x062ae8;

label_0x062ae0: ;
    r73 = DYMsg(v0, @selector(foldedDockTopInChatView:), r56);

label_0x062ae8: ;
    if (v8 > 9218868437227405311) goto label_0x062a54;
    r74 = DYMsg(self, @selector(restoreKeyboardTail));
    if (!r74) goto label_0x062b24;
    r75 = DYMsg(self, @selector(keyboardTailTable));
    goto label_0x062b28;

label_0x062b24: ;

label_0x062b28: ;
    r76 = hook_or_fn_0x0728d0(r28);
    if (!r76) goto label_0x062d74;
    if ((v8 & 1)) goto label_0x062b6c;
    r77 = DYMsg(r28, @selector(cellForRowAtIndexPath:), r76);
    if (!r77) goto label_0x063408;

label_0x062b6c: ;
    r78 = DYMsg(r28, @selector(rectForRowAtIndexPath:), r76);
    r79 = DYMsg(r28, @selector(bounds));
    r80 = DYMsg(r28, @selector(convertRect:toView:), r56, v3);
    r81 = DYCallSDK(CGRectIsEmpty, r80, r56);
    if ((r81 & 1)) goto label_0x063408;
    r82 = DYCallSDK(CGRectIsEmpty, r81, r56);
    if ((r82 & 1)) goto label_0x063408;
    r83 = DYMsg(r28, @selector(tableFooterView));
    r84 = DYCallSDK(CGRectGetMaxY, r83, r56);
    if (!r83) goto label_0x062d84;
    r85 = DYMsg(r83, @selector(isHidden));
    if ((r85 & 1)) goto label_0x062d84;
    r86 = DYMsg(r83, @selector(alpha));
    if (d0 > 0.05) goto label_0x062d84;
    r87 = DYMsg(r83, @selector(isUserInteractionEnabled));
    if (!r87) goto label_0x062d84;
    r88 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r83);
    r89 = DYMsg(r88, @selector(count));
    if (0 >= r89) goto label_0x062d80;
    if (0 >= 64) goto label_0x062d80;
    r90 = DYMsg(r88, @selector(objectAtIndexedSubscript:), 0);
    r91 = DYMsg(r90, @selector(isHidden));
    if ((r91 & 1)) goto label_0x062d68;
    r92 = DYMsg(r90, @selector(alpha));
    if ((0.05 + 136) > 0.05) goto label_0x062d68;
    r93 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r94 = DYCallSDK(objc_opt_isKindOfClass, r90, r93, 0);
    if (!(r94 & 1)) goto label_0x062c9c;
    goto label_0x062ca8;

label_0x062c9c: ;
    r95 = DYMsg(r90, @selector(isAccessibilityElement));
    r96 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r97 = DYCallSDK(objc_opt_isKindOfClass, r90, r96);
    if (!(r97 & 1)) goto label_0x062cd4;
    r98 = DYMsg(r90, @selector(text));
    r99 = DYMsg(r98, @selector(length));
    if (r99) goto label_0x062cd8;
    goto label_0x062d4c;

label_0x062cd4: ;
    if (!r98) goto label_0x062d4c;
    r100 = DYMsg(r90, @selector(bounds));
    r101 = DYMsg(r90, @selector(convertRect:toView:), r28, v3);
    r102 = DYCallSDK(CGRectGetHeight, r101, r28);
    if (d0 <= 1) goto label_0x062d4c;
    r103 = DYCallSDK(CGRectGetHeight, r102, r28);
    if (d0 <= 128) goto label_0x062d4c;
    r104 = DYCallSDK(CGRectGetMinY, r103, r28);
    if (d0 > 128) goto label_0x062d4c;
    r105 = DYCallSDK(CGRectGetMaxY, r104, r28);
    if (d0 > 128) goto label_0x062d4c;
    r106 = DYCallSDK(CGRectGetMaxY, r105, r28);

label_0x062d4c: ;
    r107 = DYMsg(r90, @selector(subviews));
    r108 = DYMsg(r88, @selector(addObjectsFromArray:), r107);
    goto label_0x062c48;

label_0x062d74: ;
    goto label_0x062a4c;

label_0x062d7c: ;
    r109 = DYCallSDK(CGRectGetMidX, 0);
    r110 = DYMsg(r28, @selector(convertPoint:toView:), r56, v3);
    r111 = DYCallSDK(CGRectGetMinY, r110, r56);
    r112 = DYMsg(r28, @selector(bounds));
    r113 = DYCallSDK(CGRectGetMinY, r112, r56);
    if (d8 >= ((d0 - d1) + -2)) goto label_0x062ddc;
    goto label_0x062df4;
    r114 = DYCallSDK(CGRectGetMaxY, r113, r56);
    r115 = DYMsg(r28, @selector(bounds));
    r116 = DYCallSDK(CGRectGetMaxY, r115, r56);

label_0x062df4: ;
    if ((w8 & 1)) goto label_0x062e1c;
    if (30 <= 5) goto label_0x062e1c;
    if ((((d1 <= 30) ? w8 : (0 + 1)) & 1)) goto label_0x063408;

label_0x062e1c: ;
    r117 = DYMsg(self, @selector(didShowChat));
    if (!r117) goto label_0x062e84;
    if (d1 > 22) goto label_0x062e84;
    if ((((d14 <= -0.5) ? DYVal(0 ) : DYVal(0)) & 1)) goto label_0x062e84;
    if ((((d14 >= 0.0) ? DYVal(0 ) : DYVal(r70)) & 1)) goto label_0x062e84;
    if ((0 & 1)) goto label_0x063408;
    r118 = DYMsg(self, @selector(stopKeepingKeyboardTail));
    goto label_0x063408;

label_0x062e84: ;
    r119 = DYCallSDK(CGRectGetMaxY);
    if (((d1 + -4) - d0) <= 0.0) goto label_0x062fd8;
    r120 = DYMsg(self, @selector(resolvedMessageListVC));
    r121 = DYMsg(r120, @selector(viewIfLoaded));
    r122 = DYMsg(self, @selector(resolvedInputVC));
    r123 = DYMsg(r122, @selector(viewIfLoaded));
    r124 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    if (!r28) goto label_0x062f9c;

label_0x062f34: ;
    if (r28 == r56) goto label_0x062f9c;
    r125 = DYMsg(r124, @selector(count));
    if (r125 > 5) goto label_0x062f9c;
    if (r28 == r28) goto label_0x062f64;
    r126 = DYMsg(r123, @selector(isDescendantOfView:), r28);
    if ((r126 & 1)) goto label_0x062f9c;

label_0x062f64: ;
    r127 = DYMsg(r124, @selector(insertObject:atIndex:), r28, 0);
    r128 = DYMsg(r28, @selector(superview));
    if (r128) goto label_0x062f34;
    if (!(0 & 1)) goto label_0x062fd0;
    r129 = DYCallSDK(CGRectGetWidth, r128, r28, 0);
    r130 = DYMsg(r56, @selector(bounds));
    r131 = DYCallSDK(CGRectGetWidth, r130, r28, 0);
    if (d14 >= (d0 * 0.72)) goto label_0x062fe0;
    goto label_0x0631f8;
    goto label_0x063204;
    r132 = DYMsg(syncTableBottomSpacingForDock, @selector(tailViewportViews));
    r133 = DYMsg(r132, @selector(allObjects));
    r134 = DYMsg(r133, @selector(isEqualToArray:), r124);
    if ((r134 & 1)) goto label_0x0630f0;
    r135 = DYMsg(objc_getClass("NSPointerArray"), @selector(weakObjectsPointerArray));
    r136 = DYMsg(syncTableBottomSpacingForDock, @selector(setTailViewportViews:), r135);
    r137 = DYMsg(objc_getClass("NSMapTable"), @selector(weakToStrongObjectsMapTable));
    r138 = DYMsg(syncTableBottomSpacingForDock, @selector(setNativeTailViewportFrames:), r137);
    r139 = DYMsg(objc_getClass("NSMapTable"), @selector(weakToStrongObjectsMapTable));
    r140 = DYMsg(syncTableBottomSpacingForDock, @selector(setAppliedTailViewportFrames:), r139);
    r141 = DYMsg(r124, @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, &local_0x310, 16);
    if (!r141) goto label_0x0630ec;

label_0x063098: ;

label_0x06309c: ;
    if ((*DYVal(v8)) == objc_getClass("TKKSChatBackingState")) goto label_0x0630ac;
    r142 = DYCallSDK(objc_enumerationMutation, r124);

label_0x0630ac: ;
    r143 = DYMsg(syncTableBottomSpacingForDock, @selector(tailViewportViews));
    r144 = DYMsg(r143, @selector(addPointer:), v8[0]);
    if ((0 + 1) < r141) goto label_0x06309c;
    r145 = DYMsg(r124, @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, &local_0x310, 16);
    if (r145) goto label_0x063098;
    r146 = DYMsg(r124, @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x290, 16);
    if (!r146) goto label_0x0631f0;

label_0x063114: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x063130;
    r147 = DYCallSDK(objc_enumerationMutation, r124);

label_0x063130: ;
    r148 = DYMsg(syncTableBottomSpacingForDock, @selector(appliedTailViewportFrames));
    r149 = DYMsg(r148, @selector(objectForKey:), v8[0]);
    if (!r149) goto label_0x063190;
    r150 = DYMsg(v8[0], @selector(frame));
    r151 = DYMsg(r149, @selector(CGRectValue));
    r152 = DYCallSDK(CGRectEqualToRect, r151, v8[0]);
    if ((r152 & 1)) goto label_0x0631d0;

label_0x063190: ;
    r153 = DYMsg(syncTableBottomSpacingForDock, @selector(nativeTailViewportFrames));
    r154 = DYMsg(v8[0], @selector(frame));
    r155 = DYMsg(objc_getClass("NSValue"), @selector(valueWithCGRect:), v2);
    r156 = DYMsg(r153, @selector(setObject:forKey:), r155, v8[0]);
    if ((0 + 1) < r146) goto label_0x06311c;
    r157 = DYMsg(r124, @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x290, 16);
    if (r157) goto label_0x063114;

label_0x0631f0: ;

label_0x063204: ;
    r158 = DYCallSDK(CACurrentMediaTime);
    if ((w8 & 1)) goto label_0x063240;
    r159 = DYMsg(syncTableBottomSpacingForDock, @selector(lastTailRepairTime));
    if (d0 == 0.0) goto label_0x063240;
    r160 = DYMsg(syncTableBottomSpacingForDock, @selector(lastTailRepairTime));
    if ((d14 - d0) > 0.1) goto label_0x063404;
    r161 = DYMsg(syncTableBottomSpacingForDock, @selector(setLastTailRepairTime:), v2);
    r162 = DYMsg(r28, @selector(bounds));
    r163 = DYCallSDK(CGRectGetHeight, r162);
    r164 = DYMsg(r28, @selector(contentOffset));
    r165 = DYMsg(syncTableBottomSpacingForDock, @selector(setApplyingTailLayout:), 1);
    r166 = DYMsg(objc_getClass("UIView"), @selector(inheritedAnimationDuration));
    if (!(0 & 1)) goto label_0x063368;
    if (d8 > 0.0) goto label_0x063374;
    r167 = DYMsg(self, @selector(keyboardHideDeadline));
    r168 = DYCallSDK(CACurrentMediaTime, r167, 1);
    if ((d9 - 1.60807e-314) <= 0.0) goto label_0x063374;
    r169 = DYMsg(self, @selector(keyboardHideCurve));
    r170 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 1, &local_0xe0, 0, v5, v6);
    goto label_0x06337c;
    r171 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0xe0);
    goto label_0x06337c;
    r172 = (DYVal(&local_0xe0[0x10]))(&local_0xe0, &local_0xe0, &local_0xe0);
    r173 = DYMsg(syncTableBottomSpacingForDock, @selector(setApplyingTailLayout:), 0);
    if (!0) goto label_0x0633e0;
    r174 = DYMsg(r28, @selector(bounds));
    r175 = DYCallSDK(CGRectGetHeight, r174, 0, &local_0xe0);
    if (1.60807e-314 > 0.5) goto label_0x0633b0;
    r176 = DYMsg(r28, @selector(contentOffset));
    if (1.60807e-314 <= 0.5) goto label_0x0633f0;
    r177 = DYMsg(r28, @selector(bounds));
    r178 = DYCallSDK(CGRectGetHeight, r177, 0, &local_0xe0);
    r179 = DYMsg(r28, @selector(contentOffset));
    r180 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ChatKeyboard] folded during hide duration=%.2.0f height=%.0.0f->%.0.0f offset=%.0.0f->%.0.0f");
    goto label_0x0633f0;

label_0x0633e0: ;
    if (!0) goto label_0x0633f0;
    r181 = DYMsg(self, @selector(stopKeepingKeyboardTail));

label_0x063408: ;
    goto label_0x062a50;

label_0x0625cc: ;
label_0x0626e4: ;
label_0x062704: ;
label_0x062784: ;
label_0x062818: ;
label_0x062838: ;
label_0x06285c: ;
label_0x0628a4: ;
label_0x062998: ;
label_0x062a38: ;
label_0x062a50: ;
label_0x062a54: ;
label_0x062a58: ;
label_0x062a60: ;
label_0x062c48: ;
label_0x062ca8: ;
label_0x062cd8: ;
label_0x062d68: ;
label_0x062d80: ;
label_0x062d84: ;
label_0x062ddc: ;
label_0x062f9c: ;
label_0x062fd0: ;
label_0x062fd8: ;
label_0x062fe0: ;
label_0x0630ec: ;
label_0x0630f0: ;
label_0x06311c: ;
label_0x0631d0: ;
label_0x0631f8: ;
label_0x063240: ;
label_0x063368: ;
label_0x063374: ;
label_0x06337c: ;
label_0x0633b0: ;
label_0x0633f0: ;
label_0x063404: ;
    return;
}

// [0x063414..0x063d84]
- (void)collectVisibleBarButtonsInRoots:(id)collectVisibleBarButtonsInRoots host:(id)host pillY:(double)pillY pillH:(double)pillH rowMaxY:(double)rowMaxY textView:(id)textView skip:(id)skip knownLeft:(id)knownLeft knownRight:(id)knownRight outLeft:(id *)outLeft outRight:(id *)outRight {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108;
    DYVal local_0x130, local_0x170, local_0x1b0, local_0x1f0, local_0x230, local_0x2b0, local_0x330, local_0x3b0, local_0x430, local_0x4b0, local_0x530, local_0x70;
    DYVal local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v29, v3, v8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d13 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r2 = DYMsg(rowMaxY, @selector(countByEnumeratingWithState:objects:count:), &local_0x1f0, &local_0x530, 16);
    if (!r2) goto label_0x063588;

label_0x0634b8: ;

label_0x0634c0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0634d0;
    r3 = DYCallSDK(objc_enumerationMutation, rowMaxY);

label_0x0634d0: ;
    r4 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r4);
    if (!(r5 & 1)) goto label_0x06355c;
    r6 = DYMsg(v8[0], @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, &local_0x4b0, 16);
    if (!r6) goto label_0x06354c;

label_0x063504: ;

label_0x063508: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x063518;
    r7 = DYCallSDK(objc_enumerationMutation, v8[0]);

label_0x063518: ;
    r8 = DYMsg(objc_getClass("UIView"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r8);
    if (!(r9 & 1)) goto label_0x063530;
    r10 = DYMsg(r1, @selector(addObject:), v8[0]);
    if ((0 + 1) < r6) goto label_0x063508;
    r11 = DYMsg(v8[0], @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, &local_0x4b0, 16);
    if (r11) goto label_0x063504;
    goto label_0x06356c;
    r12 = DYMsg(objc_getClass("UIView"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r12, &local_0x1b0, &local_0x4b0);
    if (!(r13 & 1)) goto label_0x06356c;
    r14 = DYMsg(r1, @selector(addObject:), v8[0]);
    if ((0 + 1) < r2) goto label_0x0634c0;
    r15 = DYMsg(rowMaxY, @selector(countByEnumeratingWithState:objects:count:), &local_0x1f0, &local_0x530, 16);
    if (r15) goto label_0x0634b8;
    r16 = DYMsg(textView, @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x430, 16);
    if (!r16) goto label_0x063678;

label_0x0635ac: ;

label_0x0635b4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0635c4;
    r17 = DYCallSDK(objc_enumerationMutation, textView);

label_0x0635c4: ;
    r18 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r18);
    if (!(r19 & 1)) goto label_0x06364c;
    r20 = DYMsg(v8[0], @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x3b0, 16);
    if (!r20) goto label_0x06363c;

label_0x0635f4: ;

label_0x0635f8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x063608;
    r21 = DYCallSDK(objc_enumerationMutation, v8[0]);

label_0x063608: ;
    r22 = DYMsg(objc_getClass("UIView"), @selector(class));
    r23 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r22);
    if (!(r23 & 1)) goto label_0x063620;
    r24 = DYMsg(r1, @selector(addObject:), v8[0]);
    if ((0 + 1) < r20) goto label_0x0635f8;
    r25 = DYMsg(v8[0], @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x3b0, 16);
    if (r25) goto label_0x0635f4;
    goto label_0x06365c;
    r26 = DYMsg(objc_getClass("UIView"), @selector(class));
    r27 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r26, &local_0x130, &local_0x3b0);
    if (!(r27 & 1)) goto label_0x06365c;
    r28 = DYMsg(r1, @selector(addObject:), v8[0]);
    if ((0 + 1) < r16) goto label_0x0635b4;
    r29 = DYMsg(textView, @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x430, 16);
    if (r29) goto label_0x0635ac;

label_0x063678: ;
    r30 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r31 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r32 = DYMsg(collectVisibleBarButtonsInRoots, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x330, 16);
    if (!r32) goto label_0x063730;

label_0x0636d8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0636e8;
    r33 = DYCallSDK(objc_enumerationMutation, collectVisibleBarButtonsInRoots);

label_0x0636e8: ;
    r34 = DYMsg(objc_getClass("UIView"), @selector(class));
    r35 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r34);
    if (!(r35 & 1)) goto label_0x063714;
    r36 = DYMsg(r30, @selector(containsObject:), v8[0]);
    if ((r36 & 1)) goto label_0x063714;
    r37 = DYMsg(r30, @selector(addObject:), v8[0]);
    r38 = DYMsg(r31, @selector(addObject:), v8[0]);
    if ((0 + 1) < r32) goto label_0x0636dc;
    r39 = DYMsg(collectVisibleBarButtonsInRoots, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x330, 16);
    if (r39) goto label_0x0636d8;

label_0x063730: ;
    r40 = DYMsg(r31, @selector(count));
    if (0 >= r40) goto label_0x063abc;
    if (0 > 0x1f3) goto label_0x063abc;
    r41 = DYMsg(r31, @selector(objectAtIndexedSubscript:), 0);
    r42 = DYMsg(r41, @selector(tag));
    if (r42 == 0xf0489) goto label_0x063aa0;
    r43 = DYMsg(objc_getClass("TKKSGlassCardView"), @selector(class));
    r44 = DYCallSDK(objc_opt_isKindOfClass, r41, r43, 0);
    if ((r44 & 1)) goto label_0x063aa0;
    r45 = DYMsg(pillH, @selector(containsObject:), r41);
    if ((r45 & 1)) goto label_0x063aa0;
    if (!pillY) goto label_0x0637d8;
    if (r41 == pillY) goto label_0x063aa0;
    r46 = DYMsg(r41, @selector(isDescendantOfView:), pillY);
    if ((r46 & 1)) goto label_0x063aa0;
    r47 = DYMsg(r41, @selector(isHidden));
    if ((r47 & 1)) goto label_0x063aa0;
    r48 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r49 = DYCallSDK(objc_opt_isKindOfClass, r41, r48, pillY);
    if ((r49 & 1)) goto label_0x063aa0;
    r50 = DYMsg(objc_getClass("UITableView"), @selector(class));
    r51 = DYCallSDK(objc_opt_isKindOfClass, r41, r50, pillY);
    if ((r51 & 1)) goto label_0x063aa0;
    r52 = DYMsg(r41, @selector(superview));
    if (r41 == host) goto label_0x063870;
    if (!r52) goto label_0x063870;
    r53 = DYMsg(r41, @selector(superview));
    r54 = DYMsg(r41, @selector(frame));
    r55 = DYMsg(r53, @selector(convertRect:toView:), host, v3);
    r56 = DYCallSDK(CGRectGetMinY, r53, r50, host);
    if ((d8 + -36) > ((d8 + d10) + 28)) goto label_0x063aa0;
    r57 = DYCallSDK(CGRectGetMaxY, r56, r50, host);
    if ((d8 + -36) > d1) goto label_0x063aa0;
    r58 = DYMsg(r41, @selector(bounds));
    r59 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r60 = DYCallSDK(objc_opt_isKindOfClass, r41, r59, host);
    if (!(r60 & 1)) goto label_0x06389c;
    r61 = DYMsg(objc_getClass("UITextField"), @selector(class));
    r62 = DYCallSDK(objc_opt_isKindOfClass, r41, r61, host);
    if (!(r62 & 1)) goto label_0x0638a8;

label_0x06389c: ;
    if (!0) goto label_0x0638e4;
    goto label_0x063938;

label_0x0638a8: ;
    if (0) goto label_0x063938;

label_0x0638e4: ;
    if (d11 > 16) goto label_0x063938;
    r63 = DYMsg(r41, @selector(gestureRecognizers));
    r64 = DYMsg(r63, @selector(count));
    if (!r64) goto label_0x063940;
    r65 = DYMsg(r41, @selector(isUserInteractionEnabled));
    if (!(r65 & 1)) goto label_0x063940;
    if (!(0 & 1)) goto label_0x06396c;
    goto label_0x0639e8;

label_0x063938: ;
    if (0) goto label_0x0639e8;
    goto label_0x0639f0;
    r66 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r67 = DYCallSDK(objc_opt_isKindOfClass, r41, r66);
    if (!(r67 & 1)) goto label_0x0639e0;
    r68 = DYMsg(r41, @selector(image));
    if ((0 & 1)) goto label_0x0639e8;
    if (!r68) goto label_0x0639f0;
    r69 = DYMsg(r41, @selector(superview));

label_0x063988: ;
    if (0 > 2) goto label_0x063a88;
    if (!r69) goto label_0x063a88;
    r70 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r71 = DYCallSDK(objc_opt_isKindOfClass, r69, r70);
    if (!(r71 & 1)) goto label_0x0639c0;
    r72 = DYMsg(r69, @selector(bounds));
    if (d2 > 92) goto label_0x0639c0;
    r73 = DYMsg(r69, @selector(bounds));
    if (d3 <= 76) goto label_0x063aac;

label_0x0639c0: ;
    r74 = DYMsg(r69, @selector(superview));
    goto label_0x063988;
    if (!((0 + 1) & 1)) goto label_0x0639f0;
    r75 = DYMsg(r1, @selector(addObject:), r41);
    goto label_0x063a98;
    r76 = DYMsg(r41, @selector(subviews));
    r77 = DYMsg(r76, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x2b0, 16);
    if (!r77) goto label_0x063a70;

label_0x063a20: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x063a30;
    r78 = DYCallSDK(objc_enumerationMutation, r76);

label_0x063a30: ;
    r79 = DYMsg(r30, @selector(containsObject:), v8[0]);
    if ((r79 & 1)) goto label_0x063a54;
    r80 = DYMsg(r30, @selector(addObject:), v8[0]);
    r81 = DYMsg(r31, @selector(addObject:), v8[0]);
    if ((0 + 1) < r77) goto label_0x063a24;
    r82 = DYMsg(r76, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x2b0, 16);
    if (r82) goto label_0x063a20;
    goto label_0x063aa0;

label_0x063a88: ;
    r83 = DYMsg(r1, @selector(addObject:), r41);

label_0x063a98: ;

label_0x063aa0: ;
    goto label_0x063764;
    goto label_0x063a8c;
    r84 = DYMsg(host, @selector(bounds));
    r85 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r86 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r87 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r88 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x230, 16);
    if (!r88) goto label_0x063d18;

label_0x063b70: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x063b80;
    r89 = DYCallSDK(objc_enumerationMutation, r1);
    if (!(*DYVal(v8))[0]) goto label_0x063bbc;

label_0x063b94: ;
    if ((0 & 1)) goto label_0x063bbc;
    r90 = DYMsg(pillH, @selector(containsObject:), (*DYVal(v8))[0]);
    r91 = DYMsg((*DYVal(v8))[0], @selector(superview));
    if (r91) goto label_0x063b94;
    if ((r90 & 1)) goto label_0x063cfc;
    r92 = hook_or_fn_0x071754((*DYVal(v8))[0], collectVisibleBarButtonsInRoots, (*DYVal(v8))[0]);
    r93 = hook_or_fn_0x071690((*DYVal(v8))[0], r92, (*DYVal(v8))[0]);
    if (!r93) goto label_0x063cfc;
    r94 = DYMsg(r87, @selector(containsObject:), (*DYVal(v8))[0]);
    if ((r94 & 1)) goto label_0x063cfc;
    r95 = DYMsg((*DYVal(v8))[0], @selector(tag));
    if (r95 == 0xf0489) goto label_0x063cfc;
    r96 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r96 & 1)) goto label_0x063cfc;
    r97 = DYMsg((*DYVal(v8))[0], @selector(superview));
    if (!r97) goto label_0x063cfc;
    if (!pillY) goto label_0x063c48;
    if ((*DYVal(v8))[0] == pillY) goto label_0x063cfc;
    r98 = DYMsg((*DYVal(v8))[0], @selector(isDescendantOfView:), pillY);
    if ((r98 & 1)) goto label_0x063cfc;
    r99 = DYMsg((*DYVal(v8))[0], @selector(alpha));
    if (d0 > d13) goto label_0x063cfc;
    r100 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    if (d2 > 92) goto label_0x063cfc;
    r101 = DYMsg((*DYVal(v8))[0], @selector(superview));
    r102 = DYMsg((*DYVal(v8))[0], @selector(frame));
    r103 = DYMsg(r101, @selector(convertRect:toView:), host, v3);
    r104 = DYCallSDK(CGRectGetMidY, r101, r92, host);
    if (76 > d15) goto label_0x063cfc;
    r105 = DYCallSDK(CGRectGetMidX, r104, r92, host);
    if (d8 > -6) goto label_0x063cfc;
    r106 = DYMsg(r87, @selector(addObject:), (*DYVal(v8))[0]);
    if (d8 <= -6) goto label_0x063cf8;
    if (d8 < -6) goto label_0x063cfc;
    r107 = DYMsg(r86, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r88) goto label_0x063b74;
    r108 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x230, 16);
    if (r108) goto label_0x063b70;
    *v29[0x10] = r85;
    *v29[0x18] = r86;
    if (stack_chk_guard != v29[0x18]) goto label_0x063d80;
    return;

label_0x063d80: ;

label_0x063530: ;
label_0x06354c: ;
label_0x06355c: ;
label_0x06356c: ;
label_0x063588: ;
label_0x063620: ;
label_0x06363c: ;
label_0x06364c: ;
label_0x06365c: ;
label_0x0636dc: ;
label_0x063714: ;
label_0x063764: ;
label_0x0637d8: ;
label_0x063870: ;
label_0x063940: ;
label_0x06396c: ;
label_0x0639e0: ;
label_0x0639e8: ;
label_0x0639f0: ;
label_0x063a24: ;
label_0x063a54: ;
label_0x063a70: ;
label_0x063a8c: ;
label_0x063aac: ;
label_0x063abc: ;
label_0x063b74: ;
label_0x063b80: ;
label_0x063bbc: ;
label_0x063c48: ;
label_0x063cf8: ;
label_0x063cfc: ;
label_0x063d18: ;
    return;
}

// [0x063d84..0x063de0]
- (void)polishInputBar {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    r1 = DYMsg(self, @selector(polishingInputBar));
    if ((r1 & 1)) goto label_0x063dd8;
    r2 = DYMsg(self, @selector(setPolishingInputBar:), 1);
    r3 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x8);
    r4 = DYMsg(self, @selector(setPolishingInputBar:), 0);

label_0x063dd8: ;
    return;
}

// [0x063de0..0x069e30] // Keys: DYInsChatInputGlass, DYInsChatPanelGlass
- (void)updateInputBarAppearance {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160;
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240;
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272;
    DYVal r273, r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288;
    DYVal r289, r290, r291, r292, r293, r294, r295, r296, r297, r298, r299, r300, r301, r302, r303, r304;
    DYVal r305, r306, r307, r308, r309, r310, r311, r312, r313, r314, r315, r316, r317, r318, r319, r320;
    DYVal r321, r322, r323, r324, r325, r326, r327, r328, r329, r330, r331, r332, r333, r334, r335, r336;
    DYVal r337, r338, r339, r340, r341, r342, r343, r344, r345, r346, r347, r348, r349, r350, r351, r352;
    DYVal r353, r354, r355, r356, r357, r358, r359, r360, r361, r362, r363, r364, r365, r366, r367, r368;
    DYVal r369, r370, r371, r372, r373, r374, r375, r376, r377, r378, r379, r380, r381, r382, r383, r384;
    DYVal r385, r386, r387, r388, r389, r390, r391, r392, r393, r394, r395, r396, r397, r398, r399, r400;
    DYVal r401, r402, r403, r404, r405, r406, r407, r408, r409, r410, r411, r412, r413, r414, r415, r416;
    DYVal r417, r418, r419, r420, r421, r422, r423, r424, r425, r426, r428, r429, r430, r431, r432, r433;
    DYVal r434, r435, r436, r437, r438, r439, r440, r441, r442, r443, r444, r445, r446, r447, r448, r449;
    DYVal r450, r451, r452, r453, r454, r455, r456, r457, r458, r459, r460, r461, r462, r463, r464, r465;
    DYVal r466, r467, r468, r469, r470, r471, r472, r473, r474, r475, r476, r477, r478, r479, r480, r481;
    DYVal r482, r483, r484, r485, r486, r487, r488, r489, r490, r491, r492, r493, r494, r495, r496, r497;
    DYVal r498, r499, r500, r501, r502, r503, r504, r505, r506, r507, r508, r509, r510, r511, r512, r513;
    DYVal r514, r515, r516, r517, r518, r519, r520, r521, r522, r523, r524, r525, r526, r527, r528, r529;
    DYVal r530, r531, r532, r533, r534, r535, r536, r537, r538, r539, r540, r541, r542, r543, r544, r545;
    DYVal r546, r547, r548, r549, r550, r551, r552, r553, r554, r555, r556, r557, r558, r559, r560, r561;
    DYVal r562, r563, r564, r565, r566, r567, r568, r569, r570, r571, r572, r573, r575, r576, r577, r578;
    DYVal r579, r580, r581, r582, r583, r584, r585, r586, r587, r588, r589, r590, r591, r592, r593, r594;
    DYVal r595, r596, r597, r598, r599, r600, r601, r602, r603, r604, r605, r606, r607, r608, r609, r610;
    DYVal r611, r612, r613, r614, r615, r616, r617, r618, r619, r620, r621, r622, r623, r624, r625, r626;
    DYVal r627, r628, r629, r630, r631, r632, r633, r634, r635, r636, r637, r638, r639, r640, r641, r642;
    DYVal r643, r644, r645, r646, r647, r648, r649, r650, r651, r652, r653, r654, r655, r656, r657, r658;
    DYVal r659, r660, r661, r662, r663, r664, r665, r666, r667, r668, r669, r670, r671, r672, r673, r674;
    DYVal r675, r676, r677, r678, r679, r680, r681, r682, r683, r684, r685, r686, r687, r688, r689, r690;
    DYVal r691, r692, r693, r694, r695, r696, r697, r698, r699, r700, r701, r702, r703, r704, r705, r706;
    DYVal r707, r708, r709, r710, r711, r712, r713, r714, r715, r716, r717, r718, r719, r720, r721, r722;
    DYVal r723, r724, r725, r726, r727, r728, r729, r730, r731, r732, r733, r734, r735, r736, r737, r738;
    DYVal r739, r740, r741, r742, r743, r744, r745, r746, r747, r748, r749, r750, r751, r752, r753, r754;
    DYVal r755, r756, r757, r758, r759, r760, r761, r762, r763, r764, r765, r766, r767, r768, r769, r770;
    DYVal r771, r772, r773, r774, r775, r776, r777, r778, r779, r780, r781, r782, r783, r784, r785, r786;
    DYVal r787, r788, r789, r790, r791, r792, r793, r794, r795, r796, r797, r798, r799, r800, r801, r802;
    DYVal r803, r804, r805, r806, r807, r808, r809, r810, r811, r812, r813, r814, r815, r816, r817, r818;
    DYVal r819, r820, r821, r822, r823, r824, r825, r826, r827, r828, r829, r830, r831, r832, r833, r834;
    DYVal r835, r836, r837, r838, r839, r840, r841, r842, r843, r844, r845, r846, r847, r848, r849, r850;
    DYVal r851, r852, r853, r854, r855, r856, r857, r858, r859, r860, r861, r862, r863, r864, r865, r866;
    DYVal r867, r868, r869, r870, r871, r872, r873, r874, r875, r876, r877, r878, r879, r880, r881, r882;
    DYVal r884, r885, r886, r887, r888, r889, r890, r891, r892, r893, r894, r895, r896, r897, r898, r899;
    DYVal r900, r901, r902, r903, r904, r905, r906, r907, r908, r909, r910, r911, r912, r913, r914, r915;
    DYVal r916, r917, r918, r919, r920, r921, r922, r923, r924, r925, r926, r927, r928, r929, r930, r931;
    DYVal r932, r933, r934, r935, tmp427, tmp574, tmp883;
    DYVal local_0x1000, local_0x430, local_0x470, local_0x4b8, local_0x4e0, local_0x520, local_0x560, local_0x5a0, local_0x5e0, local_0x620, local_0x660, local_0x6a0;
    DYVal local_0x6e0, local_0x720, local_0x760, local_0x7a0, local_0x7e0, local_0x820, local_0x860, local_0x8a0, local_0x8e0, local_0x920, local_0x960, local_0x968;
    DYVal local_0x970, local_0x9b0, local_0x9f0, local_0xa30, local_0xa70, local_0xab0, local_0xaf0, local_0xb30, local_0xbb0, local_0xc30, local_0xc48, local_0xcc8;
    DYVal local_0xcd8, local_0xd58, local_0xdd8, local_0xe58, local_0xe68, local_0xee8, local_0xf68, local_0xfe8;
    DYVal stack_chk_guard, v0, v10, v11, v12, v2, v3, v30, v4, v5, v6, v7, v8, v9, w1, w9;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d12 = 0.0, d13 = 0.0, d14 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = (chkstk_darwin)(self, v30);
    r2 = DYMsg(r1, @selector(resolvedInputVC));
    if (!r2) goto label_0x069c90;
    r3 = DYMsg(r2, @selector(isViewLoaded));
    if (!r3) goto label_0x069c90;
    r4 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r5 = DYMsg(r4, @selector(chatGlassEnabled));
    r6 = DYMsg(r1, @selector(effectiveLightBackdrop));
    r7 = DYMsg(r2, @selector(view));
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"inputBarElementContainer"]);
    r9 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"textViewBackgroundView"]);
    r10 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"bottomBackgroundView"]);
    r11 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"textViewAboveBackgroundView"]);
    r12 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"textViewBackgroundMaskView"]);
    r13 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"blurView"]);
    r14 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"textViewBackgroundViewBlurView"]);
    r15 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"separatorLine"]);
    r16 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"textView"]);
    r17 = hook_or_fn_0x07132c(r16, v30, r2, @[@"textView"]);
    if (!r17) goto label_0x064048;
    r18 = DYCallSDK(objc_getAssociatedObject, r17, g_data_0x88b1e0, r2, @[@"textView"]);
    if (!r18) goto label_0x064048;
    r19 = DYMsg(r18, @selector(editing));
    r20 = DYMsg(r17, @selector(isFirstResponder));
    r21 = DYMsg(r18, @selector(revision));
    r22 = DYMsg(r4, @selector(wallpaperRevision));
    r23 = DYMsg(r18, @selector(style));
    r24 = DYMsg(r17, @selector(traitCollection));
    r25 = DYMsg(r24, @selector(userInterfaceStyle));
    r26 = DYMsg(r18, @selector(light));
    goto label_0x06404c;

label_0x064048: ;

label_0x06404c: ;
    r27 = DYCallSDK(objc_getAssociatedObject, r2, g_data_0x88b1b0);
    if ((((r27 == 0) ? DYVal(0 ) : DYVal(r5)) & 1)) goto label_0x069c58;
    if (!r5) goto label_0x06409c;
    r28 = hook_or_fn_0x0713a4(r2, g_data_0x88b1b0);
    r29 = DYMsg(r1, @selector(isMultiselectMode));
    if (r17) goto label_0x0640a8;
    goto label_0x0640ec;

label_0x06409c: ;
    if (!r17) goto label_0x0640ec;

label_0x0640a8: ;
    r30 = DYCallSDK(objc_getAssociatedObject, r17, g_data_0x88b1e8);
    if (0 == (r30 != 0)) goto label_0x0640ec;
    r31 = DYCallSDK(objc_setAssociatedObject, r17, g_data_0x88b1e8, ((0 != 0) ? DYVal(kCFBooleanTrue ) : DYVal(0)), 1);
    r32 = DYMsg(r17, @selector(setNeedsDisplay));

label_0x0640ec: ;
    r33 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"audioInputView", @"audioView"]);
    r34 = DYMsg(r2, @selector(valueForKey:), @"_inputBarContainer");

label_0x064128: ;
    r35 = DYMsg(r1, @selector(inputBgComponent));
    r36 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r35, @[@"backgroundView"]);
    r37 = DYMsg(r1, @selector(inputBgComponent));
    r38 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r37, @[@"panelBackgroundView"]);
    r39 = DYCallSDK(objc_getAssociatedObject, r2, g_data_0x88b1b8, r37, @[@"panelBackgroundView"]);
    if (((r39 != 0) ? DYVal(0 ) : DYVal(r5)) != 1) goto label_0x0641e0;
    r40 = DYMsg(DYMsg(objc_getClass("TKKSChatInputDockState"), @selector(alloc)), @selector(init));
    r41 = DYCallSDK(objc_setAssociatedObject, r2, g_data_0x88b1b8, r40, 1);

label_0x0641e0: ;
    r42 = DYMsg(r40, @selector(inkEditor));
    if (!r42) goto label_0x064240;
    r43 = DYMsg(r40, @selector(inkEditor));
    if ((r37 & 1)) goto label_0x064240;
    r44 = DYMsg(r40, @selector(inkEditor));
    r45 = hook_or_fn_0x0588d8(r44);
    r46 = DYMsg(r40, @selector(setInkEditor:), 0);

label_0x064240: ;
    if (!r40) goto label_0x0642c8;
    r47 = DYMsg(r40, @selector(emojiPanelOpen));
    if (0 == r47) goto label_0x0642a0;
    r48 = DYMsg(r40, @selector(setEmojiPanelOpen:), 0);
    r49 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r2, @[@"currentInputType"], -1);
    r50 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"DYMsg(ChatEmoji, @selector(r43)) panel=%d inputType=%ld");

label_0x0642a0: ;
    if ((r5 & 1)) goto label_0x0642cc;
    r51 = DYMsg(r40, @selector(hideAllDecorations));
    r52 = DYMsg(r40, @selector(setHasFoldedTail:), 0);
    r53 = DYMsg(r1, @selector(syncTableBottomSpacingForDock:idle:), r40, 0);
    goto label_0x064324;

label_0x0642c8: ;
    if (!(r5 & 1)) goto label_0x064324;

label_0x0642cc: ;
    r54 = DYMsg(objc_getClass("UIView"), @selector(class));
    r55 = DYCallSDK(objc_opt_isKindOfClass, r8, r54);
    if ((r55 & 1)) goto label_0x064348;
    r56 = DYMsg(objc_getClass("UIView"), @selector(class));
    r57 = DYCallSDK(objc_opt_isKindOfClass, r34, r56);
    if ((r57 & 1)) goto label_0x064348;
    r58 = DYMsg(objc_getClass("UIView"), @selector(class));
    r59 = DYCallSDK(objc_opt_isKindOfClass, r9, r58);
    if (!(r59 & 1)) goto label_0x064348;
    r60 = DYMsg(r9, @selector(superview));
    goto label_0x06434c;

label_0x064324: ;
    r61 = DYMsg(r1, @selector(applyTextViewExtraLeftPadding:rightPadding:caretCenter:textZone:inHost:toTextViewWrapper:), 0, r16, v4, v5, v6, v7);
    goto label_0x069c44;

label_0x06434c: ;
    if (!r60) goto label_0x064364;
    r62 = DYMsg(r60, @selector(bounds));
    if (d2 <= 120) goto label_0x064370;

label_0x064364: ;
    r63 = DYMsg(r40, @selector(hideAllDecorations));
    goto label_0x069c3c;
    r64 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r65 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"emoticonView"]);
    if (r65) goto label_0x0643d4;
    r66 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x0643d4: ;
    r67 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"panelsContainer"]);
    if (r67) goto label_0x064414;
    r68 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x064414: ;
    r69 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"chatPanelView"]);
    if (r69) goto label_0x064458;
    r70 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x064458: ;
    r71 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"plusPanelView"]);
    if (r71) goto label_0x064498;
    r72 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x064498: ;
    r73 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"morePanelView"]);
    if (r73) goto label_0x0644d8;
    r74 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x0644d8: ;
    r75 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (&local_0x1000 + 0x858), 5);
    if (!(r73 == 0)) goto label_0x06450c;

label_0x06450c: ;
    if (!(r71 == 0)) goto label_0x064520;

label_0x064520: ;
    if (!(r69 == 0)) goto label_0x064534;

label_0x064534: ;
    if (!(r67 == 0)) goto label_0x064548;

label_0x064548: ;
    if (!(r65 == 0)) goto label_0x064560;

label_0x064560: ;
    r76 = DYMsg(r75, @selector(countByEnumeratingWithState:objects:count:), &local_0xa70, (&local_0x1000 + 0x880), 16);
    if (!r76) goto label_0x0645f4;

label_0x064580: ;

label_0x064584: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x064594;
    r77 = DYCallSDK(objc_enumerationMutation, r75);

label_0x064594: ;
    r78 = DYMsg(objc_getClass("UIView"), @selector(class));
    r79 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r78);
    if ((v8[0] != r60) != 1) goto label_0x0645d4;
    r80 = DYMsg(r60, @selector(isDescendantOfView:), v8[0]);
    if ((r80 & 1)) goto label_0x0645d4;
    r81 = DYMsg(r64, @selector(addObject:), v8[0]);
    if ((0 + 1) < r76) goto label_0x064584;
    r82 = DYMsg(r75, @selector(countByEnumeratingWithState:objects:count:), &local_0xa70, (&local_0x1000 + 0x880), 16);
    if (r82) goto label_0x064580;
    r83 = DYMsg(r2, @selector(valueForKey:), @"_panelsContainer");
    r84 = DYMsg(objc_getClass("UIView"), @selector(class));
    r85 = DYCallSDK(objc_opt_isKindOfClass, r83, r84, @"_panelsContainer", (&local_0x1000 + 0x880));
    if ((r83 != r60) != 1) goto label_0x064648;
    r86 = DYMsg(r60, @selector(isDescendantOfView:), r83);
    if ((r86 & 1)) goto label_0x064648;
    r87 = DYMsg(r64, @selector(addObject:), r83);

label_0x06464c: ;
    r88 = DYMsg(r60, @selector(subviews));
    r89 = DYMsg(r88, @selector(countByEnumeratingWithState:objects:count:), &local_0xa30, (&local_0x1000 + 0x7d8), 16);
    if (!r89) goto label_0x0648a0;

label_0x0646a8: ;

label_0x0646ac: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0646bc;
    r90 = DYCallSDK(objc_enumerationMutation, r88);

label_0x0646bc: ;
    r91 = DYMsg(v8[0], @selector(isHidden));
    if ((r91 & 1)) goto label_0x06487c;
    r92 = DYMsg(v8[0], @selector(alpha));
    if (d0 > d11) goto label_0x06487c;
    r93 = DYMsg(objc_getClass("TKKSGlassCardView"), @selector(class));
    r94 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r93);
    if ((r94 & 1)) goto label_0x06487c;
    r95 = DYMsg(v8[0], @selector(tag));
    if (v8[0] == r16) goto label_0x06487c;
    r96 = DYMsg(objc_getClass("UIView"), @selector(class));
    r97 = DYCallSDK(objc_opt_isKindOfClass, r16, r96);
    if (!(r97 & 1)) goto label_0x064738;
    r98 = DYMsg(r16, @selector(isDescendantOfView:), v8[0]);
    if ((r98 & 1)) goto label_0x06487c;
    r99 = DYMsg(v8[0], @selector(frame));
    if (d1 > 40) goto label_0x06487c;
    r100 = DYMsg(r60, @selector(bounds));
    if (d10 > (d2 * d12)) goto label_0x06487c;
    r101 = DYMsg(v8[0], @selector(subviews));
    r102 = DYMsg(r101, @selector(countByEnumeratingWithState:objects:count:), &local_0x9f0, (&local_0x1000 + 0x758), 16);
    if (!r102) goto label_0x064814;

label_0x0647b4: ;

label_0x0647b8: ;
    if ((*DYVal(v8)) == ((*DYVal(0x4059000000000000)))) goto label_0x0647c8;
    r103 = DYCallSDK(objc_enumerationMutation, r101);

label_0x0647c8: ;
    r104 = DYMsg(v8[0], @selector(isHidden));
    if ((r104 & 1)) goto label_0x0647f4;
    r105 = DYMsg(v8[0], @selector(alpha));
    if (d0 <= d11) goto label_0x0647f4;
    r106 = DYMsg(v8[0], @selector(bounds));
    if (d3 >= 100) goto label_0x06481c;
    if ((0 + 1) < r102) goto label_0x0647b8;
    r107 = DYMsg(r101, @selector(countByEnumeratingWithState:objects:count:), &local_0x9f0, (&local_0x1000 + 0x758), 16);
    if (r107) goto label_0x0647b4;

label_0x064814: ;
    goto label_0x064820;

label_0x06481c: ;
    r108 = DYMsg(v8[0], @selector(class));
    r109 = DYCallSDK(NSStringFromClass, r108);
    if ((1 & 1)) goto label_0x064864;
    r110 = DYMsg(r109, @selector(containsString:), @"Panel");
    if ((r110 & 1)) goto label_0x064864;
    r111 = DYMsg(r109, @selector(containsString:), @"Emoticon");
    if (!r111) goto label_0x064878;

label_0x064864: ;
    r112 = DYMsg(r64, @selector(addObject:), v8[0]);
    if (d9 <= d8) goto label_0x064878;
    if ((0 + 1) < r89) goto label_0x0646ac;
    r113 = DYMsg(r88, @selector(countByEnumeratingWithState:objects:count:), &local_0xa30, (&local_0x1000 + 0x7d8), 16);
    if (r113) goto label_0x0646a8;
    goto label_0x0648a4;
    r114 = DYMsg(r60, @selector(bounds));
    if (!0) goto label_0x064970;
    r115 = DYMsg(r64, @selector(containsObject:), r65);
    if (!r115) goto label_0x064970;
    r116 = DYMsg(r65, @selector(window));
    r117 = DYMsg(r60, @selector(window));
    if (!(r116 == r117)) goto label_0x064970;
    r118 = DYMsg(r65, @selector(bounds));
    r119 = DYMsg(r65, @selector(convertRect:toView:), r60, (&local_0x1000 + 0x7d8));
    r120 = hook_or_fn_0x071524(r119, r60, (&local_0x1000 + 0x7d8));
    r121 = DYCallSDK(CGRectGetMinY, r120, r60, (&local_0x1000 + 0x7d8));
    r122 = DYCallSDK(CGRectGetMinY, r121, r60, (&local_0x1000 + 0x7d8));
    if (d13 < (d0 + 44)) goto label_0x064970;
    r123 = DYCallSDK(CGRectGetWidth, r122, r60, (&local_0x1000 + 0x7d8));
    if ((d0 + 44) < 120) goto label_0x064970;
    r124 = DYCallSDK(CGRectGetHeight, r123, r60, (&local_0x1000 + 0x7d8));
    if ((d0 + 44) >= 28) goto label_0x069d7c;

label_0x064970: ;

label_0x064978: ;
    if (d8 < 1.79769e+308) goto label_0x0649cc;
    r125 = DYMsg(r60, @selector(bounds));
    r126 = DYMsg(r60, @selector(bounds));
    r127 = hook_or_fn_0x071524(r126);

label_0x0649cc: ;
    if (((d8 <= 1.79769e+308) ? 0 : (0 + 1)) != 1) goto label_0x064a8c;
    r128 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r129 = DYMsg(r128, @selector(boolForKey:), @"DYInsChatPanelGlass");
    if (!r129) goto label_0x064a18;
    goto label_0x064a44;

label_0x064a18: ;
    r130 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r131 = DYMsg(r130, @selector(boolForKey:), @"DYInsChatInputGlass");
    if (!r131) goto label_0x064a80;
    r132 = DYMsg(objc_getClass("UIView"), @selector(class));
    r133 = DYCallSDK(objc_opt_isKindOfClass, r38, r132, @"DYInsChatInputGlass");
    if (!(r133 & 1)) goto label_0x064a80;
    r134 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r135 = DYMsg(r40, @selector(setBackingForView:color:hide:clearBorder:), r38, r134, 0, 0);
    goto label_0x064a8c;

label_0x064a80: ;
    r136 = DYMsg(r40, @selector(restoreNativeBackingForView:), r38);
    r137 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r138 = DYMsg(r40, @selector(setBackingForView:color:hide:clearBorder:), r7, r137, 0, 0);
    if (r10) goto label_0x064ae0;
    r139 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x064ae0: ;
    if (r11) goto label_0x064b04;
    r140 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x064b04: ;
    if (r12) goto label_0x064b28;
    r141 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x064b28: ;
    if (r13) goto label_0x064b4c;
    r142 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x064b4c: ;
    if (r14) goto label_0x064b70;
    r143 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x064b70: ;
    if (r36) goto label_0x064b94;
    r144 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x064b94: ;
    if (r15) goto label_0x064bb8;
    r145 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x064bb8: ;
    if (r34) goto label_0x064be0;
    r146 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x064be0: ;
    r147 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (&local_0x1000 + 0x698), 8);
    if (!(v8 == 0)) goto label_0x064c14;

label_0x064c14: ;
    if (r15) goto label_0x064c20;

label_0x064c20: ;
    if (r36) goto label_0x064c2c;

label_0x064c2c: ;
    if (r14) goto label_0x064c38;

label_0x064c38: ;
    if (r13) goto label_0x064c44;

label_0x064c44: ;
    if (r12) goto label_0x064c50;

label_0x064c50: ;
    if (r11) goto label_0x064c5c;

label_0x064c5c: ;
    if (r10) goto label_0x064c68;

label_0x064c68: ;
    r148 = DYMsg(r147, @selector(countByEnumeratingWithState:objects:count:), &local_0x9b0, (&local_0x1000 + 0x6d8), 16);
    if (!r148) goto label_0x064dc8;

label_0x064c88: ;

label_0x064c8c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x064c9c;
    r149 = DYCallSDK(objc_enumerationMutation, r147);

label_0x064c9c: ;
    r150 = DYMsg(objc_getClass("UIView"), @selector(class));
    r151 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r150);
    if (!(r151 & 1)) goto label_0x064da8;
    r152 = hook_or_fn_0x0715f4(v8[0], r64);
    if ((r152 & 1)) goto label_0x064da8;
    r153 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r154 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r153);
    if (!(r139 & 1)) goto label_0x064d78;
    r155 = DYMsg(r64, @selector(countByEnumeratingWithState:objects:count:), &local_0x970, (&local_0x1000 + 0x618), 16);
    if (!r155) goto label_0x064d74;

label_0x064d24: ;

label_0x064d28: ;
    if ((*DYVal(v8)) == (*(v8[0] == r15))) goto label_0x064d3c;
    r156 = DYCallSDK(objc_enumerationMutation, r64);

label_0x064d3c: ;
    r157 = DYMsg(v8[0], @selector(isDescendantOfView:), v8[0]);
    if ((r157 & 1)) goto label_0x064da0;
    if ((0 + 1) < r155) goto label_0x064d28;
    r158 = DYMsg(r64, @selector(countByEnumeratingWithState:objects:count:), &local_0x970, (&local_0x1000 + 0x618), 16);
    if (r158) goto label_0x064d24;
    r159 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r160 = DYMsg(r40, @selector(setBackingForView:color:hide:clearBorder:), v8[0], r159, 16, 0);
    goto label_0x064da4;

label_0x064da0: ;
    if ((0 + 1) < r148) goto label_0x064c8c;
    r161 = DYMsg(r147, @selector(countByEnumeratingWithState:objects:count:), &local_0x9b0, (&local_0x1000 + 0x6d8), 16);
    if (r161) goto label_0x064c88;
    if ((((d8 <= 1.79769e+308) ? 0 : (0 + 1)) & 1)) goto label_0x064e58;
    r162 = DYMsg(objc_getClass("UIView"), @selector(class));
    r163 = DYCallSDK(objc_opt_isKindOfClass, r38, r162, &local_0x9b0, (&local_0x1000 + 0x6d8));
    if (!(r163 & 1)) goto label_0x064e58;
    if (!(((r21 != r22) ? DYVal(r26 ) : DYVal(r6)) & 1)) goto label_0x064e18;
    r164 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), &local_0x9b0, (&local_0x1000 + 0x6d8));
    goto label_0x064e40;

label_0x064e18: ;
    r165 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r166 = DYMsg(r40, @selector(setBackingForView:color:hide:clearBorder:), r38, r165, 0, 0);
    r167 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r168 = DYMsg(r40, @selector(setBackingForView:color:hide:clearBorder:), r60, r167, 0, 0);
    r169 = DYMsg(objc_getClass("UIView"), @selector(class));
    r170 = DYCallSDK(objc_opt_isKindOfClass, r9, r169, r60, r167);
    if (!(r170 & 1)) goto label_0x064eb0;
    r171 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r172 = DYMsg(r40, @selector(setBackingForView:color:hide:clearBorder:), r9, r171, 0, 1);
    r173 = DYMsg(objc_getClass("UIView"), @selector(class));
    r174 = DYCallSDK(objc_opt_isKindOfClass, r16, r173, r9, r171);
    if (!(r174 & 1)) goto label_0x064f60;
    r175 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r176 = DYMsg(r40, @selector(setBackingForView:color:hide:clearBorder:), r16, r175, 0, 0);
    r177 = DYMsg(r16, @selector(superview));
    if (!r177) goto label_0x064f60;
    r178 = DYMsg(r16, @selector(superview));
    if (((r178 == r60) & 1)) goto label_0x064f60;
    r179 = DYMsg(r16, @selector(superview));
    r180 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r181 = DYMsg(r40, @selector(setBackingForView:color:hide:clearBorder:), r179, r180, 0, 0);
    r182 = DYMsg(objc_getClass("UIView"), @selector(class));
    r183 = DYCallSDK(objc_opt_isKindOfClass, r33, r182, r179, r180);
    if (!(r183 & 1)) goto label_0x064f98;
    r184 = DYMsg(r64, @selector(setByAddingObject:), r33);
    goto label_0x064fa0;

label_0x064f98: ;

label_0x064fa0: ;
    r185 = DYMsg(r1, @selector(clearOpaqueInputPillWrappersIn:depth:dock:panels:), r60, 4, r40, r64);
    r186 = DYMsg(r60, @selector(bounds));
    r187 = DYMsg(objc_getClass("UIView"), @selector(class));
    r188 = DYCallSDK(objc_opt_isKindOfClass, r9, r187, r60, 4);
    if (!(r188 & 1)) goto label_0x065004;
    r189 = DYMsg(r9, @selector(bounds));
    if (d3 < 28) goto label_0x065004;
    r190 = DYMsg(r9, @selector(bounds));
    if (d3 <= 140) goto label_0x0666e0;
    r191 = DYMsg(objc_getClass("UIView"), @selector(class));
    r192 = DYCallSDK(objc_opt_isKindOfClass, r16, r191, r60, 4);
    if (!(r192 & 1)) goto label_0x065054;
    r193 = DYMsg(r16, @selector(superview));
    if (!r193) goto label_0x065050;
    r194 = DYMsg(r16, @selector(isHidden));
    if ((r194 & 1)) goto label_0x065050;
    r195 = DYMsg(r16, @selector(bounds));
    if (d3 >= 28) goto label_0x06800c;
    r196 = DYCallSDK(CGRectGetHeight, r193, r191, r60, 4);
    r197 = DYCallSDK(CGRectGetHeight, r196, r191, r60, 4);

label_0x065088: ;
    if (!((d8 <= 1.79769e+308) ? 0 : (0 + 1))) goto label_0x0650d0;
    r198 = DYCallSDK(CGRectGetMinY);
    r199 = DYCallSDK(CGRectGetMaxY, r198);

label_0x0650d0: ;
    if (!r40) goto label_0x0650fc;
    r200 = DYMsg(r40, @selector(setToolHost:), 0);
    r201 = DYMsg(r40, @selector(restoreNudgedButtons));

label_0x0650fc: ;
    r202 = DYMsg(v9[0xf60], @selector(safeObjectFrom:selectors:), v2, @[@"leftAnchorButton", @"leftLastButton"]);
    r203 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"rightAnchorButton", @"rightFirstButton"]);
    r204 = DYMsg(objc_getClass("UIView"), @selector(class));
    r205 = DYCallSDK(objc_opt_isKindOfClass, r203, r204, r2, @[@"rightAnchorButton", @"rightFirstButton"]);
    r206 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"leftButtons"]);
    r207 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"rightButtons"]);
    if (r207) goto label_0x065208;
    r208 = DYMsg(r40, @selector(buttonLayout));
    if (((r208 == 0) & 1)) goto label_0x065204;
    r209 = DYMsg(r40, @selector(buttonLayout));
    r210 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r209, @[@"rightButtons"]);
    goto label_0x065208;

label_0x065204: ;
    r211 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"playEntryBtn"]);
    r212 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"videoBtn"]);
    r213 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"switchToMenuButton"]);
    r214 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"audioBtn"]);
    r215 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"audioBtnLongPressGes"]);
    r216 = DYMsg(objc_getClass("UIGestureRecognizer"), @selector(class));
    r217 = DYCallSDK(objc_opt_isKindOfClass, r215, r216, r2, @[@"audioBtnLongPressGes"]);
    if (!(r217 & 1)) goto label_0x0652e8;
    r218 = DYMsg(r215, @selector(view));
    goto label_0x0652ec;

label_0x0652e8: ;
    r219 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"emoticonBtn"]);
    r220 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"plusBtn"]);
    r221 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"plusBtnBlurView"]);
    r222 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"sendBtn"]);
    r223 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"photoBtn"]);
    r224 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r2, @[@"currentInputType"], 0);
    r225 = DYMsg(r17, @selector(isFirstResponder));
    if (!(r225 & 1)) goto label_0x0653bc;
    goto label_0x0653e4;
    r226 = DYMsg(objc_getClass("UIView"), @selector(class));
    r227 = DYCallSDK(objc_opt_isKindOfClass, r16, r226, r2, @[@"currentInputType"]);
    if (!(r227 & 1)) goto label_0x0653e0;
    r228 = DYMsg(r16, @selector(isFirstResponder));
    goto label_0x0653e4;

label_0x0653e0: ;

label_0x0653e4: ;
    r229 = DYMsg(r1, @selector(isKeyboardVisible));
    if ((v8 & 1)) goto label_0x06544c;
    r230 = DYMsg(objc_getClass("UIView"), @selector(class));
    r231 = DYCallSDK(objc_opt_isKindOfClass, r33, r230);
    if (!(r231 & 1)) goto label_0x065448;
    r232 = hook_or_fn_0x071690(r33, r7);
    if (!r232) goto label_0x065448;
    r233 = DYMsg(r33, @selector(bounds));
    goto label_0x06544c;

label_0x065448: ;

label_0x06544c: ;
    if (!(((r224 != 5) ? w9 : (0 + 1)) & 1)) goto label_0x06546c;
    goto label_0x065478;
    r234 = DYMsg(r1, @selector(isMultiselectMode));
    r235 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r236 = DYMsg(r235, @selector(addObject:), r60);
    r237 = DYMsg(objc_getClass("UIView"), @selector(class));
    r238 = DYCallSDK(objc_opt_isKindOfClass, r34, r237, r60);
    if (!(r238 & 1)) goto label_0x0654bc;
    r239 = DYMsg(r235, @selector(addObject:), r34);

label_0x0654bc: ;
    r240 = DYMsg(r235, @selector(addObject:), r7);
    if (r202) goto label_0x0654e8;
    r241 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x0654e8: ;
    if (r206) goto label_0x06550c;
    r242 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x06550c: ;
    if (r211) goto label_0x065530;
    r243 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x065530: ;
    if (r212) goto label_0x065558;
    r244 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x065558: ;
    if (r213) goto label_0x06557c;
    r245 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x06557c: ;
    r246 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (&local_0x1000 + 0x5f0), 5);
    if (((d8 != (d0 - 0.0)) ? r203 : 0)) goto label_0x0655c0;
    r247 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x0655c0: ;
    if (0) goto label_0x0655e8;
    r248 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x0655e8: ;
    if (r214) goto label_0x06560c;
    r249 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x06560c: ;
    if (0) goto label_0x065634;
    r250 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x065634: ;
    if (r219) goto label_0x065658;
    r251 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x065658: ;
    if (r220) goto label_0x06567c;
    r252 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x06567c: ;
    if (r222) goto label_0x0656a0;
    r253 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x0656a0: ;
    if (r223) goto label_0x0656c8;
    r254 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x0656c8: ;
    r255 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (&local_0x1000 + 0x5b0), 8);
    r256 = DYMsg(r1, @selector(collectVisibleBarButtonsInRoots:host:pillY:pillH:rowMaxY:textView:skip:knownLeft:knownRight:outLeft:outRight:), r235, r60, r16, r64, r246, r255, &local_0x960, &local_0x968, v10, v11, v12);
    if (!(v8 == 0)) goto label_0x06575c;

label_0x06575c: ;
    if (r222) goto label_0x065768;

label_0x065768: ;
    if (r220) goto label_0x065774;

label_0x065774: ;
    if (r219) goto label_0x065780;

label_0x065780: ;
    if (0) goto label_0x06578c;

label_0x06578c: ;
    if (r214) goto label_0x065798;

label_0x065798: ;
    if (0) goto label_0x0657a4;

label_0x0657a4: ;
    if (((d8 != (d0 - 0.0)) ? r203 : 0)) goto label_0x0657b0;

label_0x0657b0: ;
    if (!(r213 == 0)) goto label_0x0657c4;

label_0x0657c4: ;
    if (r212) goto label_0x0657d0;

label_0x0657d0: ;
    if (r211) goto label_0x0657dc;

label_0x0657dc: ;
    if (r206) goto label_0x0657e8;

label_0x0657e8: ;
    if (r202) goto label_0x0657f4;

label_0x0657f4: ;
    r257 = DYMsg(r17, @selector(text));
    r258 = DYMsg(r257, @selector(length));
    if (r258) goto label_0x065848;
    r259 = DYMsg(objc_getClass("UITextView"), @selector(class));
    r260 = DYCallSDK(objc_opt_isKindOfClass, r16, r259);
    if (!(r260 & 1)) goto label_0x065848;
    r261 = DYMsg(r16, @selector(text));

label_0x065848: ;
    r262 = DYMsg(r261, @selector(length));
    r263 = DYMsg(r17, @selector(markedTextRange));
    r264 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r2, @[@"isShowQuoteReply"], 0);
    if (!(r264 & 1)) goto label_0x065890;
    goto label_0x0658a8;
    r265 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r2, @[@"isShowCustomQuote"], 0);

label_0x0658a8: ;
    r266 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r267 = DYCallSDK(objc_opt_isKindOfClass, 0, r266);
    r268 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r269 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r270 = DYMsg(objc_getClass("NSMutableSet"), @selector(setWithArray:), ((r262 != 0) ? DYVal(0 ) : DYVal(NSArray0__struct)));
    r271 = DYMsg(r270, @selector(addObjectsFromArray:), NSArray0__struct);
    if (!(((d8 != (d0 - 0.0)) ? r203 : 0) == 0)) goto label_0x065968;
    r272 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x065968: ;
    if (r220) goto label_0x06598c;
    r273 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x06598c: ;
    if (r222) goto label_0x0659b0;
    r274 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x0659b0: ;
    r275 = DYMsg(r40, @selector(actionPlus));
    if (r275) goto label_0x0659e4;
    r276 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x0659e4: ;
    r277 = DYMsg(r40, @selector(actionSend));
    if (r277) goto label_0x065a18;
    r278 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x065a18: ;
    r279 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (&local_0x1000 + 0x508), 5);
    if (!(r277 == 0)) goto label_0x065a4c;

label_0x065a4c: ;
    if (!(r275 == 0)) goto label_0x065a60;

label_0x065a60: ;
    if (!(r222 == 0)) goto label_0x065a74;

label_0x065a74: ;
    if (r220) goto label_0x065a80;

label_0x065a80: ;
    if (((d8 != (d0 - 0.0)) ? r203 : 0)) goto label_0x065a8c;

label_0x065a8c: ;
    r280 = DYMsg(r279, @selector(countByEnumeratingWithState:objects:count:), &local_0x920, (&local_0x1000 + 0x530), 16);
    if (!r280) goto label_0x065b0c;

label_0x065aac: ;

label_0x065ab0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x065ac0;
    r281 = DYCallSDK(objc_enumerationMutation, r279);

label_0x065ac0: ;
    r282 = hook_or_fn_0x071754(v8[0], r235);
    if (!r282) goto label_0x065aec;
    r283 = DYMsg(r270, @selector(addObject:), v8[0]);
    if ((0 + 1) < r280) goto label_0x065ab0;
    r284 = DYMsg(r279, @selector(countByEnumeratingWithState:objects:count:), &local_0x920, (&local_0x1000 + 0x530), 16);
    if (r284) goto label_0x065aac;
    r285 = DYMsg(r270, @selector(countByEnumeratingWithState:objects:count:), &local_0x8e0, (&local_0x1000 + 0x488), 16);
    if (!r285) goto label_0x065dbc;

label_0x065b5c: ;

label_0x065b60: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x065b74;
    r286 = DYCallSDK(objc_enumerationMutation, r270);

label_0x065b74: ;
    r287 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r288 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r287);
    if (!(r288 & 1)) goto label_0x065d24;
    r289 = hook_or_fn_0x071754(v8[0], r235);
    if (!r289) goto label_0x065bb8;
    r290 = hook_or_fn_0x0715f4(v8[0], r64);
    if (!(r290 & 1)) goto label_0x065bc0;

label_0x065bb8: ;
    goto label_0x065d1c;
    r291 = hook_or_fn_0x071690(0, r289);
    if (0 == r222) goto label_0x065c30;
    r292 = hook_or_fn_0x0717f4(0, @"plusBtnClicked:");
    if (!(((0 != r220) ? r292 : (0 + 1)) & 1)) goto label_0x065c3c;
    if (!r292) goto label_0x065cf0;
    r293 = DYMsg(r40, @selector(actionPlus));
    if (((r293 == 0) & 1)) goto label_0x065cf0;
    r294 = DYMsg(r40, @selector(setActionPlus:), 0);
    goto label_0x065cf0;

label_0x065c30: ;
    if (v8 == r220) goto label_0x065cec;
    r295 = DYCallSDK(objc_opt_isKindOfClass, 0, DYCallSDK(NSClassFromString, @"AWEIMInputVCUnhighlightedBadgeButton"));
    if (!(r295 & 1)) goto label_0x065c6c;
    r296 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), 0, @[@"attachmentView"]);
    goto label_0x065c70;

label_0x065c6c: ;

label_0x065c70: ;
    r297 = hook_or_fn_0x0717f4(0, @"sendBtnClicked:");
    if ((r222 & 1)) goto label_0x065cac;
    r298 = DYMsg(objc_getClass("UIView"), @selector(class));
    r299 = DYCallSDK(objc_opt_isKindOfClass, 0, r298);
    if (!(r299 & 1)) goto label_0x065d30;

label_0x065cac: ;
    if (!r297) goto label_0x065cdc;
    r300 = DYMsg(r40, @selector(actionSend));
    if (((r300 == 0) & 1)) goto label_0x065cdc;
    r301 = DYMsg(r40, @selector(setActionSend:), 0);

label_0x065cdc: ;
    r302 = DYMsg(r268, @selector(addObject:), 0);

label_0x065ce4: ;
    goto label_0x065d18;

label_0x065cec: ;

label_0x065cf0: ;
    r303 = DYMsg(r269, @selector(addObject:), 0);
    if ((0 == 0) != 1) goto label_0x065bb8;
    if ((0 + 1) < r285) goto label_0x065b60;
    goto label_0x065d9c;

label_0x065d30: ;
    if (!(r300 == 0)) goto label_0x065ce4;
    r304 = DYCallSDK(objc_opt_isKindOfClass, 0, DYCallSDK(NSClassFromString, @"AWEIMInputVCUnhighlightedBadgeButton"));
    if (!(r304 & 1)) goto label_0x065ce4;
    r305 = DYMsg(NSArray0__struct, @selector(containsObject:), 0);
    if (!r305) goto label_0x065ce4;
    if (0 == r212) goto label_0x065ce4;
    r306 = DYMsg(0, @selector(bounds));
    r307 = DYMsg(0, @selector(convertRect:toView:), r60, v3);
    r308 = DYCallSDK(CGRectGetMidX, r307, DYCallSDK(NSClassFromString, @"AWEIMInputVCUnhighlightedBadgeButton"), r60);
    if (d0 <= d9) goto label_0x065ce4;
    goto label_0x065ce4;

label_0x065d9c: ;
    r309 = DYMsg(r270, @selector(countByEnumeratingWithState:objects:count:), &local_0x8e0, (&local_0x1000 + 0x488), 16);
    if (r309) goto label_0x065b5c;
    goto label_0x065dcc;

label_0x065dbc: ;

label_0x065dcc: ;
    if (!(r220 == 0)) goto label_0x065df8;
    r310 = DYMsg(r40, @selector(actionPlus));

label_0x065df8: ;
    if (!(r220 == 0)) goto label_0x065e14;

label_0x065e14: ;
    if (r222) goto label_0x065e34;
    r311 = DYMsg(r40, @selector(actionSend));

label_0x065e34: ;
    if (!(r222 == 0)) goto label_0x065e50;

label_0x065e50: ;
    r312 = DYCallSDK(objc_getAssociatedObject, r2, g_data_0x88b1f0);
    if (!v0) goto label_0x065e84;
    r313 = DYMsg(((r262 != 0) ? DYVal(0 ) : DYVal(NSArray0__struct)), @selector(indexOfObjectIdenticalTo:), v0);
    if (r313 != 9223372036854775807) goto label_0x065e9c;

label_0x065e84: ;
    if (!r312) goto label_0x065eac;
    r314 = DYMsg(r312, @selector(boolValue));
    goto label_0x065eb4;

label_0x065e9c: ;
    goto label_0x065eb4;

label_0x065eac: ;

label_0x065eb4: ;
    if (!0) goto label_0x065ee0;
    r315 = DYMsg(r40, @selector(observedIdlePlus));
    goto label_0x065ee4;

label_0x065ee0: ;

label_0x065ee4: ;
    r316 = DYMsg(0, @selector(bounds));
    if (((0 == 0) & 1)) goto label_0x065f14;
    r317 = DYMsg(((r262 != 0) ? DYVal(0 ) : DYVal(NSArray0__struct)), @selector(indexOfObjectIdenticalTo:), 0);
    goto label_0x065f1c;

label_0x065f14: ;

label_0x065f1c: ;
    r318 = DYMsg(r312, @selector(boolValue));
    if (!(((d8 > 40) ? DYVal(0 ) : DYVal(0)) & 1)) goto label_0x065f48;

label_0x065f3c: ;

label_0x065f40: ;
    goto label_0x065f74;

label_0x065f48: ;
    if (d1 <= 0.0) goto label_0x065f70;
    if (d9 <= (d1 * 0.78)) goto label_0x066730;

label_0x065f70: ;

label_0x065f74: ;
    r319 = DYMsg(((r262 != 0) ? DYVal(0 ) : DYVal(NSArray0__struct)), @selector(reverseObjectEnumerator));
    r320 = DYMsg(r319, @selector(countByEnumeratingWithState:objects:count:), &local_0xaf0, (&local_0x1000 + 0x980), 16);
    if (!r320) goto label_0x06603c;

label_0x065fcc: ;

label_0x065fd0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x065fe0;
    r321 = DYCallSDK(objc_enumerationMutation, r319);

label_0x065fe0: ;
    r322 = hook_or_fn_0x071754(v8[0], r235);
    r323 = DYMsg(r268, @selector(containsObject:), v8[0]);
    if (!r323) goto label_0x066018;
    r324 = hook_or_fn_0x071690(v8[0], r322, v8[0]);
    if ((r324 & 1)) goto label_0x0660fc;
    if ((0 + 1) < r320) goto label_0x065fd0;
    r325 = DYMsg(r319, @selector(countByEnumeratingWithState:objects:count:), &local_0xaf0, (&local_0x1000 + 0x980), 16);
    if (r325) goto label_0x065fcc;
    r326 = DYMsg(r268, @selector(countByEnumeratingWithState:objects:count:), &local_0xab0, (&local_0x1000 + 0x900), 16);
    if (!r326) goto label_0x0660ec;

label_0x066080: ;

label_0x066084: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x066098;
    r327 = DYCallSDK(objc_enumerationMutation, r268);

label_0x066098: ;
    r328 = hook_or_fn_0x071754(v8[0], r235);
    r329 = hook_or_fn_0x071690(v8[0], r328);
    if ((v8 & 1)) goto label_0x0660f8;
    if ((0 + 1) < r326) goto label_0x066084;
    r330 = DYMsg(r268, @selector(countByEnumeratingWithState:objects:count:), &local_0xab0, (&local_0x1000 + 0x900), 16);
    if (r330) goto label_0x066080;

label_0x0660ec: ;
    goto label_0x066108;

label_0x0660f8: ;

label_0x0660fc: ;
    if (((0 != 2) ? DYVal(0 ) : DYVal(0)) != 1) goto label_0x066150;
    r331 = DYMsg(r268, @selector(addObject:), 0);
    if (0) goto label_0x06618c;
    goto label_0x066190;

label_0x066150: ;
    if (((w9 != 1) ? DYVal(0 ) : DYVal(0)) != 1) goto label_0x06618c;
    if (0) goto label_0x066170;

label_0x066170: ;
    r332 = DYMsg(r269, @selector(addObject:), 0);
    goto label_0x066190;

label_0x06618c: ;

label_0x066190: ;
    if (!0) goto label_0x0661a4;
    r333 = DYMsg(r40, @selector(setObservedIdlePlus:), 0);
    r334 = DYMsg(r1, @selector(isMultiselectMode));
    r335 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    if (!((r224 != 5) ? w9 : (0 + 1))) goto label_0x06623c;
    r336 = DYMsg(r335, @selector(unionSet:), r268);
    if (!((((((r224 != 5) ? w9 : (0 + 1)) != 0) ? 0 : ((0 == 0) ? DYVal(0 ) : DYVal(2))) == 2) ? 0 : 0)) goto label_0x066228;
    r337 = DYMsg(r335, @selector(removeObject:), 0);

label_0x066228: ;
    if (!((((r224 != 5) ? w9 : (0 + 1)) != 0) ? 0 : ((0 == 0) ? DYVal(0 ) : DYVal(2)))) goto label_0x06623c;
    r338 = DYMsg(r335, @selector(unionSet:), r269);

label_0x06623c: ;
    r339 = DYMsg(r335, @selector(mutableCopy));
    if (!((r224 != 5) ? w9 : (0 + 1))) goto label_0x066660;
    r340 = DYMsg(r339, @selector(unionSet:), r268);
    if (v0) goto label_0x066288;
    r341 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x066288: ;
    if (v0) goto label_0x0662b0;
    r342 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x0662b0: ;
    r343 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (&local_0x1000 + 0x3f8), 2);
    if (!(v8 == 0)) goto label_0x0662e4;

label_0x0662e4: ;
    if (v0) goto label_0x0662f0;

label_0x0662f0: ;
    r344 = DYMsg(r343, @selector(countByEnumeratingWithState:objects:count:), &local_0x8a0, (&local_0x1000 + 0x408), 16);
    if (!r344) goto label_0x0663e8;

label_0x06631c: ;

label_0x066320: ;
    if ((*DYVal(v8)) == (*((((r224 != 5) ? w9 : (0 + 1)) != 0) ? 0 : ((0 == 0) ? DYVal(0 ) : DYVal(2))))) goto label_0x066330;
    r345 = DYCallSDK(objc_enumerationMutation, r343);

label_0x066330: ;
    r346 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r347 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r346);
    if (!(r347 & 1)) goto label_0x0663c8;
    r348 = DYMsg(v8[0], @selector(superview));
    r349 = hook_or_fn_0x071754(v8[0], r235);
    r350 = hook_or_fn_0x0715f4(v8[0], r64);
    if (!(@selector(iconOnlyMode) & 1)) goto label_0x06638c;
    goto label_0x0663c8;

label_0x06638c: ;
    if (!(r348 != 0)) goto label_0x0663c8;
    r351 = DYMsg(r339, @selector(addObject:), v8[0]);
    if (v8[0] == v0) goto label_0x0663c8;
    r352 = DYMsg(r335, @selector(addObject:), v8[0]);
    if ((0 + 1) < r344) goto label_0x066320;
    r353 = DYMsg(r343, @selector(countByEnumeratingWithState:objects:count:), &local_0x8a0, (&local_0x1000 + 0x408), 16);
    if (r353) goto label_0x06631c;
    r354 = DYCallSDK(objc_getAssociatedObject, r2, g_data_0x88b1f8, &local_0x8a0, (&local_0x1000 + 0x408));
    r355 = DYMsg(r354, @selector(allObjects));
    r356 = DYMsg(r355, @selector(countByEnumeratingWithState:objects:count:), &local_0x860, (&local_0x1000 + 0x378), 16);
    if (!r356) goto label_0x0664a8;

label_0x066448: ;

label_0x06644c: ;
    if ((*DYVal(v8)) == g_data_0x88b000) goto label_0x06645c;
    r357 = DYCallSDK(objc_enumerationMutation, r355);

label_0x06645c: ;
    r358 = hook_or_fn_0x071754(v8[0], r235);
    if (!r358) goto label_0x066488;
    r359 = DYMsg(r339, @selector(addObject:), v8[0]);
    if ((0 + 1) < r356) goto label_0x06644c;
    r360 = DYMsg(r355, @selector(countByEnumeratingWithState:objects:count:), &local_0x860, (&local_0x1000 + 0x378), 16);
    if (r360) goto label_0x066448;
    r361 = DYMsg(r268, @selector(countByEnumeratingWithState:objects:count:), &local_0x820, (&local_0x1000 + 0x2f8), 16);
    if (!r361) goto label_0x066530;

label_0x0664e8: ;

label_0x0664ec: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x066500;
    r362 = DYCallSDK(objc_enumerationMutation, r268);

label_0x066500: ;
    r363 = hook_or_fn_0x0718f4(v8[0], r235, r339);
    if ((0 + 1) < r361) goto label_0x0664ec;
    r364 = DYMsg(r268, @selector(countByEnumeratingWithState:objects:count:), &local_0x820, (&local_0x1000 + 0x2f8), 16);
    if (r364) goto label_0x0664e8;

label_0x066530: ;
    if (!(((((r224 != 5) ? w9 : (0 + 1)) != 0) ? 0 : ((0 == 0) ? DYVal(0 ) : DYVal(2))) != 0)) goto label_0x0665c8;
    r365 = DYMsg(r269, @selector(countByEnumeratingWithState:objects:count:), &local_0x7e0, (&local_0x1000 + 0x278), 16);
    if (!r365) goto label_0x0665c4;

label_0x06657c: ;

label_0x066580: ;
    if ((*DYVal(v8)) == (*((((r224 != 5) ? w9 : (0 + 1)) != 0) ? 0 : ((0 == 0) ? DYVal(0 ) : DYVal(2))))) goto label_0x066594;
    r366 = DYCallSDK(objc_enumerationMutation, r269);

label_0x066594: ;
    r367 = hook_or_fn_0x0718f4(v8[0], r235, r339);
    if ((0 + 1) < r365) goto label_0x066580;
    r368 = DYMsg(r269, @selector(countByEnumeratingWithState:objects:count:), &local_0x7e0, (&local_0x1000 + 0x278), 16);
    if (r368) goto label_0x06657c;
    r369 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"sendBtnBlurView"]);
    r370 = hook_or_fn_0x071754(r369, r235, r2, @[@"sendBtnBlurView"]);
    if (!r370) goto label_0x066620;
    if (!(r369 != r221)) goto label_0x066658;
    r371 = DYMsg(r339, @selector(addObject:), r369);

label_0x066620: ;
    if (!((((r224 != 5) ? w9 : (0 + 1)) != 0) ? 0 : ((0 == 0) ? DYVal(0 ) : DYVal(2)))) goto label_0x066658;
    r372 = hook_or_fn_0x071754(r221, r235);
    if (((r372 == 0) & 1)) goto label_0x066658;
    r373 = DYMsg(r339, @selector(addObject:), r221);

label_0x066660: ;
    if (!w9) goto label_0x066a04;
    r374 = hook_or_fn_0x071754(r33, r235);
    if (((r374 == 0) & 1)) goto label_0x066a04;
    r375 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r33, @[@"activeLongGesture", @"longGesture"]);
    r376 = DYMsg(objc_getClass("UIGestureRecognizer"), @selector(class));
    r377 = DYCallSDK(objc_opt_isKindOfClass, r375, r376, r33, @[@"activeLongGesture", @"longGesture"]);
    if (!(r377 & 1)) goto label_0x0666d8;
    r378 = DYMsg(r375, @selector(state));
    if (r378 != 1) goto label_0x06675c;
    goto label_0x066768;

label_0x0666d8: ;
    goto label_0x066768;

label_0x0666e0: ;
    r379 = DYMsg(r9, @selector(superview));
    if (r379 == r60) goto label_0x0680b0;
    r380 = DYMsg(r9, @selector(superview));
    r381 = DYMsg(r9, @selector(frame));
    r382 = DYMsg(r380, @selector(convertRect:toView:), r60, v3);
    goto label_0x0680c0;
    if (((d8 <= 40) & 1)) goto label_0x065f3c;
    goto label_0x065f40;
    r383 = DYMsg(r379, @selector(state));
    r384 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r2, @[@"recorderAnimationing"], 0);
    r385 = DYMsg(r1, @selector(isMultiselectMode));
    if (@selector(iconOnlyMode) != 1) goto label_0x06679c;
    goto label_0x066a04;
    r386 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r33);
    r387 = DYMsg(@[@"audioTabView", @"videoTabView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x7a0, (&local_0x1000 + 0x1f8), 16);
    if (!r387) goto label_0x0668a8;

label_0x0667f8: ;

label_0x0667fc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x06680c;
    r388 = DYCallSDK(objc_enumerationMutation, @[@"audioTabView", @"videoTabView"]);

label_0x06680c: ;
    r389 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (&local_0x1000 + 0x1f0), 1);
    r390 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r33, r389);
    r391 = DYMsg(objc_getClass("UIView"), @selector(class));
    r392 = DYCallSDK(objc_opt_isKindOfClass, r390, r391, r33, r389);
    if (!(r392 & 1)) goto label_0x066884;
    r393 = DYMsg(r390, @selector(isDescendantOfView:), r33);
    if (!r393) goto label_0x066884;
    r394 = DYMsg(r386, @selector(addObject:), r390);
    if ((0 + 1) < r387) goto label_0x0667fc;
    r395 = DYMsg(@[@"audioTabView", @"videoTabView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x7a0, (&local_0x1000 + 0x1f8), 16);
    if (r395) goto label_0x0667f8;

label_0x0668a8: ;
    r396 = DYMsg(@[@"audioInputViewBlurView", @"audioInputViewVideoTabBlurView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x760, (&local_0x1000 + 0x170), 16);
    if (!r396) goto label_0x0669f4;

label_0x0668ec: ;

label_0x0668f0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x066900;
    r397 = DYCallSDK(objc_enumerationMutation, @[@"audioInputViewBlurView", @"audioInputViewVideoTabBlurView"]);

label_0x066900: ;
    r398 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (&local_0x1000 + 0x168), 1);
    r399 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, r398);
    r400 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r401 = DYCallSDK(objc_opt_isKindOfClass, r399, r400, r2, r398);
    if (!(r401 & 1)) goto label_0x0669d0;
    r402 = hook_or_fn_0x071754(r399, r235, r2, r398);
    if (((r402 == 0) & 1)) goto label_0x0669d0;
    r403 = DYMsg(r33, @selector(isDescendantOfView:), r399);
    if ((r403 & 1)) goto label_0x0669d0;
    r404 = DYMsg(r399, @selector(contentView));
    r405 = DYMsg(r404, @selector(subviews));
    r406 = DYMsg(r405, @selector(count));
    if (!(r406 == 0)) goto label_0x0669d0;
    r407 = DYMsg(r339, @selector(addObject:), r399);
    if ((0 + 1) < r396) goto label_0x0668f0;
    r408 = DYMsg(@[@"audioInputViewBlurView", @"audioInputViewVideoTabBlurView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x760, (&local_0x1000 + 0x170), 16);
    if (r408) goto label_0x0668ec;
    if (r386) goto label_0x066a30;

label_0x066a04: ;
    r409 = DYMsg(r40, @selector(voiceBackings));
    r410 = DYMsg(r409, @selector(count));
    if (((r410 == 0) & 1)) goto label_0x066a38;

label_0x066a30: ;
    r411 = DYMsg(r40, @selector(updateVoiceBackings:), v2);

label_0x066a38: ;
    r412 = hook_or_fn_0x071754(r219, r235);
    r413 = hook_or_fn_0x071690(r219, r412);
    if (((r413 != 0) ? DYVal(r219 ) : DYVal(0))) goto label_0x066b3c;
    r414 = DYMsg(NSArray0__struct, @selector(countByEnumeratingWithState:objects:count:), &local_0x720, (&local_0x1000 + 0xe8), 16);
    if (!r414) goto label_0x066b28;

label_0x066ab8: ;

label_0x066abc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x066ad0;
    r415 = DYCallSDK(objc_enumerationMutation, NSArray0__struct);

label_0x066ad0: ;
    r416 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r417 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r416);
    if (!(r417 & 1)) goto label_0x066b04;
    r418 = hook_or_fn_0x0717f4(v8[0], @"emoticonBtnClicked:");
    if (r418) goto label_0x066b30;
    if ((0 + 1) < r414) goto label_0x066abc;
    r419 = DYMsg(NSArray0__struct, @selector(countByEnumeratingWithState:objects:count:), &local_0x720, (&local_0x1000 + 0xe8), 16);
    if (r419) goto label_0x066ab8;

label_0x066b28: ;
    goto label_0x066b38;

label_0x066b30: ;

label_0x066b3c: ;
    if ((((r224 != 5) ? w9 : (0 + 1)) & 1)) goto label_0x066b4c;
    r420 = DYMsg(r1, @selector(isMultiselectMode));
    if (!(r420 & 1)) goto label_0x0672d0;

label_0x066b4c: ;
    r421 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    if (!0) goto label_0x066b78;
    r422 = DYMsg(r421, @selector(addObject:), 0);

label_0x066b78: ;
    if (!0) goto label_0x066b8c;
    r423 = DYMsg(r421, @selector(addObject:), 0);

label_0x066b8c: ;
    if (!0) goto label_0x066ba0;
    r424 = DYMsg(r421, @selector(addObject:), 0);

label_0x066ba0: ;
    r425 = hook_or_fn_0x071a14(NSArray0__struct, r60, r339, 0);
    r426 = hook_or_fn_0x071a14(NSArray0__struct, r60, r339, r421);
    tmp427 = (((((((r224 != 5) ? w9 : (0 + 1)) != 0) ? 0 : ((0 == 0) ? DYVal(0 ) : DYVal(2))) != 0) != 0) ? ((((((r224 != 5) ? w9 : (0 + 1)) != 0) ? 0 : ((0 == 0) ? DYVal(0 ) : DYVal(2))) == 2) ? 0 : 0) : 0);
    if (!w9) goto label_0x066c60;
    r428 = DYMsg(r1, @selector(isMultiselectMode));
    if ((r428 & 1)) goto label_0x066c60;
    if (!0) goto label_0x066c34;
    r429 = DYMsg(r426, @selector(containsObject:), 0);
    if ((r429 & 1)) goto label_0x066c50;

label_0x066c34: ;
    if (!r214) goto label_0x066c60;
    r430 = DYMsg(r426, @selector(containsObject:), r214);
    if (!(r430 & 1)) goto label_0x066c60;
    goto label_0x066c68;

label_0x066c60: ;
    if (!r214) goto label_0x066c9c;

label_0x066c68: ;
    r431 = DYMsg(r426, @selector(mutableCopy));
    r432 = DYMsg(r431, @selector(removeObjectIdenticalTo:), r214);
    r433 = DYMsg(r431, @selector(addObject:), r214);
    goto label_0x066ca0;

label_0x066c9c: ;

label_0x066ca0: ;
    r434 = DYMsg(r1, @selector(didLogDockDiag));
    if ((((d1 > 200) ? r434 : (0 + 1)) & 1)) goto label_0x066f14;
    r435 = DYMsg(r1, @selector(setDidLogDockDiag:), 1);
    r436 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    r437 = DYMsg(r425, @selector(countByEnumeratingWithState:objects:count:), &local_0x660, &local_0xf68, 16);
    if (!r437) goto label_0x066da0;

label_0x066d1c: ;

label_0x066d20: ;
    if ((*DYVal(v8)) == (*((d1 > 200) ? r434 : (0 + 1)))) goto label_0x066d30;
    r438 = DYCallSDK(objc_enumerationMutation, r425);

label_0x066d30: ;
    r439 = DYMsg(v8[0], @selector(superview));
    r440 = DYMsg(v8[0], @selector(frame));
    r441 = DYMsg(r439, @selector(convertRect:toView:), r60, v3);
    r442 = DYMsg(v8[0], @selector(class));
    r443 = DYCallSDK(NSStringFromClass, r442, r60);
    r444 = DYMsg(r436, @selector(appendFormat:), @"%@(%.0.0f,%.0.0f,%.0fx%.0.0f) ");
    if ((0 + 1) < r437) goto label_0x066d20;
    r445 = DYMsg(r425, @selector(countByEnumeratingWithState:objects:count:), &local_0x660, &local_0xf68, 16);
    if (r445) goto label_0x066d1c;
    r446 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    r447 = DYMsg(r431, @selector(countByEnumeratingWithState:objects:count:), &local_0x620, &local_0xee8, 16);
    if (!r447) goto label_0x066e78;

label_0x066df4: ;

label_0x066df8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x066e0c;
    r448 = DYCallSDK(objc_enumerationMutation, r431);

label_0x066e0c: ;
    r449 = DYMsg(v8[0], @selector(superview));
    r450 = DYMsg(v8[0], @selector(frame));
    r451 = DYMsg(r449, @selector(convertRect:toView:), r60, v3);
    r452 = DYMsg(v8[0], @selector(class));
    r453 = DYCallSDK(NSStringFromClass, r452, r60);
    r454 = DYMsg(r446, @selector(appendFormat:), @"%@(%.0.0f,%.0.0f,%.0fx%.0.0f) ");
    if ((0 + 1) < r447) goto label_0x066df8;
    r455 = DYMsg(r431, @selector(countByEnumeratingWithState:objects:count:), &local_0x620, &local_0xee8, 16);
    if (r455) goto label_0x066df4;
    r456 = DYMsg(objc_getClass("UIView"), @selector(class));
    r457 = DYCallSDK(objc_opt_isKindOfClass, r16, r456, &local_0x620, &local_0xee8);
    if (!(r457 & 1)) goto label_0x066ed4;
    r458 = DYMsg(r16, @selector(superview));
    if (!r458) goto label_0x066ed4;
    r459 = DYMsg(r16, @selector(superview));
    r460 = DYMsg(r16, @selector(frame));
    r461 = DYMsg(r459, @selector(convertRect:toView:), r60, &local_0xee8);
    goto label_0x066ed8;
    r462 = DYMsg(r60, @selector(bounds));
    r463 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ChatDock] host=%.0fx%.0.0f pill=(y=%.0.0f,h=%.0.0f) tv=(%.0.0f,%.0.0f,%.0fx%.0.0f) L=[%@] R=[%@]");

label_0x066f14: ;
    r464 = DYMsg(r40, @selector(leftOrbGlass));
    r465 = DYMsg(r40, @selector(rightOrbGlass));
    r466 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xe58, 2);
    r467 = DYMsg(r466, @selector(countByEnumeratingWithState:objects:count:), &local_0x5e0, &local_0xe68, 16);
    if (!r467) goto label_0x067000;

label_0x066f98: ;

label_0x066f9c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x066fac;
    r468 = DYCallSDK(objc_enumerationMutation, r466);

label_0x066fac: ;
    r469 = DYMsg(v8[0], @selector(superview));
    if (((r469 == r60) & 1)) goto label_0x066fe4;
    r470 = DYMsg(r60, @selector(insertSubview:atIndex:), v8[0], 0);
    if ((0 + 1) < r467) goto label_0x066f9c;
    r471 = DYMsg(r466, @selector(countByEnumeratingWithState:objects:count:), &local_0x5e0, &local_0xe68, 16);
    if (r471) goto label_0x066f98;
    r472 = DYMsg(r2, @selector(valueForKey:), @"quoteReplyHeight");
    r473 = DYCallSDK(objc_opt_respondsToSelector, r472, @selector(doubleValue), @"quoteReplyHeight", &local_0xe68);
    if (!(r473 & 1)) goto label_0x067048;
    r474 = DYMsg(r472, @selector(doubleValue));

label_0x06704c: ;
    r475 = DYMsg(r2, @selector(valueForKey:), @"customQuoteHeight");
    r476 = DYCallSDK(objc_opt_respondsToSelector, r475, @selector(doubleValue), @"customQuoteHeight");
    if (!(r476 & 1)) goto label_0x067088;
    r477 = DYMsg(r475, @selector(doubleValue));

label_0x06708c: ;
    r478 = DYMsg(((((((r224 != 5) ? w9 : (0 + 1)) != 0) ? 0 : ((0 == 0) ? DYVal(0 ) : DYVal(2))) == 2) ? 0 : 0), @selector(isEnabled));
    if (!(w9 & 1)) goto label_0x0670c4;
    goto label_0x0671c8;

label_0x0670c4: ;
    r479 = DYMsg(r17, @selector(superview));
    if (!r479) goto label_0x0671b8;
    r480 = DYMsg(r17, @selector(isDescendantOfView:), r7);
    if (!r480) goto label_0x0671b8;
    r481 = DYMsg(r17, @selector(bounds));
    r482 = DYCallSDK(CGRectGetWidth, r481, r7);
    if (r262 != 1) goto label_0x06751c;
    r483 = DYMsg(r17, @selector(beginningOfDocument));
    r484 = DYMsg(r17, @selector(endOfDocument));
    if (!r483) goto label_0x067160;
    r485 = DYMsg(r17, @selector(caretRectForPosition:), r483);

label_0x067160: ;
    if (!r484) goto label_0x06719c;
    r486 = DYMsg(r17, @selector(caretRectForPosition:), r484);
    r487 = hook_or_fn_0x071cec(r486, r484);
    if (!r487) goto label_0x0680d0;
    r488 = hook_or_fn_0x071cec(r487, r484);
    goto label_0x0680d4;

label_0x0671c8: ;
    r489 = DYCallSDK(CGRectIsEmpty);
    if (!(r489 & 1)) goto label_0x0671e0;
    goto label_0x067208;

label_0x0671e0: ;
    r490 = hook_or_fn_0x071d58();
    r491 = DYCallSDK(CGRectGetHeight, r490);
    if (!(((56 <= 1) ? 0 : (0 + 1)) & 1)) goto label_0x067228;
    goto label_0x06723c;

label_0x06723c: ;
    r492 = DYMsg(r4, @selector(chatInputBarStyle));
    if ((r478 & 1)) goto label_0x06729c;
    r493 = DYMsg(r1, @selector(isMultiselectMode));
    if (!(((d1 > 44) ? r493 : (0 + 1)) & 1)) goto label_0x067324;
    if (((d1 <= 56) ? 0 : ((56 > 1) ? 0 : (0.0 > 56))) != 1) goto label_0x0675c0;
    r494 = DYMsg(r1, @selector(isMultiselectMode));
    if ((r494 & 1)) goto label_0x0675c0;
    if (!0) goto label_0x067534;
    goto label_0x067550;

label_0x0672d0: ;
    if (!0) goto label_0x0672f4;
    if (0 == 0) goto label_0x0672f4;
    r495 = DYMsg(d0, @selector(containsObject:), 0);
    if (r495) goto label_0x067318;

label_0x0672f4: ;
    if (!r214) goto label_0x06736c;
    if (r214 == 0) goto label_0x06736c;
    r496 = DYMsg(d0, @selector(containsObject:), r214);
    if (!r496) goto label_0x06736c;
    goto label_0x066b50;
    r497 = DYCallSDK(CGRectGetMaxY, r214, r214);
    r498 = DYCallSDK(CGRectGetMinY, r497, r214);
    goto label_0x0675b8;
    r499 = DYMsg(d0, @selector(countByEnumeratingWithState:objects:count:), &local_0x6e0, (&local_0x1000 + 0x68), 16);
    if (!r499) goto label_0x068074;

label_0x0673a4: ;

label_0x0673a8: ;
    if ((*DYVal(v8)) == ((*DYVal(0xc046000000000000)))) goto label_0x0673bc;
    r500 = DYCallSDK(objc_enumerationMutation, d0);

label_0x0673bc: ;
    if (v8[0] == 0) goto label_0x0674f4;
    r501 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r502 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r501);
    if (!(r502 & 1)) goto label_0x0674f4;
    r503 = DYMsg(r339, @selector(containsObject:), v8[0]);
    if ((r503 & 1)) goto label_0x0674f4;
    r504 = DYMsg(r269, @selector(containsObject:), v8[0]);
    if ((((v8[0] != r223) ? r504 : (0 + 1)) & 1)) goto label_0x0674f4;
    if (v8[0] == r212) goto label_0x0674f4;
    r505 = hook_or_fn_0x0717f4(v8[0], @"audioBtnPressed", v8[0]);
    if ((r505 & 1)) goto label_0x06752c;
    r506 = hook_or_fn_0x0717f4(v8[0], @"audioBtnClicked:", v8[0]);
    if (r506) goto label_0x06752c;
    r507 = DYMsg(v8[0], @selector(gestureRecognizers));
    r508 = DYMsg(r507, @selector(countByEnumeratingWithState:objects:count:), &local_0x6a0, &local_0xfe8, 16);
    if (!r508) goto label_0x0674d0;

label_0x067484: ;

label_0x067488: ;
    if ((*DYVal(v8)) == (*DYVal(r212))) goto label_0x067498;
    r509 = DYCallSDK(objc_enumerationMutation, r507);

label_0x067498: ;
    r510 = DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(class));
    r511 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r510);
    if ((r511 & 1)) goto label_0x0674d8;
    if ((0 + 1) < r508) goto label_0x067488;
    r512 = DYMsg(r507, @selector(countByEnumeratingWithState:objects:count:), &local_0x6a0, &local_0xfe8, 16);
    if (r512) goto label_0x067484;

label_0x0674d0: ;
    goto label_0x0674ec;
    if ((0 + 1) < r499) goto label_0x0673a8;
    r513 = DYMsg(d0, @selector(countByEnumeratingWithState:objects:count:), &local_0x6e0, (&local_0x1000 + 0x68), 16);
    if (r513) goto label_0x0673a4;
    goto label_0x06807c;

label_0x06751c: ;
    goto label_0x0671c8;
    goto label_0x068080;

label_0x067534: ;
    r514 = DYMsg((0 + 1), @selector(lastObject));
    if (!r514) goto label_0x0687a8;
    r515 = DYMsg(r514, @selector(bounds));
    r516 = DYMsg(r514, @selector(convertRect:toView:), r60, v3);
    r517 = DYMsg(r60, @selector(bounds));
    r518 = DYCallSDK(CGRectGetMinY, r517, r60);
    r519 = DYMsg(r60, @selector(bounds));
    r520 = DYCallSDK(CGRectGetMaxY, r519, r60);
    r521 = DYCallSDK(CGRectGetMidY, r520, r60);

label_0x0675b8: ;

label_0x0675c0: ;
    r522 = DYMsg(r4, @selector(chatInputMarqueeEnabled));
    if (!(r522 & 1)) goto label_0x0675d4;
    goto label_0x0675e0;

label_0x0675d4: ;
    r523 = DYMsg(r4, @selector(chatInputGlowEnabled));

label_0x0675e0: ;
    r524 = DYMsg(r40, @selector(mainGlass));
    r525 = DYMsg(r524, @selector(setOrbitalRimEnabled:), r523);
    r526 = DYMsg(r40, @selector(mainGlass));
    r527 = DYMsg(r526, @selector(setHidden:), 0);
    r528 = DYMsg(r40, @selector(leftOrbGlass));
    r529 = DYMsg(r528, @selector(setHidden:), 1);
    r530 = DYMsg(r40, @selector(rightOrbGlass));
    r531 = DYMsg(r530, @selector(setHidden:), 1);
    r532 = DYMsg(r40, @selector(avatarBadgeView));
    r533 = DYMsg(r532, @selector(setHidden:), 1);
    r534 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x5a0, &local_0xdd8, 16);
    if (!r534) goto label_0x06773c;

label_0x06768c: ;

label_0x067690: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0676a0;
    r535 = DYCallSDK(objc_enumerationMutation, 0);

label_0x0676a0: ;
    r536 = DYMsg(v8[0], @selector(superview));
    r537 = DYMsg(v8[0], @selector(frame));
    r538 = DYMsg(r536, @selector(convertRect:toView:), r60, v3);
    r539 = DYCallSDK(CGRectIsNull, r536, r60);
    if (!(r539 & 1)) goto label_0x0676f8;
    goto label_0x06771c;
    r540 = DYCallSDK(CGRectUnion, r539, r60);
    if ((0 + 1) < r534) goto label_0x067690;
    r541 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x5a0, &local_0xdd8, 16);
    if (r541) goto label_0x06768c;
    r542 = DYMsg((0 + 1), @selector(lastObject));
    if (!r542) goto label_0x0677b4;
    r543 = DYMsg(r542, @selector(superview));
    r544 = DYMsg(r542, @selector(frame));
    r545 = DYMsg(r543, @selector(convertRect:toView:), r60, &local_0xdd8);
    r546 = DYMsg(objc_getClass("UIView"), @selector(class));
    r547 = DYCallSDK(objc_opt_isKindOfClass, r16, r546, r60, &local_0xdd8);
    if (!(r547 & 1)) goto label_0x0678a8;
    r548 = DYMsg(r16, @selector(superview));
    if (((r548 == 0) & 1)) goto label_0x0678a8;
    r549 = DYMsg(r16, @selector(superview));
    r550 = DYMsg(r16, @selector(frame));
    r551 = DYMsg(r549, @selector(convertRect:toView:), r60, &local_0xdd8);
    r552 = DYMsg(r60, @selector(bounds));
    r553 = DYCallSDK(CGRectIntersection, r552, r546, r60, &local_0xdd8);
    r554 = DYCallSDK(CGRectIsNull, r553, r546, r60, &local_0xdd8);
    if ((r554 & 1)) goto label_0x0678a0;
    r555 = DYCallSDK(CGRectGetWidth, r554, r546, r60, &local_0xdd8);
    if (d0 <= 1) goto label_0x0678a0;
    r556 = DYCallSDK(CGRectGetHeight, r555, r546, r60, &local_0xdd8);
    if (d0 <= 1) goto label_0x0678a8;
    goto label_0x0678a8;

label_0x0678a0: ;

label_0x0678a8: ;
    if (!((((r224 != 5) ? w9 : (0 + 1)) != 0) ? 0 : ((0 == 0) ? DYVal(0 ) : DYVal(2)))) goto label_0x067a5c;
    if (!((((((r224 != 5) ? w9 : (0 + 1)) != 0) ? 0 : ((0 == 0) ? DYVal(0 ) : DYVal(2))) == 2) ? 0 : 0)) goto label_0x0678e8;
    r557 = DYMsg(0, @selector(bounds));
    r558 = DYMsg(0, @selector(convertRect:toView:), r60, v3);
    goto label_0x067908;

label_0x0678e8: ;
    r559 = DYMsg(r60, @selector(bounds));
    r560 = DYCallSDK(CGRectIsEmpty, r559);
    if ((r560 & 1)) goto label_0x0679bc;
    r561 = DYCallSDK(CGRectGetHeight, r560);
    r562 = DYCallSDK(CGRectGetMaxX, r561);
    r563 = DYCallSDK(CGRectGetMidY, r562);

label_0x0679bc: ;
    if (!((((((r224 != 5) ? w9 : (0 + 1)) != 0) ? 0 : ((0 == 0) ? DYVal(0 ) : DYVal(2))) == 2) ? 0 : 0)) goto label_0x067a5c;
    r564 = DYCallSDK(CGRectIsNull);
    if ((r564 & 1)) goto label_0x067a50;
    r565 = DYCallSDK(CGRectGetMidX, r564);
    r566 = DYCallSDK(CGRectGetMidY, r565);
    r567 = DYMsg(0, @selector(superview));
    r568 = DYMsg(r60, @selector(convertPoint:toView:), r567, v3);
    r569 = DYMsg(0, @selector(center));
    r570 = DYMsg(0, @selector(center));
    r571 = DYMsg(r40, @selector(nudgeButton:dx:dy:), 0, v3, v4);

label_0x067a50: ;

label_0x067a5c: ;
    r572 = DYCallSDK(CGRectIsNull);
    r573 = DYMsg((0 + 1), @selector(count));
    tmp574 = (((((((r224 != 5) ? w9 : (0 + 1)) != 0) ? 0 : ((0 == 0) ? DYVal(0 ) : DYVal(2))) == 2) ? 0 : 0) != 0);
    r575 = DYMsg(r60, @selector(bounds));
    r576 = DYCallSDK(CGRectGetMaxX, r575);
    r577 = DYCallSDK(CGRectIsNull, r576);
    if ((r577 & 1)) goto label_0x067ac0;
    r578 = DYCallSDK(CGRectGetMinX, r577);
    if (!(((r21 != r22) ? DYVal(r26 ) : DYVal(r6)) & 1)) goto label_0x067af8;
    r579 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x067b10;

label_0x067af8: ;
    r580 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x067b10: ;
    if (0 != 1) goto label_0x067c48;
    r581 = DYMsg(r40, @selector(setInkEditor:), r17);
    r582 = DYMsg(r7, @selector(window));
    r583 = DYMsg(r582, @selector(traitCollection));
    if (r583) goto label_0x067b80;
    r584 = DYMsg(r7, @selector(traitCollection));

label_0x067b80: ;
    r585 = DYMsg(r4, @selector(isDarkActiveForTraitCollection:), r584);
    if (!(r583 == 0)) goto label_0x067ba0;
    if (!r585) goto label_0x067bc0;
    r586 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x067bcc;

label_0x067bc0: ;
    r587 = DYMsg(v0, @selector(blackColor));

label_0x067bcc: ;
    r588 = hook_or_fn_0x071e14(r17, v0, ((r21 != r22) ? DYVal(r26 ) : DYVal(r6)));
    r589 = DYCallSDK(objc_getAssociatedObject, r17, g_data_0x88b1e0, ((r21 != r22) ? DYVal(r26 ) : DYVal(r6)));
    r590 = DYMsg(r589, @selector(inputController));
    if (((r590 == r2) & 1)) goto label_0x067c24;
    r591 = DYMsg(r589, @selector(setInputController:), r2);

label_0x067c24: ;
    r592 = DYMsg(r17, @selector(hasText));
    r593 = DYMsg(r589, @selector(setHadText:), r592);
    r594 = DYMsg(r589, @selector(setComposing:), (r263 != 0));
    if (!(((r21 != r22) ? DYVal(r26 ) : DYVal(r6)) & 1)) goto label_0x067c80;
    r595 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), (r263 != 0), v3, v4, v5);
    goto label_0x067c98;

label_0x067c80: ;
    r596 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x067c98: ;
    if (!(r492 == 1)) goto label_0x067fc4;
    r597 = DYCallSDK(CGRectIsNull, v0);
    if ((v8 & 1)) goto label_0x067e84;
    if (d8 > 88) goto label_0x067e84;
    if ((d15 - ((88 + 9) + 8)) < 80) goto label_0x067e84;
    r598 = DYMsg(r40, @selector(leftOrbGlass));
    r599 = DYMsg(r598, @selector(setHidden:), 0);
    r600 = DYMsg(r40, @selector(leftOrbGlass));
    r601 = DYMsg(r600, @selector(frame));
    r602 = DYCallSDK(CGRectEqualToRect, r601, 0);
    if ((r602 & 1)) goto label_0x067d8c;
    r603 = DYMsg(r40, @selector(leftOrbGlass));
    r604 = DYMsg(r603, @selector(setFrame:), CGRectMake(9, 80, 9, d3));

label_0x067d8c: ;
    r605 = DYMsg(r40, @selector(leftOrbGlass));
    r606 = DYMsg(r605, @selector(setCornerRadius:), d0);
    r607 = DYCallSDK(CGRectGetMidX, r605);
    r608 = DYCallSDK(CGRectGetMidX, r607);
    r609 = DYCallSDK(CGRectGetMidY, r608);
    r610 = DYCallSDK(CGRectGetMidY, r609);
    r611 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x560, &local_0xd58, 16);
    if (!r611) goto label_0x067e6c;

label_0x067e24: ;

label_0x067e28: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x067e38;
    r612 = DYCallSDK(objc_enumerationMutation, 0);

label_0x067e38: ;
    r613 = DYMsg(r40, @selector(nudgeButton:dx:dy:), v8[0], v3, v4);
    if ((0 + 1) < r611) goto label_0x067e28;
    r614 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x560, &local_0xd58, 16);
    if (r614) goto label_0x067e24;
    r615 = DYCallSDK(CGRectGetMaxX, 0, &local_0x560, &local_0xd58);

label_0x067e84: ;
    if ((r542 != 0) != 1) goto label_0x068004;
    r616 = DYCallSDK(CGRectIsNull);
    if ((v8 & 1)) goto label_0x06815c;
    if (d1 > 88) goto label_0x06815c;
    r617 = DYMsg(r40, @selector(rightOrbGlass));
    r618 = DYMsg(r617, @selector(setHidden:), 0);
    r619 = DYMsg(r40, @selector(rightOrbGlass));
    r620 = DYMsg(r619, @selector(frame));
    r621 = DYCallSDK(CGRectEqualToRect, r620, 0);
    if ((r621 & 1)) goto label_0x067f44;
    r622 = DYMsg(r40, @selector(rightOrbGlass));
    r623 = DYMsg(r622, @selector(setFrame:), CGRectMake(88, d1, d2, d3));

label_0x067f44: ;
    r624 = DYMsg(r40, @selector(rightOrbGlass));
    r625 = DYMsg(r624, @selector(setCornerRadius:), d0);
    if (!w9) goto label_0x067f6c;
    r626 = DYMsg(r1, @selector(isMultiselectMode));
    if (!(r626 & 1)) goto label_0x068140;

label_0x067f6c: ;
    if (!r542) goto label_0x067fbc;
    r627 = DYCallSDK(CGRectGetMidX);
    r628 = DYCallSDK(CGRectGetMidX, r627);
    r629 = DYCallSDK(CGRectGetMidY, r628);
    r630 = DYCallSDK(CGRectGetMidY, r629);
    r631 = DYMsg(r40, @selector(nudgeButton:dx:dy:), r542, v3, v4);

label_0x067fbc: ;
    goto label_0x06814c;

label_0x067fc4: ;
    goto label_0x068b44;

label_0x068004: ;
    goto label_0x06815c;

label_0x06800c: ;
    r632 = DYMsg(r16, @selector(bounds));
    if (((d3 > r624[0x7b8]) & 1)) goto label_0x065054;
    r633 = DYMsg(r16, @selector(superview));
    if (r633 == r60) goto label_0x069d44;
    r634 = DYMsg(r16, @selector(superview));
    r635 = DYMsg(r16, @selector(frame));
    r636 = DYMsg(r634, @selector(convertRect:toView:), r60, v3);
    goto label_0x069d50;

label_0x068074: ;

label_0x06807c: ;
    if (0) goto label_0x0680a4;
    if (!0) goto label_0x0680a4;
    if (0 != 1) goto label_0x0680a4;

label_0x0680a4: ;
    goto label_0x066b50;

label_0x0680b0: ;
    r637 = DYMsg(r9, @selector(frame));
    r638 = DYCallSDK(CGRectGetMidY, 0);
    goto label_0x069d5c;

label_0x0680d0: ;

label_0x0680d4: ;
    r639 = DYMsg(objc_getClass("NSCharacterSet"), @selector(newlineCharacterSet));
    r640 = DYMsg(r261, @selector(rangeOfCharacterFromSet:), r639);
    r641 = DYMsg(r17, @selector(font));
    if (!r641) goto label_0x068658;
    r642 = DYMsg(r17, @selector(font));
    r643 = DYMsg(r642, @selector(lineHeight));
    goto label_0x06865c;

label_0x068140: ;

label_0x06814c: ;
    r644 = DYCallSDK(CGRectGetMinX);

label_0x06815c: ;
    if ((w9 & 1)) goto label_0x0684cc;
    if (1 < 150) goto label_0x0684cc;
    r645 = DYMsg(r40, @selector(avatarBadgeView));
    r646 = DYMsg(r645, @selector(setHidden:), 0);
    r647 = DYMsg(r40, @selector(avatarBadgeView));
    r648 = DYMsg(r647, @selector(setFrame:), CGRectMake(6, 0.5, d2, d3));
    r649 = DYMsg(r40, @selector(avatarBadgeView));
    r650 = DYMsg(r649, @selector(layer));
    r651 = DYMsg(r650, @selector(setCornerRadius:), (d8 * 0.5));
    r652 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, v3);
    r653 = DYMsg(r652, @selector(CGColor));
    r654 = DYMsg(r40, @selector(avatarBadgeView));
    r655 = DYMsg(r654, @selector(layer));
    r656 = DYMsg(r655, @selector(setBorderColor:), r653);
    r657 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), NSClassFromString(@"AWEUserService"), @[@"sharedService"]);
    r658 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r657, @[@"currentLoginUser"]);
    if (!r658) goto label_0x068324;
    r659 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r658, @[@"avatarThumb", @"avatarMedium", @"avatarURLModel", @"avatarLarger"]);
    r660 = hook_or_fn_0x0708f8(r659, r658, @[@"avatarThumb", @"avatarMedium", @"avatarURLModel", @"avatarLarger"]);
    goto label_0x068328;

label_0x068324: ;
    r661 = DYMsg(0, @selector(length));
    if (!r661) goto label_0x06835c;
    r662 = DYMsg(r40, @selector(loadedSelfAvatarURL));
    r663 = DYMsg(r662, @selector(isEqualToString:), 0);
    if (!(r663 & 1)) goto label_0x0683d8;

label_0x06835c: ;
    r664 = DYMsg(r40, @selector(avatarBadgeView));
    r665 = DYMsg(r664, @selector(image));
    if (!(r665 == 0)) goto label_0x068480;
    r666 = DYMsg(r1, @selector(cachedPeerAvatarImage));
    if (!r666) goto label_0x069cac;
    r667 = DYMsg(r1, @selector(cachedPeerAvatarImage));
    r668 = DYMsg(r40, @selector(avatarBadgeView));
    r669 = DYMsg(r668, @selector(setImage:), r667);
    goto label_0x068478;

label_0x0683d8: ;
    r670 = DYMsg(r40, @selector(setLoadedSelfAvatarURL:), 0);
    r671 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(shared));
    r672 = DYMsg(r40, @selector(avatarBadgeView));
    r673 = DYMsg(r672, @selector(image));
    if (r673) goto label_0x068438;
    r674 = DYMsg(r1, @selector(cachedPeerAvatarImage));

label_0x068438: ;
    r675 = DYMsg(r40, @selector(avatarBadgeView));
    r676 = DYMsg(r671, @selector(loadURL:placeholder:title:intoImageView:), 0, r674, @"我", r675);
    if (!(r673 == 0)) goto label_0x068474;
    r677 = DYCallSDK(CGRectIsNull, r671, 0, r674);
    if (!(r677 & 1)) goto label_0x0684b0;
    goto label_0x0684c4;

label_0x0684b0: ;

label_0x0684c4: ;

label_0x0684cc: ;
    if (!r572) goto label_0x0684f0;
    r678 = DYMsg(0, @selector(count));
    if (!r678) goto label_0x0684ec;
    r679 = DYMsg(0, @selector(count));
    goto label_0x0684f0;

label_0x0684ec: ;

label_0x0684f0: ;
    r680 = DYMsg(r40, @selector(rightOrbGlass));
    r681 = DYMsg(r680, @selector(isHidden));
    if (!(r572 & 1)) goto label_0x068520;
    goto label_0x068b38;

label_0x068520: ;
    if (((0 == 0) & 1)) goto label_0x068590;
    r682 = DYMsg(0, @selector(objectAtIndexedSubscript:), (0 - 1));
    r683 = DYMsg(0, @selector(firstObject));
    r684 = DYMsg(r683, @selector(bounds));
    r685 = DYMsg(r683, @selector(convertRect:toView:), r60, v3);
    r686 = DYCallSDK(CGRectIsNull, r685, r60);
    if (!r686) goto label_0x068598;
    goto label_0x0685b4;
    goto label_0x068b3c;
    r687 = DYCallSDK(CGRectGetMinX, r686, r60);

label_0x0685b4: ;
    r688 = DYCallSDK(CGRectGetMinX);
    if (w9 != 1) goto label_0x068604;
    r689 = DYMsg(0, @selector(containsObject:), 0);
    goto label_0x068608;

label_0x068604: ;
    if (!0) goto label_0x068650;
    r690 = DYMsg(0, @selector(containsObject:), 0);
    if (!r690) goto label_0x0687b4;
    if ((((0 != r542) ? DYVal(0 ) : DYVal(r572)) & 1)) goto label_0x0687b8;
    goto label_0x0687b8;

label_0x068650: ;
    goto label_0x0687b8;

label_0x068658: ;
    if ((9223372036854775807 & 1)) goto label_0x0686a8;
    r691 = DYMsg(r17, @selector(bounds));
    r692 = DYCallSDK(CGRectGetWidth, r691);
    r693 = DYMsg(r17, @selector(sizeThatFits:), v2);
    r694 = DYMsg(r17, @selector(textContainerInset));
    r695 = DYMsg(r17, @selector(textContainerInset));
    if (0 != 9223372036854775807) goto label_0x068714;
    r696 = hook_or_fn_0x071cec(r695);
    if (!r696) goto label_0x06870c;
    r697 = hook_or_fn_0x071cec(r696);
    if (!r697) goto label_0x06870c;
    r698 = DYCallSDK(CGRectGetMidY, r697);
    r699 = DYCallSDK(CGRectGetMidY, r698);
    r700 = DYCallSDK(CGRectGetHeight, r699);
    if (1.79769e+308 > ((0.0 - d13) * 0.45)) goto label_0x068714;

label_0x068704: ;
    goto label_0x068780;

label_0x06870c: ;
    if (d12 <= d14) goto label_0x068704;

label_0x068714: ;
    if (!r673) goto label_0x068740;
    r701 = DYCallSDK(CGRectUnion);
    goto label_0x068744;
    r702 = DYMsg(r17, @selector(bounds));
    r703 = DYMsg(r17, @selector(clipsToBounds));
    if ((r703 & 1)) goto label_0x068760;
    r704 = DYMsg(r17, @selector(isScrollEnabled));
    if (!r704) goto label_0x068770;
    r705 = DYMsg(r17, @selector(bounds));
    r706 = DYCallSDK(CGRectIntersection, r705);
    r707 = DYCallSDK(CGRectIsEmpty, r706);
    if (!(r707 & 1)) goto label_0x068788;
    goto label_0x06879c;

label_0x068788: ;
    r708 = DYMsg(r17, @selector(convertRect:toView:), r60, v3);
    goto label_0x0671c0;

label_0x0687a8: ;
    goto label_0x06756c;

label_0x0687b4: ;
    if (!1) goto label_0x0688e8;
    if (!0) goto label_0x0688e8;
    r709 = DYMsg(1, @selector(layoutIfNeeded));
    r710 = DYMsg(0, @selector(layoutIfNeeded));
    r711 = DYMsg(1, @selector(bounds));
    r712 = DYMsg(1, @selector(convertRect:toView:), r60, v3);
    r713 = DYMsg(0, @selector(bounds));
    r714 = DYMsg(0, @selector(convertRect:toView:), r60, v3);
    r715 = hook_or_fn_0x058bd0(0, r60);
    r716 = DYMsg(((r715 == 0) ? DYVal(0 ) : DYVal(r715)), @selector(bounds));
    r717 = DYMsg(((r715 == 0) ? DYVal(0 ) : DYVal(r715)), @selector(convertRect:toView:), r60, v3);
    r718 = DYCallSDK(CGRectGetWidth, r717, r60);
    r719 = DYCallSDK(CGRectGetWidth, r718, r60);
    r720 = DYCallSDK(CGRectGetWidth, r719, r60);
    r721 = DYCallSDK(CGRectGetMaxX, r720, r60);
    r722 = DYCallSDK(CGRectGetMidX, r721, r60);
    r723 = DYCallSDK(CGRectGetMidX, r722, r60);
    r724 = DYCallSDK(CGRectGetMinX, r723, r60);
    if ((d0 + (((d8 - 0.5) - (((d9 + d14) * 0.5) + 4)) - d10)) <= d15) goto label_0x068954;

label_0x0688e8: ;
    r725 = hook_or_fn_0x058bd0(r682);
    if (!r725) goto label_0x068914;
    r726 = DYMsg(r725, @selector(bounds));
    r727 = DYMsg(r725, @selector(convertRect:toView:), r60, v3);
    goto label_0x068920;

label_0x068914: ;
    r728 = hook_or_fn_0x072164(r682, r60);
    if (!0) goto label_0x0689b8;
    r729 = hook_or_fn_0x058bd0(0, r60);
    if (!r729) goto label_0x068988;
    r730 = DYMsg(r729, @selector(bounds));
    r731 = DYMsg(r729, @selector(convertRect:toView:), r60, v3);
    goto label_0x068994;
    r732 = DYCallSDK(CGRectGetMidX, r731, r60, r60);
    r733 = DYCallSDK(CGRectGetMidX, r732, r60, r60);
    r734 = DYCallSDK(CGRectGetMinX, r733, r60, r60);
    goto label_0x068ad0;

label_0x068988: ;
    r735 = hook_or_fn_0x072164(0, r60);
    r736 = DYCallSDK(CGRectUnion, r735, r60);
    r737 = DYCallSDK(CGRectGetMinX, 1, r60);
    r738 = DYCallSDK(CGRectGetMaxX, r737, r60);
    r739 = DYCallSDK(CGRectGetMaxX, r738, r60);
    if (d12 <= 0.5) goto label_0x068ab4;

label_0x068a28: ;
    if (0 == 0) goto label_0x068abc;
    r740 = DYMsg(0, @selector(objectAtIndexedSubscript:), 0);
    r741 = hook_or_fn_0x058bd0(r740, 0);
    r742 = DYMsg(((r741 == 0) ? DYVal(r740 ) : DYVal(r741)), @selector(bounds));
    r743 = DYMsg(((r741 == 0) ? DYVal(r740 ) : DYVal(r741)), @selector(convertRect:toView:), r60, v3);
    r744 = DYCallSDK(CGRectGetMidY, r743, r60);
    r745 = DYCallSDK(CGRectGetMidY, r744, r60);
    r746 = DYMsg(r40, @selector(nudgeButton:dx:dy:maxHorizontalShift:), r740, v3, v4, v5);
    goto label_0x068a28;

label_0x068ab4: ;
    goto label_0x068acc;
    r747 = DYCallSDK(CGRectGetMinX);

label_0x068acc: ;

label_0x068ad0: ;
    r748 = DYCallSDK(CGRectIsNull);
    if ((r748 & 1)) goto label_0x068b2c;
    if ((0 & 1)) goto label_0x068b14;
    r749 = DYCallSDK(CGRectGetMinX, r748);
    if (-0.5 <= (0.0 + -0.5)) goto label_0x068b2c;
    r750 = DYCallSDK(CGRectGetMaxX, r749);

label_0x068b3c: ;

label_0x068b44: ;
    if ((((r573 - tmp574) == 0) ? 0 : w9) != 1) goto label_0x068ce0;
    if (!(r740 & 1)) goto label_0x068ce0;
    r751 = DYMsg(0, @selector(objectAtIndexedSubscript:), ((r573 - tmp574) - 1));
    r752 = hook_or_fn_0x058bd0(r751, ((r573 - tmp574) - 1));
    r753 = DYMsg(((r752 == 0) ? DYVal(r751 ) : DYVal(r752)), @selector(bounds));
    r754 = DYMsg(((r752 == 0) ? DYVal(r751 ) : DYVal(r752)), @selector(convertRect:toView:), r60, v3);
    r755 = DYCallSDK(CGRectGetMaxX, r754, r60);
    r756 = DYCallSDK(CGRectGetMaxX, r755, r60);

label_0x068bec: ;
    if ((r573 - tmp574) == 0) goto label_0x068c30;
    r757 = DYMsg(0, @selector(objectAtIndexedSubscript:), 0);
    r758 = DYMsg(r40, @selector(nudgeButton:dx:dy:maxHorizontalShift:), r757, v3, v4, v5);
    goto label_0x068bec;
    r759 = DYCallSDK(CGRectIsNull, r757, r757);
    if ((r759 & 1)) goto label_0x068cd8;
    r760 = DYMsg(0, @selector(firstObject));
    r761 = DYMsg(r760, @selector(bounds));
    r762 = DYMsg(r760, @selector(convertRect:toView:), r60, v3);
    r763 = DYCallSDK(CGRectGetMinX, r762, r60);
    r764 = DYCallSDK(CGRectGetMidX, r763, r60);
    if (d10 <= d0) goto label_0x068cd4;
    r765 = DYCallSDK(CGRectGetMaxX, r764, r60);
    r766 = DYCallSDK(CGRectGetMinX, r765, r60);
    r767 = DYMsg(r60, @selector(bounds));
    r768 = DYCallSDK(CGRectGetWidth, r767, r60);

label_0x068ce0: ;
    if (!(((r224 != 5) ? w9 : (0 + 1)) & 1)) goto label_0x068cf4;
    goto label_0x068d10;
    r769 = DYMsg(r1, @selector(isMultiselectMode));

label_0x068d10: ;
    r770 = DYMsg(r40, @selector(anchorEmoji:voice:trailing:spacing:inView:capsule:), ((0 != 0) ? 0 : ((0 == 0) ? DYVal(0 ) : DYVal(0))), 1, r542, r60, v6, v7);
    if (((0 != 0) ? 0 : ((0 == 0) ? DYVal(0 ) : DYVal(0)))) goto label_0x068d78;
    r771 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x068d78: ;
    if (1) goto label_0x068da0;
    r772 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x068da0: ;
    r773 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xcc8, 2);
    if (((v8 != 0) & 1)) goto label_0x068dd0;

label_0x068dd0: ;
    if (((0 != 0) ? 0 : ((0 == 0) ? DYVal(0 ) : DYVal(0)))) goto label_0x068ddc;

label_0x068ddc: ;
    r774 = DYMsg(r773, @selector(countByEnumeratingWithState:objects:count:), &local_0x520, &local_0xcd8, 16);
    if (!r774) goto label_0x068ee8;

label_0x068e04: ;

label_0x068e08: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x068e18;
    r775 = DYCallSDK(objc_enumerationMutation, r773);

label_0x068e18: ;
    r776 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (v8[0] == r776) goto label_0x068ec8;
    r777 = DYCallSDK(CGRectIsNull, r776);
    if ((r777 & 1)) goto label_0x068ecc;
    r778 = DYMsg(v8[0], @selector(bounds));
    r779 = DYMsg(v8[0], @selector(convertRect:toView:), r60, v3);
    r780 = DYCallSDK(CGRectGetMinX, r779, r60);
    r781 = DYCallSDK(CGRectGetMidX, r780, r60);
    if (d10 <= d0) goto label_0x068ecc;
    r782 = DYCallSDK(CGRectGetMaxX, r781, r60);
    r783 = DYCallSDK(CGRectGetMinX, r782, r60);
    r784 = DYMsg(r60, @selector(bounds));
    r785 = DYCallSDK(CGRectGetWidth, r784, r60);
    goto label_0x068ecc;
    if ((0 + 1) < r774) goto label_0x068e08;
    r786 = DYMsg(r773, @selector(countByEnumeratingWithState:objects:count:), &local_0x520, &local_0xcd8, 16);
    if (r786) goto label_0x068e04;
    r787 = DYMsg(r1, @selector(didLogDockPair));
    if ((r787 & 1)) goto label_0x069010;
    r788 = DYMsg(r60, @selector(window));
    if (!((0 != 0) ? 0 : ((0 == 0) ? DYVal(0 ) : DYVal(0)))) goto label_0x069010;
    r789 = DYMsg(r1, @selector(setDidLogDockPair:), 1);
    r790 = hook_or_fn_0x058bd0(1, 1, &local_0xcd8);
    r791 = hook_or_fn_0x058bd0(((0 != 0) ? 0 : ((0 == 0) ? DYVal(0 ) : DYVal(0))), 1, &local_0xcd8);
    r792 = DYMsg(((r790 == 0) ? DYVal(1 ) : DYVal(r790)), @selector(bounds));
    r793 = DYMsg(((r790 == 0) ? DYVal(1 ) : DYVal(r790)), @selector(convertRect:toView:), r60, &local_0xcd8);
    r794 = DYMsg(((r791 == 0) ? ((0 != 0) ? 0 : ((0 == 0) ? DYVal(0 ) : DYVal(0))) : r791), @selector(bounds));
    r795 = DYMsg(((r791 == 0) ? ((0 != 0) ? 0 : ((0 == 0) ? DYVal(0 ) : DYVal(0))) : r791), @selector(convertRect:toView:), r60, &local_0xcd8);
    r796 = DYCallSDK(CGRectGetMidX, r795, r60, &local_0xcd8);
    r797 = DYCallSDK(CGRectGetMidY, r796, r60, &local_0xcd8);
    r798 = DYCallSDK(CGRectGetMidX, r797, r60, &local_0xcd8);
    r799 = DYCallSDK(CGRectGetMidY, r798, r60, &local_0xcd8);
    r800 = DYCallSDK(CGRectGetMidY, r799, r60, &local_0xcd8);
    r801 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ChatDock] tool centers voice=(%.1.0f,%.1.0f) emoji=(%.1.0f,%.1.0f) targetY=%.1.0f");

label_0x069010: ;
    r802 = DYCallSDK(CGRectIsEmpty, r60);
    if ((r802 & 1)) goto label_0x0690c4;
    r803 = hook_or_fn_0x071d58(r802);

label_0x06903c: ;
    if (v0 == r7) goto label_0x0690c0;
    r804 = DYMsg(v0, @selector(superview));
    if (!r804) goto label_0x0690b8;
    r805 = DYMsg(v0, @selector(isDescendantOfView:), r7);
    if (!(r805 & 1)) goto label_0x0690b8;
    r806 = DYMsg(v0, @selector(bounds));
    r807 = DYCallSDK(CGRectContainsRect, r806, r7);
    if ((r807 & 1)) goto label_0x0690c4;
    r808 = DYMsg(v0, @selector(superview));
    r809 = DYMsg(v0, @selector(convertRect:toView:), r808, v3);
    goto label_0x06903c;
    goto label_0x0690c4;

label_0x0690c0: ;

label_0x0690c4: ;
    r810 = DYMsg(r40, @selector(mainGlass));
    r811 = DYMsg(r810, @selector(superview));
    if (((r811 == v0) & 1)) goto label_0x069114;
    r812 = DYMsg(r40, @selector(mainGlass));
    r813 = DYMsg(v0, @selector(insertSubview:atIndex:), r812, 0);

label_0x069114: ;
    r814 = DYMsg(r40, @selector(mainGlass));
    r815 = DYMsg(r814, @selector(frame));
    r816 = DYCallSDK(CGRectEqualToRect, r815);
    if ((r816 & 1)) goto label_0x069158;
    r817 = DYMsg(r40, @selector(mainGlass));
    r818 = DYMsg(r817, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x069158: ;
    r819 = DYMsg(r40, @selector(mainGlass));
    r820 = DYMsg(r819, @selector(setCapsuleShape:), v2);
    if (!(0.0 > 56)) goto label_0x06919c;
    r821 = DYCallSDK(CGRectGetHeight, r819);

label_0x06919c: ;
    r822 = DYMsg(r40, @selector(mainGlass));
    r823 = DYMsg(r822, @selector(cornerRadius));
    if (!(d0 > 0.2)) goto label_0x0691e4;
    r824 = DYMsg(r40, @selector(mainGlass));
    r825 = DYMsg(r824, @selector(setCornerRadius:), d0);
    r826 = DYMsg(r40, @selector(mainGlass));
    r827 = DYMsg(r40, @selector(leftOrbGlass));
    r828 = DYMsg(r40, @selector(rightOrbGlass));
    r829 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xc30, 3);
    r830 = DYMsg(r829, @selector(countByEnumeratingWithState:objects:count:), &local_0x4e0, &local_0xc48, 16);
    if (!r830) goto label_0x06930c;

label_0x06927c: ;

label_0x069280: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x069290;
    r831 = DYCallSDK(objc_enumerationMutation, r829);

label_0x069290: ;
    r832 = DYMsg(v8[0], @selector(isHidden));
    if ((r832 & 1)) goto label_0x0692f0;
    r833 = DYMsg(v8[0], @selector(setGlassTintColor:), 0);
    r834 = DYMsg(v8[0], @selector(setTintAlpha:), 0);
    r835 = DYMsg(v8[0], @selector(setOverrideUserInterfaceStyle:), 1);
    r836 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r837 = DYMsg(r836, @selector(liquidGlassMode));
    r838 = DYMsg(v8[0], @selector(setPrefersClearGlass:), (r837 != 2));
    r839 = DYMsg(v8[0], @selector(layoutIfNeeded));
    r840 = DYMsg(v8[0], @selector(refreshGlassAppearance));
    if ((0 + 1) < r830) goto label_0x069280;
    r841 = DYMsg(r829, @selector(countByEnumeratingWithState:objects:count:), &local_0x4e0, &local_0xc48, 16);
    if (r841) goto label_0x06927c;
    if (g_data_0x88cf68 != -1) goto label_0x069d90;

label_0x06935c: ;
    r842 = DYCallSDK(CGRectGetMinX, &local_0x4b8);
    r843 = DYCallSDK(CGRectGetMaxX, r842);
    r844 = DYCallSDK(CGRectGetWidth, r843);
    if (((d10 + -40) - d8) <= (d9 * 0.55)) goto label_0x069464;

label_0x069464: ;
    r845 = DYCallSDK(CGRectGetMinY);
    r846 = DYCallSDK(CGRectGetHeight, r845);
    if (g_data_0x88cf70 > 11) goto label_0x069500;
    g_data_0x88cf70 = (g_data_0x88cf70 + 1);
    r847 = DYCallSDK(CGRectGetWidth, r846);
    r848 = DYCallSDK(CGRectGetMinX, r847);
    r849 = DYCallSDK(CGRectGetWidth, r848);
    r850 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ChatDockGeom] capsule=%.1.0f@%.1.0f zone=%.1.0f@%.1.0f tvX=%.1.0f tvW=%.1.0f padL=%.1.0f padR=%.1.0f multi=%d style=%ld");

label_0x069500: ;
    if (!((56 > 1) ? 0 : (0.0 > 56))) goto label_0x069510;
    r851 = DYMsg(r1, @selector(isMultiselectMode));
    if (!(r851 & 1)) goto label_0x06951c;

label_0x069510: ;
    goto label_0x069544;
    r852 = DYCallSDK(CGRectGetMidX);
    r853 = DYCallSDK(CGRectGetMidY, r852);
    r854 = DYMsg(v0, @selector(convertPoint:toView:), r17, v3);

label_0x069544: ;
    r855 = DYMsg(r1, @selector(applyTextViewExtraLeftPadding:rightPadding:caretCenter:textZone:inHost:toTextViewWrapper:), r60, r16, v4, v5, v6, v7);
    if ((0 & 1)) goto label_0x0695a8;
    if (d1 > 1) goto label_0x0695a8;
    r856 = DYMsg(r1, @selector(isMultiselectMode));

label_0x0695a8: ;
    r857 = DYMsg(r40, @selector(setHasFoldedTail:), v2);
    r858 = DYMsg(r40, @selector(hasFoldedTail));
    if (!r858) goto label_0x069644;
    r859 = DYMsg(r1, @selector(usesNativeKeyboardLayout));
    if ((r859 & 1)) goto label_0x069644;
    r860 = DYMsg(r1, @selector(baseVC));
    r861 = DYMsg(r860, @selector(viewIfLoaded));
    r862 = DYMsg(r1, @selector(foldedDockTopInChatView:), r861);
    r863 = DYMsg(r1, @selector(setKeyboardFoldedDockTop:), r861);
    r864 = DYMsg(r861, @selector(bounds));
    r865 = DYMsg(r1, @selector(setKeyboardFoldedRootSize:), r861);
    r866 = DYMsg(r1, @selector(resolvedTableView));
    r867 = DYMsg(r1, @selector(setKeyboardFoldedTable:), r866);

label_0x069644: ;
    r868 = DYMsg(r40, @selector(hasFoldedTail));
    r869 = DYMsg(r1, @selector(syncTableBottomSpacingForDock:idle:), r40, r868);
    if ((r572 & 1)) goto label_0x06967c;
    r870 = DYMsg(r60, @selector(convertRect:toView:), r7, r868);

label_0x06967c: ;
    r871 = DYMsg(r40, @selector(applySlotVisuals:inactiveControls:), r339, r335);
    r872 = DYMsg(r40, @selector(styleSendButton:inView:frame:light:color:), ((((((r224 != 5) ? w9 : (0 + 1)) != 0) ? 0 : ((0 == 0) ? DYVal(0 ) : DYVal(2))) == 2) ? 0 : 0), r7, ((r21 != r22) ? DYVal(r26 ) : DYVal(r6)), v0, v6);
    if (!v0) goto label_0x0696e8;
    r873 = DYMsg(r40, @selector(slotVisualStates));
    r874 = DYMsg(r873, @selector(objectForKey:), v0);
    goto label_0x0696ec;

label_0x0696e8: ;

label_0x0696ec: ;
    if (!v0) goto label_0x069728;
    r875 = DYMsg(r40, @selector(slotVisualStates));
    r876 = DYMsg(r875, @selector(objectForKey:), v0);
    goto label_0x06972c;

label_0x069728: ;

label_0x06972c: ;
    if (!0) goto label_0x069758;
    r877 = DYMsg(0, @selector(inputController));
    if (((r877 == r2) & 1)) goto label_0x069758;
    r878 = DYMsg(0, @selector(setInputController:), r2);

label_0x069758: ;
    if (!0) goto label_0x069784;
    r879 = DYMsg(0, @selector(inputController));
    if (((r879 == r2) & 1)) goto label_0x069784;
    r880 = DYMsg(0, @selector(setInputController:), r2);

label_0x069784: ;
    r881 = DYMsg(r40, @selector(composerLogCount));
    if (r881 > 63) goto label_0x069a64;
    r882 = DYMsg(r7, @selector(window));
    if (((r882 == 0) & 1)) goto label_0x069a64;
    tmp883 = (((((((r224 != 5) ? w9 : (0 + 1)) != 0) ? 0 : ((0 == 0) ? DYVal(0 ) : DYVal(2))) == 2) ? 0 : 0) != 0);
    r884 = DYMsg(r268, @selector(count));
    r885 = DYMsg(r269, @selector(count));
    r886 = DYMsg(r339, @selector(count));
    if (((0 == 0) & 1)) goto label_0x069870;
    r887 = DYMsg(v0, @selector(layer));
    r888 = DYMsg(r887, @selector(mask));
    r889 = DYMsg(0, @selector(appliedLayerMask));
    goto label_0x069874;

label_0x069870: ;

label_0x069874: ;
    if (!0) goto label_0x0698c8;
    r890 = DYMsg(v0, @selector(layer));
    r891 = DYMsg(r890, @selector(mask));
    r892 = DYMsg(0, @selector(appliedLayerMask));
    goto label_0x0698cc;

label_0x0698c8: ;

label_0x0698cc: ;
    r893 = DYMsg(r2, @selector(class));
    r894 = DYCallSDK(NSStringFromClass, r893);
    r895 = DYMsg(r40, @selector(buttonLayout));
    r896 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"slot=%ld focused=%d draft=%d marked=%d mode=%ld multiline=%d sender=%d enabled=%d sendViews=%lu plusViews=%lu plusFallback=%d masked=%lu sendGuard=%d plusGuard=%d input=%@ componentLayout=%d listPlus=%d");
    if (((0 == 0) & 1)) goto label_0x069990;

label_0x069990: ;
    if (!0) goto label_0x0699a0;

label_0x0699a0: ;
    r897 = DYMsg(r40, @selector(lastComposerLog));
    r898 = DYMsg(r897, @selector(isEqualToString:), r896);
    if ((r898 & 1)) goto label_0x069a60;
    r899 = DYMsg(r40, @selector(setLastComposerLog:), r896);
    r900 = DYMsg(r40, @selector(composerLogCount));
    r901 = DYMsg(r40, @selector(setComposerLogCount:), (r900 + 1));
    r902 = DYCallSDK(CGRectIsNull, r901, (r900 + 1));
    if (!(r902 & 1)) goto label_0x069a04;
    goto label_0x069a1c;

label_0x069a04: ;
    r903 = DYCallSDK(NSStringFromCGRect);
    r904 = DYCallSDK(CGRectGetHeight, r903);
    r905 = DYMsg(0, @selector(count));
    r906 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ChatComposer %@] %@ glass=%@ inputHeight=%.0.0f trailing=%d voiceLayers=%lu");
    if ((r902 & 1)) goto label_0x069a60;

label_0x069a64: ;
    r907 = DYMsg(r1, @selector(applyContrastToInputSubtree:primaryColor:secondaryColor:skipButton:panels:depth:), r60, v0, 0, 0, r64, 5);
    r908 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x470, &local_0xbb0, 16);
    if (!r908) goto label_0x069af4;

label_0x069ab4: ;

label_0x069ab8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x069ac8;
    r909 = DYCallSDK(objc_enumerationMutation, 0);

label_0x069ac8: ;
    r910 = DYMsg(r1, @selector(applyContrastToInputSubtree:primaryColor:secondaryColor:skipButton:panels:depth:), v8[0], v0, 0, 0, r64, 2);
    if ((0 + 1) < r908) goto label_0x069ab8;
    r911 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x470, &local_0xbb0, 16);
    if (r911) goto label_0x069ab4;
    r912 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x430, &local_0xb30, 16);
    if (!r912) goto label_0x069b68;

label_0x069b24: ;

label_0x069b28: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x069b3c;
    r913 = DYCallSDK(objc_enumerationMutation, 0);

label_0x069b3c: ;
    r914 = DYMsg(r1, @selector(applyContrastToInputSubtree:primaryColor:secondaryColor:skipButton:panels:depth:), v8[0], v0, 0, 0, r64, 2);
    if ((0 + 1) < r912) goto label_0x069b28;
    r915 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x430, &local_0xb30, 16);
    if (r915) goto label_0x069b24;
    if (stack_chk_guard != v8) goto label_0x069da4;
    return;

label_0x069cac: ;
    r916 = DYMsg(r1, @selector(cachedPeerAvatarURL));
    r917 = DYMsg(r916, @selector(length));
    if (((r917 == 0) & 1)) goto label_0x068480;
    r918 = DYMsg(r40[0x80], @selector(shared));
    r919 = DYMsg(r1, @selector(cachedPeerAvatarURL));
    r920 = DYMsg(r1, @selector(cachedPeerTitle));
    r921 = DYMsg(r40, @selector(avatarBadgeView));
    r922 = DYMsg(r918, @selector(loadURL:placeholder:title:intoImageView:), r919, 0, ((r920 == 0) ? DYVal(@"我" ) : DYVal(r920)), r921);
    goto label_0x068478;
    r923 = DYMsg(r16, @selector(frame));
    r924 = DYCallSDK(CGRectGetMidY, r60, r919, 0);

label_0x069d5c: ;
    goto label_0x065088;
    r925 = DYCallSDK(CGRectGetMinY);
    goto label_0x064978;

label_0x069d90: ;
    r926 = DYCallSDK(dispatch_once, 0x88cf68, &local_0x4b8);
    goto label_0x06935c;

label_0x069da4: ;
    if (w1 != 1) goto label_0x069e2c;
    r927 = DYCallSDK(objc_begin_catch);
    r928 = DYCallSDK(objc_end_catch, r927);
    goto label_0x06708c;
    if (w1 != 1) goto label_0x069e2c;
    r929 = DYCallSDK(objc_begin_catch, r928);
    r930 = DYCallSDK(objc_end_catch, r929);
    goto label_0x06704c;
    if (w1 != 1) goto label_0x069e2c;
    r931 = DYCallSDK(objc_begin_catch, r930);
    r932 = DYCallSDK(objc_end_catch, r931);
    goto label_0x06464c;
    if (w1 != 1) goto label_0x069e2c;
    r933 = DYCallSDK(objc_begin_catch, r932);
    r934 = DYCallSDK(objc_end_catch, r933);
    goto label_0x064128;

label_0x069e2c: ;
    r935 = __Unwind_Resume();

label_0x064348: ;
label_0x064370: ;
label_0x0645d4: ;
label_0x0645f4: ;
label_0x064648: ;
label_0x064738: ;
label_0x0647f4: ;
label_0x064820: ;
label_0x064878: ;
label_0x06487c: ;
label_0x0648a0: ;
label_0x0648a4: ;
label_0x064a44: ;
label_0x064a8c: ;
label_0x064d74: ;
label_0x064d78: ;
label_0x064da4: ;
label_0x064da8: ;
label_0x064dc8: ;
label_0x064e40: ;
label_0x064e58: ;
label_0x064eb0: ;
label_0x064f60: ;
label_0x065004: ;
label_0x065050: ;
label_0x065054: ;
label_0x065208: ;
label_0x0652ec: ;
label_0x0653bc: ;
label_0x06546c: ;
label_0x065478: ;
label_0x065890: ;
label_0x065aec: ;
label_0x065b0c: ;
label_0x065bc0: ;
label_0x065c3c: ;
label_0x065d18: ;
label_0x065d1c: ;
label_0x065d24: ;
label_0x066018: ;
label_0x06603c: ;
label_0x066108: ;
label_0x0661a4: ;
label_0x0663c8: ;
label_0x0663e8: ;
label_0x066488: ;
label_0x0664a8: ;
label_0x0665c4: ;
label_0x0665c8: ;
label_0x066658: ;
label_0x066730: ;
label_0x06675c: ;
label_0x066768: ;
label_0x06679c: ;
label_0x066884: ;
label_0x0669d0: ;
label_0x0669f4: ;
label_0x066b04: ;
label_0x066b38: ;
label_0x066b50: ;
label_0x066c50: ;
label_0x066da0: ;
label_0x066e78: ;
label_0x066ed4: ;
label_0x066ed8: ;
label_0x066fe4: ;
label_0x067000: ;
label_0x067048: ;
label_0x067088: ;
label_0x06719c: ;
label_0x0671b8: ;
label_0x0671c0: ;
label_0x067208: ;
label_0x067228: ;
label_0x06729c: ;
label_0x067318: ;
label_0x067324: ;
label_0x06736c: ;
label_0x0674d8: ;
label_0x0674ec: ;
label_0x0674f4: ;
label_0x06752c: ;
label_0x067550: ;
label_0x06756c: ;
label_0x0676f8: ;
label_0x06771c: ;
label_0x06773c: ;
label_0x0677b4: ;
label_0x067908: ;
label_0x067ac0: ;
label_0x067ba0: ;
label_0x067c48: ;
label_0x067e6c: ;
label_0x068080: ;
label_0x0680c0: ;
label_0x068328: ;
label_0x068474: ;
label_0x068478: ;
label_0x068480: ;
label_0x068590: ;
label_0x068598: ;
label_0x068608: ;
label_0x06865c: ;
label_0x0686a8: ;
label_0x068740: ;
label_0x068744: ;
label_0x068760: ;
label_0x068770: ;
label_0x068780: ;
label_0x06879c: ;
label_0x0687b8: ;
label_0x068920: ;
label_0x068954: ;
label_0x068994: ;
label_0x0689b8: ;
label_0x068abc: ;
label_0x068b14: ;
label_0x068b2c: ;
label_0x068b38: ;
label_0x068c30: ;
label_0x068cd4: ;
label_0x068cd8: ;
label_0x068cf4: ;
label_0x068ec8: ;
label_0x068ecc: ;
label_0x068ee8: ;
label_0x0690b8: ;
label_0x0691e4: ;
label_0x0692f0: ;
label_0x06930c: ;
label_0x06951c: ;
label_0x069a1c: ;
label_0x069a60: ;
label_0x069af4: ;
label_0x069b68: ;
label_0x069c3c: ;
label_0x069c44: ;
label_0x069c58: ;
label_0x069c90: ;
label_0x069d44: ;
label_0x069d50: ;
label_0x069d7c: ;
    return;
}

// [0x069e30..0x06a028]
- (void)applyContrastToInputSubtree:(id)applyContrastToInputSubtree primaryColor:(id)primaryColor secondaryColor:(id)secondaryColor skipButton:(id)skipButton panels:(id)panels depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    double d8 = 0.0;
    if (!applyContrastToInputSubtree) goto label_0x06a000;
    if (((depth >> 63) & 1)) goto label_0x06a000;
    r1 = DYMsg(panels, @selector(containsObject:), applyContrastToInputSubtree);
    if ((r1 & 1)) goto label_0x06a000;
    r2 = DYMsg(objc_getClass("TKKSGlassCardView"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, applyContrastToInputSubtree, r2, applyContrastToInputSubtree, primaryColor);
    if ((r3 & 1)) goto label_0x06a000;
    r4 = DYMsg(applyContrastToInputSubtree, @selector(tag));
    if (applyContrastToInputSubtree == skipButton) goto label_0x06a000;
    r5 = DYMsg(objc_getClass("UITextView"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, applyContrastToInputSubtree, r5, applyContrastToInputSubtree, primaryColor);
    if ((r6 & 1)) goto label_0x06a000;
    r7 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, applyContrastToInputSubtree, r7, applyContrastToInputSubtree, primaryColor);
    if (!(r8 & 1)) goto label_0x069ef4;
    r9 = DYMsg(applyContrastToInputSubtree, @selector(text));
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x069f7c;
    r11 = DYMsg(applyContrastToInputSubtree, @selector(bounds));
    if (d8 > 36) goto label_0x069f80;
    r12 = DYMsg(applyContrastToInputSubtree, @selector(setTextColor:), secondaryColor);
    goto label_0x069f80;
    r13 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, applyContrastToInputSubtree, r13, secondaryColor, primaryColor);
    if (!(r14 & 1)) goto label_0x069f84;
    r15 = DYMsg(applyContrastToInputSubtree, @selector(bounds));
    if (secondaryColor > 12) goto label_0x069f80;
    r16 = DYMsg(applyContrastToInputSubtree, @selector(imageForState:), 0);
    if (!r16) goto label_0x069f54;
    r17 = DYMsg(r16, @selector(renderingMode));
    if (r17 != 2) goto label_0x069f5c;
    r18 = DYMsg(applyContrastToInputSubtree, @selector(setTintColor:), primaryColor);
    goto label_0x069f7c;
    r19 = DYMsg(r16, @selector(imageWithTintColor:renderingMode:), primaryColor, 1);
    r20 = DYMsg(applyContrastToInputSubtree, @selector(setImage:forState:), r19, 0);

label_0x069f84: ;
    if (!depth) goto label_0x06a000;
    r21 = DYMsg(applyContrastToInputSubtree, @selector(subviews));
    r22 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r22) goto label_0x069ff8;

label_0x069fb4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x069fc4;
    r23 = DYCallSDK(objc_enumerationMutation, r21);

label_0x069fc4: ;
    r24 = DYMsg(self, @selector(applyContrastToInputSubtree:primaryColor:secondaryColor:skipButton:panels:depth:), v8[0], primaryColor, secondaryColor, skipButton, panels, (depth - 1));
    if ((0 + 1) < r22) goto label_0x069fb8;
    r25 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r25) goto label_0x069fb4;
    if (stack_chk_guard != v8) goto label_0x06a024;
    return;

label_0x06a024: ;

label_0x069ef4: ;
label_0x069f54: ;
label_0x069f5c: ;
label_0x069f7c: ;
label_0x069f80: ;
label_0x069fb8: ;
label_0x069ff8: ;
label_0x06a000: ;
    return;
}

// [0x06a028..0x06a0e8]
- (void)clearCellBackground:(id)clearCellBackground {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(clearCellBackground, @selector(backgroundColor));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(isEqual:), r2);
    if ((r3 & 1)) goto label_0x06a0dc;
    r4 = DYMsg(clearCellBackground, @selector(backgroundColor));
    if (r4) goto label_0x06a0b0;
    r5 = DYMsg(objc_getClass("NSNull"), @selector(null));
    r6 = DYCallSDK(objc_setAssociatedObject, clearCellBackground, g_data_0x88b200, r5, 1);
    if (r4) goto label_0x06a0c0;
    r7 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r8 = DYMsg(clearCellBackground, @selector(setBackgroundColor:), r7);

label_0x06a0dc: ;
    return;

label_0x06a0b0: ;
label_0x06a0c0: ;
    return;
}

// [0x06a0e8..0x06a1a4]
- (void)restoreCellToNative:(id)restoreCellToNative container:(id)container {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYCallSDK(objc_getAssociatedObject, restoreCellToNative, g_data_0x88b208, restoreCellToNative, container);
    r2 = DYCallSDK(objc_getAssociatedObject, restoreCellToNative, g_data_0x88b210, restoreCellToNative, container);
    r3 = DYCallSDK(objc_getAssociatedObject, restoreCellToNative, g_data_0x88b218, restoreCellToNative, container);
    r4 = DYMsg(r1, @selector(setHidden:), 1);
    r5 = DYMsg(r2, @selector(setHidden:), 1);
    r6 = DYMsg(r3, @selector(setHidden:), 1);
    r7 = DYCallSDK(objc_getAssociatedObject, restoreCellToNative, g_data_0x88b220, 1, container);
    r8 = DYMsg(r7, @selector(setHidden:), 1);
    r9 = hook_or_fn_0x070618(restoreCellToNative, g_data_0x88b220, 1, container);
    r10 = DYMsg(self, @selector(restoreHiddenAvatarsAndBubblesIn:depth:), restoreCellToNative, 8);
    return;
}

// [0x06a1a4..0x06a608]
- (void)restoreHiddenAvatarsAndBubblesIn:(id)restoreHiddenAvatarsAndBubblesIn depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0;
    if (!restoreHiddenAvatarsAndBubblesIn) goto label_0x06a5f0;
    if (((depth >> 63) & 1)) goto label_0x06a5f0;
    r1 = hook_or_fn_0x070fec(restoreHiddenAvatarsAndBubblesIn, 0, 0, depth);
    r2 = DYCallSDK(objc_getAssociatedObject, restoreHiddenAvatarsAndBubblesIn, g_data_0x88b200, 0, depth);
    if (!r2) goto label_0x06a224;
    r3 = DYMsg(objc_getClass("NSNull"), @selector(null));
    r4 = DYMsg(restoreHiddenAvatarsAndBubblesIn, @selector(setBackgroundColor:), ((r2 == r3) ? DYVal(0 ) : DYVal(r2)));
    r5 = DYCallSDK(objc_setAssociatedObject, restoreHiddenAvatarsAndBubblesIn, g_data_0x88b200, 0, 1);

label_0x06a224: ;
    r6 = DYCallSDK(objc_getAssociatedObject, restoreHiddenAvatarsAndBubblesIn, g_data_0x88b228);
    if (!r6) goto label_0x06a4f4;
    r7 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"radius");
    r8 = DYMsg(r7, @selector(doubleValue));
    r9 = DYMsg(restoreHiddenAvatarsAndBubblesIn, @selector(layer));
    r10 = DYMsg(r9, @selector(setCornerRadius:), d0);
    r11 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"curve");
    r12 = DYMsg(restoreHiddenAvatarsAndBubblesIn, @selector(layer));
    r13 = DYMsg(r12, @selector(setCornerCurve:), r11);
    r14 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"clip");
    r15 = DYMsg(r14, @selector(boolValue));
    r16 = DYMsg(restoreHiddenAvatarsAndBubblesIn, @selector(setClipsToBounds:), r15);
    r17 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"borderWidth");
    r18 = DYMsg(r17, @selector(doubleValue));
    r19 = DYMsg(restoreHiddenAvatarsAndBubblesIn, @selector(layer));
    r20 = DYMsg(r19, @selector(setBorderWidth:), d0);
    r21 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"borderColor");
    r22 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (r21 == r22) goto label_0x06a36c;
    r23 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"borderColor");
    goto label_0x06a370;

label_0x06a36c: ;

label_0x06a370: ;
    r24 = DYMsg(restoreHiddenAvatarsAndBubblesIn, @selector(layer));
    r25 = DYMsg(r24, @selector(setBorderColor:), 0);
    if (r21 == r22) goto label_0x06a394;
    r26 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"shadowColor");
    r27 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (r26 == r27) goto label_0x06a3f0;
    r28 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"shadowColor");
    goto label_0x06a3f4;

label_0x06a3f0: ;

label_0x06a3f4: ;
    r29 = DYMsg(restoreHiddenAvatarsAndBubblesIn, @selector(layer));
    r30 = DYMsg(r29, @selector(setShadowColor:), 0);
    if (r26 == r27) goto label_0x06a41c;
    r31 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"shadowOpacity");
    r32 = DYMsg(r31, @selector(floatValue));
    r33 = DYMsg(restoreHiddenAvatarsAndBubblesIn, @selector(layer));
    r34 = DYMsg(r33, @selector(setShadowOpacity:), @"shadowOpacity");
    r35 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"shadowRadius");
    r36 = DYMsg(r35, @selector(doubleValue));
    r37 = DYMsg(restoreHiddenAvatarsAndBubblesIn, @selector(layer));
    r38 = DYMsg(r37, @selector(setShadowRadius:), @"shadowRadius");
    r39 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"shadowOffset");
    r40 = DYMsg(r39, @selector(CGSizeValue));
    r41 = DYMsg(restoreHiddenAvatarsAndBubblesIn, @selector(layer));
    r42 = DYMsg(r41, @selector(setShadowOffset:), @"shadowOffset");
    r43 = DYCallSDK(objc_setAssociatedObject, restoreHiddenAvatarsAndBubblesIn, g_data_0x88b228, 0, 1);

label_0x06a4f4: ;
    r44 = DYCallSDK(objc_getAssociatedObject, restoreHiddenAvatarsAndBubblesIn, g_data_0x88b230);
    if (!r44) goto label_0x06a534;
    r45 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r46 = DYCallSDK(objc_opt_isKindOfClass, restoreHiddenAvatarsAndBubblesIn, r45);
    if (!(r46 & 1)) goto label_0x06a534;
    r47 = DYMsg(restoreHiddenAvatarsAndBubblesIn, @selector(setTextColor:), r44);
    r48 = DYCallSDK(objc_setAssociatedObject, restoreHiddenAvatarsAndBubblesIn, g_data_0x88b230, 0, 1);

label_0x06a534: ;
    r49 = DYCallSDK(objc_getAssociatedObject, restoreHiddenAvatarsAndBubblesIn, g_data_0x88b238);
    if (!r49) goto label_0x06a570;
    r50 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r51 = DYCallSDK(objc_opt_isKindOfClass, restoreHiddenAvatarsAndBubblesIn, r50);
    if (!(r51 & 1)) goto label_0x06a570;
    r52 = DYMsg(restoreHiddenAvatarsAndBubblesIn, @selector(setFont:), r49);
    r53 = DYCallSDK(objc_setAssociatedObject, restoreHiddenAvatarsAndBubblesIn, g_data_0x88b238, 0, 1);

label_0x06a570: ;
    if (!depth) goto label_0x06a5e0;
    r54 = DYMsg(restoreHiddenAvatarsAndBubblesIn, @selector(subviews));
    r55 = DYMsg(r54, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r55) goto label_0x06a5d8;

label_0x06a5a0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x06a5b0;
    r56 = DYCallSDK(objc_enumerationMutation, r54);

label_0x06a5b0: ;
    r57 = DYMsg(self, @selector(restoreHiddenAvatarsAndBubblesIn:depth:), v8[0], (depth - 1));
    if ((0 + 1) < r55) goto label_0x06a5a4;
    r58 = DYMsg(r54, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r58) goto label_0x06a5a0;
    if (stack_chk_guard != v8) goto label_0x06a604;
    return;

label_0x06a604: ;

label_0x06a394: ;
label_0x06a41c: ;
label_0x06a5a4: ;
label_0x06a5d8: ;
label_0x06a5e0: ;
label_0x06a5f0: ;
    return;
}

// [0x06a608..0x06ae88]
- (void)inspectCellSubtree:(id)inspectCellSubtree inContainer:(id)inContainer cellWidth:(double)cellWidth hideAvatars:(BOOL)hideAvatars inheritedShiftX:(double)inheritedShiftX outBodyRect:(CGRect *)outBodyRect outDressRect:(CGRect *)outDressRect outTailViews:(id)outTailViews stickerParts:(void **)stickerParts outAvatarSideTag:(NSInteger *)outAvatarSideTag depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72;
    DYVal local_0x130, local_0x1b0, local_0x230, local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v10, v11, v12, v29, v3, v7, v8, v9;
    double d0 = 0.0, d10 = 0.0, d11 = 0.0, d13 = 0.0, d14 = 0.0, d15 = 0.0;
    if (!inspectCellSubtree) goto label_0x06ad40;
    if (((v29[0x20] >> 63) & 1)) goto label_0x06ad40;
    r1 = DYMsg(inspectCellSubtree, @selector(isHidden));
    if ((r1 & 1)) goto label_0x06ad40;
    r2 = DYMsg(inspectCellSubtree, @selector(alpha));
    if (inspectCellSubtree <= 0.02) goto label_0x06a6a0;
    r3 = DYCallSDK(objc_getAssociatedObject, inspectCellSubtree, g_data_0x88b240, inspectCellSubtree, inContainer);
    if (!r3) goto label_0x06ad40;

label_0x06a6a0: ;
    if (inspectCellSubtree == inContainer) goto label_0x06a7cc;
    r4 = DYCallSDK(objc_getAssociatedObject, inspectCellSubtree, g_data_0x88b248);
    r5 = DYCallSDK(objc_getAssociatedObject, inspectCellSubtree, g_data_0x88b250);
    if (!r4) goto label_0x06a704;
    r6 = DYMsg(r4, @selector(doubleValue));

label_0x06a704: ;
    if (!r5) goto label_0x06a710;
    r7 = DYMsg(r5, @selector(doubleValue));

label_0x06a710: ;
    r8 = DYMsg(inspectCellSubtree, @selector(superview));
    r9 = DYMsg(inspectCellSubtree, @selector(frame));
    r10 = DYMsg(r8, @selector(convertRect:toView:), inContainer, v3);
    if (d11 > 4) goto label_0x06ad38;
    r11 = DYMsg(inspectCellSubtree, @selector(class));
    r12 = DYCallSDK(NSStringFromClass, r11, inContainer);
    if (!cellWidth) goto label_0x06a958;
    r13 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, inspectCellSubtree, r13, inContainer);
    if (!(r14 & 1)) goto label_0x06a854;
    r15 = DYCallSDK(objc_getAssociatedObject, inspectCellSubtree, g_data_0x88b258, inContainer);
    if (!r15) goto label_0x06a854;
    *(r3 + 0x8) = inspectCellSubtree;
    goto label_0x06ad34;
    r16 = DYMsg(inspectCellSubtree, @selector(subviews));
    r17 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x1b0, 16);
    if (!r17) goto label_0x06a84c;

label_0x06a800: ;

label_0x06a808: ;
    if ((*DYVal(v8)) == g_data_0x88b000) goto label_0x06a818;
    r18 = DYCallSDK(objc_enumerationMutation, r16);

label_0x06a818: ;
    r19 = DYMsg(self, @selector(inspectCellSubtree:inContainer:cellWidth:hideAvatars:inheritedShiftX:outBodyRect:outDressRect:outTailViews:stickerParts:outAvatarSideTag:depth:), v8[0], v3, cellWidth, hideAvatars, inheritedShiftX, v7, v8, v9, v10, v11, v12);
    if ((0 + 1) < r17) goto label_0x06a808;
    r20 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x1b0, 16);
    if (r20) goto label_0x06a800;

label_0x06a84c: ;
    goto label_0x06ad3c;

label_0x06a854: ;
    r21 = DYMsg(g_data_0x88b000, @selector(isEqualToString:), @"AWEIMGiphyContentView");
    if (!r21) goto label_0x06a880;
    if (d11 < 48) goto label_0x06a880;
    *r3 = inspectCellSubtree;

label_0x06a880: ;
    r22 = hook_or_fn_0x07116c(inspectCellSubtree);
    if (!r22) goto label_0x06a898;
    goto label_0x06ad34;
    if (d10 > 56) goto label_0x06a954;
    r23 = DYMsg(inspectCellSubtree, @selector(class));
    r24 = DYCallSDK(NSStringFromClass, r23);
    r25 = DYMsg(r24, @selector(isEqualToString:), @"AWEIMPresenterIESIMButton");
    if (!(r25 & 1)) goto label_0x06a8f0;
    r26 = DYMsg(outBodyRect, @selector(addObject:), inspectCellSubtree);
    goto label_0x06ad34;

label_0x06a8f0: ;
    r27 = DYMsg(inspectCellSubtree, @selector(layer));
    r28 = DYMsg(r27, @selector(zPosition));
    if (d0 < 33) goto label_0x06a940;
    r29 = DYMsg(inspectCellSubtree, @selector(layer));
    r30 = DYMsg(r29, @selector(zPosition));
    if (d0 <= 36) goto label_0x06ad60;

label_0x06a940: ;

label_0x06a944: ;
    r31 = DYCallSDK(CGRectGetMinX, inspectCellSubtree);
    r32 = DYCallSDK(CGRectGetMaxX, r31);
    if (d11 <= 28) goto label_0x06aa8c;

label_0x06a9c0: ;
    r33 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r34 = DYCallSDK(objc_opt_isKindOfClass, inspectCellSubtree, r33);
    if ((r12 & 1)) goto label_0x06ac74;
    if ((r34 & 1)) goto label_0x06ac74;
    if (d11 > 26) goto label_0x06ac74;
    r35 = DYMsg(inspectCellSubtree, @selector(backgroundColor));
    if (!r35) goto label_0x06ab40;
    r36 = DYMsg(inspectCellSubtree, @selector(backgroundColor));
    r37 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    if (r36 == r37) goto label_0x06ab48;
    r38 = DYMsg(inspectCellSubtree, @selector(backgroundColor));
    r39 = DYMsg(r38, @selector(getRed:green:blue:alpha:), 0, 0, 0, &local_0x230);
    if (!(r39 & 1)) goto label_0x06ab50;
    goto label_0x06ab74;

label_0x06aa8c: ;
    if (d0 > 4) goto label_0x06a9c0;
    if (!((d14 <= d13) ? (d15 > d0) : (0 + 1))) goto label_0x06a9c0;
    r40 = DYMsg(r36, @selector(containsString:), @"Avatar");
    if ((r40 & 1)) goto label_0x06ad10;
    r41 = DYMsg(DYVal(1)[0xca0], @selector(class));
    r42 = DYCallSDK(objc_opt_isKindOfClass, r38, r41, @"Avatar");
    if (!(r42 & 1)) goto label_0x06ab04;
    r43 = DYMsg(r38, @selector(layer));
    r44 = DYMsg(r43, @selector(cornerRadius));
    if (d0 >= (d11 * 0.35)) goto label_0x06ad08;

label_0x06ab04: ;
    r45 = DYCallSDK(objc_getAssociatedObject, v8, g_data_0x88b240);
    if (!(r42 & 1)) goto label_0x06ab2c;

label_0x06ab2c: ;
    if (r45) goto label_0x06ad10;
    goto label_0x06a9c0;

label_0x06ab40: ;
    goto label_0x06ab90;

label_0x06ab48: ;
    goto label_0x06ab8c;

label_0x06ab50: ;
    r46 = DYMsg(inspectCellSubtree, @selector(backgroundColor));
    r47 = DYMsg(r46, @selector(getWhite:alpha:), 0, &local_0x230);

label_0x06ab8c: ;
    r48 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r49 = DYCallSDK(objc_opt_isKindOfClass, inspectCellSubtree, r48);
    r50 = DYMsg(inspectCellSubtree, @selector(layer));
    r51 = DYMsg(r50, @selector(cornerRadius));
    if ((((d10 < 48) ? 0 : (d11 >= 48)) & 1)) goto label_0x06ac3c;
    if ((((d10 < 30) ? 0 : ((d11 < 44) ? 0 : (48 >= 6))) & 1)) goto label_0x06ac3c;
    if ((((d11 >= 28) ? ((d11 < 44) ? 0 : (48 >= 6)) : (0 + 1)) & 1)) goto label_0x06ac14;
    if (d10 >= 24) goto label_0x06ac3c;

label_0x06ac14: ;
    r52 = DYMsg(r12, @selector(containsString:), @"Bubble");
    if (d11 < d13) goto label_0x06ac74;
    if (!r52) goto label_0x06ac74;
    if (d10 < 24) goto label_0x06ac74;
    r53 = DYCallSDK(CGRectIsEmpty, r52, @"Bubble");
    if (!(r53 & 1)) goto label_0x06ac50;
    goto label_0x06ac6c;
    r54 = DYCallSDK(CGRectUnion, r53, @"Bubble");

label_0x06ac6c: ;

label_0x06ac74: ;
    if (!((d0 <= 0.08) ? DYVal(0 ) : DYVal(r47))) goto label_0x06ad34;
    r55 = DYMsg(r50, @selector(subviews));
    r56 = DYMsg(r55, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x130, 16);
    if (!r56) goto label_0x06acf8;

label_0x06acb8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x06acc8;
    r57 = DYCallSDK(objc_enumerationMutation, r55);

label_0x06acc8: ;
    r58 = DYMsg(self, @selector(inspectCellSubtree:inContainer:cellWidth:hideAvatars:inheritedShiftX:outBodyRect:outDressRect:outTailViews:stickerParts:outAvatarSideTag:depth:), v8[0], v3, cellWidth, hideAvatars, inheritedShiftX, v7, v8, v9, v10, v11, v12);
    if ((0 + 1) < r56) goto label_0x06acbc;
    r59 = DYMsg(r55, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x130, 16);
    if (r59) goto label_0x06acb8;
    goto label_0x06ad34;

label_0x06ad10: ;
    if (!((DYVal(outBodyRect) >> 63) & 1)) goto label_0x06ad24;
    *outBodyRect = (d14 > d13);

label_0x06ad24: ;
    r60 = hook_or_fn_0x070fec(inspectCellSubtree, cellWidth, 1);
    if (stack_chk_guard != v8) goto label_0x06ae84;
    return;

label_0x06ad60: ;
    r61 = DYMsg(inspectCellSubtree, @selector(subviews));
    r62 = DYMsg(r61, @selector(count));
    if (!r62) goto label_0x06ae64;
    r63 = DYMsg(inspectCellSubtree, @selector(subviews));
    r64 = DYMsg(r63, @selector(count));
    if (r64 > 3) goto label_0x06a94c;
    r65 = DYMsg(inspectCellSubtree, @selector(subviews));
    r66 = DYMsg(r65, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x230, 16);
    if (!r66) goto label_0x06ae5c;

label_0x06ade8: ;

label_0x06adec: ;
    if ((*DYVal(v8)) == (*DYVal(r64))) goto label_0x06adfc;
    r67 = DYCallSDK(objc_enumerationMutation, r65);

label_0x06adfc: ;
    r68 = DYMsg(v8[0], @selector(class));
    r69 = DYCallSDK(NSStringFromClass, r68);
    r70 = DYMsg(r69, @selector(isEqualToString:), @"AWEIMPresenterIESIMButton");
    if ((r70 & 1)) goto label_0x06ae74;
    r71 = DYMsg(r69, @selector(containsString:), @"QuickQuoteReply");
    if ((r71 & 1)) goto label_0x06ae74;
    if ((0 + 1) < r66) goto label_0x06adec;
    r72 = DYMsg(r65, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x230, 16);
    if (r72) goto label_0x06ade8;

label_0x06ae5c: ;
    goto label_0x06a944;
    goto label_0x06a94c;
    goto label_0x06a8dc;

label_0x06ae84: ;

label_0x06a7cc: ;
label_0x06a898: ;
label_0x06a8dc: ;
label_0x06a94c: ;
label_0x06a954: ;
label_0x06a958: ;
label_0x06ab74: ;
label_0x06ab90: ;
label_0x06ac3c: ;
label_0x06ac50: ;
label_0x06acbc: ;
label_0x06acf8: ;
label_0x06ad08: ;
label_0x06ad34: ;
label_0x06ad38: ;
label_0x06ad3c: ;
label_0x06ad40: ;
label_0x06ae64: ;
label_0x06ae74: ;
    return;
}

// [0x06ae88..0x06b334]
- (void)alignStackedChildrenIn:(id)alignStackedChildrenIn inRoot:(id)inRoot unionMinX:(double)unionMinX unionMaxX:(double)unionMaxX cellWidth:(double)cellWidth alignRight:(BOOL)alignRight depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x20, local_0x60, local_0x98, local_0xa0;
    DYVal stack_chk_guard, v6, v7, v8;
    double d0 = 0.0, d10 = 0.0, d11 = 0.0, d12 = 0.0, d13 = 0.0, d14 = 0.0, d8 = 0.0;
    if (!alignStackedChildrenIn) goto label_0x06b318;
    if (((unionMaxX >> 63) & 1)) goto label_0x06b318;
    r1 = DYMsg(alignStackedChildrenIn, @selector(isHidden));
    if ((r1 & 1)) goto label_0x06b318;
    r2 = DYMsg(alignStackedChildrenIn, @selector(alpha));
    if (alignStackedChildrenIn > 0.02) goto label_0x06b318;
    r3 = DYCallSDK(objc_getAssociatedObject, alignStackedChildrenIn, g_data_0x88b240, alignStackedChildrenIn, inRoot);
    if (r3) goto label_0x06b318;
    if ((d8 - d10) > 80) goto label_0x06b318;
    if (alignStackedChildrenIn == inRoot) goto label_0x06af68;
    r4 = DYMsg(alignStackedChildrenIn, @selector(superview));
    r5 = DYMsg(alignStackedChildrenIn, @selector(frame));
    r6 = DYMsg(r4, @selector(convertRect:toView:), inRoot, inRoot);
    r7 = DYCallSDK(objc_getAssociatedObject, alignStackedChildrenIn, g_data_0x88b248, inRoot, inRoot);
    if (!r7) goto label_0x06afe4;
    r8 = DYMsg(r7, @selector(doubleValue));
    goto label_0x06afe8;

label_0x06af68: ;
    if (!unionMaxX) goto label_0x06b318;
    r9 = DYMsg(alignStackedChildrenIn, @selector(subviews));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r10) goto label_0x06b314;

label_0x06af98: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x06afa8;
    r11 = DYCallSDK(objc_enumerationMutation, r9);

label_0x06afa8: ;
    r12 = DYMsg(self, @selector(alignStackedChildrenIn:inRoot:unionMinX:unionMaxX:cellWidth:alignRight:depth:), v8[0], inRoot, unionMinX, (unionMaxX - 1), v6, v7, v8);
    if ((0 + 1) < r10) goto label_0x06af9c;
    r13 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r13) goto label_0x06af98;
    goto label_0x06b314;

label_0x06afe4: ;

label_0x06afe8: ;
    r14 = DYCallSDK(CGRectGetMinX);
    r15 = DYCallSDK(CGRectGetMaxX, r14);
    if (d12 > 24) goto label_0x06b314;
    if (d12 > 52) goto label_0x06b04c;
    if ((d13 - 20) > 34) goto label_0x06b314;
    r16 = DYMsg(alignStackedChildrenIn, @selector(class));
    r17 = DYCallSDK(NSStringFromClass, r16);
    r18 = DYMsg(r17, @selector(containsString:), @"QuickEmoticonBox");
    if (!(r18 & 1)) goto label_0x06b078;
    goto label_0x06b088;

label_0x06b078: ;
    r19 = DYMsg(r17, @selector(containsString:), @"CardBelowQuickEmoticon");

label_0x06b088: ;
    r20 = DYMsg(alignStackedChildrenIn, @selector(backgroundColor));
    if (!r20) goto label_0x06b144;
    r21 = DYMsg(alignStackedChildrenIn, @selector(backgroundColor));
    r22 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    if (r21 == r22) goto label_0x06b144;
    r23 = DYMsg(alignStackedChildrenIn, @selector(backgroundColor));
    r24 = DYMsg(r23, @selector(getRed:green:blue:alpha:), 0, 0, 0, &local_0x98);
    if (!(r24 & 1)) goto label_0x06b100;
    goto label_0x06b120;

label_0x06b100: ;
    r25 = DYMsg(alignStackedChildrenIn, @selector(backgroundColor));
    r26 = DYMsg(r25, @selector(getWhite:alpha:), 0, &local_0x98);
    if (!r26) goto label_0x06b144;
    if (d0 <= 0.08) goto label_0x06b144;
    goto label_0x06b190;

label_0x06b144: ;
    r27 = DYMsg(alignStackedChildrenIn, @selector(layer));
    r28 = DYMsg(r27, @selector(cornerRadius));
    if (d0 >= 6) goto label_0x06b170;
    r29 = DYMsg(r17, @selector(containsString:), @"Bubble");
    if (!(r29 & 1)) goto label_0x06b178;

label_0x06b170: ;
    goto label_0x06b18c;

label_0x06b178: ;
    r30 = DYMsg(r17, @selector(containsString:), @"Quote");

label_0x06b190: ;
    if (!(1 & 1)) goto label_0x06b1c4;
    if (d12 < 72) goto label_0x06b1c4;
    if ((unionMinX & 1)) goto label_0x06b1b4;
    if (d14 ls (d10 + 8)) goto label_0x06b310;

label_0x06b1b4: ;
    if (!unionMinX) goto label_0x06b1c4;
    if (d11 >= (d8 + -8)) goto label_0x06b310;
    r31 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r32 = DYCallSDK(objc_opt_isKindOfClass, alignStackedChildrenIn, r31);
    if (!(r32 & 1)) goto label_0x06b1d8;
    goto label_0x06b200;
    r33 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r34 = DYCallSDK(objc_opt_isKindOfClass, alignStackedChildrenIn, r33);

label_0x06b200: ;
    if (!(1 & 1)) goto label_0x06b20c;
    goto label_0x06b228;

label_0x06b20c: ;
    r35 = DYMsg(alignStackedChildrenIn, @selector(subviews));
    r36 = DYMsg(r35, @selector(count));

label_0x06b228: ;
    if (!(v8 & 1)) goto label_0x06b28c;
    if (d12 <= 34) goto label_0x06b28c;
    if ((unionMinX & 1)) goto label_0x06b26c;
    if (d14 ls (d10 + 6)) goto label_0x06b2a8;

label_0x06b26c: ;
    if (!unionMinX) goto label_0x06b28c;
    if (d11 ls (d8 + -6)) goto label_0x06b2b0;
    if (!((((unionMaxX - 1) != 0) ? r19 : (0 + 1)) & 1)) goto label_0x06af6c;
    goto label_0x06b318;

label_0x06b2a8: ;
    goto label_0x06b2b4;

label_0x06b2b0: ;

label_0x06b2b4: ;
    if (!r9) goto label_0x06b2c4;
    if (d0 <= 0.5) goto label_0x06b310;

label_0x06b2c4: ;
    r37 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x60);
    if (stack_chk_guard != &hook_or_fn_0x071280) goto label_0x06b330;
    return;

label_0x06b330: ;

label_0x06af6c: ;
label_0x06af9c: ;
label_0x06b04c: ;
label_0x06b120: ;
label_0x06b18c: ;
label_0x06b1c4: ;
label_0x06b1d8: ;
label_0x06b28c: ;
label_0x06b310: ;
label_0x06b314: ;
label_0x06b318: ;
    return;
}

// [0x06b334..0x06b5d8]
- (void)saveMessageLayerForView:(id)saveMessageLayerForView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x20, local_0x68;
    DYVal stack_chk_guard, v2;
    double d0 = 0.0;
    r1 = DYCallSDK(objc_getAssociatedObject, saveMessageLayerForView, g_data_0x88b228, saveMessageLayerForView);
    if (r1) goto label_0x06b5b0;
    r2 = DYMsg(saveMessageLayerForView, @selector(layer));
    r3 = DYMsg(r2, @selector(cornerRadius));
    r4 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), saveMessageLayerForView);
    r5 = DYMsg(r2, @selector(cornerCurve));
    r6 = DYMsg(saveMessageLayerForView, @selector(clipsToBounds));
    r7 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r6);
    r8 = DYMsg(r2, @selector(borderWidth));
    r9 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), saveMessageLayerForView);
    r10 = DYMsg(r2, @selector(borderColor));
    if (!r10) goto label_0x06b46c;
    r11 = DYMsg(r2, @selector(borderColor));
    goto label_0x06b47c;

label_0x06b46c: ;
    r12 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x06b47c: ;
    r13 = DYMsg(r2, @selector(shadowColor));
    if (!r13) goto label_0x06b4ac;
    r14 = DYMsg(r2, @selector(shadowColor));
    goto label_0x06b4bc;

label_0x06b4ac: ;
    r15 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x06b4bc: ;
    r16 = DYMsg(r2, @selector(shadowOpacity));
    r17 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithFloat:), d0);
    r18 = DYMsg(r2, @selector(shadowRadius));
    r19 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r20 = DYMsg(r2, @selector(shadowOffset));
    r21 = DYMsg(objc_getClass("NSValue"), @selector(valueWithCGSize:), v2);
    r22 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x68, &local_0x20, 9);
    if (!r13) goto label_0x06b5c4;
    if (!r10) goto label_0x06b5cc;
    r23 = DYCallSDK(objc_setAssociatedObject, saveMessageLayerForView, g_data_0x88b228, r22, 1);
    if (stack_chk_guard != 0x88b000) goto label_0x06b5d4;
    return;
    if (r10) goto label_0x06b58c;
    goto label_0x06b58c;

label_0x06b5d4: ;

label_0x06b58c: ;
label_0x06b5b0: ;
label_0x06b5c4: ;
label_0x06b5cc: ;
    return;
}

// [0x06b5d8..0x06c360]
- (void)styleBubblesAndTextIn:(id)styleBubblesAndTextIn isFromMe:(BOOL)isFromMe isLight:(BOOL)isLight cellWidth:(double)cellWidth isMediaCell:(BOOL)isMediaCell bubbleTone:(NSInteger)bubbleTone depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160;
    DYVal r161;
    DYVal local_0x20, local_0x60, local_0x68, local_0x70;
    DYVal stack_chk_guard, v0, v2, v3, v4, v5, v8, w1;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d2 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!styleBubblesAndTextIn) goto label_0x06b67c;
    if (((bubbleTone >> 63) & 1)) goto label_0x06b67c;
    r1 = DYMsg(styleBubblesAndTextIn, @selector(isHidden));
    if ((r1 & 1)) goto label_0x06b67c;
    r2 = DYMsg(styleBubblesAndTextIn, @selector(alpha));
    if (styleBubblesAndTextIn > 0.02) goto label_0x06b67c;
    r3 = DYCallSDK(objc_getAssociatedObject, styleBubblesAndTextIn, g_data_0x88b240, styleBubblesAndTextIn, isFromMe);
    if (r3) goto label_0x06b67c;
    r4 = DYMsg(styleBubblesAndTextIn, @selector(class));
    r5 = DYCallSDK(NSStringFromClass, r4, g_data_0x88b240, styleBubblesAndTextIn, isFromMe);
    r6 = DYMsg(styleBubblesAndTextIn, @selector(bounds));
    r7 = hook_or_fn_0x07116c(styleBubblesAndTextIn, g_data_0x88b240, styleBubblesAndTextIn, isFromMe);
    if (!(r7 & 1)) goto label_0x06b690;
    if (stack_chk_guard != 0x88b000) goto label_0x06c314;
    return;
    r8 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, styleBubblesAndTextIn, r8, styleBubblesAndTextIn, isFromMe);
    if (!(r9 & 1)) goto label_0x06b6bc;
    r10 = DYCallSDK(objc_getAssociatedObject, styleBubblesAndTextIn, g_data_0x88b258, styleBubblesAndTextIn, isFromMe);
    goto label_0x06b6c0;

label_0x06b6bc: ;

label_0x06b6c0: ;
    if ((cellWidth & 1)) goto label_0x06b678;
    if ((0 & 1)) goto label_0x06b678;
    r11 = DYMsg(r5, @selector(containsString:), @"POI");
    if ((r11 & 1)) goto label_0x06b678;
    r12 = DYMsg(r5, @selector(containsString:), @"Location");
    if ((r12 & 1)) goto label_0x06b678;
    r13 = DYMsg(r5, @selector(containsString:), @"Anchor");
    if ((r13 & 1)) goto label_0x06b678;
    r14 = DYMsg(r5, @selector(containsString:), @"Video");
    if ((r14 & 1)) goto label_0x06b678;
    r15 = DYMsg(r5, @selector(containsString:), @"Player");
    if ((r15 & 1)) goto label_0x06b678;
    r16 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, styleBubblesAndTextIn, r16, @"Player");
    if (!(r17 & 1)) goto label_0x06b750;
    if (d11 < 80) goto label_0x06b750;
    r18 = DYMsg(r5, @selector(containsString:), @"Bubble");
    if (!(r18 & 1)) goto label_0x06b7ac;

label_0x06b750: ;
    r19 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, styleBubblesAndTextIn, r19);
    if (!(r20 & 1)) goto label_0x06b834;
    if (d11 < 34) goto label_0x06b834;
    if (d11 < (d9 + -44)) goto label_0x06b834;
    if (d10 > 260) goto label_0x06b834;
    r21 = DYMsg(r5, @selector(containsString:), @"Bubble");
    if (!(r21 & 1)) goto label_0x06b818;
    goto label_0x06b834;

label_0x06b7ac: ;
    r22 = DYMsg(styleBubblesAndTextIn, @selector(layer));
    r23 = DYMsg(r22, @selector(cornerRadius));
    if (d8 <= 14) goto label_0x06b678;
    r24 = DYMsg(self, @selector(saveMessageLayerForView:), styleBubblesAndTextIn);
    r25 = DYMsg(styleBubblesAndTextIn, @selector(layer));
    r26 = DYMsg(r25, @selector(setCornerRadius:), 16);
    r27 = DYMsg(styleBubblesAndTextIn, @selector(layer));
    r28 = DYMsg(r27, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r29 = DYMsg(styleBubblesAndTextIn, @selector(setClipsToBounds:), 1);
    goto label_0x06b678;

label_0x06b818: ;
    r30 = DYMsg(styleBubblesAndTextIn, @selector(subviews));
    r31 = DYMsg(r30, @selector(count));
    r32 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r33 = DYCallSDK(objc_opt_isKindOfClass, styleBubblesAndTextIn, r32);
    if ((r33 & 1)) goto label_0x06b870;
    r34 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r35 = DYCallSDK(objc_opt_isKindOfClass, styleBubblesAndTextIn, r34);
    if ((r35 & 1)) goto label_0x06b870;
    if (d11 >= 30) goto label_0x06bb48;

label_0x06b870: ;
    if (!((r31 != 0) & 1)) goto label_0x06bc94;

label_0x06b878: ;
    r36 = DYCallSDK(objc_getAssociatedObject, styleBubblesAndTextIn, g_data_0x88b200);
    r37 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (r36 == r37) goto label_0x06b8d4;
    if (r36) goto label_0x06b8d8;
    r38 = DYMsg(styleBubblesAndTextIn, @selector(backgroundColor));
    goto label_0x06b8dc;

label_0x06b8d4: ;
    if (!0) goto label_0x06b950;
    r39 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    if (0 == r39) goto label_0x06b94c;
    r40 = DYMsg(0, @selector(getRed:green:blue:alpha:), 0, 0, 0, &local_0x68);
    if ((r40 & 1)) goto label_0x06b92c;
    r41 = DYMsg(0, @selector(getWhite:alpha:), 0, &local_0x68);
    if (!(r41 & 1)) goto label_0x06b94c;

label_0x06b92c: ;
    if ((d0 < 0.45)) goto label_0x06b950;
    goto label_0x06b990;

label_0x06b950: ;
    if (!r36) goto label_0x06b988;
    r42 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if ((r36 & 1)) goto label_0x06b990;
    goto label_0x06bc8c;

label_0x06b988: ;
    if (!((r31 != 0) & 1)) goto label_0x06bc8c;
    r43 = DYMsg(DYVal(kCACornerCurveContinuous), @selector(saveMessageLayerForView:), styleBubblesAndTextIn);
    if ((((r36 == 0) ? (0 == 0) : (0 + 1)) & 1)) goto label_0x06b9c4;
    r44 = DYCallSDK(objc_setAssociatedObject, styleBubblesAndTextIn, g_data_0x88b200, 0, 1);

label_0x06b9c4: ;
    if (!(r31 != 0)) goto label_0x06ba88;
    r45 = DYMsg(styleBubblesAndTextIn, @selector(layer));
    r46 = DYMsg(r45, @selector(setCornerRadius:), 16);
    r47 = DYMsg(styleBubblesAndTextIn, @selector(layer));
    r48 = DYMsg(r47, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r49 = DYMsg(styleBubblesAndTextIn, @selector(setClipsToBounds:), 1);
    r50 = DYMsg(styleBubblesAndTextIn, @selector(layer));
    r51 = DYMsg(r50, @selector(setBorderWidth:), 0.75);
    r52 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, v3);
    r53 = DYMsg(r52, @selector(CGColor));
    r54 = DYMsg(styleBubblesAndTextIn, @selector(layer));
    r55 = DYMsg(r54, @selector(setBorderColor:), r53);
    goto label_0x06bc80;

label_0x06ba88: ;
    if (!0) goto label_0x06bb84;
    r56 = DYMsg(styleBubblesAndTextIn, @selector(traitCollection));
    r57 = DYMsg(0, @selector(resolvedColorWithTraitCollection:), r56);
    r58 = hook_or_fn_0x13f7c0(r57, &local_0x60, r56);
    if ((isFromMe & 1)) goto label_0x06bb88;
    if (d11 <= 0.3) goto label_0x06bbc4;
    if (d10 <= 0.36) goto label_0x06bbc4;
    r59 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r56, v3, v4, v5);
    goto label_0x06bbec;

label_0x06bb48: ;
    r60 = DYMsg(styleBubblesAndTextIn, @selector(layer));
    r61 = DYMsg(r60, @selector(cornerRadius));
    if (d0 >= 6) goto label_0x06bb7c;
    r62 = DYMsg(r5, @selector(containsString:), @"Bubble");
    if ((r59 & 1)) goto label_0x06b878;
    goto label_0x06bc94;
    goto label_0x06b878;

label_0x06bb84: ;
    if (!isFromMe) goto label_0x06bbc4;
    r63 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x06bbec;
    r64 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r65 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r66 = DYMsg(styleBubblesAndTextIn, @selector(setBackgroundColor:), r64);
    r67 = DYMsg(styleBubblesAndTextIn, @selector(layer));
    r68 = DYMsg(r67, @selector(setBorderWidth:), 0.75);
    r69 = DYMsg(r65, @selector(CGColor));
    r70 = DYMsg(styleBubblesAndTextIn, @selector(layer));
    r71 = DYMsg(r70, @selector(setBorderColor:), r69);
    r72 = DYMsg(styleBubblesAndTextIn, @selector(layer));
    r73 = DYMsg(r72, @selector(setCornerRadius:), 16);
    r74 = DYMsg(styleBubblesAndTextIn, @selector(layer));
    r75 = DYMsg(r74, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));

label_0x06bc94: ;
    r76 = DYMsg(r5, @selector(isEqualToString:), @"IESIMTextKitLabel");
    if (!r76) goto label_0x06bcb8;
    if (!(isFromMe & 1)) goto label_0x06bcf0;
    r77 = hook_or_fn_0x394f40(r76, @"IESIMTextKitLabel");
    goto label_0x06bcfc;

label_0x06bcb8: ;
    r78 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r79 = DYCallSDK(objc_opt_isKindOfClass, styleBubblesAndTextIn, r78);
    if (!(r79 & 1)) goto label_0x06bd7c;
    if (!isMediaCell) goto label_0x06becc;
    if (!(isFromMe & 1)) goto label_0x06be08;
    r80 = hook_or_fn_0x394f40(styleBubblesAndTextIn, r78);
    goto label_0x06be14;

label_0x06bcf0: ;
    r81 = hook_or_fn_0x394f1c();

label_0x06bcfc: ;
    if (!v0) goto label_0x06c300;
    r82 = DYCallSDK(objc_opt_respondsToSelector, styleBubblesAndTextIn, @selector(textLayout));
    if (!(r82 & 1)) goto label_0x06c25c;
    r83 = DYCallSDK(objc_opt_respondsToSelector, styleBubblesAndTextIn, @selector(setTextLayout:));
    if (!(r83 & 1)) goto label_0x06c25c;
    r84 = DYMsg(styleBubblesAndTextIn, @selector(valueForKey:), @"textLayout");
    if (!r84) goto label_0x06c180;
    r85 = DYCallSDK(objc_opt_respondsToSelector, r84, @selector(text), @"textLayout");
    if (!(r85 & 1)) goto label_0x06c18c;
    r86 = DYMsg(r84, @selector(valueForKey:), @"text");
    goto label_0x06c190;

label_0x06bd7c: ;
    if (!bubbleTone) goto label_0x06b678;
    r87 = DYMsg(styleBubblesAndTextIn, @selector(subviews));
    r88 = DYMsg(r87, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x70, 16);
    if (!r88) goto label_0x06be00;

label_0x06bdb0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x06bdc0;
    r89 = DYCallSDK(objc_enumerationMutation, r87);

label_0x06bdc0: ;
    r90 = DYMsg(v0, @selector(styleBubblesAndTextIn:isFromMe:isLight:cellWidth:isMediaCell:bubbleTone:depth:), v8[0], r86, r84, 0, 0x88b000, (bubbleTone - 1), v8);
    if ((0 + 1) < r88) goto label_0x06bdb4;
    r91 = DYMsg(r87, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x70, 16);
    if (r91) goto label_0x06bdb0;
    goto label_0x06c304;

label_0x06be08: ;
    r92 = hook_or_fn_0x394f1c();

label_0x06be14: ;
    if (!v0) goto label_0x06bebc;
    r93 = DYCallSDK(objc_getAssociatedObject, styleBubblesAndTextIn, g_data_0x88b230);
    if (r93) goto label_0x06be74;
    r94 = DYMsg(styleBubblesAndTextIn, @selector(textColor));
    if (((r94 == 0) & 1)) goto label_0x06be78;
    r95 = DYMsg(styleBubblesAndTextIn, @selector(textColor));
    r96 = DYCallSDK(objc_setAssociatedObject, styleBubblesAndTextIn, g_data_0x88b230, r95, 1);

label_0x06be78: ;
    r97 = DYMsg(styleBubblesAndTextIn, @selector(textColor));
    r98 = DYMsg(r97, @selector(isEqual:), v0);
    if ((r98 & 1)) goto label_0x06bea0;
    r99 = DYMsg(styleBubblesAndTextIn, @selector(setTextColor:), v0);

label_0x06bea0: ;
    r100 = DYMsg(styleBubblesAndTextIn, @selector(layer));
    r101 = DYMsg(r100, @selector(setShadowOpacity:), v2);
    goto label_0x06c170;

label_0x06bebc: ;
    if (r87 != 1) goto label_0x06becc;
    goto label_0x06bed4;

label_0x06becc: ;

label_0x06bed4: ;
    r102 = DYCallSDK(objc_getAssociatedObject, styleBubblesAndTextIn, g_data_0x88b230);
    if (!r102) goto label_0x06befc;
    goto label_0x06bf14;

label_0x06befc: ;
    r103 = DYMsg(styleBubblesAndTextIn, @selector(textColor));
    if (!r103) goto label_0x06c30c;
    r104 = DYMsg(styleBubblesAndTextIn, @selector(traitCollection));
    r105 = DYMsg(r103, @selector(resolvedColorWithTraitCollection:), r104);
    r106 = hook_or_fn_0x13f7c0(r105, &local_0x68, r104);
    if (((d1 <= 0.3) ? 0 : ((r87 == 2) ? DYVal(0 ) : DYVal(r98))) != 1) goto label_0x06bfb4;
    if (d0 <= 0.72) goto label_0x06bfb4;
    r107 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r104, v3, v4, v5);
    goto label_0x06bffc;

label_0x06bfb4: ;
    if ((((r87 == 2) ? DYVal(0 ) : DYVal(r98)) & 1)) goto label_0x06c058;
    if (d1 <= d2) goto label_0x06c058;
    if (d0 <= 0.55) goto label_0x06c058;
    r108 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);

label_0x06bffc: ;
    if (!v0) goto label_0x06c058;
    if (r102) goto label_0x06c02c;
    r109 = DYMsg(styleBubblesAndTextIn, @selector(textColor));
    r110 = DYCallSDK(objc_setAssociatedObject, styleBubblesAndTextIn, g_data_0x88b230, r109, 1);

label_0x06c02c: ;
    r111 = DYMsg(styleBubblesAndTextIn, @selector(textColor));
    r112 = DYMsg(r111, @selector(isEqual:), v0);
    if ((r112 & 1)) goto label_0x06c090;
    r113 = DYMsg(styleBubblesAndTextIn, @selector(setTextColor:), v0);
    goto label_0x06c090;

label_0x06c058: ;
    if (!r102) goto label_0x06c08c;
    r114 = DYMsg(styleBubblesAndTextIn, @selector(textColor));
    r115 = DYMsg(r114, @selector(isEqual:), r102);
    if ((r115 & 1)) goto label_0x06c08c;
    r116 = DYMsg(styleBubblesAndTextIn, @selector(setTextColor:), r102);
    r117 = DYCallSDK(objc_setAssociatedObject, styleBubblesAndTextIn, r112[0x230], 0, 1);

label_0x06c08c: ;

label_0x06c090: ;
    r118 = DYMsg(r97, @selector(saveMessageLayerForView:), styleBubblesAndTextIn);
    if (!(v8 & 1)) goto label_0x06c0c0;
    r119 = DYMsg(styleBubblesAndTextIn, @selector(layer));
    r120 = DYMsg(r119, @selector(setShadowOpacity:), styleBubblesAndTextIn);
    goto label_0x06c164;
    r121 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), styleBubblesAndTextIn, v3, v4, v5);
    r122 = DYMsg(r121, @selector(CGColor));
    r123 = DYMsg(styleBubblesAndTextIn, @selector(layer));
    r124 = DYMsg(r123, @selector(setShadowColor:), r122);
    r125 = DYMsg(styleBubblesAndTextIn, @selector(layer));
    r126 = DYMsg(r125, @selector(setShadowOpacity:), r122);
    r127 = DYMsg(styleBubblesAndTextIn, @selector(layer));
    r128 = DYMsg(r127, @selector(setShadowRadius:), r122);
    r129 = DYMsg(styleBubblesAndTextIn, @selector(layer));
    r130 = DYMsg(r129, @selector(setShadowOffset:), r122);
    goto label_0x06c304;

label_0x06c180: ;
    goto label_0x06c1c4;

label_0x06c18c: ;

label_0x06c190: ;
    r131 = DYCallSDK(objc_opt_respondsToSelector, r122, @selector(container));
    if (!(r131 & 1)) goto label_0x06c1c0;
    r132 = DYMsg(r122, @selector(valueForKey:), @"container");
    goto label_0x06c1c4;

label_0x06c1c0: ;

label_0x06c1c4: ;
    r133 = DYMsg(objc_getClass("NSAttributedString"), @selector(class));
    r134 = DYCallSDK(objc_opt_isKindOfClass, 0, r133);
    if (!(r134 & 1)) goto label_0x06c250;
    r135 = DYMsg(0, @selector(length));
    if (!r135) goto label_0x06c250;
    r136 = DYMsg(0, @selector(mutableCopy));
    r137 = DYMsg(r136, @selector(length));
    r138 = DYMsg(r136, @selector(addAttribute:value:range:), (*(r87 != 0)), r129, 0);
    r139 = DYMsg(r122, @selector(class));
    r140 = DYCallSDK(NSSelectorFromString, @"layoutWithContainer:text:", r133, (*(r87 != 0)), r129);
    if (!0) goto label_0x06c24c;
    r141 = DYCallSDK(objc_opt_respondsToSelector, r139, r140, (*(r87 != 0)), r129);
    if (!(r141 & 1)) goto label_0x06c24c;
    r142 = DYMsg(r139, r140, 0);
    if (!r142) goto label_0x06c248;
    r143 = DYMsg(styleBubblesAndTextIn, r123, r142);

label_0x06c25c: ;
    r144 = DYCallSDK(objc_opt_respondsToSelector, styleBubblesAndTextIn, @selector(attributedText));
    if (!(r144 & 1)) goto label_0x06c2e4;
    r145 = DYCallSDK(objc_opt_respondsToSelector, styleBubblesAndTextIn, @selector(setAttributedText:));
    if (!(r145 & 1)) goto label_0x06c2e4;
    r146 = DYMsg(styleBubblesAndTextIn, @selector(valueForKey:), @"attributedText");
    r147 = DYMsg(objc_getClass("NSAttributedString"), @selector(class));
    r148 = DYCallSDK(objc_opt_isKindOfClass, r146, r147, @"attributedText");
    if (!(r148 & 1)) goto label_0x06c2e0;
    r149 = DYMsg(r146, @selector(length));
    if (!r149) goto label_0x06c2e0;
    r150 = DYMsg(r146, @selector(mutableCopy));
    r151 = DYMsg(r150, @selector(length));
    r152 = DYMsg(r150, @selector(addAttribute:value:range:), (*(r87 != 0)), r129, 0);
    r153 = DYMsg(styleBubblesAndTextIn, @selector(setAttributedText:), r150);
    r154 = DYMsg(styleBubblesAndTextIn, @selector(setNeedsDisplay));
    r155 = DYMsg(styleBubblesAndTextIn, @selector(layer));
    r156 = DYMsg(r155, @selector(setNeedsDisplay));

label_0x06c304: ;
    goto label_0x06b678;

label_0x06c30c: ;
    goto label_0x06c174;

label_0x06c314: ;
    goto label_0x06c334;
    goto label_0x06c334;
    goto label_0x06c334;
    goto label_0x06c334;
    goto label_0x06c334;
    goto label_0x06c334;
    goto label_0x06c348;

label_0x06c334: ;
    if (w1 != 1) goto label_0x06c35c;
    r157 = DYCallSDK(objc_begin_catch);
    r158 = DYCallSDK(objc_end_catch, r157);
    goto label_0x06c25c;

label_0x06c348: ;
    if (w1 != 1) goto label_0x06c35c;
    r159 = DYCallSDK(objc_begin_catch);
    r160 = DYCallSDK(objc_end_catch, r159);
    goto label_0x06c2e4;

label_0x06c35c: ;
    r161 = __Unwind_Resume();

label_0x06b678: ;
label_0x06b67c: ;
label_0x06b690: ;
label_0x06b834: ;
label_0x06b8d8: ;
label_0x06b8dc: ;
label_0x06b94c: ;
label_0x06b990: ;
label_0x06bb7c: ;
label_0x06bb88: ;
label_0x06bbc4: ;
label_0x06bbec: ;
label_0x06bc80: ;
label_0x06bc8c: ;
label_0x06bdb4: ;
label_0x06be00: ;
label_0x06be74: ;
label_0x06bf14: ;
label_0x06c0c0: ;
label_0x06c164: ;
label_0x06c170: ;
label_0x06c174: ;
label_0x06c248: ;
label_0x06c24c: ;
label_0x06c250: ;
label_0x06c2e0: ;
label_0x06c2e4: ;
label_0x06c300: ;
    return;
}

// [0x06c360..0x06c6b4]
- (void)hideNativeSenderNicknameLabelsIn:(id)hideNativeSenderNicknameLabelsIn inContainer:(id)inContainer aboveBodyY:(double)aboveBodyY hide:(BOOL)hide depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v3, v30, v6, v8;
    double d12 = 0.0, d2 = 0.0, d8 = 0.0;
    if (!hideNativeSenderNicknameLabelsIn) goto label_0x06c65c;
    if (((hide >> 63) & 1)) goto label_0x06c65c;
    r1 = DYMsg(hideNativeSenderNicknameLabelsIn, @selector(isHidden));
    if ((r1 & 1)) goto label_0x06c65c;
    if (hideNativeSenderNicknameLabelsIn == inContainer) goto label_0x06c5f4;
    r2 = DYMsg(hideNativeSenderNicknameLabelsIn, @selector(class));
    r3 = DYCallSDK(NSStringFromClass, r2, v30, hideNativeSenderNicknameLabelsIn, inContainer);
    r4 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, hideNativeSenderNicknameLabelsIn, r4, hideNativeSenderNicknameLabelsIn, inContainer);
    if ((r5 & 1)) goto label_0x06c3e4;
    r6 = DYMsg(r3, @selector(containsString:), @"Label");
    if (!r6) goto label_0x06c5f0;

label_0x06c3e4: ;
    r7 = DYMsg(hideNativeSenderNicknameLabelsIn, @selector(superview));
    r8 = DYMsg(hideNativeSenderNicknameLabelsIn, @selector(frame));
    r9 = DYMsg(r7, @selector(convertRect:toView:), inContainer, v3);
    r10 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, hideNativeSenderNicknameLabelsIn, r10, inContainer);
    if (!(r11 & 1)) goto label_0x06c43c;
    r12 = DYMsg(hideNativeSenderNicknameLabelsIn, @selector(text));
    if (!r12) goto label_0x06c460;
    goto label_0x06c48c;
    r13 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), hideNativeSenderNicknameLabelsIn, @[@"text"]);
    goto label_0x06c490;

label_0x06c460: ;
    r14 = DYMsg(hideNativeSenderNicknameLabelsIn, @selector(attributedText));
    r15 = DYMsg(r14, @selector(string));
    r16 = DYMsg(r15, @selector(length));
    if (!r16) goto label_0x06c50c;
    r17 = DYMsg(r15, @selector(length));
    if (r17 > 14) goto label_0x06c50c;
    r18 = DYMsg(r15, @selector(containsString:), @":");
    if ((r18 & 1)) goto label_0x06c504;
    r19 = DYMsg(r15, @selector(containsString:), @"昨天");
    if ((r19 & 1)) goto label_0x06c504;
    r20 = DYMsg(r15, @selector(containsString:), @"今天");
    if ((r20 & 1)) goto label_0x06c504;
    r21 = DYMsg(r15, @selector(containsString:), @"星期");
    if ((r21 & 1)) goto label_0x06c504;
    r22 = DYMsg(r15, @selector(containsString:), @"已读");
    if ((r22 & 1)) goto label_0x06c504;
    r23 = DYMsg(r15, @selector(containsString:), @"未读");
    if (!(r23 & 1)) goto label_0x06c50c;

label_0x06c504: ;
    goto label_0x06c54c;
    r24 = DYMsg(r15, @selector(length));
    if (!r24) goto label_0x06c54c;
    if (d12 < 6) goto label_0x06c54c;
    r25 = DYCallSDK(CGRectGetMaxY, r24);

label_0x06c54c: ;
    r26 = DYMsg(r3, @selector(containsString:), @"NickName");
    if ((r26 & 1)) goto label_0x06c580;
    r27 = DYMsg(r3, @selector(containsString:), @"SenderName");
    if ((r27 & 1)) goto label_0x06c580;
    r28 = DYMsg(r3, @selector(containsString:), @"UserName");
    if (!(v8 & 1)) goto label_0x06c5ec;

label_0x06c580: ;
    r29 = hook_or_fn_0x070fec(hideNativeSenderNicknameLabelsIn, aboveBodyY, 0);
    r30 = DYMsg(hideNativeSenderNicknameLabelsIn, @selector(superview));
    if (!r30) goto label_0x06c5e0;
    if (r30 == inContainer) goto label_0x06c5e0;
    r31 = DYMsg(r30, @selector(subviews));
    r32 = DYMsg(r31, @selector(count));
    if (r32 != 1) goto label_0x06c5dc;
    r33 = DYMsg(r30, @selector(bounds));
    if (d2 <= 110) goto label_0x06c688;
    goto label_0x06c658;

label_0x06c5f4: ;
    if (!r31) goto label_0x06c65c;
    r34 = DYMsg(hideNativeSenderNicknameLabelsIn, @selector(subviews));
    r35 = DYMsg(r34, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r35) goto label_0x06c658;

label_0x06c618: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x06c628;
    r36 = DYCallSDK(objc_enumerationMutation, r34);
    r37 = DYMsg(r30, @selector(hideNativeSenderNicknameLabelsIn:inContainer:aboveBodyY:hide:depth:), (*DYVal(v8))[0], inContainer, aboveBodyY, (r31 - 1), v6);
    if ((0 + 1) < r35) goto label_0x06c61c;
    r38 = DYMsg(r34, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r38) goto label_0x06c618;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x06c6b0;
    return;
    r39 = DYMsg(r30, @selector(bounds));
    if (d8 > 26) goto label_0x06c5e0;
    r40 = hook_or_fn_0x070fec(r30, aboveBodyY, 0, &local_0x48);
    goto label_0x06c5e0;

label_0x06c6b0: ;

label_0x06c43c: ;
label_0x06c48c: ;
label_0x06c490: ;
label_0x06c50c: ;
label_0x06c5dc: ;
label_0x06c5e0: ;
label_0x06c5ec: ;
label_0x06c5f0: ;
label_0x06c61c: ;
label_0x06c628: ;
label_0x06c658: ;
label_0x06c65c: ;
label_0x06c688: ;
    return;
}

// [0x06c6b4..0x06cc18]
- (void)applyNativeTimePillHiddenIn:(id)applyNativeTimePillHiddenIn container:(id)container cellWidth:(double)cellWidth hide:(BOOL)hide depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69;
    DYVal local_0x150, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v3, v6, v8, w1;
    double d0 = 0.0, d10 = 0.0, d11 = 0.0, d9 = 0.0;
    if (!applyNativeTimePillHiddenIn) goto label_0x06cba4;
    if (((hide >> 63) & 1)) goto label_0x06cba4;
    r1 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, applyNativeTimePillHiddenIn, r1, applyNativeTimePillHiddenIn, container);
    if (!(r2 & 1)) goto label_0x06c704;
    goto label_0x06c724;
    r3 = DYMsg(applyNativeTimePillHiddenIn, @selector(class));
    r4 = DYCallSDK(NSStringFromClass, r3, r1, applyNativeTimePillHiddenIn, container);
    r5 = DYMsg(r4, @selector(isEqualToString:), @"YYLabel");

label_0x06c724: ;
    if (applyNativeTimePillHiddenIn == container) goto label_0x06cb0c;
    if ((v8 & 1)) goto label_0x06cb0c;
    r6 = DYMsg(applyNativeTimePillHiddenIn, @selector(valueForKey:), @"text");
    r7 = DYMsg(objc_getClass("NSString"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7, @"text");
    if (!(r8 & 1)) goto label_0x06c780;
    r9 = DYMsg(r6, @selector(length));
    if (r9) goto label_0x06c7d0;

label_0x06c780: ;
    r10 = DYMsg(applyNativeTimePillHiddenIn, @selector(valueForKey:), @"attributedText");
    r11 = DYMsg(objc_getClass("NSAttributedString"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11, @"attributedText");
    if (!(r12 & 1)) goto label_0x06c7cc;
    r13 = DYMsg(r10, @selector(string));

label_0x06c7d0: ;
    r14 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r15 = DYMsg(r13, @selector(stringByTrimmingCharactersInSet:), r14);
    if (g_data_0x88cf80 != -1) goto label_0x06cbd4;
    r16 = DYMsg(applyNativeTimePillHiddenIn, @selector(bounds));
    r17 = DYMsg(applyNativeTimePillHiddenIn, @selector(convertRect:toView:), container, v3);
    r18 = DYCallSDK(CGRectGetMidX, r17, container);
    r19 = DYMsg(container, @selector(class));
    r20 = DYCallSDK(NSStringFromClass, r19, container);
    r21 = DYMsg(r20, @selector(containsString:), @"MessageBaseHeaderView");
    r22 = DYMsg(r15, @selector(length));
    if (!r22) goto label_0x06c894;
    r23 = DYMsg(r15, @selector(length));
    r24 = DYMsg(g_data_0x88cf78, @selector(firstMatchInString:options:range:), r15, 0, 0);

label_0x06c894: ;
    if (d9 <= 48) goto label_0x06cb04;
    r25 = DYCallSDK(CGRectGetWidth);
    if (48 <= 180) goto label_0x06cb04;
    r26 = DYCallSDK(CGRectGetHeight, r25);
    if ((48 > 30) != 1) goto label_0x06cb04;
    r27 = hook_or_fn_0x070fec(applyNativeTimePillHiddenIn, cellWidth, 0);
    r28 = DYMsg(applyNativeTimePillHiddenIn, @selector(superview));
    if (!r28) goto label_0x06c974;

label_0x06c900: ;
    if (r28 == container) goto label_0x06c974;
    r29 = DYMsg(r28, @selector(bounds));
    r30 = DYCallSDK(CGRectGetWidth, r29);
    if (d0 <= d9) goto label_0x06c974;
    r31 = DYMsg(r28, @selector(bounds));
    r32 = DYCallSDK(CGRectGetHeight, r31);
    if (d0 <= 44) goto label_0x06c974;
    r33 = DYMsg(r28, @selector(subviews));
    r34 = DYMsg(r33, @selector(count));
    if (r34 > 2) goto label_0x06c974;
    r35 = hook_or_fn_0x070fec(r28, cellWidth, 0);
    r36 = DYMsg(r28, @selector(superview));
    if (r36) goto label_0x06c900;

label_0x06c974: ;

label_0x06c988: ;
    r37 = DYMsg(applyNativeTimePillHiddenIn, @selector(superview));
    if (!r37) goto label_0x06cbc0;
    r38 = DYMsg(r37, @selector(subviews));
    r39 = DYMsg(r38, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x150, 16);
    if (!r39) goto label_0x06cae4;

label_0x06c9cc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x06c9dc;
    r40 = DYCallSDK(objc_enumerationMutation, r38);

label_0x06c9dc: ;
    if (v8[0] == applyNativeTimePillHiddenIn) goto label_0x06cacc;
    r41 = DYMsg(objc_getClass("TKKSChatTelegramCellDecorView"), @selector(class));
    r42 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r41);
    if ((r42 & 1)) goto label_0x06cacc;
    r43 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r44 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r43);
    if ((r44 & 1)) goto label_0x06cacc;
    r45 = DYMsg(v8[0], @selector(class));
    r46 = DYCallSDK(NSStringFromClass, r45, r43);
    r47 = DYMsg(r46, @selector(isEqualToString:), @"YYLabel");
    if ((r47 & 1)) goto label_0x06cacc;
    r48 = DYMsg(v8[0], @selector(bounds));
    r49 = DYMsg(v8[0], @selector(convertRect:toView:), container, v3);
    r50 = DYCallSDK(CGRectGetWidth, r49, r43, container);
    if (d0 > d10) goto label_0x06cacc;
    r51 = DYCallSDK(CGRectGetWidth, r50, r43, container);
    if (d0 > d9) goto label_0x06cacc;
    r52 = DYCallSDK(CGRectGetHeight, r51, r43, container);
    if (d0 > d11) goto label_0x06cacc;
    r53 = DYCallSDK(CGRectGetHeight, r52, r43, container);
    if (d0 > 44) goto label_0x06cacc;
    r54 = DYCallSDK(CGRectGetMidX, r53, r43, container);
    if (d0 >= 48) goto label_0x06cacc;
    r55 = DYCallSDK(CGRectInset, r54, r43, container);
    r56 = DYCallSDK(CGRectIntersectsRect, r55, r43, container);
    if (!r56) goto label_0x06cacc;
    r57 = hook_or_fn_0x070fec(v8[0], cellWidth, 0);
    if ((0 + 1) < r39) goto label_0x06c9d0;
    r58 = DYMsg(r38, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x150, 16);
    if (r58) goto label_0x06c9cc;
    if (r37 == container) goto label_0x06cbc0;
    goto label_0x06c988;

label_0x06cb0c: ;
    if (!r37) goto label_0x06cba4;
    r59 = DYMsg(applyNativeTimePillHiddenIn, @selector(subviews));
    r60 = DYMsg(r59, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xd0, 16);
    if (!r60) goto label_0x06cba0;

label_0x06cb40: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x06cb50;
    r61 = DYCallSDK(objc_enumerationMutation, r59);

label_0x06cb50: ;
    r62 = DYMsg(objc_getClass("TKKSChatTelegramCellDecorView"), @selector(class));
    r63 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r62);
    if ((r63 & 1)) goto label_0x06cb88;
    r64 = DYMsg(v8[0], @selector(applyNativeTimePillHiddenIn:container:cellWidth:hide:depth:), v8[0], container, cellWidth, (r37 - 1), v6);
    if ((0 + 1) < r60) goto label_0x06cb44;
    r65 = DYMsg(r59, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xd0, 16);
    if (r65) goto label_0x06cb40;
    if (stack_chk_guard != objc_getClass("TKKSChatBackingState")) goto label_0x06cbec;
    return;

label_0x06cbc0: ;
    goto label_0x06cba0;

label_0x06cbd4: ;
    r66 = DYCallSDK(dispatch_once, 0x88cf80, __global_block_0x07112c);
    goto label_0x06c80c;

label_0x06cbec: ;
    goto label_0x06cbf8;

label_0x06cbf8: ;
    if (w1 != 1) goto label_0x06cc14;
    r67 = DYCallSDK(objc_begin_catch);
    r68 = DYCallSDK(objc_end_catch, r59);
    goto label_0x06c7d0;

label_0x06cc14: ;
    r69 = __Unwind_Resume();

label_0x06c704: ;
label_0x06c7cc: ;
label_0x06c80c: ;
label_0x06c9d0: ;
label_0x06cacc: ;
label_0x06cae4: ;
label_0x06cb04: ;
label_0x06cb44: ;
label_0x06cb88: ;
label_0x06cba0: ;
label_0x06cba4: ;
    return;
}

// [0x06cc18..0x06cd4c]
- (void)applyNativeTimeHeadersHidden {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v6, v8;
    r1 = DYMsg(self, @selector(resolvedTableView));
    if (!r1) goto label_0x06cd34;
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(chatGlassEnabled));
    if (!r3) goto label_0x06cc7c;
    r4 = DYMsg(r2, @selector(chatStyle));
    if (r4 != 2) goto label_0x06cc7c;
    r5 = DYMsg(r2, @selector(telegramHideNativeTime));
    if ((r5 & 1)) goto label_0x06cc84;

label_0x06cc7c: ;
    r6 = hook_or_fn_0x1f988c();
    if (!r6) goto label_0x06cc90;
    r7 = DYMsg(self, @selector(isMultiselectMode));
    goto label_0x06cc94;

label_0x06cc90: ;
    r8 = DYMsg(r1, @selector(subviews));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r9) goto label_0x06cd28;

label_0x06ccc4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x06ccd4;
    r10 = DYCallSDK(objc_enumerationMutation, r8);
    r11 = DYMsg((*DYVal(v8))[0], @selector(class));
    r12 = DYCallSDK(NSStringFromClass, r11);
    r13 = DYMsg(r12, @selector(containsString:), @"MessageBaseHeaderView");
    if (!r13) goto label_0x06cd14;
    r14 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r15 = DYCallSDK(CGRectGetWidth, r14, @"MessageBaseHeaderView");
    r16 = DYMsg(self, @selector(applyNativeTimePillHiddenIn:container:cellWidth:hide:depth:), (*DYVal(v8))[0], (*DYVal(v8))[0], 0, 5, v6);
    if ((0 + 1) < r9) goto label_0x06ccc8;
    r17 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r17) goto label_0x06ccc4;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x06cd48;
    return;

label_0x06cd48: ;

label_0x06cc84: ;
label_0x06cc94: ;
label_0x06ccc8: ;
label_0x06ccd4: ;
label_0x06cd14: ;
label_0x06cd28: ;
label_0x06cd34: ;
    return;
}

// [0x06cd4c..0x06f3d0]
- (void)polishMessageCell:(id)polishMessageCell {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160;
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240;
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272;
    DYVal r273, r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288;
    DYVal r289, r290, r291, r292, r293, r294, r295, r296, r297, r298, r299, r300, r301, r302, r303, r304;
    DYVal r305, r306, r307, r308, r309, r310, r311, r312, r313, r314, r315, r316, r317, r318, r319, r320;
    DYVal r321, r322, r323, r324, r325, r326, r327, r328, r329, r330, r331, r332, r333, r334, r335, r336;
    DYVal r337, r338, r339, r340, r341, r342, r343, r344, r345, r346, r347, r348, r349, r350, r351, r352;
    DYVal r353, r354, r355, r356, r357, r358, r359, r360, r361;
    DYVal local_0x118, local_0x170, local_0x1c8, local_0x1f8, local_0x220, local_0x250, local_0x290, local_0x2b8, local_0x310, local_0x318, local_0x320, local_0x328;
    DYVal local_0x330, local_0x338, local_0x340, local_0x350, local_0x370, local_0x390, local_0x3a8, local_0x3c0, local_0xf0;
    DYVal stack_chk_guard, v0, v10, v11, v12, v2, v3, v4, v5, v6, v7, v8, v9, w8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d12 = 0.0, d13 = 0.0, d14 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d4 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!polishMessageCell) goto label_0x06f248;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), polishMessageCell, @[@"containerView"]);
    r3 = DYMsg(objc_getClass("UIView"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, polishMessageCell, @[@"containerView"]);
    if (!(r4 & 1)) goto label_0x06cdc0;
    goto label_0x06cdc8;

label_0x06cdc8: ;
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), polishMessageCell, @[@"isMultiselect"], 0);
    if (!(r5 & 1)) goto label_0x06cde4;
    goto label_0x06cdf0;

label_0x06cde4: ;
    r6 = DYMsg(self, @selector(isMultiselectMode));

label_0x06cdf0: ;
    r7 = hook_or_fn_0x06fc8c();
    if (!r7) goto label_0x06ce7c;
    if (r6) goto label_0x06ce7c;
    r8 = DYMsg(self, @selector(clearCellBackground:), polishMessageCell);
    r9 = DYMsg(polishMessageCell, @selector(contentView));
    r10 = DYMsg(self, @selector(clearCellBackground:), r9);
    r11 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), polishMessageCell, @[@"currentContext"]);
    r12 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), polishMessageCell, @[@"viewModel"]);
    if (!r12) goto label_0x06ce94;
    goto label_0x06cebc;

label_0x06ce7c: ;
    r13 = DYMsg(self, @selector(restoreCellToNative:container:), polishMessageCell, 0);
    goto label_0x06f23c;

label_0x06ce94: ;
    r14 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), 0, @[@"messageViewModel"]);
    r15 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), polishMessageCell, @[@"message"]);
    if (!r15) goto label_0x06cef0;
    goto label_0x06cf50;

label_0x06cef0: ;
    r16 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r11, @[@"message"]);
    if (!r16) goto label_0x06cf20;
    goto label_0x06cf48;

label_0x06cf20: ;
    r17 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r14, @[@"message", @"iesMessage"]);
    r18 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r14, @[@"iesMessage"]);
    r19 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r11, @[@"fromUserViewModel"]);
    r20 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r17, @[@"sendFromMe", @"realSendFromMe", @"sendFromMeOpt", @"isFromMe"], 0);
    if ((r20 & 1)) goto label_0x06cfd8;
    if (!r18) goto label_0x06cfd8;
    if (r18 == r17) goto label_0x06cfd8;
    r21 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r18, @[@"sendFromMe", @"isFromMe"], 0);

label_0x06cfd8: ;
    r22 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r17, @[@"fromUid", @"sender"]);
    if (!r22) goto label_0x06d008;
    goto label_0x06d030;

label_0x06d008: ;
    r23 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r18, @[@"sender", @"fromUid"]);
    if (!(r21 & 1)) goto label_0x06d044;
    goto label_0x06d13c;
    r24 = DYMsg(r23, @selector(length));
    if (!r24) goto label_0x06d07c;
    r25 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r11, @[@"conversation"]);
    if (!r25) goto label_0x06d084;
    goto label_0x06d0f4;

label_0x06d07c: ;
    goto label_0x06d13c;

label_0x06d084: ;
    r26 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), polishMessageCell, @[@"conversation"]);
    if (!r26) goto label_0x06d0b4;
    goto label_0x06d0f0;

label_0x06d0b4: ;
    r27 = DYMsg(self, @selector(baseVC));
    r28 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r27, @[@"conversation"]);
    r29 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r28, @[@"peerUserID"]);
    r30 = DYMsg(r29, @selector(length));
    if (!r30) goto label_0x06d130;
    r31 = DYMsg(r23, @selector(isEqualToString:), r29);
    goto label_0x06d134;

label_0x06d130: ;

label_0x06d13c: ;
    r32 = hook_or_fn_0x06fcc0(r17, @[@"createTime", @"modifiedCreateTime", @"createdAt", @"serverCreateTime", @"timestamp"]);
    if (d0 > 0.0) goto label_0x06d174;
    if (!r18) goto label_0x06d174;
    r33 = hook_or_fn_0x06fcc0(r18, @[@"createdAt", @"createTime", @"serverCreatedAt", @"serverCreateTime", @"timestamp"]);
    if (d0 > 0.0) goto label_0x06d198;
    if (!r14) goto label_0x06d198;
    r34 = hook_or_fn_0x06fcc0(r14, @[@"createTime", @"displayTime", @"timestamp"]);
    if (d0 > 0.0) goto label_0x06d1b4;
    r35 = hook_or_fn_0x06fcc0(polishMessageCell, @[@"displayTime"]);

label_0x06d1b4: ;
    r36 = DYMsg(polishMessageCell, @selector(contentView));
    r37 = DYMsg(r36, @selector(bounds));
    r38 = DYCallSDK(CGRectGetWidth, r37);
    if (d8 <= 120) goto label_0x06d1e8;
    r39 = DYMsg(polishMessageCell, @selector(bounds));
    r40 = DYCallSDK(CGRectGetWidth, r39);

label_0x06d1e8: ;
    if (d8 > 120) goto label_0x06f220;
    r41 = DYMsg(r1, @selector(chatStyle));
    r42 = DYMsg(r1, @selector(chatStyle));
    r43 = DYMsg(polishMessageCell, @selector(contentView));
    r44 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r45 = DYMsg(self, @selector(inspectCellSubtree:inContainer:cellWidth:hideAvatars:inheritedShiftX:outBodyRect:outDressRect:outTailViews:stickerParts:outAvatarSideTag:depth:), r43, r43, (r41 == 0), &local_0x370, &local_0x350, r44, &local_0x338, &local_0x340, v10, v11, v12);
    if (!0) goto label_0x06d2e0;
    if (0) goto label_0x06d304;
    r46 = DYCallSDK(CGRectIsEmpty, r45, r43, r43);
    if ((r46 & 1)) goto label_0x06d304;
    r47 = DYCallSDK(CGRectGetHeight, r46, r43, r43);
    r48 = DYMsg(0, @selector(bounds));
    r49 = DYCallSDK(CGRectGetHeight, r48, r43, r43);
    if (d8 ls (120 + 8)) goto label_0x06d304;

label_0x06d2e0: ;
    r50 = hook_or_fn_0x070108(0, 0);
    goto label_0x06d588;
    r51 = DYCallSDK(objc_getAssociatedObject, r50, g_data_0x88b260, 0);
    if (!r51) goto label_0x06d338;
    r52 = hook_or_fn_0x06ff10(r51, 6, 0);
    r53 = DYCallSDK(objc_setAssociatedObject, r52, g_data_0x88b260, 0, 1);

label_0x06d338: ;
    if (!0) goto label_0x06d388;
    r54 = hook_or_fn_0x070058(0, 0, r43);
    r55 = hook_or_fn_0x070058(0, 0, r43);
    goto label_0x06d390;

label_0x06d388: ;

label_0x06d390: ;
    if (0 == 0) goto label_0x06d40c;
    if (!0) goto label_0x06d40c;
    if (!0) goto label_0x06d410;
    r56 = DYMsg(0, @selector(superview));
    r57 = DYMsg(0, @selector(superview));
    if (r56 != r57) goto label_0x06d3f4;
    r58 = DYMsg(0, @selector(bounds));
    r59 = DYMsg(0, @selector(bounds));
    if (d8 ls (d2 + 36)) goto label_0x06e8f0;

label_0x06d3fc: ;
    goto label_0x06d410;

label_0x06d40c: ;

label_0x06d410: ;
    r60 = hook_or_fn_0x070108();
    r61 = DYMsg(0, @selector(bounds));
    r62 = DYMsg(0, @selector(convertRect:toView:), v2, v3);
    if (!0) goto label_0x06d55c;
    r63 = DYMsg(0, @selector(bounds));
    r64 = DYMsg(0, @selector(convertRect:toView:), v2, v3);
    if (!(0 & 1)) goto label_0x06d4c8;
    r65 = DYCallSDK(objc_getAssociatedObject, r64, g_data_0x88b270);
    r66 = hook_or_fn_0x070244(0, r65);
    r67 = DYMsg(0, @selector(center));
    r68 = hook_or_fn_0x070244(0, r65);
    r69 = DYMsg(0, @selector(center));
    if ((d14 + (d15 + (d8 - d0))) ls (d10 + (d1 - d9))) goto label_0x06d4e8;
    if ((d15 + (d8 - d0)) <= (d12 + (d10 + (d1 - d9)))) goto label_0x06d4f4;
    goto label_0x06d4f0;

label_0x06d4c8: ;
    r70 = DYCallSDK(CGRectUnion);
    goto label_0x06d55c;

label_0x06d4e8: ;

label_0x06d4f0: ;

label_0x06d4f4: ;
    if (d15 != 0.0) goto label_0x06d514;
    if (d14 != 0.0) goto label_0x06d514;
    r71 = hook_or_fn_0x070108(0, 0);
    goto label_0x06d558;

label_0x06d514: ;
    if (r65) goto label_0x06d538;
    r72 = DYMsg(objc_getClass("NSMapTable"), @selector(weakToStrongObjectsMapTable));
    r73 = DYCallSDK(objc_setAssociatedObject, r72, g_data_0x88b270, r72, 1);

label_0x06d538: ;
    r74 = hook_or_fn_0x0702a8(0, r72);
    r75 = hook_or_fn_0x0702a8(0, r72);
    r76 = DYCallSDK(CGRectIsEmpty, 0, r72);
    if (!r76) goto label_0x06d5a8;
    r77 = DYCallSDK(CGRectIsEmpty, r76, r72);
    if ((r77 & 1)) goto label_0x06d5a8;

label_0x06d5a8: ;
    if (-1 == 1) goto label_0x06d5c0;
    if (-1) goto label_0x06d5c8;
    goto label_0x06d5c8;

label_0x06d5c0: ;

label_0x06d5c8: ;
    r78 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r17, @[@"isUserCellType"], 0);
    if (!(r78 & 1)) goto label_0x06d5e8;
    if (((-1 >> 63) & 1)) goto label_0x06d604;
    goto label_0x06d634;

label_0x06d5e8: ;
    r79 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r14, @[@"isUserCellType"], 0);
    if (!((-1 >> 63) & 1)) goto label_0x06d634;
    if (!r79) goto label_0x06d610;
    r80 = DYCallSDK(CGRectIsEmpty, r79, r14, @[@"isUserCellType"]);
    if (!r80) goto label_0x06d634;

label_0x06d610: ;
    if (!r17) goto label_0x06d628;
    r81 = DYMsg(r23, @selector(length));
    if (r81) goto label_0x06e8a8;
    if (d0 > 0.0) goto label_0x06e8a8;

label_0x06d628: ;

label_0x06d62c: ;
    goto label_0x06d63c;

label_0x06d634: ;

label_0x06d63c: ;
    r82 = DYCallSDK(objc_getAssociatedObject, polishMessageCell, g_data_0x88b208);
    r83 = DYCallSDK(objc_getAssociatedObject, polishMessageCell, g_data_0x88b210);
    r84 = DYCallSDK(objc_getAssociatedObject, polishMessageCell, g_data_0x88b218);
    if ((r41 == 0) != 1) goto label_0x06d6fc;
    r85 = DYCallSDK(CGRectIsEmpty, r84, g_data_0x88b218);
    if ((r85 & 1)) goto label_0x06d6c4;
    r86 = DYCallSDK(CGRectGetMinY, r85, g_data_0x88b218);
    r87 = DYMsg(self, @selector(hideNativeSenderNicknameLabelsIn:inContainer:aboveBodyY:hide:depth:), v2, v2, 1, 6, v6);

label_0x06d6c4: ;
    if (!r82) goto label_0x06d7fc;
    r88 = DYMsg(r82, @selector(superview));
    if (((r88 == polishMessageCell) & 1)) goto label_0x06d858;
    r89 = DYMsg(polishMessageCell, @selector(addSubview:), r82);
    goto label_0x06d858;
    if ((r42 == 2) != 1) goto label_0x06d780;
    r90 = DYMsg(r82, @selector(setHidden:), 1);
    r91 = DYMsg(r83, @selector(setHidden:), 1);
    r92 = DYMsg(r84, @selector(setHidden:), 1);
    r93 = DYCallSDK(CGRectIsEmpty, r92, 1);
    if ((r93 & 1)) goto label_0x06d748;
    r94 = DYCallSDK(CGRectGetMinY, r93, 1);
    r95 = DYMsg(self, @selector(hideNativeSenderNicknameLabelsIn:inContainer:aboveBodyY:hide:depth:), 1, 1, 1, 6, v6);
    r96 = DYMsg(r23, @selector(length));
    if (!((r96 != 0) & 1)) goto label_0x06db4c;
    goto label_0x06db78;

label_0x06d780: ;
    r97 = DYMsg(r82, @selector(setHidden:), 1);
    r98 = DYMsg(r83, @selector(setHidden:), 1);
    r99 = DYMsg(r84, @selector(setHidden:), 1);
    r100 = DYCallSDK(objc_getAssociatedObject, polishMessageCell, g_data_0x88b220, 1);
    r101 = DYMsg(r100, @selector(setHidden:), 1);
    r102 = hook_or_fn_0x070618(polishMessageCell, g_data_0x88b220, 1);
    if (r42 != 2) goto label_0x06e95c;
    r103 = DYMsg(self, @selector(resolvedTableView));
    if (!r103) goto label_0x06e928;
    r104 = DYMsg(r103, @selector(indexPathForCell:), polishMessageCell);
    goto label_0x06e92c;

label_0x06d7fc: ;
    r105 = DYMsg(DYMsg(polishMessageCell[0xbf8], @selector(alloc)), @selector(init));
    r106 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), v2, v3);
    r107 = DYMsg(r105, @selector(setFont:), r106);
    r108 = DYMsg(r105, @selector(setTextAlignment:), 2);
    r109 = DYMsg(r105, @selector(setUserInteractionEnabled:), 0);
    r110 = DYMsg(polishMessageCell, @selector(addSubview:), r105);
    r111 = DYCallSDK(objc_setAssociatedObject, polishMessageCell, g_data_0x88b208, r105, 1);

label_0x06d858: ;
    if (!r83) goto label_0x06d888;
    r112 = DYMsg(r83, @selector(superview));
    if (((r112 == polishMessageCell) & 1)) goto label_0x06d8e8;
    r113 = DYMsg(polishMessageCell, @selector(addSubview:), r83);
    goto label_0x06d8e8;
    r114 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r115 = DYMsg(r114, @selector(layer));
    r116 = DYMsg(r115, @selector(setCornerRadius:), 3.5);
    r117 = DYMsg(r114, @selector(layer));
    r118 = DYMsg(r117, @selector(setBorderWidth:), 1.5);
    r119 = DYMsg(r114, @selector(setUserInteractionEnabled:), 0);
    r120 = DYMsg(polishMessageCell, @selector(addSubview:), r114);
    r121 = DYCallSDK(objc_setAssociatedObject, polishMessageCell, (r112 == polishMessageCell)[0x210], r114, 1);

label_0x06d8e8: ;
    if (!r84) goto label_0x06d914;
    r122 = DYMsg(r84, @selector(superview));
    if (((r122 == polishMessageCell) & 1)) goto label_0x06d974;
    r123 = DYMsg(polishMessageCell, @selector(addSubview:), r84);
    goto label_0x06d974;

label_0x06d914: ;
    r124 = DYMsg(DYMsg(polishMessageCell[0xbf8], @selector(alloc)), @selector(init));
    r125 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v2, v3);
    r126 = DYMsg(r124, @selector(setFont:), r125);
    r127 = DYMsg(r124, @selector(setTextAlignment:), 0);
    r128 = DYMsg(r124, @selector(setLineBreakMode:), 4);
    r129 = DYMsg(r124, @selector(setUserInteractionEnabled:), 0);
    r130 = DYMsg(polishMessageCell, @selector(addSubview:), r124);
    r131 = DYCallSDK(objc_setAssociatedObject, polishMessageCell, r104[0x218], r124, 1);
    r132 = DYMsg(self, @selector(effectiveLightBackdrop));
    r133 = hook_or_fn_0x1f9880(r132, r104[0x218], r124, 1);
    if (!r133) goto label_0x06d9a0;
    r134 = hook_or_fn_0x1f9b44(r133, r104[0x218], r124, 1);
    goto label_0x06da1c;

label_0x06d9a0: ;
    if (d1 > 1e+09) goto label_0x06da1c;
    if (g_data_0x88cfa8 != -1) goto label_0x06f278;

label_0x06d9d0: ;
    r135 = DYMsg(objc_getClass("NSDate"), @selector(dateWithTimeIntervalSince1970:), v2);
    r136 = DYMsg(g_data_0x88cfa0, @selector(stringFromDate:), r135);
    r137 = DYMsg(((r136 == 0) ? DYVal(@"" ) : DYVal(r136)), @selector(length));
    r138 = DYMsg(r105, @selector(setHidden:), (r137 == 0));
    r139 = DYMsg(r105, @selector(setText:), ((r136 == 0) ? DYVal(@"" ) : DYVal(r136)));
    if (!r133) goto label_0x06daf4;
    r140 = hook_or_fn_0x1f98bc(r139, ((r136 == 0) ? DYVal(@"" ) : DYVal(r136)));
    r141 = DYMsg(r140, @selector(pointSize));
    r142 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), ((r136 == 0) ? DYVal(@"" ) : DYVal(r136)), v3);
    r143 = DYMsg(r105, @selector(setFont:), r142);
    r144 = hook_or_fn_0x1f9970(r132, r142);
    r145 = DYMsg(r105, @selector(setTextColor:), r144);
    r146 = hook_or_fn_0x1f9918(r144, r144);
    r147 = DYMsg(r105, @selector(setAlpha:), d0);
    r148 = DYMsg(r105, @selector(setAdjustsFontSizeToFitWidth:), 1);
    r149 = DYMsg(r105, @selector(setMinimumScaleFactor:), 1);
    goto label_0x06dd14;

label_0x06daf4: ;
    r150 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), v2, v3);
    r151 = DYMsg(r105, @selector(setFont:), r150);
    if (!r132) goto label_0x06dcd0;
    r152 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r150, v3, v4, v5);
    goto label_0x06dce8;

label_0x06db4c: ;
    r153 = DYMsg(self, @selector(cachedPeerTitle));

label_0x06db78: ;
    r154 = DYMsg(self, @selector(resolvedTableView));
    if (!r154) goto label_0x06e89c;
    r155 = DYMsg(r154, @selector(indexPathForCell:), polishMessageCell);
    if (!r155) goto label_0x06e8e8;
    r156 = DYMsg(r155, @selector(row));
    if (r156 < 1) goto label_0x06e9e0;
    r157 = DYMsg(r155, @selector(section));
    r158 = DYMsg(r155, @selector(row));
    r159 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld:%ld");
    r160 = DYMsg(self, @selector(telegramRowInfo));
    r161 = DYMsg(r160, @selector(objectForKeyedSubscript:), r159);
    if (!r161) goto label_0x06eb6c;
    r162 = DYMsg(r161, @selector(objectForKeyedSubscript:), @"sender");
    r163 = DYMsg(r162, @selector(isEqualToString:), ((r153 == 0) ? DYVal(@"__peer__" ) : DYVal(r153)));
    r164 = DYMsg(r161, @selector(objectForKeyedSubscript:), @"ts");
    r165 = DYMsg(r164, @selector(doubleValue));
    r166 = DYMsg(r161, @selector(objectForKeyedSubscript:), @"sender");
    r167 = DYMsg(r166, @selector(isEqualToString:), ((r153 == 0) ? DYVal(@"__peer__" ) : DYVal(r153)));
    goto label_0x06e9f4;

label_0x06dcd0: ;
    r168 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x06dce8: ;
    r169 = DYMsg(r105, @selector(setTextColor:), v0);
    r170 = DYMsg(r105, @selector(setAlpha:), 1);

label_0x06dd14: ;
    r171 = hook_or_fn_0x1f9f9c(1, @selector(iconOnlyMode), 1);
    r172 = DYMsg(r114, @selector(setHidden:), 0);
    if (!1) goto label_0x06dd70;
    r173 = DYMsg(r167[0xbb0], @selector(colorWithRed:green:blue:alpha:), 0, 1, v4, v5);
    goto label_0x06dd90;

label_0x06dd70: ;
    r174 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x06dd90: ;
    r175 = DYMsg(r114, @selector(setBackgroundColor:), v0);
    r176 = DYMsg(r167[0xbb0], @selector(colorWithWhite:alpha:), v0, v3);
    r177 = DYMsg(r176, @selector(CGColor));
    r178 = DYMsg(r114, @selector(layer));
    r179 = DYMsg(r178, @selector(setBorderColor:), r177);
    if (!(1 & 1)) goto label_0x06de04;
    goto label_0x06df04;

label_0x06de04: ;
    r180 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r19, @[@"displayName", @"alias", @"nickname", @"name"]);
    r181 = DYMsg(r180, @selector(length));
    if (r181) goto label_0x06de6c;
    r182 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r17, @[@"fromUser"]);
    r183 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r182, @[@"alias", @"nickname", @"name"]);
    r184 = DYMsg(r183, @selector(length));
    if (r184) goto label_0x06de98;
    r185 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r17, @[@"tempQuoteNickname", @"quoteNickname", @"liveCustomServiceSenderName"]);
    r186 = DYMsg(r185, @selector(length));
    if (r186) goto label_0x06dee8;
    r187 = DYMsg(self, @selector(isGroupChat));
    if ((r187 & 1)) goto label_0x06dee8;
    r188 = DYMsg(self, @selector(cachedPeerTitle));
    r189 = DYMsg(r188, @selector(length));
    if (((r189 == 0) & 1)) goto label_0x06dee8;
    r190 = DYMsg(self, @selector(cachedPeerTitle));
    r191 = DYMsg(r190, @selector(length));

label_0x06df04: ;
    r192 = DYMsg(r124, @selector(setHidden:), 0);
    r193 = DYMsg(r124, @selector(setText:), ((r191 == 0) ? DYVal(@"对方" ) : DYVal(r190)));
    if (!@selector(iconOnlyMode)) goto label_0x06df58;
    if (!1) goto label_0x06e0c4;
    r194 = DYMsg(r167[0xbb0], @selector(colorWithRed:green:blue:alpha:), ((r191 == 0) ? DYVal(@"对方" ) : DYVal(r190)), v3, v4, v5);
    goto label_0x06e0e8;

label_0x06df58: ;
    r195 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r196 = DYMsg(r124, @selector(setTextColor:), r195);
    r197 = DYMsg(r167[0xbb0], @selector(colorWithRed:green:blue:alpha:), r195, v3, v4, v5);
    r198 = DYMsg(r197, @selector(CGColor));
    r199 = DYMsg(r124, @selector(layer));
    r200 = DYMsg(r199, @selector(setShadowColor:), r198);
    r201 = DYMsg(r124, @selector(layer));
    r202 = DYMsg(r201, @selector(setShadowOpacity:), r198);
    r203 = DYMsg(r124, @selector(layer));
    r204 = DYMsg(r203, @selector(setShadowRadius:), r198);
    r205 = DYMsg(r124, @selector(layer));
    r206 = DYMsg(r205, @selector(setShadowOffset:), r198);
    r207 = DYMsg(r197, @selector(CGColor));
    r208 = DYMsg(r105, @selector(layer));
    r209 = DYMsg(r208, @selector(setShadowColor:), r207);
    r210 = DYMsg(r105, @selector(layer));
    r211 = DYMsg(r210, @selector(setShadowOpacity:), r207);
    r212 = DYMsg(r105, @selector(layer));
    r213 = DYMsg(r212, @selector(setShadowRadius:), r207);
    r214 = DYMsg(r105, @selector(layer));
    r215 = DYMsg(r214, @selector(setShadowOffset:), r207);
    goto label_0x06e12c;

label_0x06e0c4: ;
    r216 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x06e0e8: ;
    r217 = DYMsg(r124, @selector(setTextColor:), v0);
    r218 = DYMsg(r124, @selector(layer));
    r219 = DYMsg(r218, @selector(setShadowOpacity:), v0);
    r220 = DYMsg(r105, @selector(layer));
    r221 = DYMsg(r220, @selector(setShadowOpacity:), v0);
    r222 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r223 = DYMsg(r222, @selector(chatTimelineNicknameColor));
    if (!r223) goto label_0x06e258;
    r224 = DYMsg(r124, @selector(setTextColor:), r223);
    r225 = DYMsg(r223, @selector(getRed:green:blue:alpha:), &local_0x330, &local_0x328, &local_0x320, &local_0x318);
    if ((r225 & 1)) goto label_0x06e1c0;
    r226 = DYMsg(r223, @selector(getWhite:alpha:), &local_0x310, &local_0x318);
    if (!r226) goto label_0x06e1c0;

label_0x06e1c0: ;
    r227 = DYMsg(r124, @selector(layer));
    r228 = DYMsg(r227, @selector(setShadowOpacity:), v2);
    r229 = DYMsg(r124, @selector(layer));
    r230 = DYMsg(r229, @selector(setShadowRadius:), v2);
    r231 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r232 = DYMsg(r231, @selector(chatTimelineSide));
    r233 = DYCallSDK(CGRectIsEmpty, r231);
    if (!(r233 & 1)) goto label_0x06e30c;
    *&local_0x330 = /* weak */ self;
    *&local_0x328 = /* weak */ polishMessageCell;
    r234 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x1c8);
    goto label_0x06e7f4;

label_0x06e30c: ;
    r235 = DYMsg(v0, @selector(frame));
    r236 = DYCallSDK(CGRectGetMinX, r235);
    r237 = DYMsg(r236, @selector(frame));
    r238 = DYCallSDK(CGRectGetMinY, r237);
    r239 = DYCallSDK(CGRectGetMinX, r238);
    r240 = DYCallSDK(CGRectGetWidth, r239);
    r241 = DYCallSDK(CGRectGetMinX, r240);
    r242 = DYCallSDK(CGRectGetWidth, r241);
    if (d0 <= 0.0) goto label_0x06e384;
    goto label_0x06e388;

label_0x06e384: ;

label_0x06e388: ;
    if (dispatch_main_q != 1) goto label_0x06e418;
    if (((d4 + -60) - d0) <= 10) goto label_0x06e3f4;
    if (((d4 + -60) - d0) <= 10) goto label_0x06e3f4;

label_0x06e3f4: ;
    goto label_0x06e474;

label_0x06e418: ;
    r243 = DYCallSDK(CGRectGetMinY);
    r244 = DYMsg(r243, @selector(bounds));
    if (((d9 + (d10 + 8)) + d10) <= 0.5) goto label_0x06e53c;
    r245 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x2b8);

label_0x06e53c: ;
    if (d12 <= 0.0) goto label_0x06e5c0;
    r246 = DYCallSDK(objc_getAssociatedObject, g_data_0x88b260);
    if (((r246 == 0) & 1)) goto label_0x06e5c0;
    r247 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x290);
    r248 = DYCallSDK(objc_setAssociatedObject, r247, g_data_0x88b260, 0, 1);

label_0x06e5c0: ;
    if (w8 != 1) goto label_0x06e5f4;
    r249 = DYCallSDK(CGRectGetMaxX);
    r250 = DYMsg(self, @selector(alignStackedChildrenIn:inRoot:unionMinX:unionMaxX:cellWidth:alignRight:depth:), v2, v2, (dispatch_main_q == 1), 6, v6, v7, v8);
    r251 = DYMsg(((d13 < 80) ? 0 : (d12 <= 0.0)), @selector(countByEnumeratingWithState:objects:count:), &local_0x250, &local_0x3c0, 16);
    if (!r251) goto label_0x06e7dc;

label_0x06e648: ;

label_0x06e64c: ;
    if ((*DYVal(v8)) == (*DYVal(v9))) goto label_0x06e65c;
    r252 = DYCallSDK(objc_enumerationMutation);

label_0x06e65c: ;
    r253 = DYCallSDK(objc_getAssociatedObject, v8[0], g_data_0x88b250);
    if (!r253) goto label_0x06e68c;
    r254 = DYMsg(r253, @selector(doubleValue));
    goto label_0x06e690;

label_0x06e68c: ;

label_0x06e690: ;
    r255 = DYMsg(v8[0], @selector(superview));
    r256 = DYMsg(v8[0], @selector(frame));
    r257 = DYMsg(r255, @selector(convertRect:toView:), v2, v3);
    r258 = DYCallSDK(CGRectGetMinX, r255);
    r259 = DYCallSDK(CGRectGetMaxX, r258);
    if (!0x5c0000) goto label_0x06e6f4;
    r260 = DYCallSDK(CGRectGetMinX, r259);
    goto label_0x06e6f8;

label_0x06e6f4: ;

label_0x06e6f8: ;
    if (!(r155 & 1)) goto label_0x06e708;
    goto label_0x06e71c;
    r261 = DYCallSDK(CGRectGetMaxX);

label_0x06e71c: ;
    if (!(v8 & 1)) goto label_0x06e73c;
    if (!0) goto label_0x06e774;
    r262 = DYCallSDK(CGRectGetMaxX);
    if (r253) goto label_0x06e780;
    goto label_0x06e78c;

label_0x06e73c: ;
    if (!r253) goto label_0x06e7bc;
    r263 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x1f8);
    goto label_0x06e7bc;

label_0x06e774: ;
    r264 = DYCallSDK(CGRectGetMinX);
    if (!r253) goto label_0x06e78c;

label_0x06e780: ;
    if (d1 <= 0.5) goto label_0x06e7bc;
    r265 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x220);
    if ((0 + 1) < r251) goto label_0x06e64c;
    r266 = DYMsg(r253, @selector(countByEnumeratingWithState:objects:count:), &local_0x250, &local_0x3c0, 16);
    if (r266) goto label_0x06e648;

label_0x06e7f4: ;
    r267 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x170);
    goto label_0x06e9d0;

label_0x06e89c: ;
    goto label_0x06ec94;
    r268 = DYCallSDK(CGRectIsEmpty);
    if ((((d0 >= 26) ? r268 : (0 + 1)) & 1)) goto label_0x06d62c;
    goto label_0x06d63c;

label_0x06e8e8: ;
    goto label_0x06ec90;
    r269 = DYMsg(r266, @selector(bounds));
    r270 = DYMsg(0, @selector(bounds));
    if (!((d8 ls (d2 + 36)) & 1)) goto label_0x06d3fc;
    goto label_0x06d410;

label_0x06e928: ;

label_0x06e92c: ;
    r271 = DYMsg(self, @selector(noteTelegramRowAtIndexPath:sender:timestamp:groupStart:groupEnd:normal:table:), 0, @"", 0, 0, 0, 0x88b000, v8);

label_0x06e95c: ;
    if (!1) goto label_0x06e970;
    r272 = DYCallSDK(CGRectIsEmpty);
    if (!(r272 & 1)) goto label_0x06e994;
    r273 = hook_or_fn_0x1f9f9c(polishMessageCell, 0, 0, 1);
    goto label_0x06e9d0;
    r274 = DYMsg(r273, @selector(convertRect:toView:), polishMessageCell, 1);
    r275 = DYMsg(self, @selector(effectiveLightBackdrop));
    r276 = hook_or_fn_0x1f9f9c(polishMessageCell, 1, r275, 0);
    if (r42 == 2) goto label_0x06f17c;
    goto label_0x06f190;
    r277 = DYMsg(0, @selector(row));

label_0x06e9f4: ;
    r278 = DYMsg(0, @selector(section));
    r279 = DYMsg(0, @selector(row));
    r280 = DYMsg(g_data_0x88bb88, @selector(stringWithFormat:), @"%ld:%ld");
    r281 = DYMsg(self, @selector(telegramRowInfo));
    r282 = DYMsg(r281, @selector(objectForKeyedSubscript:), r280);
    if (!r282) goto label_0x06eaf4;

label_0x06ea50: ;
    r283 = DYMsg(r282, @selector(objectForKeyedSubscript:), @"ts");
    r284 = DYMsg(r283, @selector(doubleValue));
    r285 = DYMsg(r282, @selector(objectForKeyedSubscript:), @"normal");
    r286 = DYMsg(r285, @selector(isEqual:), kCFBooleanFalse);
    if (!(r286 & 1)) goto label_0x06eaa4;
    goto label_0x06ec84;
    r287 = DYMsg(r282, @selector(objectForKeyedSubscript:), @"sender");
    r288 = DYMsg(r287, @selector(isEqualToString:), ((r153 == 0) ? DYVal(@"__peer__" ) : DYVal(r153)));
    if (!r288) goto label_0x06ebdc;
    if (d0 <= 0.0) goto label_0x06ec80;
    if (d10 <= 0.0) goto label_0x06ec80;
    goto label_0x06ebe0;

label_0x06eaf4: ;
    r289 = DYMsg(0, @selector(row));
    r290 = DYMsg(0, @selector(section));
    r291 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForRow:inSection:), (r289 + 1), r290);
    r292 = DYMsg((r232 == 1), @selector(cellForRowAtIndexPath:), r291);
    if (!r292) goto label_0x06ebe8;
    r293 = DYCallSDK(objc_getAssociatedObject, r292, g_data_0x88b268, r291, r290);
    if (r293) goto label_0x06ea50;
    goto label_0x06ebf0;

label_0x06eb6c: ;
    r294 = DYMsg(0, @selector(row));
    r295 = DYMsg(0, @selector(section));
    r296 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForRow:inSection:), (r294 - 1), r295);
    r297 = DYMsg((r232 == 1), @selector(cellForRowAtIndexPath:), r296);
    if (!r297) goto label_0x06f26c;
    r298 = DYCallSDK(objc_getAssociatedObject, r297, g_data_0x88b268, r296, r295);
    if (r298) goto label_0x06dc24;
    goto label_0x06dcc4;

label_0x06ebdc: ;

label_0x06ebe0: ;
    goto label_0x06ec80;

label_0x06ebf0: ;
    r299 = DYMsg(0, @selector(row));
    r300 = DYMsg(0, @selector(section));
    r301 = DYMsg((r232 == 1), @selector(numberOfRowsInSection:), r300);
    if ((r299 + 1) >= r301) goto label_0x06f260;
    r302 = DYMsg(0, @selector(section));
    r303 = DYMsg(0, @selector(row));
    r304 = DYMsg(g_data_0x88bb88, @selector(stringWithFormat:), @"%ld:%ld");
    r305 = DYMsg(self, @selector(telegramRowInfo));
    r306 = DYMsg(r305, @selector(objectForKeyedSubscript:), r304);
    r307 = DYMsg(r306, @selector(objectForKeyedSubscript:), @"groupEnd");
    r308 = DYMsg(r307, @selector(boolValue));

label_0x06ec90: ;

label_0x06ec94: ;
    r309 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r310 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x3a8, &local_0x390, 3);
    r311 = DYCallSDK(objc_setAssociatedObject, polishMessageCell, g_data_0x88b268, r310, 1);
    r312 = DYMsg(self, @selector(noteTelegramRowAtIndexPath:sender:timestamp:groupStart:groupEnd:normal:table:), 0, ((r153 == 0) ? DYVal(@"__peer__" ) : DYVal(r153)), 3, r308, 1, (r232 == 1), (v8[0] == -1));
    r313 = DYMsg(r1, @selector(telegramMessageSpacing));
    r314 = DYMsg(r1, @selector(telegramAvatarAlign));
    if (r314 != 1) goto label_0x06ed78;
    if (((v8[0] == -1) & 1)) goto label_0x06ed98;
    goto label_0x06edb0;

label_0x06ed78: ;
    r315 = DYMsg(r1, @selector(telegramAvatarAlign));
    if (!((r315 == 2) & 1)) goto label_0x06edb0;

label_0x06ed98: ;
    r316 = DYMsg(r1, @selector(telegramGroupHeaderEnabled));
    if (!r316) goto label_0x06edb0;
    r317 = DYMsg(r1, @selector(telegramGroupSpacing));

label_0x06edb0: ;
    r318 = DYCallSDK(CGRectIsEmpty);
    if (!r318) goto label_0x06edd0;
    r319 = hook_or_fn_0x070618(polishMessageCell);
    r320 = DYCallSDK(CGRectIsEmpty, r319);
    if ((r320 & 1)) goto label_0x06eef4;
    r321 = DYMsg(r1, @selector(telegramBubbleMargin));
    if (!1) goto label_0x06ee08;
    r322 = DYCallSDK(CGRectGetMaxX, r321);
    goto label_0x06ee10;

label_0x06ee08: ;
    r323 = DYCallSDK(CGRectGetMinX);
    r324 = DYCallSDK(CGRectGetMaxX, r323);
    r325 = DYCallSDK(CGRectGetMinX, r324);
    r326 = DYMsg(r325, @selector(bounds));
    if ((d0 + -2) <= 0.5) goto label_0x06eef0;
    r327 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x118);
    goto label_0x06eef4;

label_0x06eef0: ;

label_0x06eef4: ;
    r328 = DYCallSDK(objc_getAssociatedObject, polishMessageCell, g_data_0x88b220);
    if (!r328) goto label_0x06ef40;
    r329 = DYMsg(r328, @selector(superview));
    if (((r329 == polishMessageCell) & 1)) goto label_0x06ef68;
    r330 = DYMsg(polishMessageCell, @selector(addSubview:), r328);
    goto label_0x06ef68;

label_0x06ef40: ;
    r331 = DYMsg(DYMsg(objc_getClass("TKKSChatTelegramCellDecorView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r332 = DYMsg((r329 == polishMessageCell), @selector(addSubview:), r331);
    r333 = DYCallSDK(objc_setAssociatedObject, (r329 == polishMessageCell), g_data_0x88b220, r331, 1);
    r334 = DYMsg(r331, @selector(setHidden:), 0);
    r335 = hook_or_fn_0x0706e4(r334, 6, 0, 1);
    if (!r335) goto label_0x06efa4;
    r336 = hook_or_fn_0x070810(r335, 4, 0, 1);
    goto label_0x06efa8;

label_0x06efa8: ;
    if (((0 != 0) & 1)) goto label_0x06efd0;
    r337 = DYMsg(self, @selector(cachedPeerAvatarImage));

label_0x06efd0: ;
    r338 = DYMsg((0 + 1)[0xf60], @selector(safeObjectFrom:selectors:), r17, @[@"fromUser"]);
    r339 = DYMsg((0 + 1)[0xf60], @selector(safeObjectFrom:selectors:), r19, @[@"avatarThumb", @"avatarMedium", @"avatarURLModel", @"avatarURL"]);
    r340 = hook_or_fn_0x0708f8(r339, r19, @[@"avatarThumb", @"avatarMedium", @"avatarURLModel", @"avatarURL"]);
    if (!r340) goto label_0x06f030;
    goto label_0x06f068;

label_0x06f030: ;
    r341 = DYMsg((0 + 1)[0xf60], @selector(safeObjectFrom:selectors:), r338, @[@"avatarThumb", @"avatarMedium", @"avatarURLModel", @"avatarURL"]);
    r342 = hook_or_fn_0x0708f8(r341, r338, @[@"avatarThumb", @"avatarMedium", @"avatarURLModel", @"avatarURL"]);
    r343 = DYMsg(r342, @selector(length));
    if (((r343 != 0) & 1)) goto label_0x06f0a0;
    r344 = DYMsg(self, @selector(cachedPeerAvatarURL));

label_0x06f0a0: ;
    *&local_0x330 = /* weak */ r336;
    r345 = DYMsg(r331, @selector(setOnTapAvatar:), &local_0xf0);
    r346 = DYMsg(self, @selector(effectiveLightBackdrop));
    r347 = DYMsg(r331, @selector(configureWithFromMe:groupStart:groupEnd:timestamp:avatarImage:avatarURL:bodyRect:cellWidth:lightBackdrop:), 1, v3, r308, r337, r344, r346, (v8[0] == -1), 0x7516e0, v10);
    r348 = DYMsg(polishMessageCell, @selector(bringSubviewToFront:), r331);
    r349 = DYMsg(self, @selector(effectiveLightBackdrop));
    r350 = hook_or_fn_0x1f9f9c(polishMessageCell, 1, r349, 0);

label_0x06f17c: ;
    r351 = DYMsg(r1, @selector(telegramHideNativeTime));
    if (!(r351 & 1)) goto label_0x06f190;
    goto label_0x06f198;

label_0x06f190: ;
    r352 = hook_or_fn_0x1f988c();
    r353 = DYMsg(self, @selector(applyNativeTimePillHiddenIn:container:cellWidth:hide:depth:), v2, v2, r352, 7, v6);
    r354 = DYMsg(self, @selector(applyNativeTimeHeadersHidden));
    if (!1) goto label_0x06f1cc;
    r355 = hook_or_fn_0x070a9c(r354, 6, v2);
    if (!(r355 & 1)) goto label_0x06f1d8;
    goto label_0x06f204;

label_0x06f1cc: ;
    if ((0 & 1)) goto label_0x06f204;
    if (r42 == 2) goto label_0x06f204;
    r356 = DYMsg(self, @selector(effectiveLightBackdrop));
    r357 = DYMsg(self, @selector(styleBubblesAndTextIn:isFromMe:isLight:cellWidth:isMediaCell:bubbleTone:depth:), v2, 1, r356, 0, 0, 7, r42);
    r358 = hook_or_fn_0x070bf4(&local_0x340, 1);
    if (stack_chk_guard != r42) goto label_0x06f290;
    return;

label_0x06f260: ;
    goto label_0x06ec8c;
    goto label_0x06dcc0;

label_0x06f278: ;
    r359 = DYCallSDK(dispatch_once, 0x88cfa8, __global_block_0x070fb0);
    goto label_0x06d9d0;

label_0x06f290: ;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f354;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;

label_0x06f354: ;
    goto label_0x06f3c4;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3c0;
    goto label_0x06f3cc;

label_0x06f3c0: ;

label_0x06f3c4: ;
    r360 = hook_or_fn_0x070bf4(&local_0x340);
    r361 = __Unwind_Resume(v0);

label_0x06cdc0: ;
label_0x06cebc: ;
label_0x06cf48: ;
label_0x06cf50: ;
label_0x06d030: ;
label_0x06d044: ;
label_0x06d0f0: ;
label_0x06d0f4: ;
label_0x06d134: ;
label_0x06d174: ;
label_0x06d198: ;
label_0x06d304: ;
label_0x06d3f4: ;
label_0x06d558: ;
label_0x06d55c: ;
label_0x06d588: ;
label_0x06d604: ;
label_0x06d6fc: ;
label_0x06d748: ;
label_0x06d888: ;
label_0x06d974: ;
label_0x06da1c: ;
label_0x06dc24: ;
label_0x06dcc0: ;
label_0x06dcc4: ;
label_0x06de6c: ;
label_0x06de98: ;
label_0x06dee8: ;
label_0x06e12c: ;
label_0x06e258: ;
label_0x06e474: ;
label_0x06e5f4: ;
label_0x06e708: ;
label_0x06e78c: ;
label_0x06e7bc: ;
label_0x06e7dc: ;
label_0x06e8a8: ;
label_0x06e8f0: ;
label_0x06e970: ;
label_0x06e994: ;
label_0x06e9d0: ;
label_0x06e9e0: ;
label_0x06eaa4: ;
label_0x06ebe8: ;
label_0x06ec80: ;
label_0x06ec84: ;
label_0x06ec8c: ;
label_0x06edd0: ;
label_0x06ee10: ;
label_0x06ef68: ;
label_0x06efa4: ;
label_0x06f068: ;
label_0x06f198: ;
label_0x06f1d8: ;
label_0x06f204: ;
label_0x06f220: ;
label_0x06f23c: ;
label_0x06f248: ;
label_0x06f26c: ;
label_0x06f3cc: ;
    return;
}

// [0x06f3d0..0x06f3e4]
- (id)baseVC {
    return self->_baseVC;
}

// [0x06f3e4..0x06f3e8]
- (void)setBaseVC:(id)baseVC {
    self->_baseVC = baseVC;
    return;
}

// [0x06f3e8..0x06f3fc]
- (id)messageListVC {
    return self->_messageListVC;
}

// [0x06f3fc..0x06f400]
- (void)setMessageListVC:(id)messageListVC {
    self->_messageListVC = messageListVC;
    return;
}

// [0x06f400..0x06f414]
- (id)inputVC {
    return self->_inputVC;
}

// [0x06f414..0x06f418]
- (void)setInputVC:(id)inputVC {
    self->_inputVC = inputVC;
    return;
}

// [0x06f418..0x06f42c]
- (id)naviBarComponent {
    return self->_naviBarComponent;
}

// [0x06f42c..0x06f430]
- (void)setNaviBarComponent:(id)naviBarComponent {
    self->_naviBarComponent = naviBarComponent;
    return;
}

// [0x06f430..0x06f444]
- (id)backComponent {
    return self->_backComponent;
}

// [0x06f444..0x06f448]
- (void)setBackComponent:(id)backComponent {
    self->_backComponent = backComponent;
    return;
}

// [0x06f448..0x06f45c]
- (id)titleNameComponent {
    return self->_titleNameComponent;
}

// [0x06f45c..0x06f460]
- (void)setTitleNameComponent:(id)titleNameComponent {
    self->_titleNameComponent = titleNameComponent;
    return;
}

// [0x06f460..0x06f474]
- (id)titleAvatarComponent {
    return self->_titleAvatarComponent;
}

// [0x06f474..0x06f478]
- (void)setTitleAvatarComponent:(id)titleAvatarComponent {
    self->_titleAvatarComponent = titleAvatarComponent;
    return;
}

// [0x06f478..0x06f48c]
- (id)voipComponent {
    return self->_voipComponent;
}

// [0x06f48c..0x06f490]
- (void)setVoipComponent:(id)voipComponent {
    self->_voipComponent = voipComponent;
    return;
}

// [0x06f490..0x06f4a4]
- (id)chatDetailComponent {
    return self->_chatDetailComponent;
}

// [0x06f4a4..0x06f4a8]
- (void)setChatDetailComponent:(id)chatDetailComponent {
    self->_chatDetailComponent = chatDetailComponent;
    return;
}

// [0x06f4a8..0x06f4bc]
- (id)consecutiveComponent {
    return self->_consecutiveComponent;
}

// [0x06f4bc..0x06f4c0]
- (void)setConsecutiveComponent:(id)consecutiveComponent {
    self->_consecutiveComponent = consecutiveComponent;
    return;
}

// [0x06f4c0..0x06f4d4]
- (id)nativeStreakFlameView {
    return self->_nativeStreakFlameView;
}

// [0x06f4d4..0x06f4d8]
- (void)setNativeStreakFlameView:(id)nativeStreakFlameView {
    self->_nativeStreakFlameView = nativeStreakFlameView;
    return;
}

// [0x06f4d8..0x06f4ec]
- (id)bgComponent {
    return self->_bgComponent;
}

// [0x06f4ec..0x06f4f0]
- (void)setBgComponent:(id)bgComponent {
    self->_bgComponent = bgComponent;
    return;
}

// [0x06f4f0..0x06f504]
- (id)inputBgComponent {
    return self->_inputBgComponent;
}

// [0x06f504..0x06f508]
- (void)setInputBgComponent:(id)inputBgComponent {
    self->_inputBgComponent = inputBgComponent;
    return;
}

// [0x06f508..0x06f50c]
- (id)backgroundView {
    return self->_backgroundView;
}

// [0x06f50c..0x06f528]
- (void)setBackgroundView:(id)backgroundView {
    self->_backgroundView = backgroundView;
    return;
}

// [0x06f528..0x06f52c]
- (id)editorialNavBar {
    return self->_editorialNavBar;
}

// [0x06f52c..0x06f548]
- (void)setEditorialNavBar:(id)editorialNavBar {
    self->_editorialNavBar = editorialNavBar;
    return;
}

// [0x06f548..0x06f54c]
- (id)telegramOverlay {
    return self->_telegramOverlay;
}

// [0x06f54c..0x06f568]
- (void)setTelegramOverlay:(id)telegramOverlay {
    self->_telegramOverlay = telegramOverlay;
    return;
}

// [0x06f568..0x06f56c]
- (id)timelineAxisLine {
    return self->_timelineAxisLine;
}

// [0x06f56c..0x06f588]
- (void)setTimelineAxisLine:(id)timelineAxisLine {
    self->_timelineAxisLine = timelineAxisLine;
    return;
}

// [0x06f588..0x06f59c]
- (id)nativeTopTip {
    return self->_nativeTopTip;
}

// [0x06f59c..0x06f5a0]
- (void)setNativeTopTip:(id)nativeTopTip {
    self->_nativeTopTip = nativeTopTip;
    return;
}

// [0x06f5a0..0x06f5a4]
- (BOOL)movedTopTip {
    return self->_movedTopTip;
}

// [0x06f5a4..0x06f5a8]
- (void)setMovedTopTip:(BOOL)movedTopTip {
    self->_movedTopTip = movedTopTip;
    return;
}

// [0x06f5a8..0x06f5b8]
- (CGAffineTransform)nativeTopTipTransform {
    return self->_nativeTopTipTransform;
}

// [0x06f5b8..0x06f5cc]
- (void)setNativeTopTipTransform:(CGAffineTransform)nativeTopTipTransform {
    self->_nativeTopTipTransform = nativeTopTipTransform;
    return;
}

// [0x06f5cc..0x06f5dc]
- (CGAffineTransform)appliedTopTipTransform {
    return self->_appliedTopTipTransform;
}

// [0x06f5dc..0x06f5f0]
- (void)setAppliedTopTipTransform:(CGAffineTransform)appliedTopTipTransform {
    self->_appliedTopTipTransform = appliedTopTipTransform;
    return;
}

// [0x06f5f0..0x06f5f4]
- (id)nativePageBackgrounds {
    return self->_nativePageBackgrounds;
}

// [0x06f5f4..0x06f610]
- (void)setNativePageBackgrounds:(id)nativePageBackgrounds {
    self->_nativePageBackgrounds = nativePageBackgrounds;
    return;
}

// [0x06f610..0x06f614]
- (id)nativePageClipping {
    return self->_nativePageClipping;
}

// [0x06f614..0x06f630]
- (void)setNativePageClipping:(id)nativePageClipping {
    self->_nativePageClipping = nativePageClipping;
    return;
}

// [0x06f630..0x06f634]
- (id)nativePageFrames {
    return self->_nativePageFrames;
}

// [0x06f634..0x06f650]
- (void)setNativePageFrames:(id)nativePageFrames {
    self->_nativePageFrames = nativePageFrames;
    return;
}

// [0x06f650..0x06f654]
- (id)appliedPageFrames {
    return self->_appliedPageFrames;
}

// [0x06f654..0x06f670]
- (void)setAppliedPageFrames:(id)appliedPageFrames {
    self->_appliedPageFrames = appliedPageFrames;
    return;
}

// [0x06f670..0x06f674]
- (id)nativePageHidden {
    return self->_nativePageHidden;
}

// [0x06f674..0x06f690]
- (void)setNativePageHidden:(id)nativePageHidden {
    self->_nativePageHidden = nativePageHidden;
    return;
}

// [0x06f690..0x06f694]
- (id)maskedPageChrome {
    return self->_maskedPageChrome;
}

// [0x06f694..0x06f6b0]
- (void)setMaskedPageChrome:(id)maskedPageChrome {
    self->_maskedPageChrome = maskedPageChrome;
    return;
}

// [0x06f6b0..0x06f6b4]
- (id)topFadeView {
    return self->_topFadeView;
}

// [0x06f6b4..0x06f6d0]
- (void)setTopFadeView:(id)topFadeView {
    self->_topFadeView = topFadeView;
    return;
}

// [0x06f6d0..0x06f6d4]
- (id)topFadeGradient {
    return self->_topFadeGradient;
}

// [0x06f6d4..0x06f6f0]
- (void)setTopFadeGradient:(id)topFadeGradient {
    self->_topFadeGradient = topFadeGradient;
    return;
}

// [0x06f6f0..0x06f6f4]
- (id)topFeatherMist {
    return self->_topFeatherMist;
}

// [0x06f6f4..0x06f710]
- (void)setTopFeatherMist:(id)topFeatherMist {
    self->_topFeatherMist = topFeatherMist;
    return;
}

// [0x06f710..0x06f714]
- (id)bottomFeatherMist {
    return self->_bottomFeatherMist;
}

// [0x06f714..0x06f730]
- (void)setBottomFeatherMist:(id)bottomFeatherMist {
    self->_bottomFeatherMist = bottomFeatherMist;
    return;
}

// [0x06f730..0x06f734]
- (BOOL)hasNativeSingleChatBg {
    return self->_hasNativeSingleChatBg;
}

// [0x06f734..0x06f738]
- (void)setHasNativeSingleChatBg:(BOOL)hasNativeSingleChatBg {
    self->_hasNativeSingleChatBg = hasNativeSingleChatBg;
    return;
}

// [0x06f738..0x06f73c]
- (BOOL)effectiveLightBackdrop {
    return self->_effectiveLightBackdrop;
}

// [0x06f73c..0x06f740]
- (void)setEffectiveLightBackdrop:(BOOL)effectiveLightBackdrop {
    self->_effectiveLightBackdrop = effectiveLightBackdrop;
    return;
}

// [0x06f740..0x06f744]
- (double)effectiveLuminance {
    return self->_effectiveLuminance;
}

// [0x06f744..0x06f748]
- (void)setEffectiveLuminance:(double)effectiveLuminance {
    self->_effectiveLuminance = effectiveLuminance;
    return;
}

// [0x06f748..0x06f75c]
- (id)groupTabsBar {
    return self->_groupTabsBar;
}

// [0x06f75c..0x06f760]
- (void)setGroupTabsBar:(id)groupTabsBar {
    self->_groupTabsBar = groupTabsBar;
    return;
}

// [0x06f760..0x06f764]
- (BOOL)isMultiselectMode {
    return self->_isMultiselectMode;
}

// [0x06f764..0x06f768]
- (void)setIsMultiselectMode:(BOOL)isMultiselectMode {
    self->_isMultiselectMode = isMultiselectMode;
    return;
}

// [0x06f768..0x06f76c]
- (BOOL)isGroupChat {
    return self->_isGroupChat;
}

// [0x06f76c..0x06f770]
- (void)setIsGroupChat:(BOOL)isGroupChat {
    self->_isGroupChat = isGroupChat;
    return;
}

// [0x06f770..0x06f774]
- (id)cachedPeerTitle {
    return self->_cachedPeerTitle;
}

// [0x06f774..0x06f778]
- (void)setCachedPeerTitle:(id)cachedPeerTitle {
    self->_cachedPeerTitle = cachedPeerTitle;
    return;
}

// [0x06f778..0x06f77c]
- (id)cachedPeerAvatarImage {
    return self->_cachedPeerAvatarImage;
}

// [0x06f77c..0x06f798]
- (void)setCachedPeerAvatarImage:(id)cachedPeerAvatarImage {
    self->_cachedPeerAvatarImage = cachedPeerAvatarImage;
    return;
}

// [0x06f798..0x06f79c]
- (id)cachedPeerAvatarURL {
    return self->_cachedPeerAvatarURL;
}

// [0x06f79c..0x06f7a4]
- (void)setCachedPeerAvatarURL:(id)cachedPeerAvatarURL {
    self->_cachedPeerAvatarURL = cachedPeerAvatarURL;
    return;
}

// [0x06f7a4..0x06f7a8]
- (BOOL)isKeyboardVisible {
    return self->_isKeyboardVisible;
}

// [0x06f7a8..0x06f7ac]
- (void)setIsKeyboardVisible:(BOOL)isKeyboardVisible {
    self->_isKeyboardVisible = isKeyboardVisible;
    return;
}

// [0x06f7ac..0x06f7b0]
- (BOOL)keyboardTransitioning {
    return self->_keyboardTransitioning;
}

// [0x06f7b0..0x06f7b4]
- (void)setKeyboardTransitioning:(BOOL)keyboardTransitioning {
    self->_keyboardTransitioning = keyboardTransitioning;
    return;
}

// [0x06f7b4..0x06f7b8]
- (BOOL)keyboardHiding {
    return self->_keyboardHiding;
}

// [0x06f7b8..0x06f7bc]
- (void)setKeyboardHiding:(BOOL)keyboardHiding {
    self->_keyboardHiding = keyboardHiding;
    return;
}

// [0x06f7bc..0x06f7c0]
- (BOOL)applyingFoldedKeyboardLayout {
    return self->_applyingFoldedKeyboardLayout;
}

// [0x06f7c0..0x06f7c4]
- (void)setApplyingFoldedKeyboardLayout:(BOOL)applyingFoldedKeyboardLayout {
    self->_applyingFoldedKeyboardLayout = applyingFoldedKeyboardLayout;
    return;
}

// [0x06f7c4..0x06f7c8]
- (BOOL)nativeTailAfterKeyboard {
    return self->_nativeTailAfterKeyboard;
}

// [0x06f7c8..0x06f7cc]
- (void)setNativeTailAfterKeyboard:(BOOL)nativeTailAfterKeyboard {
    self->_nativeTailAfterKeyboard = nativeTailAfterKeyboard;
    return;
}

// [0x06f7cc..0x06f7e4]
- (id)keyboardFoldedTable {
    return self->_keyboardFoldedTable;
}

// [0x06f7e4..0x06f7f0]
- (void)setKeyboardFoldedTable:(id)keyboardFoldedTable {
    self->_keyboardFoldedTable = keyboardFoldedTable;
    return;
}

// [0x06f7f0..0x06f7fc]
- (CGSize)keyboardFoldedRootSize {
    return self->_keyboardFoldedRootSize;
}

// [0x06f7fc..0x06f808]
- (void)setKeyboardFoldedRootSize:(CGSize)keyboardFoldedRootSize {
    self->_keyboardFoldedRootSize = keyboardFoldedRootSize;
    return;
}

// [0x06f808..0x06f80c]
- (double)keyboardFoldedDockTop {
    return self->_keyboardFoldedDockTop;
}

// [0x06f80c..0x06f810]
- (void)setKeyboardFoldedDockTop:(double)keyboardFoldedDockTop {
    self->_keyboardFoldedDockTop = keyboardFoldedDockTop;
    return;
}

// [0x06f810..0x06f818]
- (double)keyboardOpenListHeight {
    return self->_keyboardOpenListHeight;
}

// [0x06f818..0x06f820]
- (void)setKeyboardOpenListHeight:(double)keyboardOpenListHeight {
    self->_keyboardOpenListHeight = keyboardOpenListHeight;
    return;
}

// [0x06f820..0x06f824]
- (double)keyboardHideTravel {
    return self->_keyboardHideTravel;
}

// [0x06f824..0x06f828]
- (void)setKeyboardHideTravel:(double)keyboardHideTravel {
    self->_keyboardHideTravel = keyboardHideTravel;
    return;
}

// [0x06f828..0x06f830]
- (double)keyboardHideDeadline {
    return self->_keyboardHideDeadline;
}

// [0x06f830..0x06f838]
- (void)setKeyboardHideDeadline:(double)keyboardHideDeadline {
    self->_keyboardHideDeadline = keyboardHideDeadline;
    return;
}

// [0x06f838..0x06f83c]
- (NSUInteger)keyboardHideCurve {
    return self->_keyboardHideCurve;
}

// [0x06f83c..0x06f844]
- (void)setKeyboardHideCurve:(NSUInteger)keyboardHideCurve {
    self->_keyboardHideCurve = keyboardHideCurve;
    return;
}

// [0x06f844..0x06f848]
- (BOOL)checkedKeyboardTail {
    return self->_checkedKeyboardTail;
}

// [0x06f848..0x06f84c]
- (void)setCheckedKeyboardTail:(BOOL)checkedKeyboardTail {
    self->_checkedKeyboardTail = checkedKeyboardTail;
    return;
}

// [0x06f84c..0x06f850]
- (BOOL)restoreKeyboardTail {
    return self->_restoreKeyboardTail;
}

// [0x06f850..0x06f854]
- (void)setRestoreKeyboardTail:(BOOL)restoreKeyboardTail {
    self->_restoreKeyboardTail = restoreKeyboardTail;
    return;
}

// [0x06f854..0x06f86c]
- (id)keyboardTailTable {
    return self->_keyboardTailTable;
}

// [0x06f86c..0x06f878]
- (void)setKeyboardTailTable:(id)keyboardTailTable {
    self->_keyboardTailTable = keyboardTailTable;
    return;
}

// [0x06f878..0x06f890]
- (id)outgoingTailTable {
    return self->_outgoingTailTable;
}

// [0x06f890..0x06f89c]
- (void)setOutgoingTailTable:(id)outgoingTailTable {
    self->_outgoingTailTable = outgoingTailTable;
    return;
}

// [0x06f89c..0x06f8a4]
- (double)outgoingTailDeadline {
    return self->_outgoingTailDeadline;
}

// [0x06f8a4..0x06f8ac]
- (void)setOutgoingTailDeadline:(double)outgoingTailDeadline {
    self->_outgoingTailDeadline = outgoingTailDeadline;
    return;
}

// [0x06f8ac..0x06f8b0]
- (BOOL)reconcilingOutgoingTail {
    return self->_reconcilingOutgoingTail;
}

// [0x06f8b0..0x06f8b4]
- (void)setReconcilingOutgoingTail:(BOOL)reconcilingOutgoingTail {
    self->_reconcilingOutgoingTail = reconcilingOutgoingTail;
    return;
}

// [0x06f8b4..0x06f8bc]
- (id /* block */)deferredOutgoingScroll {
    return self->_deferredOutgoingScroll;
}

// [0x06f8bc..0x06f8c4]
- (void)setDeferredOutgoingScroll:(id /* block */)deferredOutgoingScroll {
    self->_deferredOutgoingScroll = deferredOutgoingScroll;
    return;
}

// [0x06f8c4..0x06f8c8]
- (BOOL)didLogDockDiag {
    return self->_didLogDockDiag;
}

// [0x06f8c8..0x06f8cc]
- (void)setDidLogDockDiag:(BOOL)didLogDockDiag {
    self->_didLogDockDiag = didLogDockDiag;
    return;
}

// [0x06f8cc..0x06f8d0]
- (BOOL)didLogDockPair {
    return self->_didLogDockPair;
}

// [0x06f8d0..0x06f8d4]
- (void)setDidLogDockPair:(BOOL)didLogDockPair {
    self->_didLogDockPair = didLogDockPair;
    return;
}

// [0x06f8d4..0x06f8dc]
- (double)nativeNavTopOffset {
    return self->_nativeNavTopOffset;
}

// [0x06f8dc..0x06f8e4]
- (void)setNativeNavTopOffset:(double)nativeNavTopOffset {
    self->_nativeNavTopOffset = nativeNavTopOffset;
    return;
}

// [0x06f8e4..0x06f8ec]
- (double)nativeTableBottomGap {
    return self->_nativeTableBottomGap;
}

// [0x06f8ec..0x06f8f4]
- (void)setNativeTableBottomGap:(double)nativeTableBottomGap {
    self->_nativeTableBottomGap = nativeTableBottomGap;
    return;
}

// [0x06f8f4..0x06f8fc]
- (double)appliedExtraTableTop {
    return self->_appliedExtraTableTop;
}

// [0x06f8fc..0x06f904]
- (void)setAppliedExtraTableTop:(double)appliedExtraTableTop {
    self->_appliedExtraTableTop = appliedExtraTableTop;
    return;
}

// [0x06f904..0x06f90c]
- (double)appliedExtraTableBottom {
    return self->_appliedExtraTableBottom;
}

// [0x06f90c..0x06f914]
- (void)setAppliedExtraTableBottom:(double)appliedExtraTableBottom {
    self->_appliedExtraTableBottom = appliedExtraTableBottom;
    return;
}

// [0x06f914..0x06f918]
- (BOOL)syncScheduled {
    return self->_syncScheduled;
}

// [0x06f918..0x06f91c]
- (void)setSyncScheduled:(BOOL)syncScheduled {
    self->_syncScheduled = syncScheduled;
    return;
}

// [0x06f91c..0x06f920]
- (id)telegramRowInfo {
    return self->_telegramRowInfo;
}

// [0x06f920..0x06f940]
- (void)setTelegramRowInfo:(id)telegramRowInfo {
    *(self + 0x198) = telegramRowInfo;
    return;
}

// [0x06f940..0x06f948]
- (BOOL)telegramHeightRefreshScheduled {
    return self->_telegramHeightRefreshScheduled;
}

// [0x06f948..0x06f950]
- (void)setTelegramHeightRefreshScheduled:(BOOL)telegramHeightRefreshScheduled {
    self->_telegramHeightRefreshScheduled = telegramHeightRefreshScheduled;
    return;
}

// [0x06f950..0x06f958]
- (BOOL)polishingInputBar {
    return self->_polishingInputBar;
}

// [0x06f958..0x06f960]
- (void)setPolishingInputBar:(BOOL)polishingInputBar {
    self->_polishingInputBar = polishingInputBar;
    return;
}

// [0x06f960..0x06f968]
- (BOOL)didShowChat {
    return self->_didShowChat;
}

// [0x06f968..0x06f970]
- (void)setDidShowChat:(BOOL)didShowChat {
    self->_didShowChat = didShowChat;
    return;
}

// [0x06f970..0x06f988]
- (id)quickActionBar {
    return self->_quickActionBar;
}

// [0x06f988..0x06f98c]
- (void)setQuickActionBar:(id)quickActionBar {
    self->_quickActionBar = quickActionBar;
    return;
}

// [0x06f98c..0x06f994]
- (BOOL)quickActionBarSuppressed {
    return self->_quickActionBarSuppressed;
}

// [0x06f994..0x06f99c]
- (void)setQuickActionBarSuppressed:(BOOL)quickActionBarSuppressed {
    self->_quickActionBarSuppressed = quickActionBarSuppressed;
    return;
}

// [0x06f99c..0x06f9a0]
- (NSUInteger)callMenuGeneration {
    return self->_callMenuGeneration;
}

// [0x06f9a0..0x06f9a8]
- (void)setCallMenuGeneration:(NSUInteger)callMenuGeneration {
    self->_callMenuGeneration = callMenuGeneration;
    return;
}

// [0x06f9a8..0x06f9bc]
- (CGRect)lastNotifiedInputFrame {
    return self->_lastNotifiedInputFrame;
}

// [0x06f9bc..0x06f9d0]
- (void)setLastNotifiedInputFrame:(CGRect)lastNotifiedInputFrame {
    self->_lastNotifiedInputFrame = lastNotifiedInputFrame;
    return;
}

// [0x06f9d0..0x06f9d8]
- (BOOL)hasNotifiedInputFrame {
    return self->_hasNotifiedInputFrame;
}

// [0x06f9d8..0x06f9e0]
- (void)setHasNotifiedInputFrame:(BOOL)hasNotifiedInputFrame {
    self->_hasNotifiedInputFrame = hasNotifiedInputFrame;
    return;
}

// [0x06f9e0..0x06f9e4]
- (id)callListGuardToken {
    return self->_callListGuardToken;
}

// [0x06f9e4..0x06fa04]
- (void)setCallListGuardToken:(id)callListGuardToken {
    *(self + 0x1b0) = callListGuardToken;
    return;
}

// [0x06fa04..0x06fa08]
- (id /* block */)callListAnchor {
    return self->_callListAnchor;
}

// [0x06fa08..0x06fa10]
- (void)setCallListAnchor:(id /* block */)callListAnchor {
    self->_callListAnchor = callListAnchor;
    return;
}

// [0x06fa10..0x06fa24]
- (CGRect)guardedCallListFrame {
    return self->_guardedCallListFrame;
}

// [0x06fa24..0x06fa38]
- (void)setGuardedCallListFrame:(CGRect)guardedCallListFrame {
    self->_guardedCallListFrame = guardedCallListFrame;
    return;
}

// [0x06fa38..0x06fa44]
- (CGSize)guardedCallRootSize {
    return self->_guardedCallRootSize;
}

// [0x06fa44..0x06fa50]
- (void)setGuardedCallRootSize:(CGSize)guardedCallRootSize {
    self->_guardedCallRootSize = guardedCallRootSize;
    return;
}

// [0x06fa50..0x06fa58]
- (id)popRecoveryToken {
    return self->_popRecoveryToken;
}

// [0x06fa58..0x06fa78]
- (void)setPopRecoveryToken:(id)popRecoveryToken {
    *(self + 0x1c0) = popRecoveryToken;
    return;
}

// [0x06fa78..0x06fa80]
- (NSUInteger)popGeneration {
    return self->_popGeneration;
}

// [0x06fa80..0x06fa88]
- (void)setPopGeneration:(NSUInteger)popGeneration {
    self->_popGeneration = popGeneration;
    return;
}

// [0x06fa88..0x06faa0]
- (id)customPopContext {
    return self->_customPopContext;
}

// [0x06faa0..0x06faac]
- (void)setCustomPopContext:(id)customPopContext {
    self->_customPopContext = customPopContext;
    return;
}

// [0x06faac..0x06fac4]
- (id)popGesture {
    return self->_popGesture;
}

// [0x06fac4..0x06fad0]
- (void)setPopGesture:(id)popGesture {
    self->_popGesture = popGesture;
    return;
}

// [0x06fad0..0x06fad8]
- (BOOL)observingUIKitPop {
    return self->_observingUIKitPop;
}

// [0x06fad8..0x06fae0]
- (void)setObservingUIKitPop:(BOOL)observingUIKitPop {
    self->_observingUIKitPop = observingUIKitPop;
    return;
}

// [0x06fae0..0x06faf8]
- (id)prePopInputView {
    return self->_prePopInputView;
}

// [0x06faf8..0x06fb04]
- (void)setPrePopInputView:(id)prePopInputView {
    self->_prePopInputView = prePopInputView;
    return;
}

// [0x06fb04..0x06fb1c]
- (id)prePopBarView {
    return self->_prePopBarView;
}

// [0x06fb1c..0x06fb28]
- (void)setPrePopBarView:(id)prePopBarView {
    self->_prePopBarView = prePopBarView;
    return;
}

// [0x06fb28..0x06fb2c]
- (CGRect)prePopInputRect {
    return self->_prePopInputRect;
}

// [0x06fb2c..0x06fb30]
- (void)setPrePopInputRect:(CGRect)prePopInputRect {
    self->_prePopInputRect = prePopInputRect;
    return;
}

// [0x06fb30..0x06fb34]
- (CGRect)prePopBarRect {
    return self->_prePopBarRect;
}

// [0x06fb34..0x06fb38]
- (void)setPrePopBarRect:(CGRect)prePopBarRect {
    self->_prePopBarRect = prePopBarRect;
    return;
}

// [0x06fb38..0x06fb4c]
- (CGRect)prePopChatBounds {
    return self->_prePopChatBounds;
}

// [0x06fb4c..0x06fb60]
- (void)setPrePopChatBounds:(CGRect)prePopChatBounds {
    self->_prePopChatBounds = prePopChatBounds;
    return;
}

// [0x06fb60..0x06fb68]
- (NSInteger)prePopInputType {
    return self->_prePopInputType;
}

// [0x06fb68..0x06fb70]
- (void)setPrePopInputType:(NSInteger)prePopInputType {
    self->_prePopInputType = prePopInputType;
    return;
}

// [0x06fb70..0x06fb78]
- (id /* block */)prePopListPosition {
    return self->_prePopListPosition;
}

// [0x06fb78..0x06fb80]
- (void)setPrePopListPosition:(id /* block */)prePopListPosition {
    self->_prePopListPosition = prePopListPosition;
    return;
}


@end
