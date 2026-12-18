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
    r1 = [NSNull null];

label_0x058d58: ;
    r2 = [arg0[0x28] anchoredVoice];
    if (r2) goto label_0x058d8c;
    r3 = [NSNull null];

label_0x058d8c: ;
    r4 = [arg0[0x28] anchoredTrailingTool];
    if (r4) goto label_0x058dbc;
    r5 = [NSNull null];

label_0x058dbc: ;
    r6 = [NSArray arrayWithObjects:&local_0x88 count:3];
    if (r4) goto label_0x058de4;
    if (r2) goto label_0x058df0;
    if (arg0[0x20]) goto label_0x058dfc;

label_0x058dfc: ;
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x40 objects:&local_0xa0 count:16];
    if (!r7) goto label_0x0590d8;

label_0x058e1c: ;
    if ((*v8) == (*v8)) goto label_0x058e2c;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x058e2c: ;
    r9 = [NSNull null];
    if (v8[0] == r9) goto label_0x0590bc;
    r10 = [v8[0] superview];
    if (!r10) goto label_0x0590bc;
    r11 = [v8[0] isHidden];
    if ((r11 & 1)) goto label_0x0590c0;
    r12 = hook_or_fn_0x058bd0(v8[0]);
    r13 = [((r12 == 0) ? v8[0] : r12) bounds];
    r14 = [((r12 == 0) ? v8[0] : r12) convertRect:arg0[0x30] toView:v3];
    r15 = DY_SDK_CALL(CGRectIsEmpty, r14, arg0[0x30]);
    if ((r15 & 1)) goto label_0x0590bc;
    r16 = DY_SDK_CALL(CGRectGetMidX, r15, arg0[0x30]);
    r17 = DY_SDK_CALL(CGRectGetMidY, r16, arg0[0x30]);
    if (!arg0[0x20]) goto label_0x058ef0;
    r18 = [arg0[0x20] isHidden];
    if ((r18 & 1)) goto label_0x058ef0;
    r19 = [arg0[0x28] toolSpacing];

label_0x058ef0: ;
    r20 = [arg0[0x28] anchoredTrailingTool];
    r21 = [arg0[0x28] rightOrbGlass];
    r22 = [(id)r21 frame];
    if (v8[0] == r20) goto label_0x058f80;
    r23 = [arg0[0x28] toolCapsule];
    if (d8 != 0.0) goto label_0x058f90;
    r24 = DY_SDK_CALL(CGRectGetMaxX, r23);
    goto label_0x058f94;
    r25 = DY_SDK_CALL(CGRectGetMidX, r24);
    goto label_0x058f94;

label_0x058f90: ;
    r26 = DY_SDK_CALL(CGRectGetMidY);
    if (d0 <= d1) goto label_0x058fc0;
    if (d0 <= d1) goto label_0x058fc0;
    goto label_0x0590bc;

label_0x058fc0: ;
    r27 = [v8[0] superview];
    r28 = [arg0[0x30] convertPoint:r27 toView:v3];
    r29 = [v8[0] superview];
    r30 = [arg0[0x30] convertPoint:r29 toView:v3];
    if (!v8[0]) goto label_0x05902c;
    r31 = [v8[0] transform];
    goto label_0x059040;

label_0x05902c: ;

label_0x059040: ;
    r32 = [arg0[0x28] nudgeButton:v8[0] dx:v3 dy:v4 maxHorizontalShift:v5];
    r33 = [v8[0] layer];
    r34 = [(id)r33 removeAnimationForKey:@"position"];
    r35 = [v8[0] layer];
    r36 = [(id)r35 removeAnimationForKey:@"transform"];
    if ((0 + 1) < r7) goto label_0x058e20;
    r37 = [(id)r6 countByEnumeratingWithState:&local_0x40 objects:&local_0xa0 count:16];
    if (r37) goto label_0x058e1c;
    if ((*stack_chk_guard) != 0x4060000000000000) goto label_0x0590ec;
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88a268, arg2, arg3);
    if (!r1) goto label_0x0591c4;
    r2 = [(id)arg0 layer];
    r3 = [(id)r2 mask];
    r4 = [(id)r1 appliedLayerMask];
    if (r3 == r4) goto label_0x0591c4;
    r5 = [(id)arg0 layer];
    r6 = [(id)r5 mask];
    r7 = [(id)r1 setNativeLayerMask:r6];
    r8 = [(id)r1 appliedLayerMask];
    r9 = [(id)arg0 layer];
    r10 = [(id)r9 setMask:r8];
    return arg0;

label_0x0591c4: ;
    return (DYVal)DYVal();
}

// [0x06fc8c..0x06fcc0] // Refs: TKKSConfig
DYVal hook_or_fn_0x06fc8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 chatMessageStyleEnabled];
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
    r1 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r1) goto label_0x06fec8;

label_0x06fd34: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x06fd48;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg1);
    r3 = DY_SDK_CALL(NSSelectorFromString, (*v8)[0]);
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r3);
    if (!(r4 & 1)) goto label_0x06fe14;
    r5 = [(id)arg0 methodSignatureForSelector:r3];
    if (!r5) goto label_0x06fe10;
    r6 = [(id)r5 numberOfArguments];
    if (r6 != 2) goto label_0x06fe10;
    r7 = [(id)r5 methodReturnType];
    if (!r7) goto label_0x06fe10;
    if (((*r7) - 0x64) ls 8) goto label_0x06fdc8;
    if ((*r7) == 64) goto label_0x06fe40;
    if ((*r7) == 0x49) goto label_0x06fdd8;
    if ((*r7) == 0x4c) goto label_0x06fdd8;
    if ((*r7) == 0x51) goto label_0x06fdd8;
    if ((*r7) == 0x71) goto label_0x06fdd8;
    goto label_0x06fe10;

label_0x06fdc8: ;
    return ((0x6fdd8 + (0x5c2188[v9] << 2)))();
    r8 = objc_msgSend(arg0, r3, v2);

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
    r9 = objc_msgSend(arg0, r3, v2);
    goto label_0x06fde4;
    r10 = objc_msgSend(arg0, r3, v2);
    goto label_0x06fde4;
    r11 = objc_msgSend(arg0, r3, v2);
    r12 = [NSDate class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r12);
    if (!(r13 & 1)) goto label_0x06fe78;
    r14 = [(id)r11 timeIntervalSince1970];
    goto label_0x06fe8c;

label_0x06fe78: ;
    r15 = DY_SDK_CALL(objc_opt_respondsToSelector, r11, @selector(doubleValue));
    if (!(r15 & 1)) goto label_0x06fe90;
    r16 = [(id)r11 doubleValue];

label_0x06fe8c: ;
    goto label_0x06fde4;
    goto label_0x06fea8;
    goto label_0x06fea8;
    goto label_0x06fea8;
    goto label_0x06fea8;

label_0x06fea8: ;
    if (w1 != 1) goto label_0x06ff0c;
    r17 = DY_SDK_CALL(objc_begin_catch);
    r18 = DY_SDK_CALL(objc_end_catch, r17);
    goto label_0x06fe14;
    r19 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r19) goto label_0x06fd34;

label_0x06fec8: ;
    goto label_0x06fedc;

label_0x06fed0: ;
    goto label_0x06fee0;
    if ((*stack_chk_guard) != v8) goto label_0x06ff08;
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88b248, arg2, arg3);
    if (!r1) goto label_0x06ff58;
    goto label_0x06ff78;

label_0x06ff58: ;
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88b250);
    if (!r2) goto label_0x06ffd4;

label_0x06ff78: ;
    r3 = [(id)arg0 transform];
    r4 = DY_SDK_CALL(CGAffineTransformIsIdentity, &local_0x40);
    if ((r4 & 1)) goto label_0x06ffbc;
    r5 = [(id)arg0 setTransform:&local_0x40];
    r6 = [(id)arg0 layer];
    r7 = [(id)r6 removeAnimationForKey:@"transform"];

label_0x06ffbc: ;
    r8 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88b248, 0, 1);
    r9 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88b250, 0, 1);

label_0x06ffd4: ;
    if (!arg1) goto label_0x070030;
    r10 = [(id)arg0 subviews];
    r11 = [(id)r10 countByEnumeratingWithState:&local_0x0 objects:&local_0x78 count:16];
    if (!r11) goto label_0x07002c;

label_0x06fffc: ;
    if ((*v8) == (*v8)) goto label_0x07000c;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r10);
    r13 = hook_or_fn_0x06ff10((*v8)[0], (arg1 - 1));
    if ((0 + 1) < r11) goto label_0x070000;
    r14 = [(id)r10 countByEnumeratingWithState:&local_0x0 objects:&local_0x78 count:16];
    if (r14) goto label_0x06fffc;
    if ((*stack_chk_guard) != (*v8)) goto label_0x070054;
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
    r1 = [(id)arg0 superview];
    if (!r1) goto label_0x0700f4;
    r2 = [(id)arg0 superview];
    if (r2 == arg2) goto label_0x0700ec;
    r3 = [(id)arg0 superview];
    r4 = [(id)arg1 isDescendantOfView:r3];
    if ((r4 & 1)) goto label_0x0700f4;
    r5 = [(id)arg0 superview];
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88b270, arg2, v30);
    if (!r1) goto label_0x070220;
    r2 = [(id)r1 keyEnumerator];
    r3 = [(id)r2 allObjects];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r4) goto label_0x070204;

label_0x07017c: ;
    if ((*v8) == g_data_0x88b000) goto label_0x07018c;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    if ((*v8)[0] == arg1) goto label_0x0701f0;
    r6 = hook_or_fn_0x070244((*v8)[0], r1);
    r7 = [(*v8)[0] center];
    if (d0 == d8) goto label_0x0701e8;
    r8 = [(*v8)[0] superview];
    if (!r8) goto label_0x0701dc;
    r9 = [(*v8)[0] isDescendantOfView:arg0];
    if (!r9) goto label_0x0701e8;
    r10 = [(*v8)[0] center];
    r11 = [(*v8)[0] setCenter:arg0];
    r12 = [(id)r1 removeObjectForKey:(*v8)[0]];
    if ((0 + 1) < r4) goto label_0x070180;
    r13 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r13) goto label_0x07017c;
    r14 = [(id)r1 count];
    if (r14) goto label_0x070220;
    r15 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88b270, 0, 1);
    if ((*stack_chk_guard) != 0x88b000) goto label_0x070240;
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
    r1 = [(id)arg1 objectForKey:arg0];
    if (!r1) goto label_0x07028c;
    r2 = [(id)r1 CGPointValue];
    r3 = [(id)arg0 center];
    goto label_0x070294;
    r4 = [(id)arg0 center];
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
    r2 = [(id)arg0 center];
    if (d0 == (d9 + d0)) goto label_0x070320;
    r3 = [(id)arg0 center];
    r4 = [(id)arg0 setCenter:arg2];
    r5 = [(id)arg0 center];
    r6 = [NSValue valueWithCGPoint:arg2];
    r7 = [(id)arg1 setObject:r6 forKey:arg0];
    return arg0;

label_0x070320: ;
    return (DYVal)DYVal();
}

// [0x070330..0x070380] // Refs: CATransaction
DYVal hook_or_fn_0x070330(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [CATransaction begin];
    r2 = [CATransaction setDisableActions:1];
    r3 = [arg0[0x20] setClipsToBounds:0];
    r4 = [arg0[0x20] setBounds:0];
    r5 = [arg0[0x20] layer];
    r6 = [(id)r5 removeAnimationForKey:@"bounds"];
    return [CATransaction commit];
}

// [0x070380..0x07038c]
DYVal hook_or_fn_0x070380(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x06ff10(arg0[0x20], 6, arg2, arg3);
}

// [0x07038c..0x070420] // Refs: CATransaction, NSNumber
DYVal hook_or_fn_0x07038c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0;
    r1 = [CATransaction begin];
    r2 = [CATransaction setDisableActions:1];
    r3 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r2, arg1, 1, arg3);
    r4 = [arg0[0x20] setTransform:&local_0x0];
    r5 = [arg0[0x20] layer];
    r6 = [(id)r5 removeAnimationForKey:@"transform"];
    r7 = [NSNumber numberWithDouble:arg0[0x28]];
    r8 = DY_SDK_CALL(objc_setAssociatedObject, arg0[0x20], g_data_0x88b250, r7, 1);
    r9 = [CATransaction commit];
    return r9;
}

// [0x070420..0x070484] // Refs: CATransaction
DYVal hook_or_fn_0x070420(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    r1 = [CATransaction begin];
    r2 = [CATransaction setDisableActions:1];
    r3 = [arg0[0x20] setTransform:&local_0x0];
    r4 = [arg0[0x20] layer];
    r5 = [(id)r4 removeAnimationForKey:@"transform"];
    r6 = DY_SDK_CALL(objc_setAssociatedObject, arg0[0x20], g_data_0x88b250, 0, 1);
    r7 = [CATransaction commit];
    return r7;
}

// [0x070484..0x0704f8]
DYVal hook_or_fn_0x070484(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x0704f0;
    if (!*(arg0 + 0x28)) goto label_0x0704e4;
    r1 = [(id)*(arg0 + 0x28) window];
    if (!r1) goto label_0x0704f0;
    r2 = [(id)*(arg0 + 0x20) polishMessageCell:*(arg0 + 0x28)];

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
    r1 = [arg0[0x20] setTextAlignment:0];
    r2 = [arg0[0x20] setFrame:CGRectMake(((arg0[0x40] + -48) + 7), arg0[0x48], 39, 15)];
    r3 = [arg0[0x28] setFrame:CGRectMake(((arg0[0x40] + -48) + -3), (arg0[0x48] + 4), 7, 7)];
    r4 = [arg0[0x30] setTextAlignment:2];
    goto label_0x0705c8;

label_0x070578: ;
    r5 = [arg0[0x20] setTextAlignment:2];
    r6 = [arg0[0x20] setFrame:CGRectMake(2, arg0[0x48], 39, 15)];
    r7 = [arg0[0x28] setFrame:CGRectMake(45, (arg0[0x48] + 4), 7, 7)];
    r8 = [arg0[0x30] setTextAlignment:0];

label_0x0705c8: ;
    r9 = [arg0[0x30] setFrame:CGRectMake(d0, arg0[0x48], 60, 15)];
    r10 = [arg0[0x38] bringSubviewToFront:arg0[0x20]];
    r11 = [arg0[0x38] bringSubviewToFront:arg0[0x28]];
    return [(id)r11 bringSubviewToFront:arg0[0x28]];
}

// [0x070618..0x070690] // Refs: UIView
DYVal hook_or_fn_0x070618(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    DYVal v0;
    if (!arg0) goto label_0x07068c;
    r1 = [(id)arg0 contentView];
    r2 = [(id)r1 bounds];
    r3 = [UIView performWithoutAnimation:&local_0x8];
    return r1;

label_0x07068c: ;
    return v0;
}

// [0x070690..0x0706e4] // Refs: CATransaction
DYVal hook_or_fn_0x070690(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [CATransaction begin];
    r2 = [CATransaction setDisableActions:1];
    r3 = [arg0[0x20] setClipsToBounds:0];
    r4 = [arg0[0x20] setBounds:0];
    r5 = [arg0[0x20] layer];
    r6 = [(id)r5 removeAnimationForKey:@"bounds"];
    return [CATransaction commit];
}

// [0x0706e4..0x070810]
DYVal hook_or_fn_0x0706e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x0707f4;
    if (((arg1 >> 63) & 1)) goto label_0x0707f4;
    r1 = [(id)arg0 subviews];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r2) goto label_0x0707d8;

label_0x070750: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x070760;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(*v8)[0] frame];
    r5 = [(*v8)[0] class];
    r6 = DY_SDK_CALL(NSStringFromClass, r5);
    r7 = [(id)r6 containsString:@"Avatar"];
    if (r7 ls 0) goto label_0x0707e8;
    r8 = hook_or_fn_0x0706e4((*v8)[0], (arg1 - 1), @"Avatar");
    if (!r8) goto label_0x0707b8;
    if (r8) goto label_0x0707e0;
    if ((0 + 1) < r2) goto label_0x070754;
    r9 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r9) goto label_0x070750;

label_0x0707d8: ;
    goto label_0x0707f0;

label_0x0707e0: ;
    goto label_0x0707f0;
    if ((*stack_chk_guard) != v8) goto label_0x07080c;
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
    r1 = [UIImageView class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x070874;
    r3 = [(id)arg0 image];
    if (!r3) goto label_0x070874;
    r4 = [(id)arg0 image];
    goto label_0x0708dc;
    r5 = [(id)arg0 subviews];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r6) goto label_0x0708cc;

label_0x070894: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0708a4;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = hook_or_fn_0x070810((*v8)[0], (arg1 - 1));
    if (r8) goto label_0x0708d8;
    if ((0 + 1) < r6) goto label_0x070898;
    r9 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r9) goto label_0x070894;
    goto label_0x0708dc;
    if ((*stack_chk_guard) != (*v8)) goto label_0x0708f4;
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
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x070944;
    r3 = [(id)arg0 length];

label_0x070938: ;

label_0x07093c: ;
    goto label_0x0709e0;

label_0x070944: ;
    r4 = [NSURL class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r4);
    if (!(r5 & 1)) goto label_0x070970;
    r6 = [(id)arg0 absoluteString];
    goto label_0x0709e0;

label_0x070970: ;
    r7 = [NSArray class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r7);
    if (!(r8 & 1)) goto label_0x0709f8;
    r9 = [(id)arg0 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r9) goto label_0x0709d8;

label_0x070998: ;
    if ((*v8) == (*v8)) goto label_0x0709a8;
    r10 = DY_SDK_CALL(objc_enumerationMutation, arg0);
    r11 = hook_or_fn_0x0708f8((*v8)[0]);
    r12 = [(id)r11 length];
    if (r12) goto label_0x070938;
    if ((0 + 1) < r9) goto label_0x07099c;
    r13 = [(id)arg0 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r13) goto label_0x070998;

label_0x0709dc: ;
    if ((*stack_chk_guard) != v8) goto label_0x070a60;
    return 0;
    r14 = [TKKSRuntime safeObjectFrom:arg0 selectors:@[@"originURLList", @"urlList", @"URLList"]];
    r15 = [0[0xc48] class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, r14, r15, arg0, @[@"originURLList", @"urlList", @"URLList"]);
    if (!(r16 & 1)) goto label_0x070a3c;
    r17 = hook_or_fn_0x0708f8(r14, r15, arg0, @[@"originURLList", @"urlList", @"URLList"]);
    goto label_0x070a58;

label_0x070a3c: ;
    r18 = [TKKSRuntime safeStringFrom:arg0 selectors:@[@"urlString", @"url", @"absoluteString"]];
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
    r1 = [(id)arg0 isHidden];
    if (!(r1 & 1)) goto label_0x070acc;

label_0x070ac4: ;
    goto label_0x070b70;
    r2 = [UIImageView class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r2);
    if (!(r3 & 1)) goto label_0x070aec;
    r4 = [(id)arg0 bounds];
    if (d2 >= 72) goto label_0x070b6c;
    r5 = [(id)arg0 class];
    r6 = DY_SDK_CALL(NSStringFromClass, r5, r2);
    r7 = [(id)r6 containsString:@"Video"];
    if ((r7 & 1)) goto label_0x070b60;
    r8 = [(id)r6 containsString:@"Player"];
    if ((r8 & 1)) goto label_0x070b60;
    r9 = [(id)r6 containsString:@"FeedCard"];
    if ((r9 & 1)) goto label_0x070b60;
    r10 = [(id)r6 containsString:@"ShareAweme"];
    if ((r10 & 1)) goto label_0x070b60;
    r11 = [(id)r6 containsString:@"POI"];
    if ((r11 & 1)) goto label_0x070b60;
    r12 = [(id)r6 containsString:@"Location"];
    if (!(r12 & 1)) goto label_0x070b88;

label_0x070b60: ;
    goto label_0x070b70;

label_0x070b6c: ;
    if ((*stack_chk_guard) != v8) goto label_0x070bf0;
    return 1;

label_0x070b88: ;
    if (!1) goto label_0x070b64;
    r13 = [(id)arg0 subviews];
    r14 = [(id)r13 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r14) goto label_0x070bdc;

label_0x070bac: ;
    if ((*v8) == (*v8)) goto label_0x070bbc;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r13);
    r16 = hook_or_fn_0x070a9c((*v8)[0], (1 - 1));
    if ((r16 & 1)) goto label_0x070be4;
    if ((0 + 1) < r14) goto label_0x070bb0;
    r17 = [(id)r13 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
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
    r1 = [UIControl class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x070c84;
    r3 = [(id)arg0 allTargets];
    r4 = [(id)r3 count];
    if (!r4) goto label_0x070c80;
    r5 = [(id)arg0 sendActionsForControlEvents:64];
    goto label_0x070ee8;

label_0x070c78: ;
    goto label_0x070ee8;

label_0x070c80: ;
    r6 = [(id)arg0 gestureRecognizers];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0xb0 objects:(v29 - 0xe0) count:16];
    if (!r7) goto label_0x070e48;

label_0x070cbc: ;

label_0x070cc0: ;
    if ((*v8) == (*r7)) goto label_0x070cd0;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x070cd0: ;
    r9 = [UITapGestureRecognizer class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r9);
    if (!(r10 & 1)) goto label_0x070e08;
    r11 = [v8[0] valueForKey:@"_targets"];
    r12 = [NSArray class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r12, @"_targets");
    if (!(r13 & 1)) goto label_0x070e04;
    r14 = [(id)r11 countByEnumeratingWithState:&local_0x70 objects:&local_0x170 count:16];
    if (!r14) goto label_0x070e00;

label_0x070d3c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x070d4c;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r11);

label_0x070d4c: ;
    r16 = [v8[0] valueForKey:@"_target"];
    r17 = [v8[0] valueForKey:@"_action"];
    r18 = [NSValue class];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, r17, r18, @"_action");
    if (!(r19 & 1)) goto label_0x070dac;
    r20 = [(id)r17 pointerValue];
    goto label_0x070db0;

label_0x070dac: ;
    if (!r16) goto label_0x070dc4;
    if (!0) goto label_0x070dc4;
    r21 = DY_SDK_CALL(objc_opt_respondsToSelector, r16, 0);
    if ((r21 & 1)) goto label_0x070ec8;
    if ((0 + 1) < r14) goto label_0x070d40;
    goto label_0x070df0;
    goto label_0x070ddc;

label_0x070ddc: ;
    if (w1 != 1) goto label_0x070f10;
    r22 = DY_SDK_CALL(objc_begin_catch);
    r23 = DY_SDK_CALL(objc_end_catch, r22);
    goto label_0x070dc4;
    r24 = [(id)r11 countByEnumeratingWithState:&local_0x70 objects:&local_0x170 count:16];
    if (r24) goto label_0x070d3c;

label_0x070e08: ;
    if ((0 + 1) < r7) goto label_0x070cc0;
    goto label_0x070e34;
    if (w1 != 1) goto label_0x070f10;
    r25 = DY_SDK_CALL(objc_begin_catch);
    r26 = DY_SDK_CALL(objc_end_catch, r25);
    goto label_0x070d0c;

label_0x070e34: ;
    r27 = [(id)r6 countByEnumeratingWithState:&local_0xb0 objects:(v29 - 0xe0) count:16];
    if (r27) goto label_0x070cbc;
    if (!arg1) goto label_0x070ec0;
    r28 = [(id)arg0 subviews];
    r29 = [(id)r28 countByEnumeratingWithState:&local_0x30 objects:&local_0xf0 count:16];
    if (!r29) goto label_0x070ebc;

label_0x070e84: ;
    if ((*v8) == (*arg1)) goto label_0x070e94;
    r30 = DY_SDK_CALL(objc_enumerationMutation, r28);
    r31 = hook_or_fn_0x070c14((*v8)[0], (arg1 - 1));
    if ((r31 & 1)) goto label_0x070f04;
    if ((0 + 1) < r29) goto label_0x070e88;
    r32 = [(id)r28 countByEnumeratingWithState:&local_0x30 objects:&local_0xf0 count:16];
    if (r32) goto label_0x070e84;

label_0x070ec0: ;
    goto label_0x070ee4;
    r33 = objc_msgSend((0 + 1), r28, v8[0]);

label_0x070ee0: ;

label_0x070ee4: ;
    if ((*stack_chk_guard) != v8) goto label_0x070f0c;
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
    r1 = [CATransaction begin];
    r2 = [CATransaction setDisableActions:1];
    if (d1 > 0.1) goto label_0x070f54;
    if (arg0[0x30] <= 0.1) goto label_0x070f80;

label_0x070f54: ;
    r3 = [arg0[0x20] setBounds:v2];
    r4 = [arg0[0x20] layer];
    r5 = [(id)r4 removeAnimationForKey:@"bounds"];

label_0x070f80: ;
    r6 = hook_or_fn_0x070108(arg0[0x20], 0, 0);
    r7 = hook_or_fn_0x06ff10(arg0[0x20], 6, 0);
    r8 = DY_SDK_CALL(objc_setAssociatedObject, arg0[0x20], g_data_0x88b260, 0, 1);
    return [CATransaction commit];
}

// [0x070fb0..0x070fec] // GlobalBlock struct @ 0x73c2d8 | Refs: NSDateFormatter
DYVal __global_block_invoke_0x070fb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [[NSDateFormatter alloc] init];
    g_data_0x88cfa0 = r1;
    return [(id)g_data_0x88cfa0 setDateFormat:@"HH:mm"];
}

// [0x070fec..0x07112c] // Refs: NSArray, NSNumber
DYVal hook_or_fn_0x070fec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x8;
    DYVal stack_chk_guard, v30;
    double d0 = 0.0;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88b240, arg2, v30);
    if (!arg1) goto label_0x0710b8;
    if (r1) goto label_0x071094;
    r2 = [(id)arg0 alpha];
    r3 = [NSNumber numberWithDouble:d0];
    r4 = [(id)arg0 isUserInteractionEnabled];
    r5 = [NSNumber numberWithBool:r4];
    r6 = [NSArray arrayWithObjects:&local_0x8 count:2];
    r7 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88b240, r6, 1);
    r8 = [(id)arg0 alpha];
    if (d0 == 0.0) goto label_0x0710a4;
    r9 = [(id)arg0 setAlpha:0.0];

label_0x0710a4: ;
    if (!arg2) goto label_0x071110;
    r10 = [(id)arg0 isUserInteractionEnabled];
    if (!r10) goto label_0x071110;
    r11 = [(id)arg0 setUserInteractionEnabled:0];
    goto label_0x071110;

label_0x0710b8: ;
    if (!r6) goto label_0x071110;
    r12 = [(id)arg0 alpha];
    if (d0 != 0.0) goto label_0x0710e4;
    r13 = [(id)r6 objectAtIndexedSubscript:0];
    r14 = [(id)r13 doubleValue];
    r15 = [(id)arg0 setAlpha:d0];
    r16 = [(id)arg0 isUserInteractionEnabled];
    if ((r16 & 1)) goto label_0x071108;
    r17 = [(id)r6 objectAtIndexedSubscript:1];
    r18 = [(id)r17 boolValue];
    r19 = [(id)arg0 setUserInteractionEnabled:r18];

label_0x071108: ;
    r20 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88b240, 0, 1);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x071128;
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
    r1 = [NSRegularExpression regularExpressionWithPattern:@"^(昨天|今天|前天|星期.|周.|\\d{1,2}月\\d{1,2}日|\\d{4}[-/]\\d{1,2}[-/]\\d{1,2})?\\s*(上午|下午|晚上|凌晨|中午)?\\s*\\d{1,2}:\\d{2}$" options:0 error:0];
    g_data_0x88cf78 = r1;
    return g_data_0x88cf78;
}

// [0x07116c..0x07125c] // Refs: TKKSRuntime, UIButton, UIControl
DYVal hook_or_fn_0x07116c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [UIControl class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x0711d4;
    if (g_data_0x88cf98 != -1) goto label_0x071244;

label_0x0711a0: ;
    if (!g_data_0x88cf90) goto label_0x0711d4;
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, g_data_0x88cf90);
    if (!(r3 & 1)) goto label_0x0711d4;
    r4 = [TKKSRuntime safeIntegerFrom:arg0 selectors:@[@"style"] defaultValue:-1];
    if (r4 != 14) goto label_0x0711e8;
    goto label_0x0711d8;

label_0x0711d4: ;
    return 0;
    r5 = [UIButton class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r5);
    if (!(r6 & 1)) goto label_0x07121c;
    r7 = [(id)arg0 currentTitle];
    r8 = [(id)r7 isEqualToString:@"装扮"];
    if (!(r8 & 1)) goto label_0x07121c;
    goto label_0x07123c;

label_0x07121c: ;
    r9 = [(id)arg0 accessibilityLabel];
    r10 = [(id)r9 isEqualToString:@"装扮"];
    if (!(r6 & 1)) goto label_0x0711d8;
    goto label_0x0711d8;

label_0x071244: ;
    r11 = DY_SDK_CALL(dispatch_once, 0x88cf98, __global_block_0x07125c);
    goto label_0x0711a0;

label_0x0711d8: ;
label_0x0711e8: ;
label_0x07123c: ;
    return (DYVal)DYVal();
}

// [0x07125c..0x071280] // GlobalBlock struct @ 0x73c2b8 | Refs: AWEIMMediaMessageQuickQuoteReplyButton
DYVal __global_block_invoke_0x07125c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88cf90 = DY_SDK_CALL(NSClassFromString, @"AWEIMMediaMessageQuickQuoteReplyButton");
    return DY_SDK_CALL(NSClassFromString, @"AWEIMMediaMessageQuickQuoteReplyButton");
}

// [0x071280..0x07132c] // Refs: CATransaction, NSNumber
DYVal hook_or_fn_0x071280(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0;
    DYVal v30;
    r1 = [CATransaction begin];
    r2 = [CATransaction setDisableActions:1];
    r3 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r2, v30, 1, arg3);
    r4 = [arg0[0x20] setTransform:&local_0x0];
    r5 = [arg0[0x20] layer];
    r6 = [(id)r5 removeAnimationForKey:@"transform"];
    r7 = [NSNumber numberWithDouble:arg0[0x30]];
    r8 = DY_SDK_CALL(objc_setAssociatedObject, arg0[0x20], g_data_0x88b248, r7, 1);
    r9 = DY_SDK_CALL(objc_setAssociatedObject, arg0[0x28], g_data_0x88b260, kCFBooleanTrue, 1);
    r10 = [CATransaction commit];
    return r10;
}

// [0x07132c..0x0713a4] // Refs: TKKSRuntime, UITextView
DYVal hook_or_fn_0x07132c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal cond;
    r1 = [TKKSRuntime safeObjectFrom:arg0 selectors:@[@"internalTextView"]];
    r2 = [UITextView class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg0, @[@"internalTextView"]);
    if ((r3 & 1)) goto label_0x07138c;
    r4 = [UITextView class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r4, arg0, @[@"internalTextView"]);
    return ((cond != 0) ? arg0 : 0);

label_0x07138c: ;
    return (DYVal)DYVal();
}

// [0x0713a4..0x071524] // Refs: TKKSRuntime, UIView
DYVal hook_or_fn_0x0713a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v3;
    double d0 = 0.0;
    r1 = [TKKSRuntime safeIntegerFrom:arg0 selectors:@[@"currentInputType"] defaultValue:-1];
    if (((r1 >> 63) & 1)) goto label_0x0713dc;
    goto label_0x071504;

label_0x0713dc: ;
    r2 = [(id)arg0 viewIfLoaded];
    r3 = [(id)r2 window];
    r4 = [(r1 == 2)[0xf60] safeObjectFrom:arg0 selectors:@[@"emoticonView"]];
    if (!r3) goto label_0x071454;
    r5 = [UIView class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, arg0, @[@"emoticonView"]);
    if (!(r6 & 1)) goto label_0x071454;
    r7 = [(id)r4 window];
    if (r7 == r3) goto label_0x07145c;
    goto label_0x0714f4;

label_0x071454: ;
    goto label_0x0714fc;
    r8 = hook_or_fn_0x071690(r4, r3);
    if (!(r8 & 1)) goto label_0x0714f4;
    r9 = [(id)r4 bounds];
    r10 = [(id)r4 convertRect:r3 toView:v3];
    r11 = [(id)r3 bounds];
    r12 = DY_SDK_CALL(CGRectIntersection, r11, r3, r3);
    r13 = [(id)r4 superview];
    if (!r13) goto label_0x0714d8;

label_0x071498: ;
    if (r13 == r3) goto label_0x0714d8;
    r14 = [(id)r13 clipsToBounds];
    if (!r14) goto label_0x0714bc;
    r15 = [(id)r13 bounds];
    r16 = [(id)r13 convertRect:r3 toView:v3];
    r17 = DY_SDK_CALL(CGRectIntersection, r16, r3);

label_0x0714bc: ;
    r18 = [(id)r13 superview];
    if (r18) goto label_0x071498;
    r19 = DY_SDK_CALL(CGRectIsEmpty, r18);
    if ((r19 & 1)) goto label_0x0714f4;
    r20 = DY_SDK_CALL(CGRectGetWidth, r19);
    if (d0 >= 120) goto label_0x071514;

label_0x0714f4: ;
    return 0;
    r21 = DY_SDK_CALL(CGRectGetHeight, 0);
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
    r1 = DY_SDK_CALL(CGRectGetMinY, v30, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(CGRectIsEmpty, r1, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x0715e4;
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, arg1, arg2, arg3);
    if (d0 > 120) goto label_0x0715e4;
    r4 = DY_SDK_CALL(CGRectGetHeight, r3, arg1, arg2, arg3);
    if (d0 > 28) goto label_0x0715e4;
    r5 = DY_SDK_CALL(CGRectGetMinY, r4, arg1, arg2, arg3);
    if (d12 > (d0 + 44)) goto label_0x0715e4;
    r6 = DY_SDK_CALL(CGRectGetMaxY, r5, arg1, arg2, arg3);
    if (d12 >= (d0 + 44)) goto label_0x0715e4;
    r7 = DY_SDK_CALL(CGRectGetMinY, r6, arg1, arg2, arg3);

label_0x0715e4: ;
    return v0;
}

// [0x0715f4..0x071690]
DYVal hook_or_fn_0x0715f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x07166c;

label_0x071628: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x071638;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg1);
    if (arg0 == (*v8)[0]) goto label_0x071668;
    r3 = [(id)arg0 isDescendantOfView:(*v8)[0]];
    if ((r3 & 1)) goto label_0x071668;
    if ((0 + 1) < r1) goto label_0x07162c;
    r4 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r4) goto label_0x071628;
    goto label_0x07166c;

label_0x071668: ;
    if ((*stack_chk_guard) != v8) goto label_0x07168c;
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
    r1 = [(id)arg0 superview];
    if (!r1) goto label_0x071738;
    r2 = [(id)arg0 isDescendantOfView:arg1];
    if (!r2) goto label_0x071738;
    r3 = [(id)arg0 bounds];
    r4 = DY_SDK_CALL(CGRectIsEmpty, r3, arg1, arg1, arg3);
    if (!(r4 & 1)) goto label_0x0716e8;

label_0x0716e0: ;
    goto label_0x071740;

label_0x0716f8: ;
    if (!arg0) goto label_0x07173c;
    if (arg0 == arg1) goto label_0x07173c;
    r5 = [(id)arg0 isHidden];
    if ((r5 & 1)) goto label_0x071738;
    r6 = [(id)arg0 alpha];
    if (d0 > d8) goto label_0x071738;
    r7 = [(id)arg0 superview];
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
    r1 = [UIView class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x0717c4;
    r3 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x0717bc;

label_0x07178c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x07179c;
    r4 = DY_SDK_CALL(objc_enumerationMutation, arg1);
    r5 = [(id)arg0 isDescendantOfView:(*v8)[0]];
    if ((r5 & 1)) goto label_0x0717cc;
    if ((0 + 1) < r3) goto label_0x071790;
    r6 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x07178c;

label_0x0717bc: ;
    goto label_0x0717d0;

label_0x0717c4: ;
    goto label_0x0717d4;
    if ((*stack_chk_guard) != v8) goto label_0x0717f0;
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
    r1 = [(id)arg0 allTargets];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r2) goto label_0x0718d0;

label_0x071838: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x071848;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [NSNull null];
    if ((*v8)[0] == r4) goto label_0x0718b0;
    r5 = [(id)arg0 actionsForTarget:(*v8)[0] forControlEvent:64];
    r6 = [(id)r5 containsObject:arg1];
    if (r6) goto label_0x0718c8;
    r7 = [(id)arg0 actionsForTarget:(*v8)[0] forControlEvent:0x2000];
    r8 = [(id)r7 containsObject:arg1];
    if ((r8 & 1)) goto label_0x0718cc;
    if ((0 + 1) < r2) goto label_0x07183c;
    r9 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r9) goto label_0x071838;
    goto label_0x0718d0;

label_0x0718cc: ;
    if ((*stack_chk_guard) != v8) goto label_0x0718f0;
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
    r1 = [@[@"imageContentView", @"attachmentView"] countByEnumeratingWithState:&local_0x10 objects:&local_0x60 count:16];
    if (!r1) goto label_0x0719f4;

label_0x071948: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x071960;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"imageContentView", @"attachmentView"]);

label_0x071960: ;
    r3 = [NSArray arrayWithObjects:&local_0x58 count:1];
    r4 = [TKKSRuntime safeObjectFrom:arg0 selectors:r3];
    r5 = [UIImageView class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, arg0, r3);
    if (!(r6 & 1)) goto label_0x0719d0;
    r7 = hook_or_fn_0x071754(r4, arg1, arg0, r3);
    if (!r7) goto label_0x0719d0;
    r8 = [(id)r4 isDescendantOfView:arg0];
    if ((r8 & 1)) goto label_0x0719d0;
    r9 = [(id)arg2 addObject:r4];
    if ((0 + 1) < r1) goto label_0x07194c;
    r10 = [@[@"imageContentView", @"attachmentView"] countByEnumeratingWithState:&local_0x10 objects:&local_0x60 count:16];
    if (r10) goto label_0x071948;
    if ((*stack_chk_guard) != v8[0]) goto label_0x071a10;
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
    r1 = [NSMutableArray array];
    r2 = [(id)arg0 countByEnumeratingWithState:&local_0xa0 objects:&local_0x160 count:16];
    if (!r2) goto label_0x071af0;

label_0x071a74: ;

label_0x071a78: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x071a88;
    r3 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x071a88: ;
    if (!v8[0]) goto label_0x071ac8;

label_0x071aa0: ;
    if ((0 & 1)) goto label_0x071ac8;
    r4 = [(id)arg2 containsObject:v8[0]];
    r5 = [v8[0] superview];
    if (r5) goto label_0x071aa0;
    if ((r4 & 1)) goto label_0x071ad8;
    r6 = [(id)r1 addObject:v8[0]];
    if ((0 + 1) < r2) goto label_0x071a78;
    r7 = [(id)arg0 countByEnumeratingWithState:&local_0xa0 objects:&local_0x160 count:16];
    if (r7) goto label_0x071a74;
    r8 = [(id)r1 sortUsingComparator:&local_0x78];
    r9 = [NSMutableArray array];
    r10 = [(id)r1 countByEnumeratingWithState:&local_0x30 objects:&local_0xe0 count:16];
    if (!r10) goto label_0x071cb0;

label_0x071b60: ;

label_0x071b64: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x071b74;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x071b74: ;
    r12 = [v8[0] superview];
    r13 = [v8[0] frame];
    r14 = [(id)r12 convertRect:arg1 toView:v3];
    r15 = [(id)r9 count];
    if (0 >= r15) goto label_0x071c34;
    r16 = [(id)r9 objectAtIndexedSubscript:0];
    r17 = [(id)r16 superview];
    r18 = [(id)r16 frame];
    r19 = [(id)r17 convertRect:arg1 toView:v3];
    r20 = [(id)arg3 containsObject:v8[0]];
    r21 = [(id)arg3 containsObject:r16];
    r22 = DY_SDK_CALL(CGRectGetMidX, r21, r16);
    r23 = DY_SDK_CALL(CGRectGetMidX, r22, r16);
    if (!r20) goto label_0x071c1c;
    if ((r21 & 1)) goto label_0x071c28;

label_0x071c1c: ;
    if (d0 > 14) goto label_0x071c3c;
    goto label_0x071ba8;
    r24 = [(id)r9 addObject:v8[0]];
    goto label_0x071c6c;
    r25 = [UIControl class];
    r26 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r25, v8[0]);
    r27 = [UIControl class];
    r28 = DY_SDK_CALL(objc_opt_isKindOfClass, r16, r27, v8[0]);
    if (!(r20 & 1)) goto label_0x071c64;
    r29 = [(id)r9 setObject:v8[0] atIndexedSubscript:(0 + 1)];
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
    r30 = [(id)r1 countByEnumeratingWithState:&local_0x30 objects:&local_0xe0 count:16];
    if (r30) goto label_0x071b60;

label_0x071cb0: ;
    if ((*stack_chk_guard) != v8) goto label_0x071ce8;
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
    r1 = DY_SDK_CALL(CGRectGetMinY, arg0, arg1, arg2, arg3);
    if (v8 > 9218868437227405311) goto label_0x071d2c;
    r2 = DY_SDK_CALL(CGRectGetHeight, r1, arg1, arg2, arg3);
    if (v8 <= 9218868437227405311) goto label_0x071d34;

label_0x071d2c: ;
    goto label_0x071d44;
    r3 = DY_SDK_CALL(CGRectGetHeight, 0);

label_0x071d44: ;
    return v0;

label_0x071d34: ;
    return (DYVal)DYVal();
}

// [0x071d58..0x071e14]
DYVal hook_or_fn_0x071d58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v30;
    r1 = DY_SDK_CALL(CGRectIsEmpty, v30, arg1, arg2, arg3);
    if (r1) goto label_0x071e08;
    r2 = DY_SDK_CALL(CGRectGetMinY, r1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(CGRectGetMinY, r2, arg1, arg2, arg3);
    r4 = DY_SDK_CALL(CGRectGetMaxY, r3, arg1, arg2, arg3);
    r5 = DY_SDK_CALL(CGRectGetMaxY, r4, arg1, arg2, arg3);
    r6 = DY_SDK_CALL(CGRectGetMinX, r5, arg1, arg2, arg3);
    r7 = DY_SDK_CALL(CGRectGetWidth, r6, arg1, arg2, arg3);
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88b1e0, arg2, v30);
    if (r1) goto label_0x071efc;
    r2 = [TKKSChatEditorInk new];
    r3 = [(id)arg0 textColor];
    r4 = [(id)r2 setNativeText:r3];
    r5 = [(id)arg0 tintColor];
    r6 = [(id)r2 setNativeTint:r5];
    r7 = [(id)arg0 typingAttributes];
    r8 = [(id)r7 objectForKeyedSubscript:(*NSForegroundColorAttributeName)];
    r9 = [(id)r2 setNativeTyping:r8];
    r10 = [(id)arg0 backgroundColor];
    r11 = [(id)r2 setNativeBackground:r10];
    r12 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88b1e0, r2, 1);

label_0x071efc: ;
    r13 = [(id)r2 ink];
    r14 = [(id)r13 isEqual:arg1];
    r15 = [(id)r2 setInk:arg1];
    r16 = [(id)arg0 isFirstResponder];
    r17 = [(id)r2 setEditing:r16];
    r18 = [(id)r2 setLight:arg2];
    r19 = [TKKSConfig shared];
    r20 = [(id)r19 wallpaperRevision];
    r21 = [(id)r2 setRevision:r20];
    r22 = [(id)arg0 traitCollection];
    r23 = [(id)r22 userInterfaceStyle];
    r24 = [(id)r2 setStyle:r23];
    r25 = [(id)r2 setApplying:1];
    r26 = [(id)arg0 backgroundColor];
    r27 = [UIColor clearColor];
    r28 = [(id)r26 isEqual:r27];
    if ((r28 & 1)) goto label_0x071fcc;
    r29 = [UIColor clearColor];
    r30 = [(id)arg0 setBackgroundColor:r29];

label_0x071fcc: ;
    r31 = [(id)arg0 tintColor];
    r32 = [(id)r31 isEqual:arg1];
    if ((r32 & 1)) goto label_0x071fec;
    r33 = [(id)arg0 setTintColor:arg1];

label_0x071fec: ;
    r34 = [(id)arg0 markedTextRange];
    if (!r34) goto label_0x072010;
    r35 = [(id)r2 setNeedsInk:1];
    goto label_0x072148;

label_0x072010: ;
    if (!r14) goto label_0x072020;
    r36 = [(id)r2 needsInk];
    if (!(r36 & 1)) goto label_0x0720b0;
    r37 = [(id)r2 setNeedsInk:0];
    r38 = [(id)arg0 hasText];
    if (!(r38 & 1)) goto label_0x0720a8;
    r39 = [(id)arg0 textStorage];
    r40 = [(id)r39 beginEditing];
    r41 = [(id)r39 length];
    r42 = [(id)r39 enumerateAttributesInRange:0 options:r41 usingBlock:0];
    r43 = [(id)r39 endEditing];
    goto label_0x0720d8;
    r44 = [(id)arg0 setTextColor:arg1];
    goto label_0x0720d8;
    r45 = [(id)arg0 hasText];
    if ((r45 & 1)) goto label_0x0720d8;
    r46 = [(id)arg0 textColor];
    r47 = [(id)r46 isEqual:arg1];
    if (!(r47 & 1)) goto label_0x072020;

label_0x0720d8: ;
    r48 = [(id)arg0 typingAttributes];
    r49 = [(id)arg0 traitCollection];
    r50 = hook_or_fn_0x072550(r48, r49);
    if (!r50) goto label_0x072140;
    r51 = [(id)r48 objectForKeyedSubscript:(*NSForegroundColorAttributeName)];
    r52 = [(id)r51 isEqual:arg1];
    if ((r52 & 1)) goto label_0x072144;
    r53 = hook_or_fn_0x072688(r48, arg1, arg1);
    r54 = [(id)arg0 setTypingAttributes:r53];
    r55 = [(id)r2 setApplying:0];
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
    r1 = [(id)arg0 superview];
    r2 = [(id)arg0 frame];
    r3 = [(id)r1 convertRect:arg1 toView:arg3];
    r4 = [UIButton class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r4, arg1, arg3);
    if (!(r5 & 1)) goto label_0x072278;
    r6 = [(id)arg0 imageView];
    if (!r6) goto label_0x072274;
    r7 = [(id)r6 image];
    if (!r7) goto label_0x072270;
    r8 = [(id)r6 isHidden];
    if ((r8 & 1)) goto label_0x072270;
    r9 = [(id)r6 bounds];
    if (d2 <= 6) goto label_0x072270;
    r10 = [(id)r6 bounds];
    if (d12 <= 6) goto label_0x072274;
    r11 = [(id)r6 superview];
    r12 = [(id)r6 frame];
    r13 = [(id)r11 convertRect:arg1 toView:arg3];
    r14 = DY_SDK_CALL(CGRectGetWidth, r11, r4, arg1, arg3);
    if (d0 <= 6) goto label_0x072274;
    r15 = DY_SDK_CALL(CGRectGetWidth, r14, r4, arg1, arg3);
    r16 = DY_SDK_CALL(CGRectGetWidth, r15, r4, arg1, arg3);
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
    r1 = [arg0[0x20] mainGlass];
    r2 = [(id)r1 superview];
    r3 = [(id)r2 subviews];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x60 objects:&local_0xa0 count:16];
    if (!r4) goto label_0x072388;

label_0x072304: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x072314;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x072314: ;
    r6 = [arg0[0x20] mainGlass];
    if (v8[0] == r6) goto label_0x07233c;
    r7 = [v8[0] isHidden];
    if (!(r7 & 1)) goto label_0x07234c;
    if ((0 + 1) < r4) goto label_0x072308;
    goto label_0x072374;
    r8 = [v8[0] alpha];
    if (d8 > d9) goto label_0x072340;
    r9 = [UIVisualEffectView class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r9);
    goto label_0x072340;

label_0x072374: ;
    r11 = [(id)r3 countByEnumeratingWithState:&local_0x60 objects:&local_0xa0 count:16];
    if (r11) goto label_0x072304;
    goto label_0x07238c;

label_0x072388: ;
    r12 = [arg0[0x20] mainGlass];
    r13 = [(id)r12 description];
    r14 = [arg0[0x20] leftOrbGlass];
    r15 = [(id)r14 description];
    r16 = [arg0[0x20] rightOrbGlass];
    r17 = [(id)r16 description];
    r18 = [TKKSConfig shared];
    r19 = [(id)r18 liquidGlassMode];
    r20 = [arg0[0x20] mainGlass];
    r21 = [(id)r20 overrideUserInterfaceStyle];
    r22 = [arg0[0x20] mainGlass];
    r23 = [(id)r22 traitCollection];
    r24 = [(id)r23 userInterfaceStyle];
    r25 = [(id)r24 log:@"[ChatGlass beta2] main{%@} left{%@} right{%@} mode=%ld override=%ld traitDark=%d nativeEffectBehind=%ld"];
    if ((*stack_chk_guard) != (r24 == 2)) goto label_0x0724c0;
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
    r1 = [super init];
    if (!r1) goto label_0x059360;
    *(r1 + 0x20) = /* weak */ baseVC;
    *(r1 + 0x100) = 0x3fe0000000000000;
    r2 = [NSMutableDictionary dictionary];
    *(r1 + 0x198) = r2;
    if (g_data_0x88b948) goto label_0x05926c;
    r3 = [NSHashTable weakObjectsHashTable];
    g_data_0x88b948 = r3;

label_0x05926c: ;
    r4 = hook_or_fn_0x074bb0();
    *(r1 + 0x1b) = r4;
    r5 = [(id)g_data_0x88b948 addObject:r1];
    r6 = NSNotificationCenter.defaultCenter;
    r7 = [(id)r6 addObserver:r1 selector:@selector(handleConfigChanged) name:@"TKKSConfigDidChangeNotification" object:0];
    r8 = [NSArray arrayWithObjects:&local_0x60 count:4];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x10 objects:&local_0x80 count:16];
    if (!r9) goto label_0x059358;

label_0x059308: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x05931c;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);
    r11 = NSNotificationCenter.defaultCenter;
    r12 = [(id)r11 addObserver:r1 selector:@selector(handleKeyboardNotification:) name:(*v8)[0] object:0];
    if ((0 + 1) < r9) goto label_0x059310;
    r13 = [(id)r8 countByEnumeratingWithState:&local_0x10 objects:&local_0x80 count:16];
    if (r13) goto label_0x059308;
    if ((*stack_chk_guard) != (*v8)) goto label_0x059384;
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
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [(id)*(self + 0x158) panGestureRecognizer];
    r4 = [(id)r3 removeTarget:self action:@selector(keyboardTailUserDidPan:)];
    r5 = [(id)*(self + 0x1d8) removeTarget:self action:@selector(popGestureDidChange:)];
    r6 = [super dealloc];
    return;
}

// [0x059420..0x059528]
- (BOOL)hasLocalKeyboardFocus {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [self resolvedInputVC];
    r2 = [self baseVC];
    r3 = [(id)r2 viewIfLoaded];
    r4 = [(id)r3 window];
    if (!r4) goto label_0x0594b0;
    r5 = [(id)r1 viewIfLoaded];
    r6 = [(id)r5 window];
    if (r6 == r4) goto label_0x0594b8;

label_0x0594b0: ;
    goto label_0x059514;
    r7 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"textView"]];
    r8 = hook_or_fn_0x07132c(r7, r1, @[@"textView"]);
    r9 = [(id)r8 isFirstResponder];
    if (!(r9 & 1)) goto label_0x0594f8;
    goto label_0x05950c;

label_0x0594f8: ;
    r10 = [1[0xf60] safeBoolFrom:r1 selectors:@[@"keyboardShowing"] defaultValue:0];
    return r10;

label_0x0594b8: ;
label_0x05950c: ;
label_0x059514: ;
    return (BOOL)DYVal();
}

// [0x059528..0x059568]
- (BOOL)usesNativeKeyboardLayout {
    DYVal r1, r2;
    r1 = [self isKeyboardVisible];
    if ((r1 & 1)) goto label_0x05954c;
    r2 = [self keyboardTransitioning];
    if (!(r2 & 1)) goto label_0x059558;

label_0x05954c: ;
    return 1;

label_0x059558: ;
    return [self hasLocalKeyboardFocus];
}

// [0x059568..0x0595c0]
- (void)stopKeepingKeyboardTail {
    DYVal r1, r2, r3, r4;
    r1 = [self keyboardTailTable];
    r2 = [(id)r1 panGestureRecognizer];
    r3 = [(id)r2 removeTarget:self action:@selector(keyboardTailUserDidPan:)];
    r4 = [self setKeyboardTailTable:0];
    [self setRestoreKeyboardTail:0];
    return;
}

// [0x0595c0..0x0595f0]
- (void)keyboardTailUserDidPan:(id)keyboardTailUserDidPan {
    DYVal r1;
    r1 = [keyboardTailUserDidPan state];
    if (r1 != 1) goto label_0x0595e8;
    [self stopKeepingKeyboardTail];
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
    r1 = [self outgoingTailTable];
    if (followsOutgoingTailInTable != r1) goto label_0x0596e4;
    r2 = DY_SDK_CALL(CACurrentMediaTime, r1, v30, followsOutgoingTailInTable);
    r3 = [self outgoingTailDeadline];
    if (d8 > followsOutgoingTailInTable) goto label_0x0596e4;
    r4 = [self baseVC];
    r5 = [(id)r4 viewIfLoaded];
    r6 = [(id)r5 window];
    if (!r6) goto label_0x0596dc;
    r7 = followsOutgoingTailInTable.window;
    r8 = [self baseVC];
    r9 = [(id)r8 viewIfLoaded];
    r10 = [(id)r9 window];
    if (r7 != r10) goto label_0x0596c8;
    r11 = [self isMultiselectMode];
    if ((r11 & 1)) goto label_0x0596c8;
    r12 = [self isGuardingCallList];
    if (!(r12 & 1)) goto label_0x0596fc;

label_0x0596e8: ;
    return 0;

label_0x0596fc: ;
    r13 = [self popRecoveryToken];
    if (r13) goto label_0x0596e8;
    r14 = [followsOutgoingTailInTable isTracking];
    if ((r14 & 1)) goto label_0x0596e8;
    r15 = [followsOutgoingTailInTable isDragging];
    if ((r15 & 1)) goto label_0x0596e8;
    r16 = [followsOutgoingTailInTable isDecelerating];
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
    r1 = [self setOutgoingTailTable:0];
    r2 = [self setOutgoingTailDeadline:0];
    [self setDeferredOutgoingScroll:0];
    return;
}

// [0x05977c..0x0599bc]
- (void)trackOutgoingTail {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal v30;
    double d0 = 0.0, d12 = 0.0, d13 = 0.0, d14 = 0.0, d8 = 0.0;
    r1 = [self resolvedTableView];
    r2 = [self baseVC];
    r3 = [(id)r2 viewIfLoaded];
    r4 = [(id)r3 window];
    if (!r4) goto label_0x059818;
    r5 = [(id)r1 window];
    if (r5 != r4) goto label_0x059814;
    r6 = [(id)r1 bounds];
    r7 = DY_SDK_CALL(CGRectIsEmpty, r6, v30);
    if ((r7 & 1)) goto label_0x059814;
    r8 = [self isMultiselectMode];
    if ((r8 & 1)) goto label_0x059814;
    r9 = [self isGuardingCallList];
    if (!r9) goto label_0x059828;
    return;

label_0x059828: ;
    r10 = [self popRecoveryToken];
    if (r10) goto label_0x059818;
    r11 = [self followsOutgoingTailInTable:r1];
    if (!r11) goto label_0x059864;
    r12 = DY_SDK_CALL(CACurrentMediaTime, r11, r1);
    r13 = [self setOutgoingTailDeadline:r1];
    goto label_0x059818;

label_0x059864: ;
    r14 = [self cancelOutgoingTail];
    r15 = hook_or_fn_0x0728d0(r1);
    if (!r15) goto label_0x059894;
    r16 = [(id)r1 rectForRowAtIndexPath:r15];
    goto label_0x059898;
    r17 = [(id)r1 adjustedContentInset];
    r18 = [(id)r1 contentSize];
    r19 = [(id)r1 bounds];
    r20 = DY_SDK_CALL(CGRectGetHeight, r19, r15);
    if (!r15) goto label_0x059904;
    r21 = [(id)r1 cellForRowAtIndexPath:r15];
    if (!r21) goto label_0x059904;
    r22 = DY_SDK_CALL(CGRectGetMinY, r21, r15);
    r23 = [(id)r1 bounds];
    r24 = DY_SDK_CALL(CGRectGetMinY, r23, r15);
    if (d12 >= ((d13 + (d14 - d0)) + -3)) goto label_0x0599a0;

label_0x059904: ;
    r25 = [(id)r1 isTracking];
    if ((r25 & 1)) goto label_0x05991c;
    r26 = [(id)r1 isDragging];
    if (!(r26 & 1)) goto label_0x059924;

label_0x05991c: ;
    goto label_0x05992c;
    r27 = [(id)r1 isDecelerating];
    r28 = [(id)r1 contentOffset];
    if ((r27 & 1)) goto label_0x059814;
    if (d0 ls 12) goto label_0x059960;
    if (d8 hi 60) goto label_0x059814;
    if (!((d8 < -3) ? 0 : 0)) goto label_0x059814;
    r29 = [self setOutgoingTailTable:r1];
    r30 = DY_SDK_CALL(CACurrentMediaTime, r29, r1);
    r31 = [self setOutgoingTailDeadline:r1];
    r32 = [(id)r1 contentOffset];
    r33 = [(id)r1 bounds];
    r34 = DY_SDK_CALL(CGRectGetHeight, r33, r1);
    r35 = [TKKSRuntime log:@"[ChatSendTail r35] tracking latest (offset=%.0f tail=%.0f height=%.0f)"];
    goto label_0x059814;
    r36 = [(id)r1 bounds];
    r37 = DY_SDK_CALL(CGRectGetMaxY, r36, @"[ChatSendTail r35] tracking latest (offset=%.0f tail=%.0f height=%.0f)");
    r38 = DY_SDK_CALL(CGRectGetMaxY, r37, @"[ChatSendTail r35] tracking latest (offset=%.0f tail=%.0f height=%.0f)");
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
    r1 = [self keyboardTransitioning];
    if (!(r1 & 1)) goto label_0x0599dc;
    goto label_0x059a0c;

label_0x0599dc: ;
    r2 = [1 resolvedInputVC];
    r3 = DY_SDK_CALL(objc_getAssociatedObject, r2, g_data_0x88b1b0);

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
    r1 = [self outgoingTailTable];
    r2 = [self reconcilingOutgoingTail];
    if ((r2 & 1)) goto label_0x059c90;
    r3 = [self isDeferringOutgoingScroll];
    if ((r3 & 1)) goto label_0x059c90;
    r4 = [self followsOutgoingTailInTable:r1];
    if (!(r4 & 1)) goto label_0x059bf0;
    r5 = [(id)r1 contentOffset];
    r6 = [self setReconcilingOutgoingTail:1];
    r7 = [self deferredOutgoingScroll];
    r8 = [self setDeferredOutgoingScroll:0];
    if (!r7) goto label_0x059a9c;
    (r7[0x10])(r7, v30, 0);
    return;

label_0x059a9c: ;
    r9 = [self resolvedInputVC];
    r10 = DY_SDK_CALL(objc_getAssociatedObject, r9, g_data_0x88b1b8);
    r11 = [(id)r10 hasFoldedTail];
    if (!r11) goto label_0x059b30;
    r12 = [self nativeTailAfterKeyboard];
    if ((r12 & 1)) goto label_0x059b30;
    r13 = [self usesNativeKeyboardLayout];
    if ((r13 & 1)) goto label_0x059b30;
    r14 = hook_or_fn_0x0713a4(r9, g_data_0x88b1b8);
    if ((r14 & 1)) goto label_0x059b30;
    r15 = [self baseVC];
    r16 = [(id)r15 viewIfLoaded];
    r17 = [self foldedDockTopInChatView:r16];
    if (v26 <= 9218868437227405311) goto label_0x059cd8;
    r18 = [(id)r1 adjustedContentInset];
    r19 = [(id)r1 contentSize];
    r20 = [(id)r1 bounds];
    r21 = DY_SDK_CALL(CGRectGetHeight, r20, g_data_0x88b1b8, r16);
    r22 = [(id)r1 contentOffset];
    if ((d10 + (d11 - d0)) <= 0.5) goto label_0x059bb0;
    r23 = [UIView performWithoutAnimation:&local_0x20];
    r24 = [self setReconcilingOutgoingTail:0];
    r25 = [(id)r1 contentOffset];
    if (1.60807e-314 <= 0.5) goto label_0x059c84;
    r26 = [(id)r1 contentOffset];
    r27 = [(id)r1 bounds];
    r28 = DY_SDK_CALL(CGRectGetHeight, r27, g_data_0x88b1b8, 0);
    r29 = [TKKSRuntime log:@"[ChatSendTail r35] settled %.0f->%.0f at height %.0f"];
    goto label_0x059c84;

label_0x059bf0: ;
    r30 = [TKKSRuntime deferredOutgoingScroll];
    r31 = [TKKSRuntime cancelOutgoingTail];
    if (!r30) goto label_0x059c8c;
    r32 = [(id)r1 window];
    if (!r32) goto label_0x059c8c;
    r33 = [(id)r1 window];
    r34 = [TKKSRuntime baseVC];
    r35 = [(id)r34 viewIfLoaded];
    r36 = [(id)r35 window];
    if (r33 != r36) goto label_0x059c78;
    r37 = [(id)r1 isTracking];
    if ((r37 & 1)) goto label_0x059c78;
    r38 = [(id)r1 isDragging];
    if (!(r38 & 1)) goto label_0x059cb4;

label_0x059c90: ;
    return;
    r39 = [(id)r1 isDecelerating];
    if ((r39 & 1)) goto label_0x059c8c;
    (r30[0x10])(r30);
    return;
    goto label_0x059c8c;
    r40 = [(id)r34 syncTableBottomSpacingForDock:r33 idle:1];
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 chatGlassEnabled];
    if (!r2) goto label_0x059eac;
    r3 = [self keyboardHiding];
    if ((r3 & 1)) goto label_0x059eac;
    r4 = [self isKeyboardVisible];
    if ((r4 & 1)) goto label_0x059d34;
    r5 = [self keyboardTransitioning];
    if (!(r5 & 1)) goto label_0x059ebc;
    r6 = [self setKeyboardHiding:1];
    r7 = [self setKeyboardTransitioning:1];
    r8 = [self setNativeTailAfterKeyboard:1];
    r9 = [self resolvedTableView];
    r10 = [(id)r9 bounds];
    r11 = DY_SDK_CALL(CGRectGetHeight, r10, v30, 1);
    r12 = [self keyboardOpenListHeight];
    if (beginKeyboardHide hi 0.0) goto label_0x059d80;
    r13 = [self setKeyboardOpenListHeight:1];

label_0x059d80: ;
    r14 = [beginKeyboardHide userInfo];
    r15 = [(id)r14 objectForKeyedSubscript:(*UIKeyboardFrameBeginUserInfoKey)];
    r16 = [(id)r14 objectForKeyedSubscript:(*UIKeyboardFrameEndUserInfoKey)];
    if (!r15) goto label_0x059df4;
    if (!r16) goto label_0x059df4;
    r17 = [(id)r16 CGRectValue];
    r18 = DY_SDK_CALL(CGRectGetMinY, r17, (*UIKeyboardFrameEndUserInfoKey));
    r19 = [(id)r15 CGRectValue];
    r20 = DY_SDK_CALL(CGRectGetMinY, r19, (*UIKeyboardFrameEndUserInfoKey));

label_0x059df4: ;
    r21 = [self setKeyboardHideTravel:v2];
    r22 = [(id)r14 objectForKeyedSubscript:(*UIKeyboardAnimationDurationUserInfoKey)];
    r23 = [(id)r22 doubleValue];
    r24 = DY_SDK_CALL(CACurrentMediaTime, r22, (*UIKeyboardAnimationDurationUserInfoKey));
    r25 = [self setKeyboardHideDeadline:(*UIKeyboardAnimationDurationUserInfoKey)];
    r26 = [(id)r14 objectForKeyedSubscript:(*UIKeyboardAnimationCurveUserInfoKey)];
    if (!r26) goto label_0x059e60;
    r27 = [(id)r26 integerValue];
    tmp28 = ((UIKeyboardAnimationCurveUserInfoKey < 7) ? UIKeyboardAnimationCurveUserInfoKey : 7);
    goto label_0x059e64;

label_0x059e60: ;

label_0x059e64: ;
    r29 = [self setKeyboardHideCurve:v2];
    r30 = [self stopKeepingKeyboardTail];
    r31 = [self trackKeyboardTailInCurrentViewport];
    r32 = [self keyboardTailTable];
    r33 = [self setRestoreKeyboardTail:(r32 != 0)];

label_0x059eb0: ;
    return;

label_0x059ebc: ;
    r34 = [self hasLocalKeyboardFocus];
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
    r1 = [self keyboardHiding];
    if (!r1) goto label_0x059fdc;
    r2 = [self applyingFoldedKeyboardLayout];
    if ((r2 & 1)) goto label_0x059fdc;
    r3 = [self restoreKeyboardTail];
    if (!applyFoldedLayoutDuringKeyboardHideForTable) goto label_0x059fdc;
    if (!r3) goto label_0x059fdc;
    r4 = [self keyboardTailTable];
    if (applyFoldedLayoutDuringKeyboardHideForTable != r4) goto label_0x059fd8;
    r5 = [self keyboardFoldedTable];
    if (applyFoldedLayoutDuringKeyboardHideForTable != r5) goto label_0x059fd4;
    r6 = [TKKSConfig shared];
    r7 = [(id)r6 chatGlassEnabled];
    if (!r7) goto label_0x059fd0;
    r8 = [self isMultiselectMode];
    if ((r8 & 1)) goto label_0x059fdc;
    r9 = [self baseVC];
    r10 = [(id)r9 viewIfLoaded];
    r11 = [(id)r10 window];
    if (!r11) goto label_0x059fd8;
    r12 = applyFoldedLayoutDuringKeyboardHideForTable.window;
    r13 = [(id)r10 window];
    if (r12 == r13) goto label_0x059fe8;

label_0x059fdc: ;
    return;
    r14 = [(id)r10 bounds];
    r15 = [self keyboardFoldedRootSize];
    if (d8 != d10) goto label_0x059fd8;
    r16 = [self resolvedInputVC];
    r17 = [TKKSRuntime safeIntegerFrom:r16 selectors:@[@"currentInputType"] defaultValue:-1];
    if (!r16) goto label_0x059fd4;
    if (r17 hi 1) goto label_0x059fd4;
    r18 = hook_or_fn_0x0713a4(r16, r16, @[@"currentInputType"]);
    if ((r18 & 1)) goto label_0x059fd4;
    r19 = applyFoldedLayoutDuringKeyboardHideForTable.bounds;
    r20 = [applyFoldedLayoutDuringKeyboardHideForTable convertRect:r10 toView:@[@"currentInputType"]];
    r21 = [self keyboardOpenListHeight];
    r22 = DY_SDK_CALL(CGRectGetHeight, r21, r10, @[@"currentInputType"]);
    r23 = [self keyboardHideTravel];
    r24 = DY_SDK_CALL(CGRectGetMaxY, r23, r10, @[@"currentInputType"]);
    r25 = [self keyboardFoldedDockTop];
    r26 = [self nativeNavTopOffset];
    if (d14 ls 0.0) goto label_0x059fd4;
    if (d11 < 0.0) goto label_0x059fd4;
    if ((d11 - d10) hi (d0 + 82)) goto label_0x059fd4;
    r27 = DY_SDK_CALL(objc_getAssociatedObject, r16, g_data_0x88b1b8, r10, @[@"currentInputType"]);
    r28 = [self setApplyingFoldedKeyboardLayout:1];
    r29 = [self syncTableBottomSpacingForDock:r27 idle:1];
    r30 = [self setApplyingFoldedKeyboardLayout:0];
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
    r1 = [handleKeyboardNotification name];
    r2 = [(id)r1 isEqualToString:(*UIKeyboardWillShowNotification)];
    if (!(r2 & 1)) goto label_0x05a17c;
    goto label_0x05a184;
    r3 = [(id)r1 isEqualToString:(*UIKeyboardDidShowNotification)];
    r4 = [(id)r1 isEqualToString:(*UIKeyboardDidShowNotification)];
    if (!(r4 & 1)) goto label_0x05a194;
    goto label_0x05a1a8;

label_0x05a194: ;
    r5 = [(id)r1 isEqualToString:(*UIKeyboardDidHideNotification)];

label_0x05a1a8: ;
    r6 = [self isKeyboardVisible];
    if (!r3) goto label_0x05a1f0;
    if ((r6 & 1)) goto label_0x05a1c4;
    r7 = [self hasLocalKeyboardFocus];
    if (!(r7 & 1)) goto label_0x05a3a4;
    r8 = [self restoreKeyboardTail];
    if ((r8 & 1)) goto label_0x05a1d8;
    r9 = [self keyboardHiding];
    if (!r9) goto label_0x05a1e4;
    r10 = [self stopKeepingKeyboardTail];
    r11 = [self setCheckedKeyboardTail:0];
    r12 = [self setKeyboardHiding:0];
    goto label_0x05a20c;

label_0x05a1f0: ;
    if ((v0 & 1)) goto label_0x05a200;
    r13 = [self keyboardTransitioning];
    if (!(r13 & 1)) goto label_0x05a3a4;

label_0x05a200: ;
    if ((r5 & 1)) goto label_0x05a20c;
    r14 = [self beginKeyboardHide:handleKeyboardNotification];

label_0x05a20c: ;
    r15 = [self setIsKeyboardVisible:v2];
    r16 = [self setKeyboardTransitioning:v24];
    if (w27 != 1) goto label_0x05a25c;
    r17 = [self setKeyboardHiding:0];
    r18 = [self setKeyboardHideDeadline:0];
    r19 = [self setCheckedKeyboardTail:0];
    r20 = [self setKeyboardOpenListHeight:0];
    r21 = [self stopKeepingKeyboardTail];

label_0x05a25c: ;
    r22 = [self baseVC];
    r23 = [(id)r22 viewIfLoaded];
    r24 = [(id)r23 window];
    if (!r24) goto label_0x05a2d8;
    r25 = [TKKSConfig shared];
    r26 = [(id)r25 chatGlassEnabled];
    if (!r26) goto label_0x05a3a4;
    if (!r3) goto label_0x05a2e0;
    r27 = [self releaseIdleTailForKeyboard];
    goto label_0x05a2e4;
    goto label_0x05a3a0;

label_0x05a2e0: ;

label_0x05a2e4: ;
    r28 = [self resolvedTableView];
    if (!0) goto label_0x05a30c;
    r29 = [(id)r28 bounds];
    r30 = DY_SDK_CALL(CGRectGetHeight, r29);
    r31 = [self setKeyboardOpenListHeight:v2];

label_0x05a30c: ;
    r32 = [(id)r28 bounds];
    r33 = DY_SDK_CALL(CGRectGetHeight, r32);
    r34 = [(id)r28 contentOffset];
    r35 = [TKKSRuntime log:@"[ChatKeyboard] %@ %@ list height=%.0f offset=%.0f"];
    if (!0) goto label_0x05a388;
    r36 = [self resolvedInputVC];
    r37 = hook_or_fn_0x0755d8(r36, @"[ChatKeyboard] %@ %@ list height=%.0f offset=%.0f");

label_0x05a388: ;
    if (!w27) goto label_0x05a394;
    r38 = [self scheduleRefresh];

label_0x05a394: ;
    if (!r5) goto label_0x05a3a0;
    r39 = [self reconcileOutgoingTail];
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
    r1 = [TKKSConfig shared];
    if (!telegramExtraHeightForInfo) goto label_0x05a40c;
    r2 = [telegramExtraHeightForInfo objectForKeyedSubscript:@"normal"];
    r3 = [(id)r2 boolValue];
    if (!r3) goto label_0x05a498;

label_0x05a40c: ;
    r4 = [(id)r1 telegramMessageSpacing];
    r5 = [(id)r1 telegramGroupHeaderEnabled];
    if (!r5) goto label_0x05a498;
    r6 = [(id)r1 telegramAvatarAlign];
    if (!r6) goto label_0x05a434;
    r7 = [(id)r1 telegramAvatarAlign];
    if (r7 != 3) goto label_0x05a468;

label_0x05a434: ;
    if (!telegramExtraHeightForInfo) goto label_0x05a45c;
    r8 = [telegramExtraHeightForInfo objectForKeyedSubscript:@"groupEnd"];
    r9 = [(id)r8 boolValue];
    if (!r9) goto label_0x05a498;
    r10 = [(id)r1 telegramGroupSpacing];
    goto label_0x05a494;

label_0x05a468: ;
    if (!telegramExtraHeightForInfo) goto label_0x05a490;
    r11 = [telegramExtraHeightForInfo objectForKeyedSubscript:@"groupStart"];
    r12 = [(id)r11 boolValue];
    if (!r12) goto label_0x05a498;
    r13 = [(id)r1 telegramGroupSpacing];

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
    r1 = [telegramExtraHeightForIndexPath section];
    r2 = [telegramExtraHeightForIndexPath row];
    r3 = [NSString stringWithFormat:@"%ld:%ld"];
    r4 = [self telegramRowInfo];
    r5 = [(id)r4 objectForKeyedSubscript:r3];
    r6 = [self telegramExtraHeightForInfo:r5];
    goto label_0x05a534;
    r7 = [self telegramExtraHeightForInfo:0];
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
    r1 = [noteTelegramRowAtIndexPath section];
    r2 = [noteTelegramRowAtIndexPath row];
    r3 = [NSString stringWithFormat:@"%ld:%ld"];
    r4 = [self telegramRowInfo];
    r5 = [(id)r4 objectForKeyedSubscript:r3];
    r6 = [self telegramExtraHeightForInfo:r5];
    r7 = [NSNumber numberWithDouble:noteTelegramRowAtIndexPath];
    r8 = [NSNumber numberWithBool:timestamp];
    r9 = [NSNumber numberWithBool:groupStart];
    r10 = [NSNumber numberWithBool:groupEnd];
    r11 = [NSDictionary dictionaryWithObjects:(v29 - 0xa8) forKeys:&local_0xb0 count:5];
    r12 = [self telegramRowInfo];
    r13 = [(id)r12 setObject:r11 forKeyedSubscript:r3];
    r14 = [self telegramExtraHeightForInfo:r11];
    r15 = [noteTelegramRowAtIndexPath row];
    if (r15 < 1) goto label_0x05a82c;
    r16 = [noteTelegramRowAtIndexPath section];
    r17 = [noteTelegramRowAtIndexPath row];
    r18 = [NSString stringWithFormat:@"%ld:%ld"];
    r19 = [self telegramRowInfo];
    r20 = [(id)r19 objectForKeyedSubscript:r18];
    if (!r20) goto label_0x05a9e0;
    r21 = [(id)r20 objectForKeyedSubscript:@"normal"];
    r22 = [(id)r21 boolValue];
    if (!r22) goto label_0x05a9e0;
    r23 = [(id)r20 objectForKeyedSubscript:@"ts"];
    r24 = [(id)r23 doubleValue];
    if (!groupEnd) goto label_0x05a840;
    r25 = [(id)r20 objectForKeyedSubscript:@"sender"];
    r26 = [(id)r25 isEqualToString:((sender == 0) ? @"" : sender)];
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
    r27 = [normal objectForKeyedSubscript:@"groupEnd"];
    r28 = [(id)r27 boolValue];
    if (1 == r28) goto label_0x05a9e0;
    r29 = normal.mutableCopy;
    r30 = [NSNumber numberWithBool:1];
    r31 = [(id)r29 setObject:r30 forKeyedSubscript:@"groupEnd"];
    r32 = [self telegramExtraHeightForInfo:normal];
    r33 = [self telegramRowInfo];
    r34 = [(id)r33 setObject:r29 forKeyedSubscript:r18];
    r35 = [self telegramExtraHeightForInfo:r29];
    if (!normal) goto label_0x05a940;
    r36 = [noteTelegramRowAtIndexPath row];
    r37 = [noteTelegramRowAtIndexPath section];
    r38 = [NSIndexPath indexPathForRow:(r36 - 1) inSection:r37];
    r39 = [normal cellForRowAtIndexPath:r38];
    goto label_0x05a944;

label_0x05a940: ;
    r40 = [TKKSConfig shared];
    r41 = [(id)r40 telegramAvatarAlign];
    if (!0) goto label_0x05a9d4;
    if (r41 == 3) goto label_0x05a970;
    if (r41) goto label_0x05a9d4;

label_0x05a970: ;
    *&local_0xa8 = /* weak */ self;
    *&local_0xa0 = /* weak */ 0;
    r42 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x70);
    if (!normal) goto label_0x05aa7c;
    if (!((d0 >= 0.5) & 1)) goto label_0x05aa7c;

label_0x05a9f4: ;
    r43 = normal.window;
    if (!r43) goto label_0x05aa7c;
    r44 = [self telegramHeightRefreshScheduled];
    if ((r44 & 1)) goto label_0x05aa7c;
    r45 = [self setTelegramHeightRefreshScheduled:1];
    *&local_0xa8 = /* weak */ self;
    *&local_0xa0 = /* weak */ normal;
    r46 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x40, 1);
    if ((*stack_chk_guard) != 0x74b298) goto label_0x05aaa4;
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
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);
    return;
}

// [0x05aad4..0x05ab1c]
- (void)scheduleRefresh {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    r1 = [self syncScheduled];
    if ((r1 & 1)) goto label_0x05ab14;
    r2 = [self setSyncScheduled:1];
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, 1);

label_0x05ab14: ;
    return;
}

// [0x05ab1c..0x05ac78]
- (id)resolvedMessageListVC {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = [self messageListVC];
    if (!r1) goto label_0x05ab60;
    r2 = [self messageListVC];
    goto label_0x05ac60;

label_0x05ab60: ;
    r3 = [self baseVC];
    r4 = [TKKSRuntime safeObjectFrom:r3 selectors:@[@"messageListVC"]];
    r5 = [UIViewController class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, r3, @[@"messageListVC"]);
    if (!(r6 & 1)) goto label_0x05abc4;
    r7 = [self setMessageListVC:r4];
    r8 = [self messageListVC];
    goto label_0x05ac5c;
    r9 = [self baseVC];
    r10 = [(id)r9 childViewControllers];
    r11 = [(id)r10 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r11) goto label_0x05ac40;

label_0x05abfc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x05ac0c;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r10);
    r13 = [(*v8)[0] class];
    r14 = DY_SDK_CALL(NSStringFromClass, r13);
    r15 = [(id)r14 containsString:@"MessageListViewController"];
    if ((r15 & 1)) goto label_0x05ac4c;
    if ((0 + 1) < r11) goto label_0x05ac00;
    r16 = [(id)r10 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r16) goto label_0x05abfc;
    goto label_0x05ac5c;
    r17 = [self setMessageListVC:0];
    if ((*stack_chk_guard) != (*v8)) goto label_0x05ac74;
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
    r1 = [self inputVC];
    if (!r1) goto label_0x05acbc;
    r2 = [self inputVC];
    goto label_0x05ae0c;

label_0x05acbc: ;
    r3 = [self baseVC];
    r4 = [TKKSRuntime safeObjectFrom:r3 selectors:@[@"inputVC", @"getInputViewController"]];
    if (r4) goto label_0x05ad44;
    r5 = [self messageListVC];
    if (!r5) goto label_0x05ad44;
    r6 = [self messageListVC];
    r7 = [TKKSRuntime safeObjectFrom:r6 selectors:@[@"getInputViewController", @"inputVC"]];
    r8 = [UIViewController class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r8, r6, @[@"getInputViewController", @"inputVC"]);
    if (!(r9 & 1)) goto label_0x05ad70;
    r10 = [self setInputVC:r7];
    r11 = [self inputVC];
    goto label_0x05ae08;
    r12 = [self baseVC];
    r13 = [(id)r12 childViewControllers];
    r14 = [(id)r13 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r14) goto label_0x05adec;

label_0x05ada8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x05adb8;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r13);
    r16 = [(*v8)[0] class];
    r17 = DY_SDK_CALL(NSStringFromClass, r16);
    r18 = [(id)r17 containsString:@"InputViewController"];
    if ((r18 & 1)) goto label_0x05adf8;
    if ((0 + 1) < r14) goto label_0x05adac;
    r19 = [(id)r13 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r19) goto label_0x05ada8;
    goto label_0x05ae08;
    r20 = [self setInputVC:0];
    if ((*stack_chk_guard) != (*v8)) goto label_0x05ae20;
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
    r1 = [self resolvedMessageListVC];
    r2 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"tableView"]];
    r3 = [UITableView class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, r1, @[@"tableView"]);
    if (!(r4 & 1)) goto label_0x05ae8c;
    goto label_0x05af08;

label_0x05ae8c: ;
    if (!r1) goto label_0x05af04;
    r5 = [(id)r1 isViewLoaded];
    if (!r5) goto label_0x05af04;
    r6 = [(id)r1 view];
    r7 = [(id)r6 subviews];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r8) goto label_0x05af00;

label_0x05aec8: ;
    if ((*v8) == (*v8)) goto label_0x05aed8;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);
    r10 = [UITableView class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r10);
    if ((r11 & 1)) goto label_0x05af24;
    if ((0 + 1) < r8) goto label_0x05aecc;
    r12 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r12) goto label_0x05aec8;

label_0x05af04: ;
    if ((*stack_chk_guard) != v8) goto label_0x05af30;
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
    r1 = [findNativeChatBackgroundImageViewIn class];
    r2 = DY_SDK_CALL(NSStringFromClass, r1, v30, findNativeChatBackgroundImageViewIn, depth);
    r3 = [(id)r2 isEqualToString:@"AWEIMMessageListBackgroundView"];
    if (!r3) goto label_0x05af98;
    r4 = [UIImageView class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, findNativeChatBackgroundImageViewIn, r4, @"AWEIMMessageListBackgroundView", depth);
    if (!(r5 & 1)) goto label_0x05af98;
    goto label_0x05b038;

label_0x05af98: ;
    if (!depth) goto label_0x05b02c;
    r6 = findNativeChatBackgroundImageViewIn.subviews;
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r7) goto label_0x05b028;

label_0x05afcc: ;
    if ((*v8) == (*v8)) goto label_0x05afdc;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);
    r9 = [(*v8)[0] tag];
    if (r9 == 0xf0425) goto label_0x05b014;
    r10 = [(*v8)[0] tag];
    if (r10 == (0xf0425 + 1)) goto label_0x05b014;
    r11 = [self findNativeChatBackgroundImageViewIn:(*v8)[0] depth:(depth - 1)];
    if (r11) goto label_0x05b034;
    if ((0 + 1) < r7) goto label_0x05afd0;
    r12 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r12) goto label_0x05afcc;

label_0x05b02c: ;
    goto label_0x05b038;
    if ((*stack_chk_guard) != v8) goto label_0x05b054;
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
    r1 = [findNativeNaviBarViewIn tag];
    if (r1 == 0xf0425) goto label_0x05b0c4;
    r2 = [findNativeNaviBarViewIn tag];
    if (r2 == (0xf0425 + 1)) goto label_0x05b0c4;
    r3 = [findNativeNaviBarViewIn tag];
    if (r3 == (0xf0425 + 2)) goto label_0x05b0c4;
    r4 = [findNativeNaviBarViewIn tag];
    if (r4 != (0xf0425 + 3)) goto label_0x05b0e0;

label_0x05b0c4: ;
    if ((*stack_chk_guard) != v8) goto label_0x05b1c8;
    return 0;
    r5 = [findNativeNaviBarViewIn class];
    r6 = DY_SDK_CALL(NSStringFromClass, r5);
    r7 = [(id)r6 containsString:@"NavigationBar"];
    if ((r7 & 1)) goto label_0x05b11c;
    r8 = [(id)r6 containsString:@"NaviBar"];
    if ((r8 & 1)) goto label_0x05b11c;
    r9 = [(id)r6 isEqualToString:@"AWEIMMessageListNaviBarTitleView"];
    if (!r9) goto label_0x05b144;
    r10 = findNativeNaviBarViewIn.bounds;
    r11 = DY_SDK_CALL(CGRectGetHeight, r10, @"AWEIMMessageListNaviBarTitleView");
    if (d0 < 32) goto label_0x05b144;
    r12 = findNativeNaviBarViewIn.bounds;
    r13 = DY_SDK_CALL(CGRectGetHeight, r12, @"AWEIMMessageListNaviBarTitleView");
    if (d0 ls 130) goto label_0x05b1b8;

label_0x05b144: ;
    if (!depth) goto label_0x05b1a8;
    r14 = findNativeNaviBarViewIn.subviews;
    r15 = [(id)r14 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r15) goto label_0x05b1a4;

label_0x05b168: ;
    if ((*v8) == (*v8)) goto label_0x05b178;
    r16 = DY_SDK_CALL(objc_enumerationMutation, r14);
    r17 = [self findNativeNaviBarViewIn:(*v8)[0] depth:(depth - 1)];
    if (r17) goto label_0x05b1b0;
    if ((0 + 1) < r15) goto label_0x05b16c;
    r18 = [(id)r14 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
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
    r1 = [self baseVC];
    if (!r1) goto label_0x05b658;
    r2 = [(id)r1 isViewLoaded];
    if (!r2) goto label_0x05b658;
    r3 = [TKKSConfig shared];
    r4 = [(id)r3 chatStyle];
    if (r4 != 2) goto label_0x05b230;
    r5 = hook_or_fn_0x06fc8c(r4, v30);
    goto label_0x05b234;

label_0x05b230: ;

label_0x05b234: ;
    r6 = [(id)r3 chatGlassEnabled];
    if ((r6 & 1)) goto label_0x05b250;
    if (0) goto label_0x05b250;
    goto label_0x05b25c;
    r7 = [self isMultiselectMode];

label_0x05b25c: ;
    r8 = [self naviBarComponent];
    if (!r8) goto label_0x05b454;
    r9 = [self naviBarComponent];
    r10 = [TKKSRuntime safeObjectFrom:r9 selectors:@[@"naviBar"]];
    r11 = [UIView class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r11, r9, @[@"naviBar"]);
    if (!(r12 & 1)) goto label_0x05b31c;
    r13 = [self maskedPageChrome];
    if (r13) goto label_0x05b2f8;
    r14 = [NSHashTable weakObjectsHashTable];
    r15 = [self setMaskedPageChrome:r14];

label_0x05b2f8: ;
    r16 = [self maskedPageChrome];
    r17 = [(id)r16 addObject:r10];
    r18 = hook_or_fn_0x0732ec(r10, w8, r10);

label_0x05b31c: ;
    r19 = [@[@"stableLeftContainerView", @"stableTitleContainerView", @"stableRightContainerView"] countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xf0) count:16];
    if (!r19) goto label_0x05b448;

label_0x05b344: ;
    if ((*v8) == (*v8)) goto label_0x05b35c;
    r20 = DY_SDK_CALL(objc_enumerationMutation, @[@"stableLeftContainerView", @"stableTitleContainerView", @"stableRightContainerView"]);

label_0x05b35c: ;
    r21 = [self naviBarComponent];
    r22 = [NSArray arrayWithObjects:(v29 - 0xf8) count:1];
    r23 = [TKKSRuntime safeObjectFrom:r21 selectors:r22];
    r24 = [UIView class];
    r25 = DY_SDK_CALL(objc_opt_isKindOfClass, r23, r24, r21, r22);
    if (!(r25 & 1)) goto label_0x05b424;
    r26 = [self maskedPageChrome];
    if (r26) goto label_0x05b3fc;
    r27 = [NSHashTable weakObjectsHashTable];
    r28 = [self setMaskedPageChrome:r27];

label_0x05b3fc: ;
    r29 = [self maskedPageChrome];
    r30 = [(id)r29 addObject:r23];
    r31 = hook_or_fn_0x0732ec(r23, w8, r23);
    if ((0 + 1) < r19) goto label_0x05b348;
    r32 = [@[@"stableLeftContainerView", @"stableTitleContainerView", @"stableRightContainerView"] countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xf0) count:16];
    if (r32) goto label_0x05b344;
    if ((1 & 1)) goto label_0x05b4dc;

label_0x05b454: ;
    r33 = [(id)r1 view];
    r34 = [self findNativeNaviBarViewIn:r33 depth:5];
    if (!r34) goto label_0x05b4d8;
    r35 = [self maskedPageChrome];
    if (r35) goto label_0x05b4b4;
    r36 = [NSHashTable weakObjectsHashTable];
    r37 = [self setMaskedPageChrome:r36];

label_0x05b4b4: ;
    r38 = [self maskedPageChrome];
    r39 = [(id)r38 addObject:r34];
    r40 = hook_or_fn_0x0732ec(r34, w8, r34);
    r41 = [(id)r1 view];
    r42 = [(id)r41 subviews];
    r43 = [(id)r42 countByEnumeratingWithState:&local_0x20 objects:&local_0xa8 count:16];
    if (!r43) goto label_0x05b64c;

label_0x05b530: ;
    if ((*v8) == (*v8)) goto label_0x05b540;
    r44 = DY_SDK_CALL(objc_enumerationMutation, r42);

label_0x05b540: ;
    r45 = [self telegramOverlay];
    if (v8[0] == r45) goto label_0x05b630;
    r46 = [self editorialNavBar];
    if (v8[0] == r46) goto label_0x05b634;
    r47 = [v8[0] class];
    r48 = DY_SDK_CALL(NSStringFromClass, r47);
    r49 = [(id)r48 containsString:@"NavigationBar"];
    if (!(r49 & 1)) goto label_0x05b5fc;

label_0x05b5a0: ;
    r50 = [self maskedPageChrome];
    if (r50) goto label_0x05b5d4;
    r51 = [NSHashTable weakObjectsHashTable];
    r52 = [self setMaskedPageChrome:r51];

label_0x05b5d4: ;
    r53 = [self maskedPageChrome];
    r54 = [(id)r53 addObject:v8[0]];
    r55 = hook_or_fn_0x0732ec(v8[0], w8, v8[0]);
    goto label_0x05b630;

label_0x05b5fc: ;
    r56 = [(id)r48 containsString:@"NaviBar"];
    if (!r56) goto label_0x05b630;
    r57 = [v8[0] frame];
    r58 = DY_SDK_CALL(CGRectGetMinY, r57, @"NaviBar");
    if (d0 hi d8) goto label_0x05b630;
    r59 = [v8[0] frame];
    r60 = DY_SDK_CALL(CGRectGetHeight, r59, @"NaviBar");
    if (d0 ls d9) goto label_0x05b5a0;
    if ((0 + 1) < r43) goto label_0x05b534;
    r61 = [(id)r42 countByEnumeratingWithState:&local_0x20 objects:&local_0xa8 count:16];
    if (r61) goto label_0x05b530;
    if ((*stack_chk_guard) != v8) goto label_0x05b670;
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
    r1 = [self nativeTopTip];
    if (layoutTopTip == r1) goto label_0x05b710;
    r2 = [self movedTopTip];
    if (!r2) goto label_0x05b710;
    if (!r1) goto label_0x05b6c8;
    r3 = [(id)r1 transform];
    goto label_0x05b6d4;

label_0x05b6c8: ;
    r4 = [self appliedTopTipTransform];
    r5 = DY_SDK_CALL(CGAffineTransformEqualToTransform, (v29 - 0xc0), &local_0xc0);
    if (!r5) goto label_0x05b708;
    r6 = [self nativeTopTipTransform];
    r7 = [(id)r1 setTransform:(v29 - 0xc0)];
    r8 = [self setMovedTopTip:0];
    r9 = [self setNativeTopTip:layoutTopTip];
    r10 = [self baseVC];
    r11 = [(id)r10 viewIfLoaded];
    r12 = layoutTopTip.superview;
    if (!r12) goto label_0x05bb78;
    r13 = [self editorialNavBar];
    r14 = [(id)r13 superview];
    if (r14 == r11) goto label_0x05b790;
    goto label_0x05b7b4;

label_0x05b790: ;
    r15 = [self editorialNavBar];
    r16 = [(id)r15 isHidden];
    if (!(r16 & 1)) goto label_0x05b884;

label_0x05b7b4: ;
    r17 = [self chatDetailComponent];
    r18 = [TKKSRuntime safeObjectFrom:r17 selectors:@[@"chatDetailButton"]];
    if (!r18) goto label_0x05b7fc;
    goto label_0x05b830;

label_0x05b7fc: ;
    r19 = [self naviBarComponent];
    r20 = [TKKSRuntime safeObjectFrom:r19 selectors:@[@"stableRightContainerView"]];
    r21 = [UIView class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, r20, r21, r19, @[@"stableRightContainerView"]);
    if (!(r22 & 1)) goto label_0x05b8bc;
    r23 = [(id)r20 window];
    r24 = [(id)r11 window];
    if (r23 != r24) goto label_0x05b8bc;
    r25 = [(id)r20 bounds];
    r26 = [(id)r20 convertRect:r12 toView:@[@"stableRightContainerView"]];
    goto label_0x05b8b8;

label_0x05b884: ;
    r27 = [self editorialNavBar];
    r28 = [(id)r27 layoutIfNeeded];
    r29 = [self editorialNavBar];
    r30 = [(id)r29 avatarFrameInView:r12];
    if (!layoutTopTip) goto label_0x05b8d0;
    r31 = [layoutTopTip transform];
    goto label_0x05b8dc;

label_0x05b8d0: ;

label_0x05b8dc: ;
    r32 = [self movedTopTip];
    if (!r32) goto label_0x05b900;
    r33 = [self appliedTopTipTransform];
    r34 = DY_SDK_CALL(CGAffineTransformEqualToTransform, &local_0x60, &local_0xc0);
    if ((r34 & 1)) goto label_0x05b920;

label_0x05b900: ;
    r35 = [self setNativeTopTipTransform:&local_0xc0];
    r36 = [self setMovedTopTip:0];

label_0x05b920: ;
    r37 = [self nativeTopTipTransform];
    r38 = [TKKSConfig shared];
    r39 = [(id)r38 chatGlassEnabled];
    if (!(r39 & 1)) goto label_0x05bae4;
    r40 = [(id)r11 window];
    if (!r40) goto label_0x05bae4;
    r41 = layoutTopTip.window;
    r42 = [(id)r11 window];
    if (r41 != r42) goto label_0x05bad8;
    r43 = [self isMultiselectMode];
    if ((r43 & 1)) goto label_0x05bad8;
    r44 = layoutTopTip.isHidden;
    if ((r44 & 1)) goto label_0x05bad8;
    r45 = DY_SDK_CALL(CGRectIsEmpty, r44);
    if ((r45 & 1)) goto label_0x05bad8;
    r46 = layoutTopTip.bounds;
    r47 = DY_SDK_CALL(CGRectGetWidth, r46);
    if (d0 <= 0.0) goto label_0x05bad8;
    r48 = layoutTopTip.bounds;
    r49 = DY_SDK_CALL(CGRectGetHeight, r48);
    if (d12 <= 0.0) goto label_0x05bae8;
    r50 = [(id)r11 bounds];
    r51 = [(id)r11 safeAreaInsets];
    r52 = [(id)r11 convertRect:r12 toView:v3];
    r53 = layoutTopTip.bounds;
    r54 = [layoutTopTip convertRect:r12 toView:v3];
    r55 = DY_SDK_CALL(CGRectGetMaxX, r54, r12);
    r56 = DY_SDK_CALL(CGRectGetMaxX, r55, r12);
    r57 = DY_SDK_CALL(CGRectGetMinX, r56, r12);
    r58 = DY_SDK_CALL(CGRectGetWidth, r57, r12);
    r59 = DY_SDK_CALL(CGRectGetMaxY, r58, r12);
    r60 = DY_SDK_CALL(CGRectGetMinX, r59, r12);
    r61 = DY_SDK_CALL(CGRectGetMinY, r60, r12);
    goto label_0x05bae8;

label_0x05bae8: ;
    r62 = [self nativeTopTipTransform];
    r63 = DY_SDK_CALL(CGAffineTransformEqualToTransform, &local_0x30, &local_0x60);
    if ((r63 & 1)) goto label_0x05bb2c;
    if (d1 > 0.25) goto label_0x05bb2c;
    if (d1 <= 0.25) goto label_0x05bb78;

label_0x05bb2c: ;
    r64 = [self setAppliedTopTipTransform:&local_0x60];
    r65 = [self setMovedTopTip:&local_0x60];
    r66 = DY_SDK_CALL(CGAffineTransformEqualToTransform, &local_0x60, &local_0x30, &local_0x60);
    if ((r66 & 1)) goto label_0x05bb78;
    r67 = [layoutTopTip setTransform:&local_0x60];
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
    r1 = [clearNativePageBackground backgroundColor];
    r2 = [UIColor clearColor];
    r3 = [(id)r1 isEqual:r2];
    if ((r3 & 1)) goto label_0x05bc84;
    r4 = [self nativePageBackgrounds];
    if (r4) goto label_0x05bc18;
    r5 = [NSMapTable weakToStrongObjectsMapTable];
    r6 = [self setNativePageBackgrounds:r5];

label_0x05bc18: ;
    r7 = [self nativePageBackgrounds];
    r8 = [clearNativePageBackground backgroundColor];
    if (r8) goto label_0x05bc54;
    r9 = [NSNull null];

label_0x05bc54: ;
    r10 = [(id)r7 setObject:r9 forKey:clearNativePageBackground];
    if (r8) goto label_0x05bc64;
    r11 = [UIColor clearColor];
    r12 = [clearNativePageBackground setBackgroundColor:r11];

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
    r1 = [self nativePageBackgrounds];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x110 objects:(v29 - 0x100) count:16];
    if (!r2) goto label_0x05bd8c;

label_0x05bcd8: ;

label_0x05bcdc: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x05bcec;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x05bcec: ;
    r4 = [self nativePageBackgrounds];
    r5 = [(id)r4 objectForKey:v8[0]];
    r6 = [v8[0] backgroundColor];
    r7 = [UIColor clearColor];
    r8 = [(id)r6 isEqual:r7];
    if (!r8) goto label_0x05bd6c;
    r9 = [NSNull null];
    r10 = [v8[0] setBackgroundColor:((r5 == r9) ? 0 : r5)];
    if ((0 + 1) < r2) goto label_0x05bcdc;
    r11 = [(id)r1 countByEnumeratingWithState:&local_0x110 objects:(v29 - 0x100) count:16];
    if (r11) goto label_0x05bcd8;
    r12 = [self nativePageHidden];
    r13 = [(id)r12 countByEnumeratingWithState:&local_0xd0 objects:&local_0x2d0 count:16];
    if (!r13) goto label_0x05be28;

label_0x05bdb8: ;

label_0x05bdbc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x05bdcc;
    r14 = DY_SDK_CALL(objc_enumerationMutation, r12);

label_0x05bdcc: ;
    r15 = [v8[0] isHidden];
    if (!r15) goto label_0x05be10;
    r16 = [self nativePageHidden];
    r17 = [(id)r16 objectForKey:v8[0]];
    r18 = [(id)r17 boolValue];
    r19 = [v8[0] setHidden:r18];
    if ((0 + 1) < r13) goto label_0x05bdbc;
    r20 = [(id)r12 countByEnumeratingWithState:&local_0xd0 objects:&local_0x2d0 count:16];
    if (r20) goto label_0x05bdb8;
    r21 = [self nativePageClipping];
    r22 = [(id)r21 countByEnumeratingWithState:&local_0x90 objects:&local_0x250 count:16];
    if (!r22) goto label_0x05bebc;

label_0x05be54: ;
    if ((*v8) == (*v8)) goto label_0x05be64;
    r23 = DY_SDK_CALL(objc_enumerationMutation, r21);
    r24 = [(*v8)[0] clipsToBounds];
    if ((r24 & 1)) goto label_0x05bea4;
    r25 = [self nativePageClipping];
    r26 = [(id)r25 objectForKey:(*v8)[0]];
    r27 = [(id)r26 boolValue];
    r28 = [(*v8)[0] setClipsToBounds:r27];
    if ((0 + 1) < r22) goto label_0x05be58;
    r29 = [(id)r21 countByEnumeratingWithState:&local_0x90 objects:&local_0x250 count:16];
    if (r29) goto label_0x05be54;
    r30 = [self nativePageFrames];
    r31 = [(id)r30 countByEnumeratingWithState:&local_0x50 objects:&local_0x1d0 count:16];
    if (!r31) goto label_0x05bfa0;

label_0x05bee8: ;
    if ((*v8) == (*(*v8))) goto label_0x05bef8;
    r32 = DY_SDK_CALL(objc_enumerationMutation, r30);
    r33 = [self nativePageFrames];
    r34 = [(id)r33 objectForKey:(*v8)[0]];
    r35 = [self appliedPageFrames];
    r36 = [(id)r35 objectForKey:(*v8)[0]];
    if (!r36) goto label_0x05bf64;
    r37 = [(*v8)[0] frame];
    r38 = [(id)r36 CGRectValue];
    r39 = DY_SDK_CALL(CGRectEqualToRect, r38, (*v8)[0]);
    if (!r39) goto label_0x05bf64;
    r40 = [(id)r34 CGRectValue];
    r41 = [(*v8)[0] setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x05bf64: ;
    r42 = [(*v8)[0] superview];
    r43 = [(id)r42 setNeedsLayout];
    if ((0 + 1) < r31) goto label_0x05beec;
    r44 = [(id)r30 countByEnumeratingWithState:&local_0x50 objects:&local_0x1d0 count:16];
    if (r44) goto label_0x05bee8;
    r45 = [self maskedPageChrome];
    r46 = [(id)r45 countByEnumeratingWithState:&local_0x10 objects:&local_0x150 count:16];
    if (!r46) goto label_0x05bff8;

label_0x05bfc4: ;
    if ((*v8) == (*v8)) goto label_0x05bfd4;
    r47 = DY_SDK_CALL(objc_enumerationMutation, r45);
    r48 = hook_or_fn_0x0732ec((*v8)[0], 0);
    if ((0 + 1) < r46) goto label_0x05bfc8;
    r49 = [(id)r45 countByEnumeratingWithState:&local_0x10 objects:&local_0x150 count:16];
    if (r49) goto label_0x05bfc4;
    r50 = [self nativePageBackgrounds];
    r51 = [(id)r50 removeAllObjects];
    r52 = [self nativePageClipping];
    r53 = [(id)r52 removeAllObjects];
    r54 = [self nativePageFrames];
    r55 = [(id)r54 removeAllObjects];
    r56 = [self appliedPageFrames];
    r57 = [(id)r56 removeAllObjects];
    r58 = [self setNativeNavTopOffset:&local_0x10];
    r59 = [self setNativeTableBottomGap:&local_0x10];
    r60 = [self nativePageHidden];
    r61 = [(id)r60 removeAllObjects];
    r62 = [self maskedPageChrome];
    r63 = [(id)r62 removeAllObjects];
    if ((*stack_chk_guard) != (*v8)) goto label_0x05c0b0;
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
    r1 = [enableFullBleedForView clipsToBounds];
    if (!r1) goto label_0x05c128;
    r2 = [self nativePageClipping];
    if (r2) goto label_0x05c104;
    r3 = [NSMapTable weakToStrongObjectsMapTable];
    r4 = [self setNativePageClipping:r3];

label_0x05c104: ;
    r5 = [self nativePageClipping];
    r6 = [(id)r5 setObject:kCFBooleanTrue forKey:enableFullBleedForView];
    r7 = [enableFullBleedForView setClipsToBounds:0];

label_0x05c128: ;
    return;
}

// [0x05c134..0x05c280]
- (void)setFullBleedFrame:(CGRect)fullBleedFrame forView:(id)forView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v2, v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = fullBleedFrame.frame;
    r2 = DY_SDK_CALL(CGRectEqualToRect, r1, v30, fullBleedFrame, forView);
    if ((r2 & 1)) goto label_0x05c274;
    r3 = [self nativePageFrames];
    if (r3) goto label_0x05c1bc;
    r4 = [NSMapTable weakToStrongObjectsMapTable];
    r5 = [self setNativePageFrames:r4];
    r6 = [NSMapTable weakToStrongObjectsMapTable];
    r7 = [self setAppliedPageFrames:r6];

label_0x05c1bc: ;
    r8 = [self appliedPageFrames];
    r9 = [(id)r8 objectForKey:fullBleedFrame];
    if (!r9) goto label_0x05c1f8;
    r10 = [(id)r9 CGRectValue];
    r11 = DY_SDK_CALL(CGRectEqualToRect, r10, fullBleedFrame);
    if ((r11 & 1)) goto label_0x05c230;

label_0x05c1f8: ;
    r12 = [self nativePageFrames];
    r13 = [NSValue valueWithCGRect:v2];
    r14 = [(id)r12 setObject:r13 forKey:fullBleedFrame];

label_0x05c230: ;
    r15 = [self appliedPageFrames];
    r16 = [NSValue valueWithCGRect:v2];
    r17 = [(id)r15 setObject:r16 forKey:fullBleedFrame];
    r18 = [fullBleedFrame setFrame:CGRectMake(d0, d1, d2, d3)];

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
    r1 = [self baseVC];
    if (!r1) goto label_0x05cff4;
    r2 = [(id)r1 isViewLoaded];
    if (!r2) goto label_0x05cff4;
    r3 = [(id)r1 view];
    r4 = [TKKSConfig shared];
    r5 = [(id)r4 chatGlassEnabled];
    r6 = [self resolvedMessageListVC];
    if (!r6) goto label_0x05c320;
    r7 = [TKKSRuntime safeBoolFrom:r6 selectors:@[@"isMultiselect"] defaultValue:0];
    r8 = [self setIsMultiselectMode:r7];

label_0x05c320: ;
    r9 = [self backgroundView];
    if (!(r5 & 1)) goto label_0x05c3a8;
    if (!r9) goto label_0x05c514;
    r10 = [self backgroundView];
    r11 = [(id)r10 superview];
    if (r11 == r3) goto label_0x05c5b0;
    r12 = [self backgroundView];
    r13 = [(id)r3 insertSubview:r12 atIndex:0];
    goto label_0x05c610;
    r14 = [(id)r11 setHidden:1];
    r15 = [self editorialNavBar];
    r16 = [(id)r15 setHidden:1];
    r17 = [self telegramOverlay];
    r18 = [(id)r17 setHidden:1];
    r19 = [self telegramOverlay];
    r20 = [(id)r19 restoreStreakView];
    r21 = [self topFadeView];
    r22 = [(id)r21 setHidden:1];
    r23 = [self restoreNativePageAppearance];
    r24 = [self applyNativeNaviBarMaskState];
    r25 = [self restorePushGuideBannersInView:r3 depth:9];
    r26 = [self groupTabsBar];
    r27 = [self effectiveLightBackdrop];
    r28 = hook_or_fn_0x073c34(r26, r27, r3, 9);
    r29 = [self polishInputBar];
    r30 = [self resolvedTableView];
    r31 = [(id)r30 tableHeaderView];
    r32 = [self restoreHiddenAvatarsAndBubblesIn:r31 depth:7];
    r33 = hook_or_fn_0x06fc8c(r31, r27, r31, 7);
    if (!r33) goto label_0x05c49c;
    r34 = [self syncBackdropAndContrast];

label_0x05c49c: ;
    r35 = [self layoutOverlays];
    r36 = [(id)r30 visibleCells];
    r37 = [(id)r36 countByEnumeratingWithState:&local_0x1f0 objects:(v29 - 0x100) count:16];
    if (!r37) goto label_0x05cfdc;

label_0x05c4d4: ;

label_0x05c4d8: ;
    if ((*v8) == (*v8)) goto label_0x05c4e8;
    r38 = DY_SDK_CALL(objc_enumerationMutation, r36);

label_0x05c4e8: ;
    r39 = [self polishMessageCell:v8[0]];
    if ((0 + 1) < r37) goto label_0x05c4d8;
    r40 = [(id)r36 countByEnumeratingWithState:&local_0x1f0 objects:(v29 - 0x100) count:16];
    if (r40) goto label_0x05c4d4;
    goto label_0x05cfdc;

label_0x05c514: ;
    r41 = [(id)r36 bounds];
    r42 = [[TKKSBackgroundView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r43 = [(id)r42 setTag:0xf0425];
    r44 = [(id)r42 setWallpaperScope:3];
    r45 = [(id)r42 setUserInteractionEnabled:0];
    *&local_0x1e8 = /* weak */ self;
    r46 = [(id)r42 setOnBackdropLuminanceChanged:&local_0x1c0];
    r47 = [self setBackgroundView:r42];
    r48 = [(id)r36 insertSubview:r42 atIndex:0];
    goto label_0x05c614;

label_0x05c5b0: ;
    r49 = [&local_0x1c0 subviews];
    r50 = [(id)r49 firstObject];
    r51 = [self backgroundView];
    if (r50 == r51) goto label_0x05c614;
    r52 = [self backgroundView];
    r53 = [&local_0x1c0 sendSubviewToBack:r52];

label_0x05c614: ;
    r54 = [self backgroundView];
    r55 = [(id)r54 reloadFromConfig];
    r56 = [self topFadeView];
    if (!(r56 == 0)) goto label_0x05c6dc;
    r57 = [[UIView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r58 = [(id)r57 setTag:((0 + 1) + 3)];
    r59 = [(id)r57 setUserInteractionEnabled:0];
    r60 = CAGradientLayer.layer;
    r61 = [(id)r60 setStartPoint:0];
    r62 = [(id)r60 setEndPoint:0];
    r63 = [(id)r57 layer];
    r64 = [(id)r63 addSublayer:r60];
    r65 = [self setTopFadeView:r57];
    r66 = [self setTopFadeGradient:r60];
    r67 = [&local_0x1c0 addSubview:r57];

label_0x05c6dc: ;
    r68 = [self editorialNavBar];
    if ((r68 == 0)) goto label_0x05c750;
    r69 = [self editorialNavBar];
    r70 = [(id)r69 superview];
    if (((r70 == &local_0x1c0) & 1)) goto label_0x05c834;
    r71 = [self editorialNavBar];
    r72 = [&local_0x1c0 addSubview:r71];
    goto label_0x05c830;

label_0x05c750: ;
    r73 = [[TKKSChatEditorialNavBar alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r74 = [(id)r73 setTag:((0 + 1) + 1)];
    *&local_0x1e8 = /* weak */ self;
    r75 = [(id)r73 setOnTapBack:&local_0x198];
    r76 = [(id)r73 setOnTapCall:&local_0x170];
    r77 = [(id)r73 setOnTapAvatarDetail:&local_0x148];
    r78 = [self setEditorialNavBar:r73];
    r79 = [&local_0x1c0 addSubview:r73];

label_0x05c834: ;
    r80 = [(id)r6 viewIfLoaded];
    r81 = [self clearNativePageBackground:r80];
    r82 = [self resolvedTableView];
    if (!r82) goto label_0x05c97c;
    r83 = [self clearNativePageBackground:r82];
    r84 = [(id)r82 backgroundView];
    if (!r84) goto label_0x05c93c;
    r85 = [(id)r82 backgroundView];
    r86 = [(id)r85 isHidden];
    if ((r86 & 1)) goto label_0x05c93c;
    r87 = [self nativePageHidden];
    if (!(r87 == 0)) goto label_0x05c8ec;
    r88 = [NSMapTable weakToStrongObjectsMapTable];
    r89 = [self setNativePageHidden:r88];

label_0x05c8ec: ;
    r90 = [self nativePageHidden];
    r91 = [(id)r82 backgroundView];
    r92 = [(id)r90 setObject:kCFBooleanFalse forKey:r91];
    r93 = [(id)r82 backgroundView];
    r94 = [(id)r93 setHidden:1];

label_0x05c93c: ;
    r95 = [TKKSRuntime safeObjectFrom:r6 selectors:@[@"emptyBackgroundView"]];
    r96 = [UIView class];
    r97 = DY_SDK_CALL(objc_opt_isKindOfClass, r95, r96, r6, @[@"emptyBackgroundView"]);
    if (!(r97 & 1)) goto label_0x05c978;
    r98 = [self clearNativePageBackground:r95];

label_0x05c97c: ;
    r99 = [(id)r4 chatStyle];
    if (r99 != 2) goto label_0x05c9b0;
    r100 = [self telegramOverlay];
    if ((r100 == 0)) goto label_0x05ca40;

label_0x05c9b0: ;
    r101 = [self telegramOverlay];
    if (!r101) goto label_0x05ca1c;
    r102 = [self telegramOverlay];
    r103 = [(id)r102 superview];
    if (((r103 == &local_0x1c0) & 1)) goto label_0x05ca1c;
    r104 = [self telegramOverlay];
    r105 = [&local_0x1c0 addSubview:r104];

label_0x05ca1c: ;
    if (r99 == 2) goto label_0x05cb1c;
    r106 = [self telegramOverlay];
    r107 = [(id)r106 setHidden:1];
    goto label_0x05cb44;

label_0x05ca40: ;
    r108 = [&local_0x1c0 bounds];
    r109 = [[TKKSChatTelegramOverlayView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    *&local_0x1e8 = /* weak */ self;
    r110 = [(id)r109 setOnTapBack:&local_0x120];
    r111 = [(id)r109 setOnTapCall:&local_0xf8];
    r112 = [(id)r109 setOnTapDetail:&local_0xd0];
    r113 = [self setTelegramOverlay:r109];
    r114 = [&local_0x1c0 addSubview:r109];

label_0x05cb1c: ;
    r115 = [(id)v0 isMultiselectMode];
    r116 = [self telegramOverlay];
    r117 = [(id)r116 setHidden:r115];
    r118 = [self isMultiselectMode];
    if (!(r118 & 1)) goto label_0x05cb60;

label_0x05cb44: ;
    r119 = [self telegramOverlay];
    r120 = [(id)r119 restoreStreakView];
    goto label_0x05cb74;

label_0x05cb60: ;
    r121 = [self telegramOverlay];
    r122 = [(id)r121 refreshAppearance];

label_0x05cb74: ;
    r123 = [self isMultiselectMode];
    r124 = [self editorialNavBar];
    r125 = [(id)r124 setHidden:v2];
    r126 = [self topFadeView];
    r127 = [(id)r126 setHidden:1];
    r128 = [self applyNativeNaviBarMaskState];
    r129 = [self isMultiselectMode];
    if (!(r129 & 1)) goto label_0x05cbd8;
    goto label_0x05cbe8;

label_0x05cbd8: ;
    r130 = [&local_0x1c0 subviews];
    r131 = [(id)r130 countByEnumeratingWithState:&local_0x90 objects:&local_0x2b0 count:16];
    if (!r131) goto label_0x05ce84;

label_0x05cc30: ;

label_0x05cc34: ;
    if ((*v8) == (*((r99 != 2) ? w8 : (0 + 1)))) goto label_0x05cc44;
    r132 = DY_SDK_CALL(objc_enumerationMutation, r130);

label_0x05cc44: ;
    r133 = [self backgroundView];
    if (v8[0] == r133) goto label_0x05ce64;
    r134 = [self editorialNavBar];
    if (v8[0] == r134) goto label_0x05ce44;
    r135 = [self topFadeView];
    if (v8[0] == r135) goto label_0x05ce4c;
    r136 = [self timelineAxisLine];
    if (v8[0] == r136) goto label_0x05ce58;
    r137 = [self telegramOverlay];
    if ((((v8[0] != r137) ? (r6 == 0) : (0 + 1)) & 1)) goto label_0x05cd04;
    r138 = [(id)r6 view];
    if (((v8[0] == r138) & 1)) goto label_0x05ce68;
    r139 = [v8[0] frame];
    r140 = DY_SDK_CALL(CGRectGetMinY, r139);
    if (d0 hi d9) goto label_0x05ce68;
    r141 = [v8[0] frame];
    r142 = DY_SDK_CALL(CGRectGetHeight, r141);
    if (d0 < 32) goto label_0x05ce68;
    r143 = [v8[0] frame];
    r144 = DY_SDK_CALL(CGRectGetHeight, r143);
    if (d0 hi d10) goto label_0x05ce68;
    r145 = [v8[0] frame];
    r146 = DY_SDK_CALL(CGRectGetWidth, r145);
    r147 = [(id)r3 bounds];
    if (d8 < (d2 * d11)) goto label_0x05ce68;
    r148 = [v8[0] class];
    r149 = DY_SDK_CALL(NSStringFromClass, r148);
    r150 = [UIVisualEffectView class];
    r151 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r150);
    if ((r151 & 1)) goto label_0x05cddc;
    r152 = [(id)r149 containsString:@"Navi"];
    if ((r152 & 1)) goto label_0x05cddc;
    r153 = [(id)r149 containsString:@"NavigationBar"];
    if ((r153 & 1)) goto label_0x05cddc;
    r154 = [(id)r149 containsString:@"NavBar"];
    if ((r154 & 1)) goto label_0x05cddc;
    r155 = [(id)r149 containsString:@"TopBar"];
    if (!r155) goto label_0x05ce64;

label_0x05cddc: ;
    r156 = [self maskedPageChrome];
    if (!(r156 == 0)) goto label_0x05ce18;
    r157 = [NSHashTable weakObjectsHashTable];
    r158 = [self setMaskedPageChrome:r157];

label_0x05ce18: ;
    r159 = [self maskedPageChrome];
    r160 = [(id)r159 addObject:v8[0]];
    r161 = hook_or_fn_0x0732ec(v8[0], ((r99 != 2) ? w8 : (0 + 1)), v8[0]);
    goto label_0x05ce64;
    goto label_0x05ce64;
    goto label_0x05ce64;
    if ((0 + 1) < r131) goto label_0x05cc34;
    r162 = [(id)r130 countByEnumeratingWithState:&local_0x90 objects:&local_0x2b0 count:16];
    if (r162) goto label_0x05cc30;
    r163 = [(id)r4 chatHidePushGuide];
    if (!r163) goto label_0x05cea8;
    r164 = [self hidePushGuideBannersInView:r3 depth:9];
    goto label_0x05ceb8;

label_0x05cea8: ;
    r165 = [self restorePushGuideBannersInView:r3 depth:9];

label_0x05ceb8: ;
    r166 = [self syncBackdropAndContrast];
    r167 = [self syncHeaderData];
    r168 = [self applyNativeTimeHeadersHidden];
    r169 = [self layoutOverlays];
    r170 = [self polishInputBar];
    if (((r82 == 0) & 1)) goto label_0x05d00c;
    r171 = [(id)r82 tableHeaderView];
    if (!r171) goto label_0x05cf54;
    r172 = hook_or_fn_0x06fc8c(r171);
    if (!r172) goto label_0x05cf54;
    r173 = [(id)r82 tableHeaderView];
    r174 = [self effectiveLightBackdrop];
    r175 = [(id)r82 bounds];
    r176 = DY_SDK_CALL(CGRectGetWidth, r175);
    r177 = [self styleBubblesAndTextIn:r173 isFromMe:0 isLight:r174 cellWidth:0 isMediaCell:0 bubbleTone:6 depth:r82];
    goto label_0x05cf70;

label_0x05cf54: ;
    r178 = [(id)r82 tableHeaderView];
    r179 = [self restoreHiddenAvatarsAndBubblesIn:r178 depth:7];
    r180 = [(id)r82 visibleCells];
    r181 = [(id)r180 countByEnumeratingWithState:&local_0x50 objects:&local_0x230 count:16];
    if (!r181) goto label_0x05cfdc;

label_0x05cfa0: ;
    if ((*v8) == (*v8)) goto label_0x05cfb0;
    r182 = DY_SDK_CALL(objc_enumerationMutation, r180);

label_0x05cfb0: ;
    r183 = [self polishMessageCell:v8[0]];
    if ((0 + 1) < r181) goto label_0x05cfa4;
    r184 = [(id)r180 countByEnumeratingWithState:&local_0x50 objects:&local_0x230 count:16];
    if (r184) goto label_0x05cfa0;
    if ((*stack_chk_guard) != v8) goto label_0x05d014;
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
    r1 = [self baseVC];
    if (!r1) goto label_0x05db24;
    r2 = [(id)r1 isViewLoaded];
    if (!r2) goto label_0x05db24;
    r3 = [(id)r1 view];
    r4 = [(id)r3 bounds];
    if (d2 > 40) goto label_0x05db20;
    r5 = [self backgroundView];
    r6 = [(id)r5 setFrame:CGRectMake(80, d1, d2, d3)];
    r7 = [(id)r3 safeAreaInsets];
    if (80 <= 10) goto label_0x05d12c;
    r8 = [(id)r3 safeAreaInsets];
    goto label_0x05d130;

label_0x05d130: ;
    r9 = [self editorialNavBar];
    r10 = [(id)r9 setFrame:CGRectMake(0.0, d1, d2, d3)];
    r11 = [self topFadeView];
    r12 = [(id)r11 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r13 = [self topFadeView];
    r14 = [(id)r13 bounds];
    r15 = [self topFadeGradient];
    r16 = [(id)r15 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r17 = [TKKSConfig shared];
    r18 = [(id)r17 chatGlassEnabled];
    if (!r18) goto label_0x05d22c;
    r19 = [(id)r17 chatTopMistEnabled];
    if (!r19) goto label_0x05d22c;
    r20 = [self topFeatherMist];
    if (r20) goto label_0x05d224;
    r21 = [[TKKSFeatherMistView alloc] initWithBottom:0];
    r22 = [self setTopFeatherMist:r21];

label_0x05d224: ;
    goto label_0x05d230;

label_0x05d22c: ;

label_0x05d230: ;
    r23 = [self topFeatherMist];
    if (!r23) goto label_0x05d414;
    r24 = [self topFeatherMist];
    r25 = [(id)r24 setHidden:r23];
    if ((r23 & 1)) goto label_0x05d414;
    r26 = [(id)r17 chatTopMistRange];
    r27 = [self topFeatherMist];
    r28 = [(id)r27 frame];
    r29 = DY_SDK_CALL(CGRectEqualToRect, r28, r23);
    if ((r29 & 1)) goto label_0x05d2b8;
    r30 = [self topFeatherMist];
    r31 = [(id)r30 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r32 = [self effectiveLightBackdrop];
    r33 = [self topFeatherMist];
    r34 = [(id)r33 setLightBackdrop:r32];
    r35 = [self backgroundView];
    r36 = [(id)r35 hasActiveBackdropImage];
    r37 = [self topFeatherMist];
    r38 = [(id)r37 setHasWallpaper:r36];
    r39 = [(id)r17 chatTopMistIntensity];
    r40 = [self topFeatherMist];
    r41 = [(id)r40 setIntensity:r36];
    r42 = [self topFeatherMist];
    r43 = [(id)r42 refreshAppearance];
    r44 = [self editorialNavBar];
    if (!r44) goto label_0x05d390;
    r45 = [self editorialNavBar];
    r46 = [(id)r45 superview];
    if (r46 == r3) goto label_0x05d3dc;

label_0x05d390: ;
    r47 = [self topFeatherMist];
    r48 = [(id)r47 superview];
    if (r48 == r3) goto label_0x05d414;
    r49 = [self topFeatherMist];
    r50 = [(id)r3 addSubview:r49];
    goto label_0x05d410;

label_0x05d3dc: ;
    r51 = [self topFeatherMist];
    r52 = [self editorialNavBar];
    r53 = [(id)r3 insertSubview:r51 belowSubview:r52];

label_0x05d414: ;
    r54 = [(id)r17 chatGlassEnabled];
    if (!r54) goto label_0x05d434;
    r55 = [(id)r17 chatBottomMistEnabled];
    if (!r55) goto label_0x05d434;
    r56 = [self usesNativeKeyboardLayout];
    if (!(r56 & 1)) goto label_0x05d718;

label_0x05d434: ;

label_0x05d438: ;
    r57 = [self bottomFeatherMist];
    if (!r57) goto label_0x05d7d4;
    r58 = [self bottomFeatherMist];
    r59 = [(id)r58 setHidden:r57];
    if ((r57 & 1)) goto label_0x05d7d4;
    r60 = [(id)r17 chatBottomMistRange];
    r61 = [self bottomFeatherMist];
    r62 = [(id)r61 frame];
    r63 = DY_SDK_CALL(CGRectEqualToRect, r62, r57);
    if ((r63 & 1)) goto label_0x05d4d4;
    r64 = [self bottomFeatherMist];
    r65 = [(id)r64 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r66 = [self effectiveLightBackdrop];
    r67 = [self bottomFeatherMist];
    r68 = [(id)r67 setLightBackdrop:r66];
    r69 = [self backgroundView];
    r70 = [(id)r69 hasActiveBackdropImage];
    r71 = [self bottomFeatherMist];
    r72 = [(id)r71 setHasWallpaper:r70];
    r73 = [(id)r17 chatBottomMistIntensity];
    r74 = [self bottomFeatherMist];
    r75 = [(id)r74 setIntensity:r70];
    r76 = [self bottomFeatherMist];
    r77 = [(id)r76 refreshAppearance];
    r78 = [self quickActionBar];
    if (!r78) goto label_0x05d5ec;

label_0x05d57c: ;
    r79 = [(id)r78 superview];
    if (!r79) goto label_0x05d5d0;
    r80 = [(id)r78 superview];
    if (r80 == r3) goto label_0x05d5d0;
    r81 = [(id)r78 superview];
    if (!r81) goto label_0x05d5ec;
    goto label_0x05d57c;

label_0x05d5d0: ;
    r82 = [(id)r81 superview];
    if (r82 == r3) goto label_0x05d738;

label_0x05d5ec: ;
    r83 = [self resolvedInputVC];
    r84 = [(id)r83 viewIfLoaded];

label_0x05d60c: ;
    if (!v0) goto label_0x05d680;
    r85 = [(id)v0 superview];
    if (!r85) goto label_0x05d664;
    r86 = [(id)v0 superview];
    if (r86 == r3) goto label_0x05d664;
    r87 = [(id)v0 superview];
    goto label_0x05d60c;

label_0x05d664: ;
    r88 = [(id)v0 superview];
    if (r88 == r3) goto label_0x05d744;
    r89 = [self editorialNavBar];
    if (!r89) goto label_0x05d6cc;
    r90 = [self editorialNavBar];
    r91 = [(id)r90 superview];
    if (r91 == r3) goto label_0x05d794;

label_0x05d6cc: ;
    r92 = [self bottomFeatherMist];
    r93 = [(id)r92 superview];
    if (r93 == r3) goto label_0x05d76c;
    r94 = [self bottomFeatherMist];
    r95 = [(id)r3 addSubview:r94];
    goto label_0x05d7c4;

label_0x05d718: ;
    r96 = [self bottomFeatherMist];
    if (!r96) goto label_0x05d774;
    goto label_0x05d438;
    goto label_0x05d74c;

label_0x05d74c: ;
    r97 = [self bottomFeatherMist];
    r98 = [(id)r3 insertSubview:r97 belowSubview:r96];
    goto label_0x05d7c8;

label_0x05d76c: ;
    goto label_0x05d7cc;

label_0x05d774: ;
    r99 = [[r91[0x30] alloc] initWithBottom:1];
    r100 = [self setBottomFeatherMist:r99];
    goto label_0x05d438;

label_0x05d794: ;
    r101 = [self bottomFeatherMist];
    r102 = [self editorialNavBar];
    r103 = [(id)r3 insertSubview:r101 belowSubview:r102];

label_0x05d7c4: ;

label_0x05d7d4: ;
    r104 = [self quickActionBar];
    if (!r104) goto label_0x05d838;
    r105 = [self quickActionBar];
    r106 = [(id)r17 chatGlassEnabled];
    if (!r106) goto label_0x05d820;
    r107 = [(id)r17 chatQuickActionGlassEnabled];
    if (!r107) goto label_0x05d820;
    r108 = hook_or_fn_0x074bb0(r107);
    goto label_0x05d824;

label_0x05d820: ;
    r109 = [self effectiveLightBackdrop];
    r110 = hook_or_fn_0x074bfc(r105, 0, r109);

label_0x05d838: ;
    r111 = [TKKSConfig shared];
    r112 = [self resolvedMessageListVC];
    r113 = [self resolvedTableView];
    r114 = [(id)r111 chatGlassEnabled];
    if (!r114) goto label_0x05d88c;
    r115 = [self isMultiselectMode];
    if (r112) goto label_0x05d894;
    goto label_0x05d948;

label_0x05d88c: ;
    if (!r112) goto label_0x05d948;
    r116 = [(id)r112 isViewLoaded];
    if (!r116) goto label_0x05d948;
    if (!r113) goto label_0x05d948;
    r117 = [self isGuardingCallList];
    if ((r117 & 1)) goto label_0x05d94c;
    r118 = [self nativeTailAfterKeyboard];
    if ((r118 & 1)) goto label_0x05d94c;
    r119 = [self usesNativeKeyboardLayout];
    if ((r119 & 1)) goto label_0x05d94c;
    if (!0) goto label_0x05db44;
    r120 = [(id)r112 view];
    r121 = [self enableFullBleedForView:r120];
    r122 = [self enableFullBleedForView:r113];
    r123 = [(id)r112 view];
    r124 = [(id)r123 frame];
    r125 = [(id)r112 view];
    r126 = [(id)r125 superview];
    if (r126 > r3) goto label_0x05db5c;
    goto label_0x05db90;

label_0x05d948: ;
    if (!r113) goto label_0x05d9ac;

label_0x05d94c: ;
    r127 = [self appliedExtraTableBottom];
    if (d0 <= 0.5) goto label_0x05d9ac;
    r128 = [self appliedExtraTableBottom];
    r129 = [(id)r113 contentInset];
    r130 = [(id)r113 setContentInset:v2];
    r131 = [(id)r113 verticalScrollIndicatorInsets];
    r132 = [(id)r113 setVerticalScrollIndicatorInsets:v2];
    r133 = [self setAppliedExtraTableBottom:v2];
    r134 = [self setNativeTableBottomGap:v2];

label_0x05d9ac: ;
    r135 = [self editorialNavBar];
    r136 = [(id)r135 superview];
    if (r136 == r3) goto label_0x05d9e0;
    goto label_0x05da3c;

label_0x05d9e0: ;
    r137 = [self editorialNavBar];
    r138 = [(id)r137 isHidden];
    if ((r138 & 1)) goto label_0x05da40;
    r139 = [self applyNativeNaviBarMaskState];
    r140 = [self topFadeView];
    r141 = [(id)r140 setHidden:1];
    r142 = [self editorialNavBar];
    r143 = [(id)r3 bringSubviewToFront:r142];

label_0x05da40: ;
    r144 = [self telegramOverlay];
    r145 = [(id)r144 superview];
    if (r145 == r3) goto label_0x05da74;
    goto label_0x05dae8;

label_0x05da74: ;
    r146 = [self telegramOverlay];
    r147 = [(id)r146 isHidden];
    if ((r147 & 1)) goto label_0x05daec;
    r148 = [self applyNativeNaviBarMaskState];
    r149 = [self topFadeView];
    r150 = [(id)r149 setHidden:1];
    r151 = [self telegramOverlay];
    r152 = [(id)r151 setFrame:CGRectMake(d0, d1, d2, d3)];
    r153 = [self telegramOverlay];
    r154 = [(id)r3 bringSubviewToFront:r153];

label_0x05daec: ;
    r155 = [self syncTimelineAxis];
    r156 = [self nativeTopTip];
    r157 = [self layoutTopTip:r156];

label_0x05db24: ;
    return;

label_0x05db44: ;
    r158 = [self setNativeTableBottomGap:v2];
    goto label_0x05e414;

label_0x05db5c: ;
    if (d15 <= 160) goto label_0x05db90;
    r159 = [self didShowChat];
    if (!r159) goto label_0x05dcd4;
    r160 = hook_or_fn_0x072d64(r113, r3);
    goto label_0x05dcd8;

label_0x05db90: ;
    r161 = [(id)r112 view];
    r162 = [(id)r161 superview];
    if (!r162) goto label_0x05dda4;
    r163 = [(id)r112 view];
    r164 = [(id)r163 superview];
    if (r164 == r3) goto label_0x05dd98;
    r165 = [(id)r112 view];
    r166 = [(id)r165 superview];
    r167 = [(id)r166 superview];
    if (r167 != r3) goto label_0x05dd88;
    r168 = [(id)r112 view];
    r169 = [(id)r168 superview];
    r170 = [(id)r169 frame];
    if (d1 <= 4) goto label_0x05dd78;
    r171 = [(id)r112 view];
    r172 = [(id)r171 superview];
    r173 = [(id)r172 frame];
    if (d12 <= 160) goto label_0x05dda8;
    r174 = [self didShowChat];
    if (!r174) goto label_0x05e694;
    r175 = hook_or_fn_0x072d64(r113, r3);
    goto label_0x05e698;

label_0x05dcd4: ;
    r176 = [self setNativeNavTopOffset:v2];
    r177 = [(id)r112 view];
    r178 = [self setFullBleedFrame:r177 forView:v3];
    r179 = [(id)r113 frame];
    r180 = [(id)r113 superview];
    r181 = [(id)r112 view];
    if (r180 == r181) goto label_0x05dd5c;

label_0x05dd50: ;
    goto label_0x05def8;

label_0x05dd5c: ;
    if (d15 <= 1) goto label_0x05de70;
    goto label_0x05dea4;

label_0x05dd88: ;

label_0x05dd98: ;

label_0x05dda8: ;
    r182 = [(id)r113 superview];
    r183 = [(id)r112 view];
    if (r182 != r183) goto label_0x05de1c;
    r184 = [(id)r113 frame];
    if (d1 <= 4) goto label_0x05de1c;
    r185 = [(id)r113 frame];
    if (d12 <= 160) goto label_0x05de24;
    r186 = [self didShowChat];
    if (!r186) goto label_0x05ded4;
    r187 = hook_or_fn_0x072d64(r113, r3);
    goto label_0x05ded8;

label_0x05de24: ;
    r188 = [self nativeNavTopOffset];
    if (d0 <= 4) goto label_0x05de44;
    r189 = [self nativeNavTopOffset];
    goto label_0x05de58;

label_0x05de44: ;
    r190 = [(id)v0 appliedExtraTableTop];
    if (d0 <= 0.5) goto label_0x05de64;
    r191 = [self appliedExtraTableTop];

label_0x05de58: ;
    goto label_0x05def8;

label_0x05de64: ;
    goto label_0x05def8;

label_0x05de70: ;
    r192 = [(id)r112 view];
    r193 = [(id)r192 bounds];
    if (d14 <= 1) goto label_0x05def8;

label_0x05dea4: ;
    r194 = [(id)r112 view];
    r195 = [(id)r194 bounds];
    r196 = [self setFullBleedFrame:r113 forView:v3];
    goto label_0x05def8;

label_0x05ded4: ;
    r197 = [(id)r113 frame];
    r198 = [self setNativeNavTopOffset:v2];
    r199 = [(id)r113 frame];
    r200 = [self setFullBleedFrame:r113 forView:v3];

label_0x05def8: ;
    r201 = [self resolvedInputVC];
    r202 = [(id)r201 viewIfLoaded];
    if (!r202) goto label_0x05df90;
    r203 = [(id)r202 window];
    r204 = [(id)r3 window];
    if (r203 != r204) goto label_0x05df90;
    r205 = [(id)r202 superview];
    r206 = [(id)r202 frame];
    r207 = [(id)r205 convertPoint:r3 toView:v3];
    if (d12 > (d11 + -210)) goto label_0x05e17c;

label_0x05df90: ;
    r208 = [(id)r112 view];
    r209 = [(id)r208 superview];
    r210 = [(id)r112 view];
    if (r209 == r3) goto label_0x05e024;
    r211 = [(id)r210 superview];
    if (!r211) goto label_0x05e030;
    r212 = [(id)r112 view];
    r213 = [(id)r212 superview];
    r214 = [(id)r213 superview];
    if (r214 == r3) goto label_0x05e038;
    goto label_0x05e06c;

label_0x05e024: ;
    goto label_0x05e080;

label_0x05e030: ;
    goto label_0x05e07c;

label_0x05e038: ;
    r215 = [(id)r112 view];
    r216 = [(id)r215 superview];

label_0x05e06c: ;

label_0x05e07c: ;
    if (!r216) goto label_0x05e0e4;
    r217 = [(id)r216 frame];
    r218 = DY_SDK_CALL(CGRectGetMaxY, r217);
    if ((d11 - d0) <= 20) goto label_0x05e0ec;
    if ((d11 - d0) <= 220) goto label_0x05e0ec;
    r219 = [self didShowChat];
    if (!r219) goto label_0x05e190;
    if (0) goto label_0x05e194;
    r220 = hook_or_fn_0x072d64(r113, r3);
    goto label_0x05e194;

label_0x05e0e4: ;
    goto label_0x05e104;

label_0x05e0ec: ;
    if (d14 ls 4) goto label_0x05e10c;
    r221 = [self setNativeTableBottomGap:v2];

label_0x05e104: ;
    goto label_0x05e40c;
    r222 = [self foldedDockTopInChatView:r3];
    if (!r202) goto label_0x05e2d0;
    if (d14 <= 10) goto label_0x05e2d0;
    r223 = [(id)r202 window];
    r224 = [(id)r3 window];
    if (r223 == r224) goto label_0x05e260;
    goto label_0x05e2d0;

label_0x05e17c: ;
    r225 = [self setNativeTableBottomGap:v2];
    goto label_0x05e410;

label_0x05e190: ;
    r226 = [self setNativeTableBottomGap:v2];
    r227 = [(id)r224 frame];
    r228 = [self setFullBleedFrame:r224 forView:v3];
    r229 = [(id)r112 view];
    if (r224 == r229) goto label_0x05e200;
    r230 = [(id)r224 bounds];
    r231 = [(id)r112 view];
    r232 = [self setFullBleedFrame:r231 forView:v3];

label_0x05e200: ;
    r233 = [(id)r113 superview];
    r234 = [(id)r112 view];
    if (r233 != r234) goto label_0x05e254;
    r235 = [(id)r112 view];
    r236 = [(id)r235 bounds];
    r237 = [self setFullBleedFrame:r113 forView:v3];

label_0x05e254: ;
    goto label_0x05e40c;
    r238 = [0 isHidden];
    if ((r238 & 1)) goto label_0x05e2d0;
    r239 = [(id)r202 superview];
    r240 = [(id)r202 frame];
    r241 = [(id)r239 convertPoint:r3 toView:v3];

label_0x05e2d0: ;
    r242 = [self quickActionBar];
    if (!r242) goto label_0x05e368;
    r243 = [self quickActionBar];
    r244 = [(id)r243 window];
    r245 = [(id)r3 window];
    if (r244 == r245) goto label_0x05e334;
    goto label_0x05e360;

label_0x05e334: ;
    r246 = [self quickActionBar];
    r247 = [(id)r246 isHidden];
    if (!(r247 & 1)) goto label_0x05e5ec;

label_0x05e360: ;

label_0x05e368: ;
    r248 = [self nativeTableBottomGap];
    r249 = [(id)r113 superview];
    r250 = [(id)r112 view];
    if (r249 == r250) goto label_0x05e3a8;
    goto label_0x05e400;
    r251 = [(id)r113 frame];
    r252 = DY_SDK_CALL(CGRectGetHeight, r251);
    r253 = [(id)r112 view];
    r254 = [(id)r253 bounds];
    r255 = DY_SDK_CALL(CGRectGetHeight, r254);
    if (d12 <= 1) goto label_0x05e404;
    r256 = [(id)r112 view];
    r257 = [(id)r256 bounds];
    r258 = [self setFullBleedFrame:r113 forView:v3];

label_0x05e404: ;

label_0x05e414: ;
    r259 = [self appliedExtraTableTop];
    r260 = [self appliedExtraTableBottom];
    if (d15 <= 0.5) goto label_0x05e5d8;
    r261 = [self didShowChat];
    if (!r261) goto label_0x05e468;
    if (d14) goto label_0x05e468;
    r262 = hook_or_fn_0x072d64(r113, r3);

label_0x05e468: ;
    r263 = [(id)r113 contentInset];
    r264 = [self resolvedInputVC];
    r265 = DY_SDK_CALL(objc_getAssociatedObject, r264, g_data_0x88b1b8);
    if (d15 <= 0.5) goto label_0x05e53c;
    r266 = [(id)r265 hasAppliedTailTopInset];
    if (!r266) goto label_0x05e53c;
    r267 = [(id)r265 spacingTable];
    if (r267 == r113) goto label_0x05e4f0;
    goto label_0x05e53c;

label_0x05e4f0: ;
    r268 = [(id)r265 appliedTailTopInset];
    if (d1 hi 0.5) goto label_0x05e53c;
    r269 = [(id)r265 nativeTailTopInset];
    r270 = [(id)r265 setNativeTailTopInset:v2];
    r271 = [(id)r265 setAppliedTailTopInset:v2];

label_0x05e53c: ;
    r272 = [(id)r113 setContentInset:v2];
    r273 = [(id)r113 verticalScrollIndicatorInsets];
    r274 = [(id)r113 setVerticalScrollIndicatorInsets:v2];
    r275 = [self setAppliedExtraTableTop:v2];
    r276 = [self setAppliedExtraTableBottom:v2];

label_0x05e5d8: ;
    if (!r262) goto label_0x05e5e4;
    r277 = (r262[0x10])(r262);
    goto label_0x05d9ac;

label_0x05e5ec: ;
    r278 = [r253[0xd70] shared];
    r279 = [(id)r278 chatHideQuickActionBar];
    if ((r279 & 1)) goto label_0x05e368;
    r280 = [self quickActionBar];
    r281 = [self quickActionBar];
    r282 = [(id)r281 bounds];
    r283 = [(id)r280 convertRect:r3 toView:v3];
    goto label_0x05e368;

label_0x05e694: ;

label_0x05e698: ;
    r284 = [(id)r112 view];
    r285 = [(id)r284 superview];
    r286 = [self enableFullBleedForView:r285];
    r287 = [(id)r285 frame];
    r288 = [self setNativeNavTopOffset:r285];
    r289 = [(id)r285 frame];
    r290 = [self setFullBleedFrame:r285 forView:v3];
    r291 = [(id)r285 bounds];
    r292 = [(id)r112 view];
    r293 = [self setFullBleedFrame:r292 forView:v3];
    r294 = [(id)r113 superview];
    r295 = [(id)r112 view];
    if (r294 != r295) goto label_0x05e760;
    r296 = [(id)r112 view];
    r297 = [(id)r296 bounds];
    r298 = [self setFullBleedFrame:r113 forView:v3];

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
    r1 = [self baseVC];
    r2 = [(id)r1 viewIfLoaded];
    r3 = [TKKSConfig shared];
    r4 = hook_or_fn_0x06fc8c(r3, v30);
    if (!r4) goto label_0x05e7e8;
    r5 = [(id)r3 chatStyle];
    if (r5) goto label_0x05e7e8;
    r6 = [(id)r3 chatShowTimelineAxisLine];
    if (!r6) goto label_0x05e7e8;
    r7 = [self isMultiselectMode];
    goto label_0x05e7ec;

label_0x05e7e8: ;

label_0x05e7ec: ;
    r8 = [self timelineAxisLine];
    r9 = [(id)r8 setHidden:v22];
    if ((v22 & 1)) goto label_0x05ee30;
    if (!r2) goto label_0x05ee30;
    r10 = [self resolvedMessageListVC];
    r11 = [(id)r10 viewIfLoaded];
    r12 = [self resolvedTableView];
    r13 = [(id)r3 chatGlassEnabled];
    if (!r13) goto label_0x05e920;
    if (!((r11 == 0) ? r2 : r11)) goto label_0x05e938;

label_0x05e860: ;
    r14 = [self timelineAxisLine];
    if (r14) goto label_0x05e8e8;
    r15 = [[UIView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r16 = [self setTimelineAxisLine:r15];
    r17 = [self timelineAxisLine];
    r18 = [(id)r17 setTag:0xf0427];
    r19 = [self timelineAxisLine];
    r20 = [(id)r19 setUserInteractionEnabled:0];
    r21 = [self timelineAxisLine];
    r22 = [(id)r21 setAccessibilityElementsHidden:1];

label_0x05e8e8: ;
    r23 = [self timelineAxisLine];
    r24 = [(id)r23 superview];
    if (r24 == ((r11 == 0) ? r2 : r11)) goto label_0x05e944;
    goto label_0x05e99c;

label_0x05e920: ;
    r25 = [(id)r12 superview];
    if (r25) goto label_0x05e860;
    goto label_0x05ee2c;

label_0x05e944: ;
    r26 = [self timelineAxisLine];
    r27 = [(id)r26 layer];
    r28 = [(id)r27 zPosition];
    r29 = [(id)r3 chatGlassEnabled];
    if (d8 == d9) goto label_0x05ea1c;
    r30 = [(id)r3 chatGlassEnabled];
    if ((r30 & 1)) goto label_0x05e9c0;
    r31 = [(id)r12 superview];
    if (r31 == r25) goto label_0x05eb40;

label_0x05e9c0: ;
    r32 = [self timelineAxisLine];
    r33 = [(id)r25 insertSubview:r32 atIndex:0];
    r34 = [(id)r3 chatGlassEnabled];
    r35 = [self timelineAxisLine];
    r36 = [(id)r35 layer];
    r37 = [(id)r36 setZPosition:r32];

label_0x05ea1c: ;
    r38 = [self effectiveLightBackdrop];
    r39 = [self effectiveLightBackdrop];
    r40 = [UIColor colorWithWhite:v2 alpha:v3];
    r41 = [self timelineAxisLine];
    r42 = [(id)r41 setBackgroundColor:r40];
    r43 = [(id)r3 chatGlassEnabled];
    if (!r43) goto label_0x05eab0;
    r44 = [(id)r2 safeAreaInsets];
    r45 = [(id)r2 convertPoint:r25 toView:v3];
    goto label_0x05eac4;
    r46 = [(id)r12 bounds];
    r47 = [(id)r12 convertRect:r25 toView:v3];
    r48 = DY_SDK_CALL(CGRectGetMinY, r47, r25);
    r49 = [(id)r25 bounds];
    r50 = [self resolvedInputVC];
    if (!r50) goto label_0x05ebfc;
    r51 = [(id)r50 isViewLoaded];
    if (!r51) goto label_0x05ebfc;
    r52 = [(id)r50 view];
    r53 = [(id)r52 window];
    r54 = [(id)r25 window];
    if (r53 == r54) goto label_0x05eb60;
    goto label_0x05ebf8;

label_0x05eb40: ;
    r55 = [self timelineAxisLine];
    r56 = [(id)r25 insertSubview:r55 aboveSubview:r12];
    goto label_0x05e9d8;

label_0x05eb60: ;
    r57 = [(id)r55 view];
    r58 = [(id)r57 superview];
    r59 = [(id)r55 view];
    r60 = [(id)r59 frame];
    r61 = [(id)r58 convertPoint:r25 toView:v3];
    if (d9 <= (d8 + 40)) goto label_0x05ebf0;
    r62 = [(id)r25 bounds];
    if (d9 <= d3) goto label_0x05ebfc;
    goto label_0x05ebfc;

label_0x05ebf0: ;

label_0x05ebf8: ;

label_0x05ebfc: ;
    r63 = [(id)r3 chatTimelineSide];
    if (r63 != 1) goto label_0x05ec30;
    r64 = [(id)r25 bounds];
    goto label_0x05ec34;

label_0x05ec34: ;
    r65 = [self timelineAxisLine];
    r66 = [(id)r65 setFrame:CGRectMake(d0, d1, 1, d3)];
    r67 = [self timelineAxisLine];
    r68 = DY_SDK_CALL(objc_getAssociatedObject, r67, g_data_0x88a278);
    if (r68) goto label_0x05ede8;
    r69 = CAGradientLayer.layer;
    r70 = [UIColor clearColor];
    r71 = [(id)r70 CGColor];
    r72 = [UIColor blackColor];
    r73 = [(id)r72 CGColor];
    r74 = [UIColor blackColor];
    r75 = [(id)r74 CGColor];
    r76 = [UIColor clearColor];
    r77 = [(id)r76 CGColor];
    r78 = [NSArray arrayWithObjects:&local_0x18 count:4];
    r79 = [(id)r69 setColors:r78];
    r80 = [(id)r69 setLocations:@[@(0.0), @(0.1), @(0.88), @(1.0)]];
    r81 = [(id)r69 setStartPoint:@[@(0.0), @(0.1), @(0.88), @(1.0)]];
    r82 = [(id)r69 setEndPoint:@[@(0.0), @(0.1), @(0.88), @(1.0)]];
    r83 = [self timelineAxisLine];
    r84 = [(id)r83 layer];
    r85 = [(id)r84 setMask:r69];
    r86 = [self timelineAxisLine];
    r87 = DY_SDK_CALL(objc_setAssociatedObject, r86, g_data_0x88a278, r69, 1);
    r88 = [CATransaction begin];
    r89 = [CATransaction setDisableActions:1];
    r90 = [self timelineAxisLine];
    r91 = [(id)r90 bounds];
    r92 = [(id)r69 setFrame:CGRectMake(0.5, 1, 1, d3)];
    r93 = [CATransaction commit];

label_0x05ee2c: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x05ee48;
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
    r1 = [self baseVC];
    if (!r1) goto label_0x05f278;
    r2 = [(id)r1 isViewLoaded];
    if (!r2) goto label_0x05f278;
    r3 = [self bgComponent];
    if (r3) goto label_0x05eee4;
    r4 = [self resolvedMessageListVC];
    r5 = [TKKSRuntime safeObjectFrom:r4 selectors:@[@"backgroundService"]];
    if (!r5) goto label_0x05efc0;
    r6 = [self setBgComponent:r5];

label_0x05eee4: ;
    r7 = [TKKSRuntime safeObjectFrom:r5 selectors:@[@"currentInfo"]];
    r8 = [TKKSRuntime safeBoolFrom:r7 selectors:@[@"hasBackgroundImage"] defaultValue:0];
    r9 = [TKKSRuntime safeBoolFrom:r7 selectors:@[@"backgroundImageIsBright"] defaultValue:0];
    r10 = [TKKSRuntime safeObjectFrom:r5 selectors:@[@"backgroundImgView"]];
    r11 = [UIImageView class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r11, r5, @[@"backgroundImgView"]);
    if (!(r12 & 1)) goto label_0x05efac;
    r13 = [(id)r10 image];
    if (!r13) goto label_0x05efb0;
    r14 = [(id)r10 image];
    r15 = [(id)r10 isHidden];
    if ((r15 & 1)) goto label_0x05efb0;
    r16 = [(id)r10 alpha];
    goto label_0x05efb0;

label_0x05efac: ;
    if (!0) goto label_0x05efc8;
    goto label_0x05f020;

label_0x05efc8: ;
    r17 = [(id)r1 view];
    r18 = [self findNativeChatBackgroundImageViewIn:r17 depth:6];
    if (!r18) goto label_0x05f018;
    r19 = [(id)r18 image];
    if (!r19) goto label_0x05f014;
    r20 = [(id)r18 isHidden];
    if (!r20) goto label_0x05f284;

label_0x05f018: ;

label_0x05f020: ;
    r21 = [self setHasNativeSingleChatBg:0];
    if (!0) goto label_0x05f080;
    r22 = [self backgroundView];
    r23 = [(id)r22 setHidden:1];
    if (!0) goto label_0x05f180;
    r24 = hook_or_fn_0x13f624(0, 0, 1);
    r25 = [self setEffectiveLuminance:1];
    r26 = [self setEffectiveLightBackdrop:(d8 >= 0.58)];
    goto label_0x05f1a4;

label_0x05f080: ;
    r27 = [TKKSConfig shared];
    r28 = [(id)r27 chatGlassEnabled];
    r29 = [self backgroundView];
    r30 = [(id)r29 setHidden:v2];
    r31 = [TKKSConfig shared];
    r32 = [(id)r31 chatGlassEnabled];
    if (!r32) goto label_0x05f0f4;
    r33 = [self backgroundView];
    r34 = [(id)r33 isLightBackdrop];
    goto label_0x05f120;

label_0x05f0f4: ;
    r35 = [(id)r1 view];
    r36 = [(id)r35 traitCollection];
    r37 = [(id)r36 userInterfaceStyle];

label_0x05f120: ;
    r38 = [self setEffectiveLightBackdrop:v2];
    if (!(r32 & 1)) goto label_0x05f14c;
    r39 = [self backgroundView];
    r40 = [(id)r39 bodyLuminance];
    goto label_0x05f16c;
    r41 = [self effectiveLightBackdrop];

label_0x05f16c: ;
    r42 = [self setEffectiveLuminance:v2];
    if (!r32) goto label_0x05f1a4;
    goto label_0x05f1a4;
    r43 = [self setEffectiveLightBackdrop:r32];
    r44 = [self setEffectiveLuminance:r32];
    r45 = [self effectiveLightBackdrop];
    r46 = [self editorialNavBar];
    r47 = [self effectiveLuminance];
    r48 = [(id)r46 setLightBackdrop:r45 backdropLuminance:v3];
    r49 = [self groupTabsBar];
    r50 = hook_or_fn_0x073c34(r49, r45, r45);
    if (!r45) goto label_0x05f224;
    r51 = [UIColor colorWithRed:r45 green:v3 blue:v4 alpha:v5];
    goto label_0x05f238;

label_0x05f224: ;
    r52 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r53 = [self timelineAxisLine];
    r54 = [(id)r53 setBackgroundColor:r52];
    r55 = [self topFadeView];
    r56 = [(id)r55 setHidden:1];
    r57 = [(id)r1 setNeedsStatusBarAppearanceUpdate];

label_0x05f278: ;
    return;
    r58 = [(id)r33 alpha];
    if (d8 <= 0.05) goto label_0x05f018;
    r59 = [(id)r33 image];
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
    r1 = [self editorialNavBar];
    if (!r1) goto label_0x060030;
    r2 = [self baseVC];
    r3 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"conversation"]];
    if (!r3) goto label_0x05f330;
    goto label_0x05f36c;

label_0x05f330: ;
    r4 = [self resolvedMessageListVC];
    r5 = [TKKSRuntime safeObjectFrom:r4 selectors:@[@"conversation"]];
    r6 = [self titleNameComponent];
    if (!r6) goto label_0x05f3e0;
    r7 = [self titleNameComponent];
    r8 = [TKKSRuntime safeObjectFrom:r7 selectors:@[@"titleLabel"]];
    r9 = [UILabel class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r9, r7, @[@"titleLabel"]);
    if (!(r10 & 1)) goto label_0x05f3e8;
    r11 = [(id)r8 text];
    goto label_0x05f3ec;

label_0x05f3e0: ;
    goto label_0x05f3f0;

label_0x05f3e8: ;
    r12 = [0 length];
    if (r12) goto label_0x05f420;
    if (!r5) goto label_0x05f420;
    r13 = [TKKSRuntime safeStringFrom:r5 selectors:@[@"name", @"alias", @"liveCustomServiceConName"]];

label_0x05f420: ;
    r14 = [TKKSRuntime safeObjectFrom:r5 selectors:@[@"peerUser"]];
    r15 = [(id)r13 length];
    if (r15) goto label_0x05f470;
    if (!r14) goto label_0x05f470;
    r16 = [TKKSRuntime safeStringFrom:r14 selectors:@[@"alias", @"nickname", @"name"]];

label_0x05f470: ;
    r17 = [TKKSRuntime safeStringFrom:r5 selectors:@[@"peerUserID"]];
    r18 = [TKKSRuntime safeIntegerFrom:r5 selectors:@[@"type"] defaultValue:0];
    r19 = [TKKSRuntime safeIntegerFrom:r5 selectors:@[@"participantsCount", @"participantCount", @"memberCount"] defaultValue:0];
    r20 = [TKKSRuntime safeObjectFrom:r5 selectors:@[@"groupOwner"]];
    r21 = [(id)r17 length];
    if (!r21) goto label_0x05f4ec;
    goto label_0x05f518;

label_0x05f4ec: ;
    if (0 <= 2) goto label_0x05f4fc;
    goto label_0x05f518;

label_0x05f4fc: ;
    if (r18 == 3) goto label_0x05f518;
    if (r18 == 0x64) goto label_0x05f518;

label_0x05f518: ;
    r22 = [self setIsGroupChat:(r20 != 0)];
    r23 = [(id)r16 length];
    if (!r23) goto label_0x05f538;
    r24 = [self setCachedPeerTitle:r16];

label_0x05f538: ;
    if (!r5) goto label_0x05f634;
    r25 = [TKKSRuntime safeStringFrom:r5 selectors:@[@"identifier", @"conversationID", @"conversationId", @"sessionID"]];
    r26 = [TKKSConfig shared];
    r27 = [(id)r25 length];
    if (!r27) goto label_0x05f5a8;
    r28 = [(id)r26 lastVisitedChatSessionID];
    r29 = [(id)r28 isEqualToString:r25];
    if ((r29 & 1)) goto label_0x05f5a8;
    r30 = [(id)r26 setLastVisitedChatSessionID:r25];
    r31 = [(id)r17 length];
    if (!r31) goto label_0x05f5e0;
    r32 = [(id)r26 lastVisitedChatPeerUID];
    r33 = [(id)r32 isEqualToString:r17];
    if ((r33 & 1)) goto label_0x05f5e0;
    r34 = [(id)r26 setLastVisitedChatPeerUID:r17];
    r35 = [(id)r16 length];
    if (!r35) goto label_0x05f60c;
    r36 = [(id)r26 lastVisitedChatTitle];
    r37 = [(id)r36 isEqualToString:r16];
    if ((r37 & 1)) goto label_0x05f60c;
    r38 = [(id)r26 setLastVisitedChatTitle:r16];

label_0x05f60c: ;
    r39 = [(id)r26 setLastVisitedChatConvType:(((r20 != 0) == 0) ? 1 : (1 + 1))];

label_0x05f634: ;
    if (!((r20 != 0) & 1)) goto label_0x05f650;
    goto label_0x05f990;

label_0x05f650: ;
    r40 = [self consecutiveComponent];
    if (!r40) goto label_0x05f7cc;
    r41 = [self consecutiveComponent];
    r42 = [TKKSRuntime safeObjectFrom:r41 selectors:@[@"consecutiveChatModel"]];
    r43 = [TKKSRuntime safeIntegerFrom:r42 selectors:@[@"chatDays", @"days"] defaultValue:0];
    r44 = [self consecutiveComponent];
    r45 = [TKKSRuntime safeObjectFrom:r44 selectors:@[@"naviBarTitleCustomView"]];
    r46 = [UIView class];
    r47 = DY_SDK_CALL(objc_opt_isKindOfClass, r45, r46, r44, @[@"naviBarTitleCustomView"]);
    if (!(r47 & 1)) goto label_0x05f7d8;
    r48 = [NSMutableArray arrayWithObject:r45];
    r49 = [(id)r48 count];
    if (0 >= r49) goto label_0x05f7ec;
    r50 = [(id)r48 objectAtIndexedSubscript:0];
    r51 = [(id)r50 class];
    r52 = DY_SDK_CALL(NSStringFromClass, r51, r46, 0, @[@"naviBarTitleCustomView"]);
    r53 = [(id)r52 isEqualToString:@"AWEIMStreakFlameView"];
    if (r53) goto label_0x05f7e0;
    r54 = [(id)r50 subviews];
    r55 = [(id)r54 countByEnumeratingWithState:&local_0x130 objects:(v29 - 0xf0) count:16];
    if (!r55) goto label_0x05f7bc;

label_0x05f784: ;

label_0x05f788: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x05f798;
    r56 = DY_SDK_CALL(objc_enumerationMutation, r54);

label_0x05f798: ;
    r57 = [(id)r48 addObject:v8[0]];
    if ((0 + 1) < r55) goto label_0x05f788;
    r58 = [(id)r54 countByEnumeratingWithState:&local_0x130 objects:(v29 - 0xf0) count:16];
    if (r58) goto label_0x05f784;

label_0x05f7bc: ;
    goto label_0x05f718;

label_0x05f7cc: ;
    goto label_0x05f920;

label_0x05f7d8: ;
    goto label_0x05f914;
    r59 = [self setNativeStreakFlameView:r50];

label_0x05f7ec: ;
    if (r43 > 0) goto label_0x05f804;
    r60 = hook_or_fn_0x073b2c(r45, 4);

label_0x05f804: ;
    r61 = [NSMutableArray arrayWithObject:r45];
    r62 = [(id)r61 count];
    if (0 >= r62) goto label_0x05f900;
    r63 = [(id)r61 objectAtIndexedSubscript:0];
    r64 = [UIImageView class];
    r65 = DY_SDK_CALL(objc_opt_isKindOfClass, r63, r64, 0);
    if (!(r65 & 1)) goto label_0x05f890;
    r66 = [(id)r63 image];
    if (!r66) goto label_0x05f88c;
    r67 = [(id)r66 size];
    if (d0 < 8) goto label_0x05f88c;
    r68 = [(id)r66 size];
    if (d0 ls 40) goto label_0x0600a8;
    r69 = [(id)r63 subviews];
    r70 = [(id)r69 countByEnumeratingWithState:&local_0xf0 objects:&local_0x210 count:16];
    if (!r70) goto label_0x05f8f0;

label_0x05f8bc: ;
    if ((*v8) == (*0x4044000000000000)) goto label_0x05f8cc;
    r71 = DY_SDK_CALL(objc_enumerationMutation, r69);

label_0x05f8cc: ;
    r72 = [(id)r61 addObject:v8[0]];
    if ((0 + 1) < r70) goto label_0x05f8c0;
    r73 = [(id)r69 countByEnumeratingWithState:&local_0xf0 objects:&local_0x210 count:16];
    if (r73) goto label_0x05f8bc;

label_0x05f8f0: ;
    goto label_0x05f824;

label_0x05f900: ;

label_0x05f920: ;
    if (v8 > 0) goto label_0x05f950;
    if (!r5) goto label_0x05f950;
    r74 = [TKKSRuntime safeIntegerFrom:r5 selectors:@[@"consecutiveChatDays", @"streakDays"] defaultValue:0];
    if (r74 <= 0) goto label_0x05f958;
    goto label_0x05f990;

label_0x05f950: ;
    goto label_0x05f990;

label_0x05f958: ;
    r75 = [TKKSRuntime safeObjectFrom:r5 selectors:@[@"consecutiveChatInfo", @"streakInfo"]];
    r76 = [TKKSRuntime safeIntegerFrom:r75 selectors:@[@"chatDays", @"consecutiveChatDays", @"days", @"count"] defaultValue:0];

label_0x05f990: ;
    r77 = [self backComponent];
    if (!r77) goto label_0x05f9f8;
    r78 = [self backComponent];
    r79 = [TKKSRuntime safeObjectFrom:r78 selectors:@[@"backAndUnreadCountViewIfLoaded", @"backAndUnreadCountView"]];
    r80 = [UIView class];
    r81 = DY_SDK_CALL(objc_opt_isKindOfClass, r79, r80, r78, @[@"backAndUnreadCountViewIfLoaded", @"backAndUnreadCountView"]);
    if (!(r81 & 1)) goto label_0x05fa00;
    r82 = hook_or_fn_0x073b2c(r79, 4, r78, @[@"backAndUnreadCountViewIfLoaded", @"backAndUnreadCountView"]);
    goto label_0x05fa04;

label_0x05f9f8: ;
    goto label_0x05fa08;

label_0x05fa00: ;

label_0x05fa08: ;
    r83 = [self titleAvatarComponent];
    if (!r83) goto label_0x05fa7c;
    r84 = [self titleAvatarComponent];
    r85 = [TKKSRuntime safeObjectFrom:r84 selectors:@[@"avatarImageView"]];
    r86 = [UIImageView class];
    r87 = DY_SDK_CALL(objc_opt_isKindOfClass, r85, r86, r84, @[@"avatarImageView"]);
    if (!(r87 & 1)) goto label_0x05fa8c;
    r88 = [(id)r85 image];
    goto label_0x05fa90;

label_0x05fa7c: ;
    goto label_0x05fb28;

label_0x05fa8c: ;
    r89 = [self titleAvatarComponent];
    r90 = [TKKSRuntime safeObjectFrom:r89 selectors:@[@"onlineDotView", @"onlineView"]];
    r91 = [UIView class];
    r92 = DY_SDK_CALL(objc_opt_isKindOfClass, r90, r91, r89, @[@"onlineDotView", @"onlineView"]);
    if (!(r92 & 1)) goto label_0x05fb08;
    r93 = [(id)r90 isHidden];
    if ((r93 & 1)) goto label_0x05fb14;
    r94 = [(id)r90 alpha];
    if (d0 <= 0.05) goto label_0x05fb14;
    r95 = [(id)r90 bounds];
    r96 = DY_SDK_CALL(CGRectGetWidth, r95, r91, r89, @[@"onlineDotView", @"onlineView"]);
    goto label_0x05fb18;

label_0x05fb08: ;
    goto label_0x05fb1c;

label_0x05fb14: ;

label_0x05fb28: ;
    r97 = [TKKSRuntime safeObjectFrom:r5 selectors:@[@"avatar"]];
    r98 = hook_or_fn_0x0708f8(r97, r5, @[@"avatar"]);
    if (!r98) goto label_0x05fb68;
    goto label_0x05fba4;

label_0x05fb68: ;
    r99 = [TKKSRuntime safeObjectFrom:r14 selectors:@[@"avatarThumb", @"avatarMedium", @"avatarURLModel", @"avatarURL"]];
    r100 = hook_or_fn_0x0708f8(r99, r14, @[@"avatarThumb", @"avatarMedium", @"avatarURLModel", @"avatarURL"]);

label_0x05fba4: ;
    if ((((r19 >= 1) ? w8 : (0 + 1)) & 1)) goto label_0x05fbe8;
    r101 = [NSString stringWithFormat:@"%ld 位成员"];
    goto label_0x05fc00;

label_0x05fbe8: ;

label_0x05fc00: ;
    r102 = [self voipComponent];
    if (!r102) goto label_0x05fc84;
    r103 = [self voipComponent];
    r104 = [TKKSRuntime safeObjectFrom:r103 selectors:@[@"voipEntranceView", @"naviBarView"]];
    r105 = [self voipComponent];
    r106 = [TKKSRuntime safeBoolFrom:r105 selectors:@[@"p_isEntranceShowing"] defaultValue:0];
    if (!(r106 & 1)) goto label_0x05fc8c;

label_0x05fc78: ;
    goto label_0x05fcb4;

label_0x05fc84: ;
    goto label_0x05fcb8;
    r107 = [UIView class];
    r108 = DY_SDK_CALL(objc_opt_isKindOfClass, r104, r107);
    if (!(r108 & 1)) goto label_0x05fcb0;
    r109 = [(id)r104 isHidden];
    if ((r109 & 1)) goto label_0x05fcb0;
    r110 = [(id)r104 alpha];
    if (d0 > 0.05) goto label_0x05fc78;

label_0x05fcb0: ;

label_0x05fcb8: ;
    r111 = [self setCachedPeerAvatarImage:0];
    r112 = [(id)r100 length];
    if (!r112) goto label_0x05fcd4;
    r113 = [self setCachedPeerAvatarURL:r100];

label_0x05fcd4: ;
    if (((r20 != 0) & 1)) goto label_0x05ff58;
    r114 = [self nativeStreakFlameView];
    if (!r114) goto label_0x05fd1c;
    r115 = [self nativeStreakFlameView];
    r116 = [(id)r115 window];
    if (r116) goto label_0x05ff58;

label_0x05fd1c: ;
    r117 = [self baseVC];
    r118 = [(id)r117 viewIfLoaded];
    if (!r118) goto label_0x05ff54;
    r119 = [NSArray arrayWithObjects:&local_0x200 count:2];
    r120 = [NSMutableArray arrayWithObject:r119];
    r121 = [(id)r120 count];
    if (!r121) goto label_0x05ff48;
    if (0 hi 0x31f) goto label_0x05ff48;
    r122 = [(id)r120 lastObject];
    r123 = [(id)r120 removeLastObject];
    r124 = [(id)r122 objectAtIndexedSubscript:0];
    r125 = [(id)r122 objectAtIndexedSubscript:1];
    r126 = [(id)r125 integerValue];
    r127 = [self telegramOverlay];
    if (r124 == r127) goto label_0x05ff14;
    r128 = [UITableView class];
    r129 = DY_SDK_CALL(objc_opt_isKindOfClass, r124, r128, 1, 2);
    if ((r129 & 1)) goto label_0x05ff20;
    r130 = [(id)r124 class];
    r131 = DY_SDK_CALL(NSStringFromClass, r130, r128, 1, 2);
    r132 = [(id)r131 isEqualToString:@"AWEIMStreakFlameView"];
    if (r132) goto label_0x05ff30;
    if (r126 > 8) goto label_0x05ff20;
    r133 = [(id)r124 subviews];
    r134 = [(id)r133 countByEnumeratingWithState:&local_0xb0 objects:&local_0x180 count:16];
    if (!r134) goto label_0x05ff18;

label_0x05fe90: ;

label_0x05fe94: ;
    if ((*v8) == TKKSChatBackingState) goto label_0x05fea4;
    r135 = DY_SDK_CALL(objc_enumerationMutation, r133);

label_0x05fea4: ;
    r136 = [NSNumber numberWithInteger:(r126 + 1)];
    r137 = [NSArray arrayWithObjects:&local_0x170 count:2];
    r138 = [(id)r120 addObject:r137];
    if ((0 + 1) < r134) goto label_0x05fe94;
    r139 = [(id)r133 countByEnumeratingWithState:&local_0xb0 objects:&local_0x180 count:16];
    if (r139) goto label_0x05fe90;
    goto label_0x05ff18;

label_0x05ff14: ;

label_0x05ff20: ;
    goto label_0x05fda0;

label_0x05ff30: ;
    r140 = [(0 + 1) setNativeStreakFlameView:r139];

label_0x05ff58: ;
    r141 = [(0 + 1) telegramOverlay];
    if (!r141) goto label_0x05ff94;
    r142 = [(0 + 1) telegramOverlay];
    r143 = [(id)r142 isHidden];
    if (!(r143 & 1)) goto label_0x060044;

label_0x05ff94: ;
    r144 = [(0 + 1) telegramOverlay];
    r145 = [(id)r144 restoreStreakView];

label_0x05ffac: ;
    r146 = [(0 + 1) editorialNavBar];
    r147 = [(id)r146 updateWithTitle:((r16 == 0) ? @"聊天" : r16) subtitle:r120 streakDays:r76 streakIcon:@selector(iconOnlyMode) unreadCount:r143 avatarImage:r137 avatarURL:0 isOnline:v9 showCallButton:v10];
    r148 = [(0 + 1) polishInputBar];
    if ((*stack_chk_guard) != 0) goto label_0x0600b8;
    return;

label_0x060044: ;
    r149 = [(0 + 1) telegramOverlay];
    if (!((r20 != 0) & 1)) goto label_0x060070;
    goto label_0x060084;

label_0x060070: ;
    r150 = [(0 + 1) nativeStreakFlameView];
    r151 = [(id)r149 updateWithTitle:((r16 == 0) ? @"聊天" : r16) avatarImage:r137 avatarURL:r100 showCallButton:0 streakView:r150];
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
    r1 = inChatView.window;
    if (!r1) goto label_0x0601b0;
    r2 = [canRecoverFoldedInput isViewLoaded];
    if (!r2) goto label_0x0601b0;
    r3 = canRecoverFoldedInput.view;
    if (r3 == inChatView) goto label_0x060170;
    r4 = canRecoverFoldedInput.view;
    r5 = [(id)r4 isDescendantOfView:inChatView];
    if (!r5) goto label_0x06016c;
    r6 = [TKKSConfig shared];
    r7 = [(id)r6 chatGlassEnabled];
    if (!r7) goto label_0x060168;
    r8 = [self isMultiselectMode];
    if (!(r8 & 1)) goto label_0x06017c;
    goto label_0x0601b8;

label_0x060170: ;
    goto label_0x0601b4;
    r9 = [TKKSRuntime safeObjectFrom:canRecoverFoldedInput selectors:@[@"textView"]];
    r10 = [TKKSRuntime safeBoolFrom:canRecoverFoldedInput selectors:@[@"keyboardShowing"] defaultValue:0];
    if (!(r10 & 1)) goto label_0x0601cc;

label_0x0601b0: ;
    return 0;

label_0x0601cc: ;
    r11 = hook_or_fn_0x07132c(r9);
    r12 = [(id)r11 isFirstResponder];
    if ((r12 & 1)) goto label_0x060170;
    r13 = [UIResponder class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r13);
    if (!(r14 & 1)) goto label_0x06020c;
    r15 = [(id)r9 isFirstResponder];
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
    r1 = [TKKSRuntime safeObjectFrom:foldedBarViewForInput selectors:@[@"inputBarElementContainer", @"inputBarContainer"]];
    r2 = [UIView class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, foldedBarViewForInput, @[@"inputBarElementContainer", @"inputBarContainer"]);
    if (!(r3 & 1)) goto label_0x060290;
    r4 = foldedBarViewForInput.view;
    r5 = [(id)r1 isDescendantOfView:r4];
    if (!(r5 & 1)) goto label_0x06028c;
    r6 = [(id)r1 bounds];
    r7 = DY_SDK_CALL(CGRectIsEmpty, r6, r2, r4, @[@"inputBarElementContainer", @"inputBarContainer"]);
    if ((r7 & 1)) goto label_0x060290;
    goto label_0x0602a4;

label_0x060290: ;
    r8 = foldedBarViewForInput.view;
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
    r1 = [self resolvedInputVC];
    r2 = [self canRecoverFoldedInput:r1 inChatView:foldedDockTopInChatView];
    if (!r2) goto label_0x060320;
    r3 = hook_or_fn_0x0713a4(r1, v30, r1, foldedDockTopInChatView);
    if ((r3 & 1)) goto label_0x060320;
    r4 = [TKKSRuntime safeIntegerFrom:r1 selectors:@[@"currentInputType"] defaultValue:-1];
    if (!r4) goto label_0x060350;
    return foldedDockTopInChatView;
    r5 = DY_SDK_CALL(objc_getAssociatedObject, r1, g_data_0x88b1b8, r1, @[@"currentInputType"]);
    r6 = [self foldedBarViewForInput:r1];
    r7 = [(id)r5 mainGlass];
    r8 = [(id)r7 isHidden];
    if ((r8 & 1)) goto label_0x0603f8;
    r9 = [(id)r7 window];
    r10 = foldedDockTopInChatView.window;
    if (r9 == r10) goto label_0x0603c4;
    goto label_0x0603f8;
    r11 = [(id)r7 bounds];
    r12 = DY_SDK_CALL(CGRectGetHeight, r11, g_data_0x88b1b8, r1, @[@"currentInputType"]);
    if (nan <= 1) goto label_0x0603f8;
    r13 = [(id)r5 hasFoldedTail];
    if (!r13) goto label_0x060478;
    goto label_0x0603bc;
    r14 = [(id)r7 bounds];
    r15 = [(id)r7 convertRect:foldedDockTopInChatView toView:@[@"currentInputType"]];
    r16 = foldedDockTopInChatView.bounds;
    r17 = DY_SDK_CALL(CGRectGetMaxY, r16, g_data_0x88b1b8, foldedDockTopInChatView, @[@"currentInputType"]);
    r18 = DY_SDK_CALL(CGRectGetMaxY, r17, g_data_0x88b1b8, foldedDockTopInChatView, @[@"currentInputType"]);
    r19 = DY_SDK_CALL(CGRectGetHeight, r18, g_data_0x88b1b8, foldedDockTopInChatView, @[@"currentInputType"]);
    if (1 > 34) goto label_0x060478;
    r20 = DY_SDK_CALL(CGRectGetHeight, r19, g_data_0x88b1b8, foldedDockTopInChatView, @[@"currentInputType"]);
    if (1 > 180) goto label_0x060478;
    r21 = DY_SDK_CALL(CGRectGetWidth, r20, g_data_0x88b1b8, foldedDockTopInChatView, @[@"currentInputType"]);
    r22 = foldedDockTopInChatView.bounds;
    r23 = DY_SDK_CALL(CGRectGetWidth, r22, g_data_0x88b1b8, foldedDockTopInChatView, @[@"currentInputType"]);
    if (nan <= (1 * 0.6)) goto label_0x06048c;
    goto label_0x060324;
    r24 = DY_SDK_CALL(CGRectGetMinY, r5, g_data_0x88b1b8, foldedDockTopInChatView, @[@"currentInputType"]);
    r25 = [self quickActionBar];
    r26 = [(id)r25 window];
    r27 = foldedDockTopInChatView.window;
    if (r26 != r27) goto label_0x0605fc;
    r28 = [(id)r25 isDescendantOfView:foldedDockTopInChatView];
    if (!r28) goto label_0x0605fc;
    r29 = [TKKSConfig shared];
    r30 = [(id)r29 chatHideQuickActionBar];
    if ((r30 & 1)) goto label_0x060604;
    if (!r25) goto label_0x06054c;

label_0x060514: ;
    if (r25 == foldedDockTopInChatView) goto label_0x06054c;
    r31 = [(id)r25 isHidden];
    if ((r31 & 1)) goto label_0x060600;
    r32 = [(id)r25 alpha];
    if (d0 > d13) goto label_0x060600;
    r33 = [(id)r25 superview];
    if (r33) goto label_0x060514;
    r34 = [(id)r25 bounds];
    r35 = [(id)r25 convertRect:foldedDockTopInChatView toView:v3];
    r36 = DY_SDK_CALL(CGRectGetHeight, r35, foldedDockTopInChatView);
    if (d0 hi 16) goto label_0x060604;
    r37 = DY_SDK_CALL(CGRectGetWidth, r36, foldedDockTopInChatView);
    if (d0 <= 72) goto label_0x060604;
    r38 = DY_SDK_CALL(CGRectGetMinY, r37, foldedDockTopInChatView);
    if (d0 <= d8) goto label_0x060604;
    r39 = DY_SDK_CALL(CGRectGetMaxY, r38, foldedDockTopInChatView);
    if (d0 <= (d8 + -90)) goto label_0x060604;
    r40 = DY_SDK_CALL(CGRectGetMaxY, r39, foldedDockTopInChatView);
    r41 = DY_SDK_CALL(CGRectGetMaxY, r40, foldedDockTopInChatView);
    if ((d8 + -90) hi d0) goto label_0x060604;
    r42 = DY_SDK_CALL(CGRectGetMinY, r41, foldedDockTopInChatView);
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
    r1 = [self baseVC];
    r2 = [(id)r1 viewIfLoaded];
    r3 = [self foldedDockTopInChatView:r2];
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
    r1 = [self popRecoveryToken];
    if (r1) goto label_0x06087c;
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 chatGlassEnabled];
    if (!r3) goto label_0x060888;
    r4 = [self baseVC];
    r5 = [(id)r4 viewIfLoaded];
    r6 = [self resolvedInputVC];
    r7 = [self canRecoverFoldedInput:r6 inChatView:r5];
    if (!r7) goto label_0x060878;
    r8 = [self foldedBarViewForInput:r6];
    r9 = [(id)r8 bounds];
    r10 = [(id)r8 convertRect:r5 toView:r5];
    r11 = [(id)r5 bounds];
    r12 = DY_SDK_CALL(CGRectGetMaxY, r11, v30, r5, r5);
    r13 = DY_SDK_CALL(CGRectGetMaxY, r12, v30, r5, r5);
    r14 = DY_SDK_CALL(CGRectIsEmpty, r13, v30, r5, r5);
    if ((r14 & 1)) goto label_0x060874;
    if (d0 > 96) goto label_0x060874;
    r15 = DY_SDK_CALL(CGRectGetHeight, r14, v30, r5, r5);
    if (d0 > 140) goto label_0x060874;
    r16 = [[NSObject alloc] init];
    r17 = [self setPopRecoveryToken:r16];
    r18 = [self popGeneration];
    r19 = [self setPopGeneration:(r18 + 1)];
    r20 = [(id)r6 view];
    r21 = [self setPrePopInputView:r20];
    r22 = [self setPrePopBarView:r8];
    r23 = [(id)r6 view];
    r24 = [(id)r6 view];
    r25 = [(id)r24 bounds];
    r26 = [(id)r23 convertRect:r5 toView:r5];
    r27 = [self setPrePopInputRect:r5];
    r28 = [self setPrePopBarRect:r5];
    r29 = [(id)r5 bounds];
    r30 = [self setPrePopChatBounds:r5];
    r31 = [TKKSRuntime safeIntegerFrom:r6 selectors:@[@"currentInputType"] defaultValue:-1];
    r32 = [self setPrePopInputType:r31];
    r33 = [self resolvedTableView];
    r34 = hook_or_fn_0x072d64(r33, r5, r31, @[@"currentInputType"]);
    r35 = [self setPrePopListPosition:r34];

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
    r1 = [self popRecoveryToken];
    if (!r1) goto label_0x060910;
    r2 = [self popGesture];
    if (r2 == watchPopGesture) goto label_0x060910;
    r3 = [self popGesture];
    r4 = [(id)r3 removeTarget:self action:@selector(popGestureDidChange:)];
    r5 = [self setPopGesture:watchPopGesture];
    r6 = [watchPopGesture addTarget:self action:@selector(popGestureDidChange:)];

label_0x060910: ;
    return;
}

// [0x06091c..0x0609d4]
- (void)popGestureDidChange:(id)popGestureDidChange {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal v29;
    r1 = [popGestureDidChange state];
    if (r1 == 3) goto label_0x060958;
    r2 = [popGestureDidChange state];
    if (r2 == 4) goto label_0x060958;
    r3 = [popGestureDidChange state];
    if (r3 != 5) goto label_0x0609c8;
    r4 = [popGestureDidChange removeTarget:self action:_cmd];
    r5 = [self setPopGesture:0];
    r6 = [self popRecoveryToken];
    if (!r6) goto label_0x0609c4;
    *(v29 - 0x28) = /* weak */ self;
    r7 = DY_SDK_CALL(dispatch_time, 0, 0x1ad27480, 0);
    r8 = DY_SDK_CALL(dispatch_after, r7, dispatch_main_q, &local_0x8);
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
    r1 = movePopView.superview;
    if (d8 == 1) goto label_0x060a44;
    r2 = [inChatView convertPoint:r1 toView:inChatView];
    r3 = [inChatView convertPoint:r1 toView:inChatView];
    r4 = movePopView.center;
    r5 = [movePopView setCenter:r1];
    return;

label_0x060a44: ;
    return;
}

// [0x060a58..0x060b44]
- (BOOL)isShowingChatAfterPop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [self baseVC];
    r2 = [(id)r1 viewIfLoaded];
    r3 = [(id)r2 window];
    if (!r3) goto label_0x060ab0;
    r4 = [(id)r2 isHidden];
    if ((r4 & 1)) goto label_0x060ab0;
    r5 = [(id)r1 isMovingFromParentViewController];
    if (!(r5 & 1)) goto label_0x060acc;

label_0x060ab0: ;
    return 0;
    r6 = [(id)r1 isBeingDismissed];
    if (!(r6 & 1)) goto label_0x060ae0;
    goto label_0x060ab8;

label_0x060ae0: ;
    r7 = [(id)r1 navigationController];
    r8 = [(id)r7 topViewController];
    if (!r8) goto label_0x060ab4;
    if (r8 == r1) goto label_0x060ab4;
    r9 = [(id)r8 viewIfLoaded];
    if (!r9) goto label_0x060b38;
    r10 = [(id)r2 isDescendantOfView:r9];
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
    r1 = [self popRecoveryToken];
    if (token != r1) goto label_0x060ee8;
    r2 = [self prePopInputView];
    r3 = [self prePopBarView];
    r4 = [self prePopInputRect];
    r5 = [self prePopBarRect];
    r6 = [self prePopChatBounds];
    r7 = [self prePopInputType];
    r8 = [self popGeneration];
    r9 = [self prePopListPosition];
    r10 = [self popGesture];
    r11 = [(id)r10 removeTarget:self action:@selector(popGestureDidChange:)];
    r12 = [self setPopGesture:0];
    r13 = [self setPopRecoveryToken:0];
    r14 = [self setCustomPopContext:0];
    r15 = [self setObservingUIKitPop:0];
    r16 = [self setPrePopInputView:0];
    r17 = [self setPrePopBarView:0];
    r18 = [self setPrePopListPosition:0];
    if (!cancelled) goto label_0x060edc;
    r19 = [self isShowingChatAfterPop];
    if (!r19) goto label_0x060edc;
    r20 = [self baseVC];
    r21 = [(id)r20 viewIfLoaded];
    r22 = [self resolvedInputVC];
    r23 = [self canRecoverFoldedInput:r22 inChatView:r21];
    if (!r23) goto label_0x060ed4;
    r24 = [TKKSRuntime safeIntegerFrom:r22 selectors:@[@"currentInputType"] defaultValue:-1];
    r25 = [(id)r22 view];
    if (r2 == r25) goto label_0x060ce4;
    goto label_0x060ed4;

label_0x060ce4: ;
    r26 = [(id)r21 bounds];
    if (d9 != d10) goto label_0x060ed4;
    r27 = [self foldedBarViewForInput:r22];
    if (r3 != r27) goto label_0x060ed0;
    r28 = [(id)r27 bounds];
    r29 = [(id)r27 convertRect:r21 toView:v3];
    r30 = DY_SDK_CALL(CGRectGetMaxY, r29, r21);
    r31 = DY_SDK_CALL(CGRectGetMaxY, r30, r21);
    if ((d10 - d0) <= 1) goto label_0x060e3c;
    r32 = [UIView performWithoutAnimation:&local_0xa0];

label_0x060e3c: ;
    if (!r9) goto label_0x060ed0;
    *&local_0x98 = /* weak */ self;
    r33 = (&local_0x48[0x10])(&local_0x48, &local_0x98);
    r34 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x48);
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
    r1 = [self backComponent];
    if (!r1) goto label_0x060fb4;
    r2 = [self backComponent];
    r3 = [TKKSRuntime safePerformVoid:r2 selectorName:@"p_didClickBackAndUnreadCountView"];
    if (!(r3 & 1)) goto label_0x060f68;
    return;

label_0x060f68: ;
    r4 = DY_SDK_CALL(NSSelectorFromString, @"backWithCompletion:");
    r5 = [self backComponent];
    r6 = DY_SDK_CALL(objc_opt_respondsToSelector, r5, r4);
    if (!(r6 & 1)) goto label_0x060fb4;
    r7 = [self backComponent];
    r8 = objc_msgSend(r7, r4, 0);
    goto label_0x061058;

label_0x060fb4: ;
    r9 = [self baseVC];
    r10 = [(id)r9 navigationController];
    if (!r10) goto label_0x061010;
    r11 = [(id)r10 viewControllers];
    r12 = [(id)r11 count];
    if (r12 < 2) goto label_0x061010;
    r13 = [(id)r10 popViewControllerAnimated:1];
    goto label_0x061058;

label_0x061010: ;
    r14 = [self baseVC];
    r15 = [(id)r14 presentingViewController];
    if (!r15) goto label_0x061058;
    r16 = [self baseVC];
    r17 = [(id)r16 dismissViewControllerAnimated:1 completion:0];

label_0x061058: ;
    return;
}

// [0x061064..0x061124]
- (BOOL)isGuardingCallList {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d2 = 0.0, d8 = 0.0;
    r1 = [self callListGuardToken];
    if (!r1) goto label_0x061114;
    r2 = [self baseVC];
    r3 = [(id)r2 viewIfLoaded];
    r4 = [self resolvedInputVC];
    r5 = [self guardedCallRootSize];
    r6 = [(id)r3 bounds];
    if (d8 != d2) goto label_0x061104;
    r7 = [self canRecoverFoldedInput:r4 inChatView:r3];
    if (!r7) goto label_0x061104;
    r8 = [TKKSRuntime safeIntegerFrom:r4 selectors:@[@"currentInputType"] defaultValue:-1];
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
    r1 = [self isGuardingCallList];
    if (!r1) goto label_0x061178;
    r2 = [self callListAnchor];
    if (!r2) goto label_0x061178;
    r3 = [self callListAnchor];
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
    r1 = [self baseVC];
    r2 = [(id)r1 viewIfLoaded];
    r3 = [self resolvedInputVC];
    r4 = [self didShowChat];
    if (!r4) goto label_0x061368;
    r5 = [self canRecoverFoldedInput:r3 inChatView:r2];
    if (!r5) goto label_0x061368;
    r6 = [TKKSRuntime safeIntegerFrom:r3 selectors:@[@"currentInputType"] defaultValue:-1];
    if (r6) goto label_0x061368;
    r7 = [self resolvedTableView];
    if (!anchor) goto label_0x061224;
    if (anchor) goto label_0x06126c;
    goto label_0x061360;

label_0x061224: ;
    r8 = [self callListAnchor];
    if (!r8) goto label_0x06124c;
    goto label_0x061264;
    r9 = hook_or_fn_0x072d64(r7, r2);
    if (!r9) goto label_0x061360;

label_0x06126c: ;
    r10 = [self isGuardingCallList];
    if (!(r10 & 1)) goto label_0x0612ec;
    r11 = [(id)r2 bounds];
    r12 = [self setGuardedCallRootSize:v2];
    r13 = [self setCallListAnchor:r9];
    r14 = [[NSObject alloc] init];
    r15 = [self setCallListGuardToken:r14];
    *&local_0x38 = /* weak */ self;
    r16 = DY_SDK_CALL(dispatch_time, 0, 0x26be3680, r14);
    r17 = DY_SDK_CALL(dispatch_after, r16, dispatch_main_q, &local_0x8);
    goto label_0x061360;

label_0x0612ec: ;
    r18 = [(id)r16 resolvedMessageListVC];
    r19 = [(id)r18 viewIfLoaded];
    if (!r19) goto label_0x06135c;
    r20 = [(id)r19 window];
    r21 = [(id)r2 window];
    if (r20 == r21) goto label_0x061348;
    goto label_0x06135c;
    r22 = [(id)r19 bounds];
    r23 = DY_SDK_CALL(CGRectIsEmpty, r22);
    if (!(r23 & 1)) goto label_0x06137c;
    return;
    r24 = [(id)r19 bounds];
    r25 = [(id)r19 convertRect:r2 toView:v3];
    r26 = [(id)r16 setGuardedCallListFrame:r2];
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
    r1 = [self voipComponent];
    if (!r1) goto label_0x06149c;
    r2 = [self voipComponent];
    r3 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"voipEntranceView", @"naviBarView"]];
    r4 = [UIView class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, r2, @[@"voipEntranceView", @"naviBarView"]);
    if (!(r5 & 1)) goto label_0x061490;
    r6 = [self callMenuGeneration];
    r7 = [self setCallMenuGeneration:(r6 + 1)];
    r8 = [self beginCallListGuardWithAnchor:0];
    *0x88b950 = /* weak */ self;
    r9 = hook_or_fn_0x070c14(r3, 4, 0, @[@"voipEntranceView", @"naviBarView"]);
    if ((r9 & 1)) goto label_0x061474;
    r10 = [self voipComponent];
    r11 = [TKKSRuntime safePerform:r10 selectorName:@"showVoipPopViewWithVoipEntranceView:" withObject:r3];

label_0x061474: ;

label_0x061478: ;
    *0x88b950 = /* weak */ *0x88b950;
    r12 = [self restoreCallListAnchor];
    if (0) goto label_0x0614a4;

label_0x061490: ;
    return;

label_0x06149c: ;
    return;

label_0x0614a4: ;
    r13 = DY_SDK_CALL(objc_exception_rethrow);
    goto label_0x0614bc;
    if (!0) goto label_0x0614c0;

label_0x0614bc: ;
    r14 = DY_SDK_CALL(objc_end_catch);
    r15 = __Unwind_Resume(r13);
    r16 = DY_SDK_CALL(objc_terminate, r15);
    r17 = DY_SDK_CALL(objc_begin_catch, r16);
    goto label_0x061478;

label_0x0614c0: ;
    return;
}

// [0x0614d4..0x061654]
- (void)triggerNativeChatDetail {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    r1 = [self chatDetailComponent];
    if (!r1) goto label_0x0615c8;
    r2 = [self chatDetailComponent];
    r3 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"chatDetailButton", @"naviBarView"]];
    r4 = [UIView class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, r2, @[@"chatDetailButton", @"naviBarView"]);
    if (!(r5 & 1)) goto label_0x061558;
    r6 = hook_or_fn_0x070c14(r3, 3, r2, @[@"chatDetailButton", @"naviBarView"]);
    if ((r6 & 1)) goto label_0x061648;

label_0x061558: ;
    r7 = [self chatDetailComponent];
    r8 = [TKKSRuntime safePerformVoid:r7 selectorName:@"p_didClickNormalChatDetail"];
    if ((r8 & 1)) goto label_0x061648;
    r9 = [self chatDetailComponent];
    r10 = [TKKSRuntime safePerform:r9 selectorName:@"p_didClickChatDetailButton:" withObject:r3];
    if (!(r10 & 1)) goto label_0x0615c8;
    return;

label_0x0615c8: ;
    r11 = [self naviBarComponent];
    r12 = [TKKSRuntime safeObjectFrom:r11 selectors:@[@"stableRightContainerView", @"naviBar"]];
    r13 = [UIView class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r12, r13, r11, @[@"stableRightContainerView", @"naviBar"]);
    if (!(r14 & 1)) goto label_0x061648;
    r15 = [(id)r12 subviews];
    r16 = [(id)r15 count];
    if (!r16) goto label_0x061644;
    r17 = [(id)r15 lastObject];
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
    r1 = [hidePushGuideBannersInView tag];
    if (r1 == 0xf0425) goto label_0x061778;
    r2 = [hidePushGuideBannersInView tag];
    if (r2 == (0xf0425 + 1)) goto label_0x061778;
    r3 = [hidePushGuideBannersInView tag];
    if (r3 == (0xf0425 + 2)) goto label_0x061778;
    r4 = [hidePushGuideBannersInView tag];
    if (r4 == (0xf0425 + 3)) goto label_0x061778;
    r5 = [UITableView class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, hidePushGuideBannersInView, r5, hidePushGuideBannersInView, depth);
    if ((r6 & 1)) goto label_0x061778;
    r7 = hidePushGuideBannersInView.bounds;
    if (d2 hi 200) goto label_0x061720;
    r8 = hidePushGuideBannersInView.frame;
    r9 = DY_SDK_CALL(CGRectGetMinY, r8, r5, hidePushGuideBannersInView, depth);
    if (96 <= 220) goto label_0x061720;
    r10 = hook_or_fn_0x073440(hidePushGuideBannersInView, 3, hidePushGuideBannersInView, depth);
    if (!r10) goto label_0x061720;
    r11 = hook_or_fn_0x0732ec(hidePushGuideBannersInView, 1, hidePushGuideBannersInView, depth);
    goto label_0x061778;

label_0x061720: ;
    if (!depth) goto label_0x061778;
    r12 = hidePushGuideBannersInView.subviews;
    r13 = [(id)r12 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r13) goto label_0x061774;

label_0x061744: ;
    if ((*v8) == (*v8)) goto label_0x061754;
    r14 = DY_SDK_CALL(objc_enumerationMutation, r12);
    r15 = [self hidePushGuideBannersInView:(*v8)[0] depth:(depth - 1)];
    if ((0 + 1) < r13) goto label_0x061748;
    r16 = [(id)r12 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r16) goto label_0x061744;
    if ((*stack_chk_guard) != (*v8)) goto label_0x06178c;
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, restorePushGuideBannersInView, g_data_0x88a280, restorePushGuideBannersInView, depth);
    if (!r1) goto label_0x0617d4;
    r2 = hook_or_fn_0x0732ec(restorePushGuideBannersInView, 0, restorePushGuideBannersInView, depth);

label_0x0617d4: ;
    if (!depth) goto label_0x06182c;
    r3 = restorePushGuideBannersInView.subviews;
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x061828;

label_0x0617f8: ;
    if ((*v8) == (*v8)) goto label_0x061808;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = [self restorePushGuideBannersInView:(*v8)[0] depth:(depth - 1)];
    if ((0 + 1) < r4) goto label_0x0617fc;
    r7 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x0617f8;
    if ((*stack_chk_guard) != (*v8)) goto label_0x061840;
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
    r1 = [panels containsObject:clearOpaqueInputPillWrappersIn];
    if ((r1 & 1)) goto label_0x061a94;
    r2 = [TKKSGlassCardView class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, clearOpaqueInputPillWrappersIn, r2, clearOpaqueInputPillWrappersIn, depth);
    if ((r3 & 1)) goto label_0x061a94;
    r4 = [clearOpaqueInputPillWrappersIn tag];
    if ((r4 - 0xf0000) == 0x489) goto label_0x061a94;
    r5 = [UIButton class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, clearOpaqueInputPillWrappersIn, r5, clearOpaqueInputPillWrappersIn, depth);
    if ((r6 & 1)) goto label_0x061a94;
    r7 = [UIImageView class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, clearOpaqueInputPillWrappersIn, r7, clearOpaqueInputPillWrappersIn, depth);
    if ((r8 & 1)) goto label_0x061a94;
    r9 = [UILabel class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, clearOpaqueInputPillWrappersIn, r9, clearOpaqueInputPillWrappersIn, depth);
    if ((r10 & 1)) goto label_0x061a94;
    r11 = [UIVisualEffectView class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, clearOpaqueInputPillWrappersIn, r11, clearOpaqueInputPillWrappersIn, depth);
    if (!(r12 & 1)) goto label_0x061964;
    r13 = [panels countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe8) count:16];
    if (!r13) goto label_0x061938;

label_0x0618f8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x061908;
    r14 = DY_SDK_CALL(objc_enumerationMutation, panels);

label_0x061908: ;
    r15 = [v8[0] isDescendantOfView:clearOpaqueInputPillWrappersIn];
    if ((r15 & 1)) goto label_0x061a8c;
    if ((0 + 1) < r13) goto label_0x0618fc;
    r16 = [panels countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe8) count:16];
    if (r16) goto label_0x0618f8;
    r17 = [UIColor clearColor];
    r18 = [dock setBackingForView:clearOpaqueInputPillWrappersIn color:r17 hide:1 clearBorder:0];
    goto label_0x061a90;
    r19 = clearOpaqueInputPillWrappersIn.bounds;
    if (d2 hi 140) goto label_0x061a24;
    r20 = [clearOpaqueInputPillWrappersIn backgroundColor];
    if (!r20) goto label_0x061a20;
    r21 = [UIColor clearColor];
    if (r20 == r21) goto label_0x061a1c;
    r22 = [(id)r20 getRed:0 green:0 blue:0 alpha:&local_0x48];
    if ((r22 & 1)) goto label_0x0619e4;
    r23 = [(id)r20 getWhite:0 alpha:&local_0x48];
    if (!r23) goto label_0x061a1c;

label_0x0619e4: ;
    if (d8 <= 0.05) goto label_0x061a20;
    r24 = [UIColor clearColor];
    r25 = [dock setBackingForView:clearOpaqueInputPillWrappersIn color:r24 hide:0 clearBorder:1];

label_0x061a24: ;
    if (!@selector(iconOnlyMode)) goto label_0x061a94;
    r26 = clearOpaqueInputPillWrappersIn.subviews;
    r27 = [(id)r26 countByEnumeratingWithState:&local_0x0 objects:&local_0x98 count:16];
    if (!r27) goto label_0x061a90;

label_0x061a50: ;
    if ((*v8) == (*v8)) goto label_0x061a60;
    r28 = DY_SDK_CALL(objc_enumerationMutation, r26);
    r29 = [(id)r16 clearOpaqueInputPillWrappersIn:(*v8)[0] depth:(@selector(iconOnlyMode) - 1) dock:dock panels:panels];
    if ((0 + 1) < r27) goto label_0x061a54;
    r30 = [(id)r26 countByEnumeratingWithState:&local_0x0 objects:&local_0x98 count:16];
    if (r30) goto label_0x061a50;
    goto label_0x061a90;

label_0x061a8c: ;
    if ((*stack_chk_guard) != v8) goto label_0x061ab4;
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
    r1 = [UIView class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, rightPadding, r1, applyTextViewExtraLeftPadding, rightPadding);
    if (!(r2 & 1)) goto label_0x062210;
    r3 = hook_or_fn_0x07132c(rightPadding, r1, applyTextViewExtraLeftPadding, rightPadding);
    if (!r3) goto label_0x062078;
    r4 = DY_SDK_CALL(objc_getAssociatedObject, r3, g_data_0x88b1c0, applyTextViewExtraLeftPadding, rightPadding);
    r5 = DY_SDK_CALL(objc_getAssociatedObject, r3, g_data_0x88b1c8, applyTextViewExtraLeftPadding, rightPadding);
    r6 = [(id)r3 textContainerInset];
    if (!r4) goto label_0x061b78;
    r7 = [(id)r4 UIEdgeInsetsValue];
    if (!r5) goto label_0x061bd8;
    r8 = [(id)r5 UIEdgeInsetsValue];

label_0x061bd8: ;
    r9 = DY_SDK_CALL(CGRectIsNull);
    if (!applyTextViewExtraLeftPadding) goto label_0x061c8c;
    if ((r9 & 1)) goto label_0x061c8c;
    r10 = [(id)r3 bounds];
    if (d2 <= 1) goto label_0x061c8c;
    r11 = [applyTextViewExtraLeftPadding convertRect:r3 toView:v3];
    r12 = DY_SDK_CALL(CGRectIsNull, r11, r3);
    if ((r12 & 1)) goto label_0x061c8c;
    r13 = DY_SDK_CALL(CGRectGetMinX, r12, r3);
    r14 = [(id)r3 bounds];
    r15 = DY_SDK_CALL(CGRectGetMaxX, r14, r3);
    r16 = [(id)r3 bounds];

label_0x061c8c: ;
    if (d11 > 9218868437227405311) goto label_0x061e00;
    r17 = [(id)r3 beginningOfDocument];
    if (!r17) goto label_0x061e00;
    r18 = [(id)r3 beginningOfDocument];
    r19 = [(id)r3 caretRectForPosition:r18];
    r20 = hook_or_fn_0x071cec(r18, r18);
    if (!r20) goto label_0x061e00;
    r21 = [(id)r3 bounds];
    r22 = DY_SDK_CALL(CGRectGetMinY, r21, r18);
    r23 = DY_SDK_CALL(CGRectGetMinY, r22, r18);
    r24 = DY_SDK_CALL(CGRectGetMaxY, r23, r18);
    r25 = DY_SDK_CALL(CGRectGetMaxY, r24, r18);
    ftmp26 = ((((0.0 - d15) + ((((0.0 - d15) + 0.0) + 1) - ((0.0 - d15) + 0.0))) + -1) - ((0.0 - d15) + ((((0.0 - d15) + 0.0) + 1) - ((0.0 - d15) + 0.0))));
    if (d14 > (((0.0 - d15) + ((((0.0 - d15) + 0.0) + 1) - ((0.0 - d15) + 0.0))) + -1)) goto label_0x061e00;
    r27 = DY_SDK_CALL(CGRectGetMidY, r25, r18);

label_0x061e00: ;
    if ((d10 + d8) == d10) goto label_0x061e98;
    r28 = [NSValue valueWithUIEdgeInsets:v2];
    r29 = DY_SDK_CALL(objc_setAssociatedObject, r3, g_data_0x88b1c0, r28, 1);
    r30 = [NSValue valueWithUIEdgeInsets:r28];
    r31 = DY_SDK_CALL(objc_setAssociatedObject, r3, g_data_0x88b1c8, r30, 1);
    goto label_0x061ea8;

label_0x061e98: ;
    r32 = DY_SDK_CALL(objc_setAssociatedObject, r3, g_data_0x88b1c0, 0, 1);
    r33 = DY_SDK_CALL(objc_setAssociatedObject, r3, g_data_0x88b1c8, 0, 1);

label_0x061ea8: ;
    if (d0 <= 0.5) goto label_0x061ef8;
    r34 = [(id)r3 setTextContainerInset:v2];
    r35 = [(id)r3 setNeedsDisplay];

label_0x061ef8: ;
    r36 = DY_SDK_CALL(NSSelectorFromString, @"placeholderParagraphStyle");
    r37 = DY_SDK_CALL(NSSelectorFromString, @"setPlaceholderParagraphStyle:");
    r38 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, r37);
    if (!(r38 & 1)) goto label_0x062070;
    r39 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, r36);
    if (!(r39 & 1)) goto label_0x061f40;
    r40 = objc_msgSend(r3, r36, v2);
    goto label_0x061f44;

label_0x061f40: ;

label_0x061f44: ;
    r41 = [NSParagraphStyle class];
    r42 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r41);
    if ((r42 & 1)) goto label_0x061f60;

label_0x061f60: ;
    r43 = [0 firstLineHeadIndent];
    r44 = DY_SDK_CALL(objc_getAssociatedObject, r3, g_data_0x88b1d0);
    if (r44) goto label_0x061fc0;
    if (d10 <= 0.5) goto label_0x061fc0;
    r45 = [0 tailIndent];
    r46 = [NSNumber numberWithDouble:0.5];
    r47 = DY_SDK_CALL(objc_setAssociatedObject, r3, g_data_0x88b1d0, r46, 1);

label_0x061fc0: ;
    if (!r46) goto label_0x061fe8;
    r48 = [(id)r46 doubleValue];
    if (d10 ls 0.5) goto label_0x061ff4;
    goto label_0x062004;
    r49 = [0 tailIndent];
    goto label_0x062004;
    r50 = [(id)r46 doubleValue];
    r51 = DY_SDK_CALL(objc_setAssociatedObject, r3, g_data_0x88b1d0, 0, 1);

label_0x062004: ;
    if (d0 > 0.5) goto label_0x062020;
    r52 = [0 tailIndent];
    if (d0 <= 0.5) goto label_0x062068;

label_0x062020: ;
    if (!0) goto label_0x06202c;
    r53 = [0 mutableCopy];
    goto label_0x062038;

label_0x06202c: ;
    r54 = [[NSMutableParagraphStyle alloc] init];

label_0x062038: ;
    r55 = [(id)v0 setFirstLineHeadIndent:v2];
    r56 = [(id)v0 setHeadIndent:v2];
    r57 = [(id)v0 setTailIndent:v2];
    r58 = objc_msgSend(r3, r37, v0);
    r59 = [(id)r3 setNeedsDisplay];
    r60 = [NSMutableArray arrayWithObject:rightPadding];
    r61 = [(id)r60 count];
    if (0 hi r61) goto label_0x062200;
    r62 = [(id)r60 objectAtIndexedSubscript:0];
    r63 = [UILabel class];
    r64 = DY_SDK_CALL(objc_opt_isKindOfClass, r62, r63, 0);
    if (!(r64 & 1)) goto label_0x062188;
    r65 = [(id)r62 bounds];
    if (d3 <= 8) goto label_0x062188;
    r66 = [(id)r62 bounds];
    if (d3 hi 36) goto label_0x062188;
    r67 = DY_SDK_CALL(objc_getAssociatedObject, r62, g_data_0x88b1d8, 0);
    if (!r67) goto label_0x06211c;
    r68 = [(id)r67 doubleValue];
    goto label_0x062120;

label_0x06211c: ;

label_0x062120: ;
    if (d0 <= d10) goto label_0x062184;
    if (d8 <= d10) goto label_0x062144;
    r69 = DY_SDK_CALL(CGAffineTransformMakeTranslation);
    goto label_0x062154;
    r70 = [(id)r62 setTransform:&local_0xe0];
    r71 = [NSNumber numberWithDouble:CGAffineTransformIdentity[0x20]];
    r72 = DY_SDK_CALL(objc_setAssociatedObject, r62, g_data_0x88b1d8, r71, 1);
    r73 = [(id)r62 subviews];
    r74 = [(id)r73 countByEnumeratingWithState:&local_0xa0 objects:&local_0x140 count:16];
    if (!r74) goto label_0x0621f0;

label_0x0621b4: ;

label_0x0621b8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0621c8;
    r75 = DY_SDK_CALL(objc_enumerationMutation, r73);

label_0x0621c8: ;
    r76 = [(id)r60 addObject:v8[0]];
    if ((0 + 1) < r74) goto label_0x0621b8;
    r77 = [(id)r73 countByEnumeratingWithState:&local_0xa0 objects:&local_0x140 count:16];
    if (r77) goto label_0x0621b4;

label_0x0621f0: ;
    goto label_0x0620a8;
    if ((*stack_chk_guard) != v8) goto label_0x06222c;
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
    r1 = [self resolvedTableView];
    r2 = hook_or_fn_0x0728d0(r1, v30);
    r3 = [(id)r1 window];
    if (!r3) goto label_0x062290;
    if (!r2) goto label_0x062290;
    r4 = [(id)r1 isTracking];
    if ((r4 & 1)) goto label_0x062290;
    r5 = [(id)r1 isDragging];
    if (!(r5 & 1)) goto label_0x0622a4;
    return;
    r6 = [(id)r1 isDecelerating];
    if ((r6 & 1)) goto label_0x062294;
    r7 = [(id)r1 adjustedContentInset];
    r8 = [(id)r1 contentSize];
    r9 = [(id)r1 bounds];
    r10 = DY_SDK_CALL(CGRectGetHeight, r9, v30);
    r11 = [(id)r1 rectForRowAtIndexPath:r2];
    r12 = [(id)r1 cellForRowAtIndexPath:r2];
    if (!r12) goto label_0x062320;
    r13 = DY_SDK_CALL(CGRectGetMaxY, r12, v30, r2);
    r14 = [(id)r1 bounds];
    r15 = DY_SDK_CALL(CGRectGetMaxY, r14, v30, r2);
    goto label_0x062324;

label_0x062320: ;
    r16 = [(id)r1 contentOffset];
    if (d0 <= 8) goto label_0x06233c;
    if ((1 & 1)) goto label_0x062294;

label_0x06233c: ;
    r17 = [self keyboardTailTable];
    if (r17 == r1) goto label_0x062294;
    r18 = [self stopKeepingKeyboardTail];
    r19 = [self setKeyboardTailTable:r1];
    r20 = [(id)r1 panGestureRecognizer];
    r21 = [(id)r20 addTarget:self action:@selector(keyboardTailUserDidPan:)];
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
    r1 = [self resolvedInputVC];
    r2 = DY_SDK_CALL(objc_getAssociatedObject, r1, g_data_0x88b1b8);
    if (!r2) goto label_0x062530;
    r3 = [(id)r2 applyingTailLayout];
    if ((r3 & 1)) goto label_0x062530;
    r4 = [self checkedKeyboardTail];
    if ((r4 & 1)) goto label_0x0623fc;
    r5 = [self restoreKeyboardTail];
    if ((r5 & 1)) goto label_0x0623fc;
    r6 = [self setCheckedKeyboardTail:1];
    r7 = [self trackKeyboardTailInCurrentViewport];
    r8 = [(id)r2 setTailViewportViews:0];
    r9 = [(id)r2 setNativeTailViewportFrames:0];
    r10 = [(id)r2 setAppliedTailViewportFrames:0];
    r11 = [(id)r2 spacingTable];
    r12 = [(id)r11 contentInset];
    r13 = [(id)r2 hasAppliedBottomInset];
    if (!r13) goto label_0x06244c;
    r14 = [(id)r2 appliedBottomInset];
    if (d0 hi 0.5) goto label_0x06244c;
    r15 = [(id)r2 nativeBottomInset];
    r16 = [(id)r2 hasAppliedTailTopInset];
    if (!r16) goto label_0x06246c;
    r17 = [(id)r2 appliedTailTopInset];
    if (d0 hi 0.5) goto label_0x06246c;
    r18 = [(id)r2 nativeTailTopInset];
    r19 = [(id)r2 setHasAppliedBottomInset:0];
    r20 = [(id)r2 setHasAppliedTailTopInset:0];
    if (!r11) goto label_0x06252c;
    r21 = [(id)r11 contentInset];
    if (d8 == 0.5) goto label_0x06252c;
    r22 = [self baseVC];
    r23 = [(id)r22 viewIfLoaded];
    r24 = hook_or_fn_0x072d64(r11, r23, 0);
    r25 = [(id)r2 setApplyingTailLayout:1];
    r26 = [UIView performWithoutAnimation:&local_0x0];
    r27 = [(id)r2 setApplyingTailLayout:0];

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
    r1 = [self applyingFoldedKeyboardLayout];
    if (syncTableBottomSpacingForDock) goto label_0x062594;
    goto label_0x062a60;

label_0x06258c: ;
    if (!syncTableBottomSpacingForDock) goto label_0x062a60;

label_0x062594: ;
    r2 = [syncTableBottomSpacingForDock applyingTailLayout];
    if ((r2 & 1)) goto label_0x062a60;
    r3 = [self isGuardingCallList];
    if ((r3 & 1)) goto label_0x062a60;
    r4 = [self popRecoveryToken];
    if (!(v8 & 1)) goto label_0x0625d8;
    if (!((r4 != 0) & 1)) goto label_0x0625f8;
    goto label_0x062a60;

label_0x0625d8: ;
    r5 = [self usesNativeKeyboardLayout];
    if ((r5 & 1)) goto label_0x0625cc;
    if (!idle) goto label_0x0625cc;
    r6 = [self nativeTailAfterKeyboard];
    if ((r6 & 1)) goto label_0x062a60;

label_0x0625f8: ;
    if ((idle & 1)) goto label_0x062794;
    r7 = [syncTableBottomSpacingForDock tailViewportViews];
    if (!r7) goto label_0x062784;
    r8 = [syncTableBottomSpacingForDock setApplyingTailLayout:1];
    r9 = [NSMutableArray array];
    r10 = [syncTableBottomSpacingForDock tailViewportViews];
    r11 = [(id)r10 allObjects];
    r12 = [(id)r11 countByEnumeratingWithState:&local_0x250 objects:&local_0x390 count:16];
    if (!r12) goto label_0x062704;

label_0x062684: ;

label_0x062688: ;
    if ((*v8) == (*v8)) goto label_0x062698;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r11);

label_0x062698: ;
    r14 = [syncTableBottomSpacingForDock appliedTailViewportFrames];
    r15 = [(id)r14 objectForKey:v8[0]];
    if (!r15) goto label_0x0626e4;
    r16 = [v8[0] frame];
    r17 = [(id)r15 CGRectValue];
    r18 = DY_SDK_CALL(CGRectEqualToRect, r17, v8[0]);
    if (!r18) goto label_0x0626e4;
    r19 = [(id)r9 addObject:v8[0]];
    if ((0 + 1) < r12) goto label_0x062688;
    r20 = [(id)r11 countByEnumeratingWithState:&local_0x250 objects:&local_0x390 count:16];
    if (r20) goto label_0x062684;
    r21 = [UIView performWithoutAnimation:&local_0x220];
    r22 = [syncTableBottomSpacingForDock setTailViewportViews:0];
    r23 = [syncTableBottomSpacingForDock setNativeTailViewportFrames:0];
    r24 = [syncTableBottomSpacingForDock setAppliedTailViewportFrames:0];
    r25 = [syncTableBottomSpacingForDock setApplyingTailLayout:0];
    r26 = [syncTableBottomSpacingForDock hasAppliedBottomInset];
    if ((r26 & 1)) goto label_0x062794;
    r27 = [syncTableBottomSpacingForDock hasAppliedTailTopInset];
    if (!r27) goto label_0x062a60;

label_0x062794: ;
    r28 = [self resolvedTableView];
    r29 = [self restoreKeyboardTail];
    if (!r29) goto label_0x0627d4;
    r30 = [self keyboardTailTable];
    if (r30 == r28) goto label_0x0627d4;
    r31 = [self stopKeepingKeyboardTail];

label_0x0627d4: ;
    r32 = [syncTableBottomSpacingForDock spacingTable];
    if (r32 == r28) goto label_0x06286c;
    if (!r32) goto label_0x06285c;
    r33 = [(id)r32 contentInset];
    r34 = [syncTableBottomSpacingForDock hasAppliedBottomInset];
    if (!r34) goto label_0x062818;
    r35 = [syncTableBottomSpacingForDock appliedBottomInset];
    if (d0 hi 0.5) goto label_0x062818;
    r36 = [syncTableBottomSpacingForDock nativeBottomInset];
    r37 = [syncTableBottomSpacingForDock hasAppliedTailTopInset];
    if (!r37) goto label_0x062838;
    r38 = [syncTableBottomSpacingForDock appliedTailTopInset];
    if (d0 hi 0.5) goto label_0x062838;
    r39 = [syncTableBottomSpacingForDock nativeTailTopInset];
    r40 = [(id)r32 contentInset];
    if (0.5 == d8) goto label_0x06285c;
    r41 = [(id)r32 setContentInset:v2];
    r42 = [syncTableBottomSpacingForDock setHasAppliedBottomInset:0];
    r43 = [syncTableBottomSpacingForDock setHasAppliedTailTopInset:0];

label_0x06286c: ;
    if (!r28) goto label_0x062a58;
    r44 = [(id)r28 contentInset];
    r45 = [syncTableBottomSpacingForDock hasAppliedBottomInset];
    if (!r45) goto label_0x0628a0;
    r46 = [syncTableBottomSpacingForDock appliedBottomInset];
    goto label_0x0628a4;

label_0x0628a0: ;
    r47 = [syncTableBottomSpacingForDock hasAppliedTailTopInset];
    if (!r47) goto label_0x0628c0;
    r48 = [syncTableBottomSpacingForDock appliedTailTopInset];
    goto label_0x0628c4;

label_0x0628c0: ;

label_0x0628c4: ;
    if (!0) goto label_0x0628d4;
    r49 = [syncTableBottomSpacingForDock nativeBottomInset];

label_0x0628d4: ;
    if (!0) goto label_0x0628e4;
    r50 = [syncTableBottomSpacingForDock nativeTailTopInset];

label_0x0628e4: ;
    r51 = [(id)r28 adjustedContentInset];
    r52 = [(id)r28 contentSize];
    r53 = [(id)r28 bounds];
    r54 = [(id)r28 contentOffset];
    if (!idle) goto label_0x062998;
    r55 = [self baseVC];
    r56 = [(id)r55 viewIfLoaded];
    r57 = [(id)r56 window];
    if (!r57) goto label_0x062a54;
    r58 = [(id)r28 window];
    r59 = [(id)r56 window];
    if (r58 == r59) goto label_0x0629dc;
    goto label_0x062a50;
    r60 = [syncTableBottomSpacingForDock setSpacingTable:r28];
    r61 = [syncTableBottomSpacingForDock setHasAppliedBottomInset:0];
    r62 = [syncTableBottomSpacingForDock setHasAppliedTailTopInset:0];
    if ((d14 + (d15 - d3)) ls 0.5) goto label_0x062a58;
    r63 = [(id)r28 setContentInset:0];
    goto label_0x062a58;

label_0x0629dc: ;
    r64 = [syncTableBottomSpacingForDock mainGlass];
    r65 = [(id)r64 window];
    r66 = [(id)r56 window];
    if (r65 != r66) goto label_0x062a38;
    r67 = [(id)r28 isTracking];
    if ((r67 & 1)) goto label_0x062a38;
    r68 = [(id)r28 isDragging];
    if (!(r68 & 1)) goto label_0x062a78;

label_0x062a4c: ;
    if ((*stack_chk_guard) != v8) goto label_0x062d7c;
    return;

label_0x062a78: ;
    r69 = [(id)r28 isDecelerating];
    if ((r69 & 1)) goto label_0x062a54;
    r70 = [self followsOutgoingTailInTable:r28];
    if (!r70) goto label_0x062ad0;
    r71 = [self isDeferringOutgoingScroll];
    if (!(r69 & 1)) goto label_0x062a54;

label_0x062ad0: ;
    if (!0) goto label_0x062ae0;
    r72 = [self keyboardFoldedDockTop];
    goto label_0x062ae8;

label_0x062ae0: ;
    r73 = [(id)v0 foldedDockTopInChatView:r56];

label_0x062ae8: ;
    if (v8 > 9218868437227405311) goto label_0x062a54;
    r74 = [self restoreKeyboardTail];
    if (!r74) goto label_0x062b24;
    r75 = [self keyboardTailTable];
    goto label_0x062b28;

label_0x062b24: ;

label_0x062b28: ;
    r76 = hook_or_fn_0x0728d0(r28);
    if (!r76) goto label_0x062d74;
    if ((v8 & 1)) goto label_0x062b6c;
    r77 = [(id)r28 cellForRowAtIndexPath:r76];
    if (!r77) goto label_0x063408;

label_0x062b6c: ;
    r78 = [(id)r28 rectForRowAtIndexPath:r76];
    r79 = [(id)r28 bounds];
    r80 = [(id)r28 convertRect:r56 toView:v3];
    r81 = DY_SDK_CALL(CGRectIsEmpty, r80, r56);
    if ((r81 & 1)) goto label_0x063408;
    r82 = DY_SDK_CALL(CGRectIsEmpty, r81, r56);
    if ((r82 & 1)) goto label_0x063408;
    r83 = [(id)r28 tableFooterView];
    r84 = DY_SDK_CALL(CGRectGetMaxY, r83, r56);
    if (!r83) goto label_0x062d84;
    r85 = [(id)r83 isHidden];
    if ((r85 & 1)) goto label_0x062d84;
    r86 = [(id)r83 alpha];
    if (d0 > 0.05) goto label_0x062d84;
    r87 = [(id)r83 isUserInteractionEnabled];
    if (!r87) goto label_0x062d84;
    r88 = [NSMutableArray arrayWithObject:r83];
    r89 = [(id)r88 count];
    if (0 >= r89) goto label_0x062d80;
    if (0 >= 64) goto label_0x062d80;
    r90 = [(id)r88 objectAtIndexedSubscript:0];
    r91 = [(id)r90 isHidden];
    if ((r91 & 1)) goto label_0x062d68;
    r92 = [(id)r90 alpha];
    if ((0.05 + 136) > 0.05) goto label_0x062d68;
    r93 = [UIControl class];
    r94 = DY_SDK_CALL(objc_opt_isKindOfClass, r90, r93, 0);
    if (!(r94 & 1)) goto label_0x062c9c;
    goto label_0x062ca8;

label_0x062c9c: ;
    r95 = [(id)r90 isAccessibilityElement];
    r96 = [UILabel class];
    r97 = DY_SDK_CALL(objc_opt_isKindOfClass, r90, r96);
    if (!(r97 & 1)) goto label_0x062cd4;
    r98 = [(id)r90 text];
    r99 = [(id)r98 length];
    if (r99) goto label_0x062cd8;
    goto label_0x062d4c;

label_0x062cd4: ;
    if (!r98) goto label_0x062d4c;
    r100 = [(id)r90 bounds];
    r101 = [(id)r90 convertRect:r28 toView:v3];
    r102 = DY_SDK_CALL(CGRectGetHeight, r101, r28);
    if (d0 <= 1) goto label_0x062d4c;
    r103 = DY_SDK_CALL(CGRectGetHeight, r102, r28);
    if (d0 <= 128) goto label_0x062d4c;
    r104 = DY_SDK_CALL(CGRectGetMinY, r103, r28);
    if (d0 hi 128) goto label_0x062d4c;
    r105 = DY_SDK_CALL(CGRectGetMaxY, r104, r28);
    if (d0 hi 128) goto label_0x062d4c;
    r106 = DY_SDK_CALL(CGRectGetMaxY, r105, r28);

label_0x062d4c: ;
    r107 = [(id)r90 subviews];
    r108 = [(id)r88 addObjectsFromArray:r107];
    goto label_0x062c48;

label_0x062d74: ;
    goto label_0x062a4c;

label_0x062d7c: ;
    r109 = DY_SDK_CALL(CGRectGetMidX, 0);
    r110 = [(id)r28 convertPoint:r56 toView:v3];
    r111 = DY_SDK_CALL(CGRectGetMinY, r110, r56);
    r112 = [(id)r28 bounds];
    r113 = DY_SDK_CALL(CGRectGetMinY, r112, r56);
    if (d8 >= ((d0 - d1) + -2)) goto label_0x062ddc;
    goto label_0x062df4;
    r114 = DY_SDK_CALL(CGRectGetMaxY, r113, r56);
    r115 = [(id)r28 bounds];
    r116 = DY_SDK_CALL(CGRectGetMaxY, r115, r56);

label_0x062df4: ;
    if ((w8 & 1)) goto label_0x062e1c;
    if (30 ls 5) goto label_0x062e1c;
    if ((((d1 <= 30) ? w8 : (0 + 1)) & 1)) goto label_0x063408;

label_0x062e1c: ;
    r117 = [self didShowChat];
    if (!r117) goto label_0x062e84;
    if (d1 hi 22) goto label_0x062e84;
    if ((((d14 <= -0.5) ? 0 : 0) & 1)) goto label_0x062e84;
    if ((((d14 >= 0.0) ? 0 : r70) & 1)) goto label_0x062e84;
    if ((0 & 1)) goto label_0x063408;
    r118 = [self stopKeepingKeyboardTail];
    goto label_0x063408;

label_0x062e84: ;
    r119 = DY_SDK_CALL(CGRectGetMaxY);
    if (((d1 + -4) - d0) <= 0.0) goto label_0x062fd8;
    r120 = [self resolvedMessageListVC];
    r121 = [(id)r120 viewIfLoaded];
    r122 = [self resolvedInputVC];
    r123 = [(id)r122 viewIfLoaded];
    r124 = [NSMutableArray array];
    if (!r28) goto label_0x062f9c;

label_0x062f34: ;
    if (r28 == r56) goto label_0x062f9c;
    r125 = [(id)r124 count];
    if (r125 hi 5) goto label_0x062f9c;
    if (r28 == r28) goto label_0x062f64;
    r126 = [(id)r123 isDescendantOfView:r28];
    if ((r126 & 1)) goto label_0x062f9c;

label_0x062f64: ;
    r127 = [(id)r124 insertObject:r28 atIndex:0];
    r128 = [(id)r28 superview];
    if (r128) goto label_0x062f34;
    if (!(0 & 1)) goto label_0x062fd0;
    r129 = DY_SDK_CALL(CGRectGetWidth, r128, r28, 0);
    r130 = [(id)r56 bounds];
    r131 = DY_SDK_CALL(CGRectGetWidth, r130, r28, 0);
    if (d14 >= (d0 * 0.72)) goto label_0x062fe0;
    goto label_0x0631f8;
    goto label_0x063204;
    r132 = [syncTableBottomSpacingForDock tailViewportViews];
    r133 = [(id)r132 allObjects];
    r134 = [(id)r133 isEqualToArray:r124];
    if ((r134 & 1)) goto label_0x0630f0;
    r135 = [NSPointerArray weakObjectsPointerArray];
    r136 = [syncTableBottomSpacingForDock setTailViewportViews:r135];
    r137 = [NSMapTable weakToStrongObjectsMapTable];
    r138 = [syncTableBottomSpacingForDock setNativeTailViewportFrames:r137];
    r139 = [NSMapTable weakToStrongObjectsMapTable];
    r140 = [syncTableBottomSpacingForDock setAppliedTailViewportFrames:r139];
    r141 = [(id)r124 countByEnumeratingWithState:&local_0x1e0 objects:&local_0x310 count:16];
    if (!r141) goto label_0x0630ec;

label_0x063098: ;

label_0x06309c: ;
    if ((*v8) == TKKSChatBackingState) goto label_0x0630ac;
    r142 = DY_SDK_CALL(objc_enumerationMutation, r124);

label_0x0630ac: ;
    r143 = [syncTableBottomSpacingForDock tailViewportViews];
    r144 = [(id)r143 addPointer:v8[0]];
    if ((0 + 1) < r141) goto label_0x06309c;
    r145 = [(id)r124 countByEnumeratingWithState:&local_0x1e0 objects:&local_0x310 count:16];
    if (r145) goto label_0x063098;
    r146 = [(id)r124 countByEnumeratingWithState:&local_0x1a0 objects:&local_0x290 count:16];
    if (!r146) goto label_0x0631f0;

label_0x063114: ;
    if ((*v8) == (*v8)) goto label_0x063130;
    r147 = DY_SDK_CALL(objc_enumerationMutation, r124);

label_0x063130: ;
    r148 = [syncTableBottomSpacingForDock appliedTailViewportFrames];
    r149 = [(id)r148 objectForKey:v8[0]];
    if (!r149) goto label_0x063190;
    r150 = [v8[0] frame];
    r151 = [(id)r149 CGRectValue];
    r152 = DY_SDK_CALL(CGRectEqualToRect, r151, v8[0]);
    if ((r152 & 1)) goto label_0x0631d0;

label_0x063190: ;
    r153 = [syncTableBottomSpacingForDock nativeTailViewportFrames];
    r154 = [v8[0] frame];
    r155 = [NSValue valueWithCGRect:v2];
    r156 = [(id)r153 setObject:r155 forKey:v8[0]];
    if ((0 + 1) < r146) goto label_0x06311c;
    r157 = [(id)r124 countByEnumeratingWithState:&local_0x1a0 objects:&local_0x290 count:16];
    if (r157) goto label_0x063114;

label_0x0631f0: ;

label_0x063204: ;
    r158 = DY_SDK_CALL(CACurrentMediaTime);
    if ((w8 & 1)) goto label_0x063240;
    r159 = [syncTableBottomSpacingForDock lastTailRepairTime];
    if (d0 == 0.0) goto label_0x063240;
    r160 = [syncTableBottomSpacingForDock lastTailRepairTime];
    if ((d14 - d0) > 0.1) goto label_0x063404;
    r161 = [syncTableBottomSpacingForDock setLastTailRepairTime:v2];
    r162 = [(id)r28 bounds];
    r163 = DY_SDK_CALL(CGRectGetHeight, r162);
    r164 = [(id)r28 contentOffset];
    r165 = [syncTableBottomSpacingForDock setApplyingTailLayout:1];
    r166 = [UIView inheritedAnimationDuration];
    if (!(0 & 1)) goto label_0x063368;
    if (d8 > 0.0) goto label_0x063374;
    r167 = [self keyboardHideDeadline];
    r168 = DY_SDK_CALL(CACurrentMediaTime, r167, 1);
    if ((d9 - 1.60807e-314) <= 0.0) goto label_0x063374;
    r169 = [self keyboardHideCurve];
    r170 = [UIView animateWithDuration:1 delay:&local_0xe0 options:0 animations:v5 completion:v6];
    goto label_0x06337c;
    r171 = [UIView performWithoutAnimation:&local_0xe0];
    goto label_0x06337c;
    r172 = (&local_0xe0[0x10])(&local_0xe0, &local_0xe0, &local_0xe0);
    r173 = [syncTableBottomSpacingForDock setApplyingTailLayout:0];
    if (!0) goto label_0x0633e0;
    r174 = [(id)r28 bounds];
    r175 = DY_SDK_CALL(CGRectGetHeight, r174, 0, &local_0xe0);
    if (1.60807e-314 > 0.5) goto label_0x0633b0;
    r176 = [(id)r28 contentOffset];
    if (1.60807e-314 <= 0.5) goto label_0x0633f0;
    r177 = [(id)r28 bounds];
    r178 = DY_SDK_CALL(CGRectGetHeight, r177, 0, &local_0xe0);
    r179 = [(id)r28 contentOffset];
    r180 = [TKKSRuntime log:@"[ChatKeyboard] folded during hide duration=%.2f height=%.0f->%.0f offset=%.0f->%.0f"];
    goto label_0x0633f0;

label_0x0633e0: ;
    if (!0) goto label_0x0633f0;
    r181 = [self stopKeepingKeyboardTail];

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
    r1 = [NSMutableSet set];
    r2 = [rowMaxY countByEnumeratingWithState:&local_0x1f0 objects:&local_0x530 count:16];
    if (!r2) goto label_0x063588;

label_0x0634b8: ;

label_0x0634c0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0634d0;
    r3 = DY_SDK_CALL(objc_enumerationMutation, rowMaxY);

label_0x0634d0: ;
    r4 = [NSArray class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r4);
    if (!(r5 & 1)) goto label_0x06355c;
    r6 = [v8[0] countByEnumeratingWithState:&local_0x1b0 objects:&local_0x4b0 count:16];
    if (!r6) goto label_0x06354c;

label_0x063504: ;

label_0x063508: ;
    if ((*v8) == (*v8)) goto label_0x063518;
    r7 = DY_SDK_CALL(objc_enumerationMutation, v8[0]);

label_0x063518: ;
    r8 = [UIView class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r8);
    if (!(r9 & 1)) goto label_0x063530;
    r10 = [(id)r1 addObject:v8[0]];
    if ((0 + 1) < r6) goto label_0x063508;
    r11 = [v8[0] countByEnumeratingWithState:&local_0x1b0 objects:&local_0x4b0 count:16];
    if (r11) goto label_0x063504;
    goto label_0x06356c;
    r12 = [UIView class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r12, &local_0x1b0, &local_0x4b0);
    if (!(r13 & 1)) goto label_0x06356c;
    r14 = [(id)r1 addObject:v8[0]];
    if ((0 + 1) < r2) goto label_0x0634c0;
    r15 = [rowMaxY countByEnumeratingWithState:&local_0x1f0 objects:&local_0x530 count:16];
    if (r15) goto label_0x0634b8;
    r16 = [textView countByEnumeratingWithState:&local_0x170 objects:&local_0x430 count:16];
    if (!r16) goto label_0x063678;

label_0x0635ac: ;

label_0x0635b4: ;
    if ((*v8) == (*v8)) goto label_0x0635c4;
    r17 = DY_SDK_CALL(objc_enumerationMutation, textView);

label_0x0635c4: ;
    r18 = [NSArray class];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r18);
    if (!(r19 & 1)) goto label_0x06364c;
    r20 = [v8[0] countByEnumeratingWithState:&local_0x130 objects:&local_0x3b0 count:16];
    if (!r20) goto label_0x06363c;

label_0x0635f4: ;

label_0x0635f8: ;
    if ((*v8) == (*v8)) goto label_0x063608;
    r21 = DY_SDK_CALL(objc_enumerationMutation, v8[0]);

label_0x063608: ;
    r22 = [UIView class];
    r23 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r22);
    if (!(r23 & 1)) goto label_0x063620;
    r24 = [(id)r1 addObject:v8[0]];
    if ((0 + 1) < r20) goto label_0x0635f8;
    r25 = [v8[0] countByEnumeratingWithState:&local_0x130 objects:&local_0x3b0 count:16];
    if (r25) goto label_0x0635f4;
    goto label_0x06365c;
    r26 = [UIView class];
    r27 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r26, &local_0x130, &local_0x3b0);
    if (!(r27 & 1)) goto label_0x06365c;
    r28 = [(id)r1 addObject:v8[0]];
    if ((0 + 1) < r16) goto label_0x0635b4;
    r29 = [textView countByEnumeratingWithState:&local_0x170 objects:&local_0x430 count:16];
    if (r29) goto label_0x0635ac;

label_0x063678: ;
    r30 = [NSMutableSet set];
    r31 = [NSMutableArray array];
    r32 = [collectVisibleBarButtonsInRoots countByEnumeratingWithState:&local_0xf0 objects:&local_0x330 count:16];
    if (!r32) goto label_0x063730;

label_0x0636d8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0636e8;
    r33 = DY_SDK_CALL(objc_enumerationMutation, collectVisibleBarButtonsInRoots);

label_0x0636e8: ;
    r34 = [UIView class];
    r35 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r34);
    if (!(r35 & 1)) goto label_0x063714;
    r36 = [(id)r30 containsObject:v8[0]];
    if ((r36 & 1)) goto label_0x063714;
    r37 = [(id)r30 addObject:v8[0]];
    r38 = [(id)r31 addObject:v8[0]];
    if ((0 + 1) < r32) goto label_0x0636dc;
    r39 = [collectVisibleBarButtonsInRoots countByEnumeratingWithState:&local_0xf0 objects:&local_0x330 count:16];
    if (r39) goto label_0x0636d8;

label_0x063730: ;
    r40 = [(id)r31 count];
    if (0 >= r40) goto label_0x063abc;
    if (0 hi 0x1f3) goto label_0x063abc;
    r41 = [(id)r31 objectAtIndexedSubscript:0];
    r42 = [(id)r41 tag];
    if (r42 == 0xf0489) goto label_0x063aa0;
    r43 = [TKKSGlassCardView class];
    r44 = DY_SDK_CALL(objc_opt_isKindOfClass, r41, r43, 0);
    if ((r44 & 1)) goto label_0x063aa0;
    r45 = [pillH containsObject:r41];
    if ((r45 & 1)) goto label_0x063aa0;
    if (!pillY) goto label_0x0637d8;
    if (r41 == pillY) goto label_0x063aa0;
    r46 = [(id)r41 isDescendantOfView:pillY];
    if ((r46 & 1)) goto label_0x063aa0;
    r47 = [(id)r41 isHidden];
    if ((r47 & 1)) goto label_0x063aa0;
    r48 = [UICollectionView class];
    r49 = DY_SDK_CALL(objc_opt_isKindOfClass, r41, r48, pillY);
    if ((r49 & 1)) goto label_0x063aa0;
    r50 = [UITableView class];
    r51 = DY_SDK_CALL(objc_opt_isKindOfClass, r41, r50, pillY);
    if ((r51 & 1)) goto label_0x063aa0;
    r52 = [(id)r41 superview];
    if (r41 == host) goto label_0x063870;
    if (!r52) goto label_0x063870;
    r53 = [(id)r41 superview];
    r54 = [(id)r41 frame];
    r55 = [(id)r53 convertRect:host toView:v3];
    r56 = DY_SDK_CALL(CGRectGetMinY, r53, r50, host);
    if ((d8 + -36) > ((d8 + d10) + 28)) goto label_0x063aa0;
    r57 = DY_SDK_CALL(CGRectGetMaxY, r56, r50, host);
    if ((d8 + -36) > d1) goto label_0x063aa0;
    r58 = [(id)r41 bounds];
    r59 = [UIControl class];
    r60 = DY_SDK_CALL(objc_opt_isKindOfClass, r41, r59, host);
    if (!(r60 & 1)) goto label_0x06389c;
    r61 = [UITextField class];
    r62 = DY_SDK_CALL(objc_opt_isKindOfClass, r41, r61, host);
    if (!(r62 & 1)) goto label_0x0638a8;

label_0x06389c: ;
    if (!0) goto label_0x0638e4;
    goto label_0x063938;

label_0x0638a8: ;
    if (0) goto label_0x063938;

label_0x0638e4: ;
    if (d11 hi 16) goto label_0x063938;
    r63 = [(id)r41 gestureRecognizers];
    r64 = [(id)r63 count];
    if (!r64) goto label_0x063940;
    r65 = [(id)r41 isUserInteractionEnabled];
    if (!(r65 & 1)) goto label_0x063940;
    if (!(0 & 1)) goto label_0x06396c;
    goto label_0x0639e8;

label_0x063938: ;
    if (0) goto label_0x0639e8;
    goto label_0x0639f0;
    r66 = [UIImageView class];
    r67 = DY_SDK_CALL(objc_opt_isKindOfClass, r41, r66);
    if (!(r67 & 1)) goto label_0x0639e0;
    r68 = [(id)r41 image];
    if ((0 & 1)) goto label_0x0639e8;
    if (!r68) goto label_0x0639f0;
    r69 = [(id)r41 superview];

label_0x063988: ;
    if (0 hi 2) goto label_0x063a88;
    if (!r69) goto label_0x063a88;
    r70 = [UIControl class];
    r71 = DY_SDK_CALL(objc_opt_isKindOfClass, r69, r70);
    if (!(r71 & 1)) goto label_0x0639c0;
    r72 = [(id)r69 bounds];
    if (d2 hi 92) goto label_0x0639c0;
    r73 = [(id)r69 bounds];
    if (d3 ls 76) goto label_0x063aac;

label_0x0639c0: ;
    r74 = [(id)r69 superview];
    goto label_0x063988;
    if (!((0 + 1) & 1)) goto label_0x0639f0;
    r75 = [(id)r1 addObject:r41];
    goto label_0x063a98;
    r76 = [(id)r41 subviews];
    r77 = [(id)r76 countByEnumeratingWithState:&local_0xb0 objects:&local_0x2b0 count:16];
    if (!r77) goto label_0x063a70;

label_0x063a20: ;
    if ((*v8) == (*v8)) goto label_0x063a30;
    r78 = DY_SDK_CALL(objc_enumerationMutation, r76);

label_0x063a30: ;
    r79 = [(id)r30 containsObject:v8[0]];
    if ((r79 & 1)) goto label_0x063a54;
    r80 = [(id)r30 addObject:v8[0]];
    r81 = [(id)r31 addObject:v8[0]];
    if ((0 + 1) < r77) goto label_0x063a24;
    r82 = [(id)r76 countByEnumeratingWithState:&local_0xb0 objects:&local_0x2b0 count:16];
    if (r82) goto label_0x063a20;
    goto label_0x063aa0;

label_0x063a88: ;
    r83 = [(id)r1 addObject:r41];

label_0x063a98: ;

label_0x063aa0: ;
    goto label_0x063764;
    goto label_0x063a8c;
    r84 = host.bounds;
    r85 = [NSMutableArray array];
    r86 = [NSMutableArray array];
    r87 = [NSMutableSet set];
    r88 = [(id)r1 countByEnumeratingWithState:&local_0x70 objects:&local_0x230 count:16];
    if (!r88) goto label_0x063d18;

label_0x063b70: ;
    if ((*v8) == g_data_0x5c0000) goto label_0x063b80;
    r89 = DY_SDK_CALL(objc_enumerationMutation, r1);
    if (!(*v8)[0]) goto label_0x063bbc;

label_0x063b94: ;
    if ((0 & 1)) goto label_0x063bbc;
    r90 = [pillH containsObject:(*v8)[0]];
    r91 = [(*v8)[0] superview];
    if (r91) goto label_0x063b94;
    if ((r90 & 1)) goto label_0x063cfc;
    r92 = hook_or_fn_0x071754((*v8)[0], collectVisibleBarButtonsInRoots, (*v8)[0]);
    r93 = hook_or_fn_0x071690((*v8)[0], r92, (*v8)[0]);
    if (!r93) goto label_0x063cfc;
    r94 = [(id)r87 containsObject:(*v8)[0]];
    if ((r94 & 1)) goto label_0x063cfc;
    r95 = [(*v8)[0] tag];
    if (r95 == 0xf0489) goto label_0x063cfc;
    r96 = [(*v8)[0] isHidden];
    if ((r96 & 1)) goto label_0x063cfc;
    r97 = [(*v8)[0] superview];
    if (!r97) goto label_0x063cfc;
    if (!pillY) goto label_0x063c48;
    if ((*v8)[0] == pillY) goto label_0x063cfc;
    r98 = [(*v8)[0] isDescendantOfView:pillY];
    if ((r98 & 1)) goto label_0x063cfc;
    r99 = [(*v8)[0] alpha];
    if (d0 > d13) goto label_0x063cfc;
    r100 = [(*v8)[0] bounds];
    if (d2 > 92) goto label_0x063cfc;
    r101 = [(*v8)[0] superview];
    r102 = [(*v8)[0] frame];
    r103 = [(id)r101 convertRect:host toView:v3];
    r104 = DY_SDK_CALL(CGRectGetMidY, r101, r92, host);
    if (76 > d15) goto label_0x063cfc;
    r105 = DY_SDK_CALL(CGRectGetMidX, r104, r92, host);
    if (d8 > -6) goto label_0x063cfc;
    r106 = [(id)r87 addObject:(*v8)[0]];
    if (d8 ls -6) goto label_0x063cf8;
    if (d8 < -6) goto label_0x063cfc;
    r107 = [(id)r86 addObject:(*v8)[0]];
    if ((0 + 1) < r88) goto label_0x063b74;
    r108 = [(id)r1 countByEnumeratingWithState:&local_0x70 objects:&local_0x230 count:16];
    if (r108) goto label_0x063b70;
    *v29[0x10] = r85;
    *v29[0x18] = r86;
    if ((*stack_chk_guard) != v29[0x18]) goto label_0x063d80;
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
    r1 = [self polishingInputBar];
    if ((r1 & 1)) goto label_0x063dd8;
    r2 = [self setPolishingInputBar:1];
    r3 = [UIView performWithoutAnimation:&local_0x8];
    r4 = [self setPolishingInputBar:0];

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
    r2 = [(id)r1 resolvedInputVC];
    if (!r2) goto label_0x069c90;
    r3 = [(id)r2 isViewLoaded];
    if (!r3) goto label_0x069c90;
    r4 = [TKKSConfig shared];
    r5 = [(id)r4 chatGlassEnabled];
    r6 = [(id)r1 effectiveLightBackdrop];
    r7 = [(id)r2 view];
    r8 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"inputBarElementContainer"]];
    r9 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"textViewBackgroundView"]];
    r10 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"bottomBackgroundView"]];
    r11 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"textViewAboveBackgroundView"]];
    r12 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"textViewBackgroundMaskView"]];
    r13 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"blurView"]];
    r14 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"textViewBackgroundViewBlurView"]];
    r15 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"separatorLine"]];
    r16 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"textView"]];
    r17 = hook_or_fn_0x07132c(r16, v30, r2, @[@"textView"]);
    if (!r17) goto label_0x064048;
    r18 = DY_SDK_CALL(objc_getAssociatedObject, r17, g_data_0x88b1e0, r2, @[@"textView"]);
    if (!r18) goto label_0x064048;
    r19 = [(id)r18 editing];
    r20 = [(id)r17 isFirstResponder];
    r21 = [(id)r18 revision];
    r22 = [(id)r4 wallpaperRevision];
    r23 = [(id)r18 style];
    r24 = [(id)r17 traitCollection];
    r25 = [(id)r24 userInterfaceStyle];
    r26 = [(id)r18 light];
    goto label_0x06404c;

label_0x064048: ;

label_0x06404c: ;
    r27 = DY_SDK_CALL(objc_getAssociatedObject, r2, g_data_0x88b1b0);
    if ((((r27 == 0) ? 0 : r5) & 1)) goto label_0x069c58;
    if (!r5) goto label_0x06409c;
    r28 = hook_or_fn_0x0713a4(r2, g_data_0x88b1b0);
    r29 = [(id)r1 isMultiselectMode];
    if (r17) goto label_0x0640a8;
    goto label_0x0640ec;

label_0x06409c: ;
    if (!r17) goto label_0x0640ec;

label_0x0640a8: ;
    r30 = DY_SDK_CALL(objc_getAssociatedObject, r17, g_data_0x88b1e8);
    if (0 == (r30 != 0)) goto label_0x0640ec;
    r31 = DY_SDK_CALL(objc_setAssociatedObject, r17, g_data_0x88b1e8, ((0 != 0) ? kCFBooleanTrue : 0), 1);
    r32 = [(id)r17 setNeedsDisplay];

label_0x0640ec: ;
    r33 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"audioInputView", @"audioView"]];
    r34 = [(id)r2 valueForKey:@"_inputBarContainer"];

label_0x064128: ;
    r35 = [(id)r1 inputBgComponent];
    r36 = [TKKSRuntime safeObjectFrom:r35 selectors:@[@"backgroundView"]];
    r37 = [(id)r1 inputBgComponent];
    r38 = [TKKSRuntime safeObjectFrom:r37 selectors:@[@"panelBackgroundView"]];
    r39 = DY_SDK_CALL(objc_getAssociatedObject, r2, g_data_0x88b1b8, r37, @[@"panelBackgroundView"]);
    if (((r39 != 0) ? 0 : r5) != 1) goto label_0x0641e0;
    r40 = [[TKKSChatInputDockState alloc] init];
    r41 = DY_SDK_CALL(objc_setAssociatedObject, r2, g_data_0x88b1b8, r40, 1);

label_0x0641e0: ;
    r42 = [(id)r40 inkEditor];
    if (!r42) goto label_0x064240;
    r43 = [(id)r40 inkEditor];
    if ((r37 & 1)) goto label_0x064240;
    r44 = [(id)r40 inkEditor];
    r45 = hook_or_fn_0x0588d8(r44);
    r46 = [(id)r40 setInkEditor:0];

label_0x064240: ;
    if (!r40) goto label_0x0642c8;
    r47 = [(id)r40 emojiPanelOpen];
    if (0 == r47) goto label_0x0642a0;
    r48 = [(id)r40 setEmojiPanelOpen:0];
    r49 = [TKKSRuntime safeIntegerFrom:r2 selectors:@[@"currentInputType"] defaultValue:-1];
    r50 = [TKKSRuntime log:@"[ChatEmoji r43] panel=%d inputType=%ld"];

label_0x0642a0: ;
    if ((r5 & 1)) goto label_0x0642cc;
    r51 = [(id)r40 hideAllDecorations];
    r52 = [(id)r40 setHasFoldedTail:0];
    r53 = [(id)r1 syncTableBottomSpacingForDock:r40 idle:0];
    goto label_0x064324;

label_0x0642c8: ;
    if (!(r5 & 1)) goto label_0x064324;

label_0x0642cc: ;
    r54 = [UIView class];
    r55 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r54);
    if ((r55 & 1)) goto label_0x064348;
    r56 = [UIView class];
    r57 = DY_SDK_CALL(objc_opt_isKindOfClass, r34, r56);
    if ((r57 & 1)) goto label_0x064348;
    r58 = [UIView class];
    r59 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r58);
    if (!(r59 & 1)) goto label_0x064348;
    r60 = [(id)r9 superview];
    goto label_0x06434c;

label_0x064324: ;
    r61 = [(id)r1 applyTextViewExtraLeftPadding:0 rightPadding:r16 caretCenter:v4 textZone:v5 inHost:v6 toTextViewWrapper:v7];
    goto label_0x069c44;

label_0x06434c: ;
    if (!r60) goto label_0x064364;
    r62 = [(id)r60 bounds];
    if (d2 <= 120) goto label_0x064370;

label_0x064364: ;
    r63 = [(id)r40 hideAllDecorations];
    goto label_0x069c3c;
    r64 = [NSMutableSet set];
    r65 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"emoticonView"]];
    if (r65) goto label_0x0643d4;
    r66 = [NSNull null];

label_0x0643d4: ;
    r67 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"panelsContainer"]];
    if (r67) goto label_0x064414;
    r68 = [NSNull null];

label_0x064414: ;
    r69 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"chatPanelView"]];
    if (r69) goto label_0x064458;
    r70 = [NSNull null];

label_0x064458: ;
    r71 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"plusPanelView"]];
    if (r71) goto label_0x064498;
    r72 = [NSNull null];

label_0x064498: ;
    r73 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"morePanelView"]];
    if (r73) goto label_0x0644d8;
    r74 = [NSNull null];

label_0x0644d8: ;
    r75 = [NSArray arrayWithObjects:(&local_0x1000 + 0x858) count:5];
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
    r76 = [(id)r75 countByEnumeratingWithState:&local_0xa70 objects:(&local_0x1000 + 0x880) count:16];
    if (!r76) goto label_0x0645f4;

label_0x064580: ;

label_0x064584: ;
    if ((*v8) == (*v8)) goto label_0x064594;
    r77 = DY_SDK_CALL(objc_enumerationMutation, r75);

label_0x064594: ;
    r78 = [UIView class];
    r79 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r78);
    if ((v8[0] != r60) != 1) goto label_0x0645d4;
    r80 = [(id)r60 isDescendantOfView:v8[0]];
    if ((r80 & 1)) goto label_0x0645d4;
    r81 = [(id)r64 addObject:v8[0]];
    if ((0 + 1) < r76) goto label_0x064584;
    r82 = [(id)r75 countByEnumeratingWithState:&local_0xa70 objects:(&local_0x1000 + 0x880) count:16];
    if (r82) goto label_0x064580;
    r83 = [(id)r2 valueForKey:@"_panelsContainer"];
    r84 = [UIView class];
    r85 = DY_SDK_CALL(objc_opt_isKindOfClass, r83, r84, @"_panelsContainer", (&local_0x1000 + 0x880));
    if ((r83 != r60) != 1) goto label_0x064648;
    r86 = [(id)r60 isDescendantOfView:r83];
    if ((r86 & 1)) goto label_0x064648;
    r87 = [(id)r64 addObject:r83];

label_0x06464c: ;
    r88 = [(id)r60 subviews];
    r89 = [(id)r88 countByEnumeratingWithState:&local_0xa30 objects:(&local_0x1000 + 0x7d8) count:16];
    if (!r89) goto label_0x0648a0;

label_0x0646a8: ;

label_0x0646ac: ;
    if ((*v8) == (*v8)) goto label_0x0646bc;
    r90 = DY_SDK_CALL(objc_enumerationMutation, r88);

label_0x0646bc: ;
    r91 = [v8[0] isHidden];
    if ((r91 & 1)) goto label_0x06487c;
    r92 = [v8[0] alpha];
    if (d0 > d11) goto label_0x06487c;
    r93 = [TKKSGlassCardView class];
    r94 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r93);
    if ((r94 & 1)) goto label_0x06487c;
    r95 = [v8[0] tag];
    if (v8[0] == r16) goto label_0x06487c;
    r96 = [UIView class];
    r97 = DY_SDK_CALL(objc_opt_isKindOfClass, r16, r96);
    if (!(r97 & 1)) goto label_0x064738;
    r98 = [(id)r16 isDescendantOfView:v8[0]];
    if ((r98 & 1)) goto label_0x06487c;
    r99 = [v8[0] frame];
    if (d1 > 40) goto label_0x06487c;
    r100 = [(id)r60 bounds];
    if (d10 > (d2 * d12)) goto label_0x06487c;
    r101 = [v8[0] subviews];
    r102 = [(id)r101 countByEnumeratingWithState:&local_0x9f0 objects:(&local_0x1000 + 0x758) count:16];
    if (!r102) goto label_0x064814;

label_0x0647b4: ;

label_0x0647b8: ;
    if ((*v8) == (*0x4059000000000000)) goto label_0x0647c8;
    r103 = DY_SDK_CALL(objc_enumerationMutation, r101);

label_0x0647c8: ;
    r104 = [v8[0] isHidden];
    if ((r104 & 1)) goto label_0x0647f4;
    r105 = [v8[0] alpha];
    if (d0 <= d11) goto label_0x0647f4;
    r106 = [v8[0] bounds];
    if (d3 >= 100) goto label_0x06481c;
    if ((0 + 1) < r102) goto label_0x0647b8;
    r107 = [(id)r101 countByEnumeratingWithState:&local_0x9f0 objects:(&local_0x1000 + 0x758) count:16];
    if (r107) goto label_0x0647b4;

label_0x064814: ;
    goto label_0x064820;

label_0x06481c: ;
    r108 = [v8[0] class];
    r109 = DY_SDK_CALL(NSStringFromClass, r108);
    if ((1 & 1)) goto label_0x064864;
    r110 = [(id)r109 containsString:@"Panel"];
    if ((r110 & 1)) goto label_0x064864;
    r111 = [(id)r109 containsString:@"Emoticon"];
    if (!r111) goto label_0x064878;

label_0x064864: ;
    r112 = [(id)r64 addObject:v8[0]];
    if (d9 <= d8) goto label_0x064878;
    if ((0 + 1) < r89) goto label_0x0646ac;
    r113 = [(id)r88 countByEnumeratingWithState:&local_0xa30 objects:(&local_0x1000 + 0x7d8) count:16];
    if (r113) goto label_0x0646a8;
    goto label_0x0648a4;
    r114 = [(id)r60 bounds];
    if (!0) goto label_0x064970;
    r115 = [(id)r64 containsObject:r65];
    if (!r115) goto label_0x064970;
    r116 = [(id)r65 window];
    r117 = [(id)r60 window];
    if (!(r116 == r117)) goto label_0x064970;
    r118 = [(id)r65 bounds];
    r119 = [(id)r65 convertRect:r60 toView:(&local_0x1000 + 0x7d8)];
    r120 = hook_or_fn_0x071524(r119, r60, (&local_0x1000 + 0x7d8));
    r121 = DY_SDK_CALL(CGRectGetMinY, r120, r60, (&local_0x1000 + 0x7d8));
    r122 = DY_SDK_CALL(CGRectGetMinY, r121, r60, (&local_0x1000 + 0x7d8));
    if (d13 < (d0 + 44)) goto label_0x064970;
    r123 = DY_SDK_CALL(CGRectGetWidth, r122, r60, (&local_0x1000 + 0x7d8));
    if ((d0 + 44) < 120) goto label_0x064970;
    r124 = DY_SDK_CALL(CGRectGetHeight, r123, r60, (&local_0x1000 + 0x7d8));
    if ((d0 + 44) >= 28) goto label_0x069d7c;

label_0x064970: ;

label_0x064978: ;
    if (d8 < 1.79769e+308) goto label_0x0649cc;
    r125 = [(id)r60 bounds];
    r126 = [(id)r60 bounds];
    r127 = hook_or_fn_0x071524(r126);

label_0x0649cc: ;
    if (((d8 <= 1.79769e+308) ? 0 : (0 + 1)) != 1) goto label_0x064a8c;
    r128 = NSUserDefaults.standardUserDefaults;
    r129 = [(id)r128 boolForKey:@"DYInsChatPanelGlass"];
    if (!r129) goto label_0x064a18;
    goto label_0x064a44;

label_0x064a18: ;
    r130 = NSUserDefaults.standardUserDefaults;
    r131 = [(id)r130 boolForKey:@"DYInsChatInputGlass"];
    if (!r131) goto label_0x064a80;
    r132 = [UIView class];
    r133 = DY_SDK_CALL(objc_opt_isKindOfClass, r38, r132, @"DYInsChatInputGlass");
    if (!(r133 & 1)) goto label_0x064a80;
    r134 = [UIColor clearColor];
    r135 = [(id)r40 setBackingForView:r38 color:r134 hide:0 clearBorder:0];
    goto label_0x064a8c;

label_0x064a80: ;
    r136 = [(id)r40 restoreNativeBackingForView:r38];
    r137 = [UIColor clearColor];
    r138 = [(id)r40 setBackingForView:r7 color:r137 hide:0 clearBorder:0];
    if (r10) goto label_0x064ae0;
    r139 = [NSNull null];

label_0x064ae0: ;
    if (r11) goto label_0x064b04;
    r140 = [NSNull null];

label_0x064b04: ;
    if (r12) goto label_0x064b28;
    r141 = [NSNull null];

label_0x064b28: ;
    if (r13) goto label_0x064b4c;
    r142 = [NSNull null];

label_0x064b4c: ;
    if (r14) goto label_0x064b70;
    r143 = [NSNull null];

label_0x064b70: ;
    if (r36) goto label_0x064b94;
    r144 = [NSNull null];

label_0x064b94: ;
    if (r15) goto label_0x064bb8;
    r145 = [NSNull null];

label_0x064bb8: ;
    if (r34) goto label_0x064be0;
    r146 = [NSNull null];

label_0x064be0: ;
    r147 = [NSArray arrayWithObjects:(&local_0x1000 + 0x698) count:8];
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
    r148 = [(id)r147 countByEnumeratingWithState:&local_0x9b0 objects:(&local_0x1000 + 0x6d8) count:16];
    if (!r148) goto label_0x064dc8;

label_0x064c88: ;

label_0x064c8c: ;
    if ((*v8) == (*v8)) goto label_0x064c9c;
    r149 = DY_SDK_CALL(objc_enumerationMutation, r147);

label_0x064c9c: ;
    r150 = [UIView class];
    r151 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r150);
    if (!(r151 & 1)) goto label_0x064da8;
    r152 = hook_or_fn_0x0715f4(v8[0], r64);
    if ((r152 & 1)) goto label_0x064da8;
    r153 = [UIVisualEffectView class];
    r154 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r153);
    if (!(r139 & 1)) goto label_0x064d78;
    r155 = [(id)r64 countByEnumeratingWithState:&local_0x970 objects:(&local_0x1000 + 0x618) count:16];
    if (!r155) goto label_0x064d74;

label_0x064d24: ;

label_0x064d28: ;
    if ((*v8) == (*(v8[0] == r15))) goto label_0x064d3c;
    r156 = DY_SDK_CALL(objc_enumerationMutation, r64);

label_0x064d3c: ;
    r157 = [v8[0] isDescendantOfView:v8[0]];
    if ((r157 & 1)) goto label_0x064da0;
    if ((0 + 1) < r155) goto label_0x064d28;
    r158 = [(id)r64 countByEnumeratingWithState:&local_0x970 objects:(&local_0x1000 + 0x618) count:16];
    if (r158) goto label_0x064d24;
    r159 = [UIColor clearColor];
    r160 = [(id)r40 setBackingForView:v8[0] color:r159 hide:16 clearBorder:0];
    goto label_0x064da4;

label_0x064da0: ;
    if ((0 + 1) < r148) goto label_0x064c8c;
    r161 = [(id)r147 countByEnumeratingWithState:&local_0x9b0 objects:(&local_0x1000 + 0x6d8) count:16];
    if (r161) goto label_0x064c88;
    if ((((d8 <= 1.79769e+308) ? 0 : (0 + 1)) & 1)) goto label_0x064e58;
    r162 = [UIView class];
    r163 = DY_SDK_CALL(objc_opt_isKindOfClass, r38, r162, &local_0x9b0, (&local_0x1000 + 0x6d8));
    if (!(r163 & 1)) goto label_0x064e58;
    if (!(((r21 != r22) ? r26 : r6) & 1)) goto label_0x064e18;
    r164 = [UIColor colorWithWhite:&local_0x9b0 alpha:(&local_0x1000 + 0x6d8)];
    goto label_0x064e40;

label_0x064e18: ;
    r165 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r166 = [(id)r40 setBackingForView:r38 color:r165 hide:0 clearBorder:0];
    r167 = [UIColor clearColor];
    r168 = [(id)r40 setBackingForView:r60 color:r167 hide:0 clearBorder:0];
    r169 = [UIView class];
    r170 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r169, r60, r167);
    if (!(r170 & 1)) goto label_0x064eb0;
    r171 = [UIColor clearColor];
    r172 = [(id)r40 setBackingForView:r9 color:r171 hide:0 clearBorder:1];
    r173 = [UIView class];
    r174 = DY_SDK_CALL(objc_opt_isKindOfClass, r16, r173, r9, r171);
    if (!(r174 & 1)) goto label_0x064f60;
    r175 = [UIColor clearColor];
    r176 = [(id)r40 setBackingForView:r16 color:r175 hide:0 clearBorder:0];
    r177 = [(id)r16 superview];
    if (!r177) goto label_0x064f60;
    r178 = [(id)r16 superview];
    if (((r178 == r60) & 1)) goto label_0x064f60;
    r179 = [(id)r16 superview];
    r180 = [UIColor clearColor];
    r181 = [(id)r40 setBackingForView:r179 color:r180 hide:0 clearBorder:0];
    r182 = [UIView class];
    r183 = DY_SDK_CALL(objc_opt_isKindOfClass, r33, r182, r179, r180);
    if (!(r183 & 1)) goto label_0x064f98;
    r184 = [(id)r64 setByAddingObject:r33];
    goto label_0x064fa0;

label_0x064f98: ;

label_0x064fa0: ;
    r185 = [(id)r1 clearOpaqueInputPillWrappersIn:r60 depth:4 dock:r40 panels:r64];
    r186 = [(id)r60 bounds];
    r187 = [UIView class];
    r188 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r187, r60, 4);
    if (!(r188 & 1)) goto label_0x065004;
    r189 = [(id)r9 bounds];
    if (d3 < 28) goto label_0x065004;
    r190 = [(id)r9 bounds];
    if (d3 ls 140) goto label_0x0666e0;
    r191 = [UIView class];
    r192 = DY_SDK_CALL(objc_opt_isKindOfClass, r16, r191, r60, 4);
    if (!(r192 & 1)) goto label_0x065054;
    r193 = [(id)r16 superview];
    if (!r193) goto label_0x065050;
    r194 = [(id)r16 isHidden];
    if ((r194 & 1)) goto label_0x065050;
    r195 = [(id)r16 bounds];
    if (d3 >= 28) goto label_0x06800c;
    r196 = DY_SDK_CALL(CGRectGetHeight, r193, r191, r60, 4);
    r197 = DY_SDK_CALL(CGRectGetHeight, r196, r191, r60, 4);

label_0x065088: ;
    if (!((d8 <= 1.79769e+308) ? 0 : (0 + 1))) goto label_0x0650d0;
    r198 = DY_SDK_CALL(CGRectGetMinY);
    r199 = DY_SDK_CALL(CGRectGetMaxY, r198);

label_0x0650d0: ;
    if (!r40) goto label_0x0650fc;
    r200 = [(id)r40 setToolHost:0];
    r201 = [(id)r40 restoreNudgedButtons];

label_0x0650fc: ;
    r202 = [v9[0xf60] safeObjectFrom:v2 selectors:@[@"leftAnchorButton", @"leftLastButton"]];
    r203 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"rightAnchorButton", @"rightFirstButton"]];
    r204 = [UIView class];
    r205 = DY_SDK_CALL(objc_opt_isKindOfClass, r203, r204, r2, @[@"rightAnchorButton", @"rightFirstButton"]);
    r206 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"leftButtons"]];
    r207 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"rightButtons"]];
    if (r207) goto label_0x065208;
    r208 = [(id)r40 buttonLayout];
    if (((r208 == 0) & 1)) goto label_0x065204;
    r209 = [(id)r40 buttonLayout];
    r210 = [TKKSRuntime safeObjectFrom:r209 selectors:@[@"rightButtons"]];
    goto label_0x065208;

label_0x065204: ;
    r211 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"playEntryBtn"]];
    r212 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"videoBtn"]];
    r213 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"switchToMenuButton"]];
    r214 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"audioBtn"]];
    r215 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"audioBtnLongPressGes"]];
    r216 = [UIGestureRecognizer class];
    r217 = DY_SDK_CALL(objc_opt_isKindOfClass, r215, r216, r2, @[@"audioBtnLongPressGes"]);
    if (!(r217 & 1)) goto label_0x0652e8;
    r218 = [(id)r215 view];
    goto label_0x0652ec;

label_0x0652e8: ;
    r219 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"emoticonBtn"]];
    r220 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"plusBtn"]];
    r221 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"plusBtnBlurView"]];
    r222 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"sendBtn"]];
    r223 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"photoBtn"]];
    r224 = [TKKSRuntime safeIntegerFrom:r2 selectors:@[@"currentInputType"] defaultValue:0];
    r225 = [(id)r17 isFirstResponder];
    if (!(r225 & 1)) goto label_0x0653bc;
    goto label_0x0653e4;
    r226 = [UIView class];
    r227 = DY_SDK_CALL(objc_opt_isKindOfClass, r16, r226, r2, @[@"currentInputType"]);
    if (!(r227 & 1)) goto label_0x0653e0;
    r228 = [(id)r16 isFirstResponder];
    goto label_0x0653e4;

label_0x0653e0: ;

label_0x0653e4: ;
    r229 = [(id)r1 isKeyboardVisible];
    if ((v8 & 1)) goto label_0x06544c;
    r230 = [UIView class];
    r231 = DY_SDK_CALL(objc_opt_isKindOfClass, r33, r230);
    if (!(r231 & 1)) goto label_0x065448;
    r232 = hook_or_fn_0x071690(r33, r7);
    if (!r232) goto label_0x065448;
    r233 = [(id)r33 bounds];
    goto label_0x06544c;

label_0x065448: ;

label_0x06544c: ;
    if (!(((r224 != 5) ? w9 : (0 + 1)) & 1)) goto label_0x06546c;
    goto label_0x065478;
    r234 = [(id)r1 isMultiselectMode];
    r235 = [NSMutableArray array];
    r236 = [(id)r235 addObject:r60];
    r237 = [UIView class];
    r238 = DY_SDK_CALL(objc_opt_isKindOfClass, r34, r237, r60);
    if (!(r238 & 1)) goto label_0x0654bc;
    r239 = [(id)r235 addObject:r34];

label_0x0654bc: ;
    r240 = [(id)r235 addObject:r7];
    if (r202) goto label_0x0654e8;
    r241 = [NSNull null];

label_0x0654e8: ;
    if (r206) goto label_0x06550c;
    r242 = [NSNull null];

label_0x06550c: ;
    if (r211) goto label_0x065530;
    r243 = [NSNull null];

label_0x065530: ;
    if (r212) goto label_0x065558;
    r244 = [NSNull null];

label_0x065558: ;
    if (r213) goto label_0x06557c;
    r245 = [NSNull null];

label_0x06557c: ;
    r246 = [NSArray arrayWithObjects:(&local_0x1000 + 0x5f0) count:5];
    if (((d8 != (d0 - 0.0)) ? r203 : 0)) goto label_0x0655c0;
    r247 = [NSNull null];

label_0x0655c0: ;
    if (0) goto label_0x0655e8;
    r248 = [NSNull null];

label_0x0655e8: ;
    if (r214) goto label_0x06560c;
    r249 = [NSNull null];

label_0x06560c: ;
    if (0) goto label_0x065634;
    r250 = [NSNull null];

label_0x065634: ;
    if (r219) goto label_0x065658;
    r251 = [NSNull null];

label_0x065658: ;
    if (r220) goto label_0x06567c;
    r252 = [NSNull null];

label_0x06567c: ;
    if (r222) goto label_0x0656a0;
    r253 = [NSNull null];

label_0x0656a0: ;
    if (r223) goto label_0x0656c8;
    r254 = [NSNull null];

label_0x0656c8: ;
    r255 = [NSArray arrayWithObjects:(&local_0x1000 + 0x5b0) count:8];
    r256 = [(id)r1 collectVisibleBarButtonsInRoots:r235 host:r60 pillY:r16 pillH:r64 rowMaxY:r246 textView:r255 skip:&local_0x960 knownLeft:&local_0x968 knownRight:v10 outLeft:v11 outRight:v12];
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
    r257 = [(id)r17 text];
    r258 = [(id)r257 length];
    if (r258) goto label_0x065848;
    r259 = [UITextView class];
    r260 = DY_SDK_CALL(objc_opt_isKindOfClass, r16, r259);
    if (!(r260 & 1)) goto label_0x065848;
    r261 = [(id)r16 text];

label_0x065848: ;
    r262 = [(id)r261 length];
    r263 = [(id)r17 markedTextRange];
    r264 = [TKKSRuntime safeBoolFrom:r2 selectors:@[@"isShowQuoteReply"] defaultValue:0];
    if (!(r264 & 1)) goto label_0x065890;
    goto label_0x0658a8;
    r265 = [TKKSRuntime safeBoolFrom:r2 selectors:@[@"isShowCustomQuote"] defaultValue:0];

label_0x0658a8: ;
    r266 = [NSArray class];
    r267 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r266);
    r268 = [NSMutableSet set];
    r269 = [NSMutableSet set];
    r270 = [NSMutableSet setWithArray:((r262 != 0) ? 0 : NSArray0__struct)];
    r271 = [(id)r270 addObjectsFromArray:NSArray0__struct];
    if (!(((d8 != (d0 - 0.0)) ? r203 : 0) == 0)) goto label_0x065968;
    r272 = [NSNull null];

label_0x065968: ;
    if (r220) goto label_0x06598c;
    r273 = [NSNull null];

label_0x06598c: ;
    if (r222) goto label_0x0659b0;
    r274 = [NSNull null];

label_0x0659b0: ;
    r275 = [(id)r40 actionPlus];
    if (r275) goto label_0x0659e4;
    r276 = [NSNull null];

label_0x0659e4: ;
    r277 = [(id)r40 actionSend];
    if (r277) goto label_0x065a18;
    r278 = [NSNull null];

label_0x065a18: ;
    r279 = [NSArray arrayWithObjects:(&local_0x1000 + 0x508) count:5];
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
    r280 = [(id)r279 countByEnumeratingWithState:&local_0x920 objects:(&local_0x1000 + 0x530) count:16];
    if (!r280) goto label_0x065b0c;

label_0x065aac: ;

label_0x065ab0: ;
    if ((*v8) == (*v8)) goto label_0x065ac0;
    r281 = DY_SDK_CALL(objc_enumerationMutation, r279);

label_0x065ac0: ;
    r282 = hook_or_fn_0x071754(v8[0], r235);
    if (!r282) goto label_0x065aec;
    r283 = [(id)r270 addObject:v8[0]];
    if ((0 + 1) < r280) goto label_0x065ab0;
    r284 = [(id)r279 countByEnumeratingWithState:&local_0x920 objects:(&local_0x1000 + 0x530) count:16];
    if (r284) goto label_0x065aac;
    r285 = [(id)r270 countByEnumeratingWithState:&local_0x8e0 objects:(&local_0x1000 + 0x488) count:16];
    if (!r285) goto label_0x065dbc;

label_0x065b5c: ;

label_0x065b60: ;
    if ((*v8) == (*v8)) goto label_0x065b74;
    r286 = DY_SDK_CALL(objc_enumerationMutation, r270);

label_0x065b74: ;
    r287 = [UIControl class];
    r288 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r287);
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
    r293 = [(id)r40 actionPlus];
    if (((r293 == 0) & 1)) goto label_0x065cf0;
    r294 = [(id)r40 setActionPlus:0];
    goto label_0x065cf0;

label_0x065c30: ;
    if (v8 == r220) goto label_0x065cec;
    r295 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, DY_SDK_CALL(NSClassFromString, @"AWEIMInputVCUnhighlightedBadgeButton"));
    if (!(r295 & 1)) goto label_0x065c6c;
    r296 = [TKKSRuntime safeObjectFrom:0 selectors:@[@"attachmentView"]];
    goto label_0x065c70;

label_0x065c6c: ;

label_0x065c70: ;
    r297 = hook_or_fn_0x0717f4(0, @"sendBtnClicked:");
    if ((r222 & 1)) goto label_0x065cac;
    r298 = [UIView class];
    r299 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r298);
    if (!(r299 & 1)) goto label_0x065d30;

label_0x065cac: ;
    if (!r297) goto label_0x065cdc;
    r300 = [(id)r40 actionSend];
    if (((r300 == 0) & 1)) goto label_0x065cdc;
    r301 = [(id)r40 setActionSend:0];

label_0x065cdc: ;
    r302 = [(id)r268 addObject:0];

label_0x065ce4: ;
    goto label_0x065d18;

label_0x065cec: ;

label_0x065cf0: ;
    r303 = [(id)r269 addObject:0];
    if ((0 == 0) != 1) goto label_0x065bb8;
    if ((0 + 1) < r285) goto label_0x065b60;
    goto label_0x065d9c;

label_0x065d30: ;
    if (!(r300 == 0)) goto label_0x065ce4;
    r304 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, DY_SDK_CALL(NSClassFromString, @"AWEIMInputVCUnhighlightedBadgeButton"));
    if (!(r304 & 1)) goto label_0x065ce4;
    r305 = [NSArray0__struct containsObject:0];
    if (!r305) goto label_0x065ce4;
    if (0 == r212) goto label_0x065ce4;
    r306 = [0 bounds];
    r307 = [0 convertRect:r60 toView:v3];
    r308 = DY_SDK_CALL(CGRectGetMidX, r307, DY_SDK_CALL(NSClassFromString, @"AWEIMInputVCUnhighlightedBadgeButton"), r60);
    if (d0 <= d9) goto label_0x065ce4;
    goto label_0x065ce4;

label_0x065d9c: ;
    r309 = [(id)r270 countByEnumeratingWithState:&local_0x8e0 objects:(&local_0x1000 + 0x488) count:16];
    if (r309) goto label_0x065b5c;
    goto label_0x065dcc;

label_0x065dbc: ;

label_0x065dcc: ;
    if (!(r220 == 0)) goto label_0x065df8;
    r310 = [(id)r40 actionPlus];

label_0x065df8: ;
    if (!(r220 == 0)) goto label_0x065e14;

label_0x065e14: ;
    if (r222) goto label_0x065e34;
    r311 = [(id)r40 actionSend];

label_0x065e34: ;
    if (!(r222 == 0)) goto label_0x065e50;

label_0x065e50: ;
    r312 = DY_SDK_CALL(objc_getAssociatedObject, r2, g_data_0x88b1f0);
    if (!v0) goto label_0x065e84;
    r313 = [((r262 != 0) ? 0 : NSArray0__struct) indexOfObjectIdenticalTo:v0];
    if (r313 != 9223372036854775807) goto label_0x065e9c;

label_0x065e84: ;
    if (!r312) goto label_0x065eac;
    r314 = [(id)r312 boolValue];
    goto label_0x065eb4;

label_0x065e9c: ;
    goto label_0x065eb4;

label_0x065eac: ;

label_0x065eb4: ;
    if (!0) goto label_0x065ee0;
    r315 = [(id)r40 observedIdlePlus];
    goto label_0x065ee4;

label_0x065ee0: ;

label_0x065ee4: ;
    r316 = [0 bounds];
    if (((0 == 0) & 1)) goto label_0x065f14;
    r317 = [((r262 != 0) ? 0 : NSArray0__struct) indexOfObjectIdenticalTo:0];
    goto label_0x065f1c;

label_0x065f14: ;

label_0x065f1c: ;
    r318 = [(id)r312 boolValue];
    if (!(((d8 hi 40) ? 0 : 0) & 1)) goto label_0x065f48;

label_0x065f3c: ;

label_0x065f40: ;
    goto label_0x065f74;

label_0x065f48: ;
    if (d1 ls 0.0) goto label_0x065f70;
    if (d9 <= (d1 * 0.78)) goto label_0x066730;

label_0x065f70: ;

label_0x065f74: ;
    r319 = [((r262 != 0) ? 0 : NSArray0__struct) reverseObjectEnumerator];
    r320 = [(id)r319 countByEnumeratingWithState:&local_0xaf0 objects:(&local_0x1000 + 0x980) count:16];
    if (!r320) goto label_0x06603c;

label_0x065fcc: ;

label_0x065fd0: ;
    if ((*v8) == (*v8)) goto label_0x065fe0;
    r321 = DY_SDK_CALL(objc_enumerationMutation, r319);

label_0x065fe0: ;
    r322 = hook_or_fn_0x071754(v8[0], r235);
    r323 = [(id)r268 containsObject:v8[0]];
    if (!r323) goto label_0x066018;
    r324 = hook_or_fn_0x071690(v8[0], r322, v8[0]);
    if ((r324 & 1)) goto label_0x0660fc;
    if ((0 + 1) < r320) goto label_0x065fd0;
    r325 = [(id)r319 countByEnumeratingWithState:&local_0xaf0 objects:(&local_0x1000 + 0x980) count:16];
    if (r325) goto label_0x065fcc;
    r326 = [(id)r268 countByEnumeratingWithState:&local_0xab0 objects:(&local_0x1000 + 0x900) count:16];
    if (!r326) goto label_0x0660ec;

label_0x066080: ;

label_0x066084: ;
    if ((*v8) == (*v8)) goto label_0x066098;
    r327 = DY_SDK_CALL(objc_enumerationMutation, r268);

label_0x066098: ;
    r328 = hook_or_fn_0x071754(v8[0], r235);
    r329 = hook_or_fn_0x071690(v8[0], r328);
    if ((v8 & 1)) goto label_0x0660f8;
    if ((0 + 1) < r326) goto label_0x066084;
    r330 = [(id)r268 countByEnumeratingWithState:&local_0xab0 objects:(&local_0x1000 + 0x900) count:16];
    if (r330) goto label_0x066080;

label_0x0660ec: ;
    goto label_0x066108;

label_0x0660f8: ;

label_0x0660fc: ;
    if (((0 != 2) ? 0 : 0) != 1) goto label_0x066150;
    r331 = [(id)r268 addObject:0];
    if (0) goto label_0x06618c;
    goto label_0x066190;

label_0x066150: ;
    if (((w9 != 1) ? 0 : 0) != 1) goto label_0x06618c;
    if (0) goto label_0x066170;

label_0x066170: ;
    r332 = [(id)r269 addObject:0];
    goto label_0x066190;

label_0x06618c: ;

label_0x066190: ;
    if (!0) goto label_0x0661a4;
    r333 = [(id)r40 setObservedIdlePlus:0];
    r334 = [(id)r1 isMultiselectMode];
    r335 = [NSMutableSet set];
    if (!((r224 != 5) ? w9 : (0 + 1))) goto label_0x06623c;
    r336 = [(id)r335 unionSet:r268];
    if (!((((((r224 != 5) ? w9 : (0 + 1)) != 0) ? 0 : ((0 == 0) ? 0 : 2)) == 2) ? 0 : 0)) goto label_0x066228;
    r337 = [(id)r335 removeObject:0];

label_0x066228: ;
    if (!((((r224 != 5) ? w9 : (0 + 1)) != 0) ? 0 : ((0 == 0) ? 0 : 2))) goto label_0x06623c;
    r338 = [(id)r335 unionSet:r269];

label_0x06623c: ;
    r339 = [(id)r335 mutableCopy];
    if (!((r224 != 5) ? w9 : (0 + 1))) goto label_0x066660;
    r340 = [(id)r339 unionSet:r268];
    if (v0) goto label_0x066288;
    r341 = [NSNull null];

label_0x066288: ;
    if (v0) goto label_0x0662b0;
    r342 = [NSNull null];

label_0x0662b0: ;
    r343 = [NSArray arrayWithObjects:(&local_0x1000 + 0x3f8) count:2];
    if (!(v8 == 0)) goto label_0x0662e4;

label_0x0662e4: ;
    if (v0) goto label_0x0662f0;

label_0x0662f0: ;
    r344 = [(id)r343 countByEnumeratingWithState:&local_0x8a0 objects:(&local_0x1000 + 0x408) count:16];
    if (!r344) goto label_0x0663e8;

label_0x06631c: ;

label_0x066320: ;
    if ((*v8) == (*((((r224 != 5) ? w9 : (0 + 1)) != 0) ? 0 : ((0 == 0) ? 0 : 2)))) goto label_0x066330;
    r345 = DY_SDK_CALL(objc_enumerationMutation, r343);

label_0x066330: ;
    r346 = [UIControl class];
    r347 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r346);
    if (!(r347 & 1)) goto label_0x0663c8;
    r348 = [v8[0] superview];
    r349 = hook_or_fn_0x071754(v8[0], r235);
    r350 = hook_or_fn_0x0715f4(v8[0], r64);
    if (!(@selector(iconOnlyMode) & 1)) goto label_0x06638c;
    goto label_0x0663c8;

label_0x06638c: ;
    if (!(r348 != 0)) goto label_0x0663c8;
    r351 = [(id)r339 addObject:v8[0]];
    if (v8[0] == v0) goto label_0x0663c8;
    r352 = [(id)r335 addObject:v8[0]];
    if ((0 + 1) < r344) goto label_0x066320;
    r353 = [(id)r343 countByEnumeratingWithState:&local_0x8a0 objects:(&local_0x1000 + 0x408) count:16];
    if (r353) goto label_0x06631c;
    r354 = DY_SDK_CALL(objc_getAssociatedObject, r2, g_data_0x88b1f8, &local_0x8a0, (&local_0x1000 + 0x408));
    r355 = [(id)r354 allObjects];
    r356 = [(id)r355 countByEnumeratingWithState:&local_0x860 objects:(&local_0x1000 + 0x378) count:16];
    if (!r356) goto label_0x0664a8;

label_0x066448: ;

label_0x06644c: ;
    if ((*v8) == g_data_0x88b000) goto label_0x06645c;
    r357 = DY_SDK_CALL(objc_enumerationMutation, r355);

label_0x06645c: ;
    r358 = hook_or_fn_0x071754(v8[0], r235);
    if (!r358) goto label_0x066488;
    r359 = [(id)r339 addObject:v8[0]];
    if ((0 + 1) < r356) goto label_0x06644c;
    r360 = [(id)r355 countByEnumeratingWithState:&local_0x860 objects:(&local_0x1000 + 0x378) count:16];
    if (r360) goto label_0x066448;
    r361 = [(id)r268 countByEnumeratingWithState:&local_0x820 objects:(&local_0x1000 + 0x2f8) count:16];
    if (!r361) goto label_0x066530;

label_0x0664e8: ;

label_0x0664ec: ;
    if ((*v8) == (*v8)) goto label_0x066500;
    r362 = DY_SDK_CALL(objc_enumerationMutation, r268);

label_0x066500: ;
    r363 = hook_or_fn_0x0718f4(v8[0], r235, r339);
    if ((0 + 1) < r361) goto label_0x0664ec;
    r364 = [(id)r268 countByEnumeratingWithState:&local_0x820 objects:(&local_0x1000 + 0x2f8) count:16];
    if (r364) goto label_0x0664e8;

label_0x066530: ;
    if (!(((((r224 != 5) ? w9 : (0 + 1)) != 0) ? 0 : ((0 == 0) ? 0 : 2)) != 0)) goto label_0x0665c8;
    r365 = [(id)r269 countByEnumeratingWithState:&local_0x7e0 objects:(&local_0x1000 + 0x278) count:16];
    if (!r365) goto label_0x0665c4;

label_0x06657c: ;

label_0x066580: ;
    if ((*v8) == (*((((r224 != 5) ? w9 : (0 + 1)) != 0) ? 0 : ((0 == 0) ? 0 : 2)))) goto label_0x066594;
    r366 = DY_SDK_CALL(objc_enumerationMutation, r269);

label_0x066594: ;
    r367 = hook_or_fn_0x0718f4(v8[0], r235, r339);
    if ((0 + 1) < r365) goto label_0x066580;
    r368 = [(id)r269 countByEnumeratingWithState:&local_0x7e0 objects:(&local_0x1000 + 0x278) count:16];
    if (r368) goto label_0x06657c;
    r369 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"sendBtnBlurView"]];
    r370 = hook_or_fn_0x071754(r369, r235, r2, @[@"sendBtnBlurView"]);
    if (!r370) goto label_0x066620;
    if (!(r369 != r221)) goto label_0x066658;
    r371 = [(id)r339 addObject:r369];

label_0x066620: ;
    if (!((((r224 != 5) ? w9 : (0 + 1)) != 0) ? 0 : ((0 == 0) ? 0 : 2))) goto label_0x066658;
    r372 = hook_or_fn_0x071754(r221, r235);
    if (((r372 == 0) & 1)) goto label_0x066658;
    r373 = [(id)r339 addObject:r221];

label_0x066660: ;
    if (!w9) goto label_0x066a04;
    r374 = hook_or_fn_0x071754(r33, r235);
    if (((r374 == 0) & 1)) goto label_0x066a04;
    r375 = [TKKSRuntime safeObjectFrom:r33 selectors:@[@"activeLongGesture", @"longGesture"]];
    r376 = [UIGestureRecognizer class];
    r377 = DY_SDK_CALL(objc_opt_isKindOfClass, r375, r376, r33, @[@"activeLongGesture", @"longGesture"]);
    if (!(r377 & 1)) goto label_0x0666d8;
    r378 = [(id)r375 state];
    if (r378 != 1) goto label_0x06675c;
    goto label_0x066768;

label_0x0666d8: ;
    goto label_0x066768;

label_0x0666e0: ;
    r379 = [(id)r9 superview];
    if (r379 == r60) goto label_0x0680b0;
    r380 = [(id)r9 superview];
    r381 = [(id)r9 frame];
    r382 = [(id)r380 convertRect:r60 toView:v3];
    goto label_0x0680c0;
    if (((d8 ls 40) & 1)) goto label_0x065f3c;
    goto label_0x065f40;
    r383 = [(id)r379 state];
    r384 = [TKKSRuntime safeBoolFrom:r2 selectors:@[@"recorderAnimationing"] defaultValue:0];
    r385 = [(id)r1 isMultiselectMode];
    if (@selector(iconOnlyMode) != 1) goto label_0x06679c;
    goto label_0x066a04;
    r386 = [NSMutableArray arrayWithObject:r33];
    r387 = [@[@"audioTabView", @"videoTabView"] countByEnumeratingWithState:&local_0x7a0 objects:(&local_0x1000 + 0x1f8) count:16];
    if (!r387) goto label_0x0668a8;

label_0x0667f8: ;

label_0x0667fc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x06680c;
    r388 = DY_SDK_CALL(objc_enumerationMutation, @[@"audioTabView", @"videoTabView"]);

label_0x06680c: ;
    r389 = [NSArray arrayWithObjects:(&local_0x1000 + 0x1f0) count:1];
    r390 = [TKKSRuntime safeObjectFrom:r33 selectors:r389];
    r391 = [UIView class];
    r392 = DY_SDK_CALL(objc_opt_isKindOfClass, r390, r391, r33, r389);
    if (!(r392 & 1)) goto label_0x066884;
    r393 = [(id)r390 isDescendantOfView:r33];
    if (!r393) goto label_0x066884;
    r394 = [(id)r386 addObject:r390];
    if ((0 + 1) < r387) goto label_0x0667fc;
    r395 = [@[@"audioTabView", @"videoTabView"] countByEnumeratingWithState:&local_0x7a0 objects:(&local_0x1000 + 0x1f8) count:16];
    if (r395) goto label_0x0667f8;

label_0x0668a8: ;
    r396 = [@[@"audioInputViewBlurView", @"audioInputViewVideoTabBlurView"] countByEnumeratingWithState:&local_0x760 objects:(&local_0x1000 + 0x170) count:16];
    if (!r396) goto label_0x0669f4;

label_0x0668ec: ;

label_0x0668f0: ;
    if ((*v8) == (*v8)) goto label_0x066900;
    r397 = DY_SDK_CALL(objc_enumerationMutation, @[@"audioInputViewBlurView", @"audioInputViewVideoTabBlurView"]);

label_0x066900: ;
    r398 = [NSArray arrayWithObjects:(&local_0x1000 + 0x168) count:1];
    r399 = [TKKSRuntime safeObjectFrom:r2 selectors:r398];
    r400 = [UIVisualEffectView class];
    r401 = DY_SDK_CALL(objc_opt_isKindOfClass, r399, r400, r2, r398);
    if (!(r401 & 1)) goto label_0x0669d0;
    r402 = hook_or_fn_0x071754(r399, r235, r2, r398);
    if (((r402 == 0) & 1)) goto label_0x0669d0;
    r403 = [(id)r33 isDescendantOfView:r399];
    if ((r403 & 1)) goto label_0x0669d0;
    r404 = [(id)r399 contentView];
    r405 = [(id)r404 subviews];
    r406 = [(id)r405 count];
    if (!(r406 == 0)) goto label_0x0669d0;
    r407 = [(id)r339 addObject:r399];
    if ((0 + 1) < r396) goto label_0x0668f0;
    r408 = [@[@"audioInputViewBlurView", @"audioInputViewVideoTabBlurView"] countByEnumeratingWithState:&local_0x760 objects:(&local_0x1000 + 0x170) count:16];
    if (r408) goto label_0x0668ec;
    if (r386) goto label_0x066a30;

label_0x066a04: ;
    r409 = [(id)r40 voiceBackings];
    r410 = [(id)r409 count];
    if (((r410 == 0) & 1)) goto label_0x066a38;

label_0x066a30: ;
    r411 = [(id)r40 updateVoiceBackings:v2];

label_0x066a38: ;
    r412 = hook_or_fn_0x071754(r219, r235);
    r413 = hook_or_fn_0x071690(r219, r412);
    if (((r413 != 0) ? r219 : 0)) goto label_0x066b3c;
    r414 = [NSArray0__struct countByEnumeratingWithState:&local_0x720 objects:(&local_0x1000 + 0xe8) count:16];
    if (!r414) goto label_0x066b28;

label_0x066ab8: ;

label_0x066abc: ;
    if ((*v8) == (*v8)) goto label_0x066ad0;
    r415 = DY_SDK_CALL(objc_enumerationMutation, NSArray0__struct);

label_0x066ad0: ;
    r416 = [UIControl class];
    r417 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r416);
    if (!(r417 & 1)) goto label_0x066b04;
    r418 = hook_or_fn_0x0717f4(v8[0], @"emoticonBtnClicked:");
    if (r418) goto label_0x066b30;
    if ((0 + 1) < r414) goto label_0x066abc;
    r419 = [NSArray0__struct countByEnumeratingWithState:&local_0x720 objects:(&local_0x1000 + 0xe8) count:16];
    if (r419) goto label_0x066ab8;

label_0x066b28: ;
    goto label_0x066b38;

label_0x066b30: ;

label_0x066b3c: ;
    if ((((r224 != 5) ? w9 : (0 + 1)) & 1)) goto label_0x066b4c;
    r420 = [(id)r1 isMultiselectMode];
    if (!(r420 & 1)) goto label_0x0672d0;

label_0x066b4c: ;
    r421 = [NSMutableSet set];
    if (!0) goto label_0x066b78;
    r422 = [(id)r421 addObject:0];

label_0x066b78: ;
    if (!0) goto label_0x066b8c;
    r423 = [(id)r421 addObject:0];

label_0x066b8c: ;
    if (!0) goto label_0x066ba0;
    r424 = [(id)r421 addObject:0];

label_0x066ba0: ;
    r425 = hook_or_fn_0x071a14(NSArray0__struct, r60, r339, 0);
    r426 = hook_or_fn_0x071a14(NSArray0__struct, r60, r339, r421);
    tmp427 = (((((((r224 != 5) ? w9 : (0 + 1)) != 0) ? 0 : ((0 == 0) ? 0 : 2)) != 0) != 0) ? ((((((r224 != 5) ? w9 : (0 + 1)) != 0) ? 0 : ((0 == 0) ? 0 : 2)) == 2) ? 0 : 0) : 0);
    if (!w9) goto label_0x066c60;
    r428 = [(id)r1 isMultiselectMode];
    if ((r428 & 1)) goto label_0x066c60;
    if (!0) goto label_0x066c34;
    r429 = [(id)r426 containsObject:0];
    if ((r429 & 1)) goto label_0x066c50;

label_0x066c34: ;
    if (!r214) goto label_0x066c60;
    r430 = [(id)r426 containsObject:r214];
    if (!(r430 & 1)) goto label_0x066c60;
    goto label_0x066c68;

label_0x066c60: ;
    if (!r214) goto label_0x066c9c;

label_0x066c68: ;
    r431 = [(id)r426 mutableCopy];
    r432 = [(id)r431 removeObjectIdenticalTo:r214];
    r433 = [(id)r431 addObject:r214];
    goto label_0x066ca0;

label_0x066c9c: ;

label_0x066ca0: ;
    r434 = [(id)r1 didLogDockDiag];
    if ((((d1 > 200) ? r434 : (0 + 1)) & 1)) goto label_0x066f14;
    r435 = [(id)r1 setDidLogDockDiag:1];
    r436 = [NSMutableString string];
    r437 = [(id)r425 countByEnumeratingWithState:&local_0x660 objects:&local_0xf68 count:16];
    if (!r437) goto label_0x066da0;

label_0x066d1c: ;

label_0x066d20: ;
    if ((*v8) == (*((d1 > 200) ? r434 : (0 + 1)))) goto label_0x066d30;
    r438 = DY_SDK_CALL(objc_enumerationMutation, r425);

label_0x066d30: ;
    r439 = [v8[0] superview];
    r440 = [v8[0] frame];
    r441 = [(id)r439 convertRect:r60 toView:v3];
    r442 = [v8[0] class];
    r443 = DY_SDK_CALL(NSStringFromClass, r442, r60);
    r444 = [(id)r436 appendFormat:@"%@(%.0f,%.0f,%.0fx%.0f) "];
    if ((0 + 1) < r437) goto label_0x066d20;
    r445 = [(id)r425 countByEnumeratingWithState:&local_0x660 objects:&local_0xf68 count:16];
    if (r445) goto label_0x066d1c;
    r446 = [NSMutableString string];
    r447 = [(id)r431 countByEnumeratingWithState:&local_0x620 objects:&local_0xee8 count:16];
    if (!r447) goto label_0x066e78;

label_0x066df4: ;

label_0x066df8: ;
    if ((*v8) == (*v8)) goto label_0x066e0c;
    r448 = DY_SDK_CALL(objc_enumerationMutation, r431);

label_0x066e0c: ;
    r449 = [v8[0] superview];
    r450 = [v8[0] frame];
    r451 = [(id)r449 convertRect:r60 toView:v3];
    r452 = [v8[0] class];
    r453 = DY_SDK_CALL(NSStringFromClass, r452, r60);
    r454 = [(id)r446 appendFormat:@"%@(%.0f,%.0f,%.0fx%.0f) "];
    if ((0 + 1) < r447) goto label_0x066df8;
    r455 = [(id)r431 countByEnumeratingWithState:&local_0x620 objects:&local_0xee8 count:16];
    if (r455) goto label_0x066df4;
    r456 = [UIView class];
    r457 = DY_SDK_CALL(objc_opt_isKindOfClass, r16, r456, &local_0x620, &local_0xee8);
    if (!(r457 & 1)) goto label_0x066ed4;
    r458 = [(id)r16 superview];
    if (!r458) goto label_0x066ed4;
    r459 = [(id)r16 superview];
    r460 = [(id)r16 frame];
    r461 = [(id)r459 convertRect:r60 toView:&local_0xee8];
    goto label_0x066ed8;
    r462 = [(id)r60 bounds];
    r463 = [TKKSRuntime log:@"[ChatDock] host=%.0fx%.0f pill=(y=%.0f,h=%.0f) tv=(%.0f,%.0f,%.0fx%.0f) L=[%@] R=[%@]"];

label_0x066f14: ;
    r464 = [(id)r40 leftOrbGlass];
    r465 = [(id)r40 rightOrbGlass];
    r466 = [NSArray arrayWithObjects:&local_0xe58 count:2];
    r467 = [(id)r466 countByEnumeratingWithState:&local_0x5e0 objects:&local_0xe68 count:16];
    if (!r467) goto label_0x067000;

label_0x066f98: ;

label_0x066f9c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x066fac;
    r468 = DY_SDK_CALL(objc_enumerationMutation, r466);

label_0x066fac: ;
    r469 = [v8[0] superview];
    if (((r469 == r60) & 1)) goto label_0x066fe4;
    r470 = [(id)r60 insertSubview:v8[0] atIndex:0];
    if ((0 + 1) < r467) goto label_0x066f9c;
    r471 = [(id)r466 countByEnumeratingWithState:&local_0x5e0 objects:&local_0xe68 count:16];
    if (r471) goto label_0x066f98;
    r472 = [(id)r2 valueForKey:@"quoteReplyHeight"];
    r473 = DY_SDK_CALL(objc_opt_respondsToSelector, r472, @selector(doubleValue), @"quoteReplyHeight", &local_0xe68);
    if (!(r473 & 1)) goto label_0x067048;
    r474 = [(id)r472 doubleValue];

label_0x06704c: ;
    r475 = [(id)r2 valueForKey:@"customQuoteHeight"];
    r476 = DY_SDK_CALL(objc_opt_respondsToSelector, r475, @selector(doubleValue), @"customQuoteHeight");
    if (!(r476 & 1)) goto label_0x067088;
    r477 = [(id)r475 doubleValue];

label_0x06708c: ;
    r478 = [((((((r224 != 5) ? w9 : (0 + 1)) != 0) ? 0 : ((0 == 0) ? 0 : 2)) == 2) ? 0 : 0) isEnabled];
    if (!(w9 & 1)) goto label_0x0670c4;
    goto label_0x0671c8;

label_0x0670c4: ;
    r479 = [(id)r17 superview];
    if (!r479) goto label_0x0671b8;
    r480 = [(id)r17 isDescendantOfView:r7];
    if (!r480) goto label_0x0671b8;
    r481 = [(id)r17 bounds];
    r482 = DY_SDK_CALL(CGRectGetWidth, r481, r7);
    if (r262 != 1) goto label_0x06751c;
    r483 = [(id)r17 beginningOfDocument];
    r484 = [(id)r17 endOfDocument];
    if (!r483) goto label_0x067160;
    r485 = [(id)r17 caretRectForPosition:r483];

label_0x067160: ;
    if (!r484) goto label_0x06719c;
    r486 = [(id)r17 caretRectForPosition:r484];
    r487 = hook_or_fn_0x071cec(r486, r484);
    if (!r487) goto label_0x0680d0;
    r488 = hook_or_fn_0x071cec(r487, r484);
    goto label_0x0680d4;

label_0x0671c8: ;
    r489 = DY_SDK_CALL(CGRectIsEmpty);
    if (!(r489 & 1)) goto label_0x0671e0;
    goto label_0x067208;

label_0x0671e0: ;
    r490 = hook_or_fn_0x071d58();
    r491 = DY_SDK_CALL(CGRectGetHeight, r490);
    if (!(((56 <= 1) ? 0 : (0 + 1)) & 1)) goto label_0x067228;
    goto label_0x06723c;

label_0x06723c: ;
    r492 = [(id)r4 chatInputBarStyle];
    if ((r478 & 1)) goto label_0x06729c;
    r493 = [(id)r1 isMultiselectMode];
    if (!(((d1 > 44) ? r493 : (0 + 1)) & 1)) goto label_0x067324;
    if (((d1 <= 56) ? 0 : ((56 hi 1) ? 0 : (0.0 > 56))) != 1) goto label_0x0675c0;
    r494 = [(id)r1 isMultiselectMode];
    if ((r494 & 1)) goto label_0x0675c0;
    if (!0) goto label_0x067534;
    goto label_0x067550;

label_0x0672d0: ;
    if (!0) goto label_0x0672f4;
    if (0 == 0) goto label_0x0672f4;
    r495 = [d0 containsObject:0];
    if (r495) goto label_0x067318;

label_0x0672f4: ;
    if (!r214) goto label_0x06736c;
    if (r214 == 0) goto label_0x06736c;
    r496 = [d0 containsObject:r214];
    if (!r496) goto label_0x06736c;
    goto label_0x066b50;
    r497 = DY_SDK_CALL(CGRectGetMaxY, r214, r214);
    r498 = DY_SDK_CALL(CGRectGetMinY, r497, r214);
    goto label_0x0675b8;
    r499 = [d0 countByEnumeratingWithState:&local_0x6e0 objects:(&local_0x1000 + 0x68) count:16];
    if (!r499) goto label_0x068074;

label_0x0673a4: ;

label_0x0673a8: ;
    if ((*v8) == (*0xc046000000000000)) goto label_0x0673bc;
    r500 = DY_SDK_CALL(objc_enumerationMutation, d0);

label_0x0673bc: ;
    if (v8[0] == 0) goto label_0x0674f4;
    r501 = [UIControl class];
    r502 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r501);
    if (!(r502 & 1)) goto label_0x0674f4;
    r503 = [(id)r339 containsObject:v8[0]];
    if ((r503 & 1)) goto label_0x0674f4;
    r504 = [(id)r269 containsObject:v8[0]];
    if ((((v8[0] != r223) ? r504 : (0 + 1)) & 1)) goto label_0x0674f4;
    if (v8[0] == r212) goto label_0x0674f4;
    r505 = hook_or_fn_0x0717f4(v8[0], @"audioBtnPressed", v8[0]);
    if ((r505 & 1)) goto label_0x06752c;
    r506 = hook_or_fn_0x0717f4(v8[0], @"audioBtnClicked:", v8[0]);
    if (r506) goto label_0x06752c;
    r507 = [v8[0] gestureRecognizers];
    r508 = [(id)r507 countByEnumeratingWithState:&local_0x6a0 objects:&local_0xfe8 count:16];
    if (!r508) goto label_0x0674d0;

label_0x067484: ;

label_0x067488: ;
    if ((*v8) == (*r212)) goto label_0x067498;
    r509 = DY_SDK_CALL(objc_enumerationMutation, r507);

label_0x067498: ;
    r510 = [UILongPressGestureRecognizer class];
    r511 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r510);
    if ((r511 & 1)) goto label_0x0674d8;
    if ((0 + 1) < r508) goto label_0x067488;
    r512 = [(id)r507 countByEnumeratingWithState:&local_0x6a0 objects:&local_0xfe8 count:16];
    if (r512) goto label_0x067484;

label_0x0674d0: ;
    goto label_0x0674ec;
    if ((0 + 1) < r499) goto label_0x0673a8;
    r513 = [d0 countByEnumeratingWithState:&local_0x6e0 objects:(&local_0x1000 + 0x68) count:16];
    if (r513) goto label_0x0673a4;
    goto label_0x06807c;

label_0x06751c: ;
    goto label_0x0671c8;
    goto label_0x068080;

label_0x067534: ;
    r514 = [(0 + 1) lastObject];
    if (!r514) goto label_0x0687a8;
    r515 = [(id)r514 bounds];
    r516 = [(id)r514 convertRect:r60 toView:v3];
    r517 = [(id)r60 bounds];
    r518 = DY_SDK_CALL(CGRectGetMinY, r517, r60);
    r519 = [(id)r60 bounds];
    r520 = DY_SDK_CALL(CGRectGetMaxY, r519, r60);
    r521 = DY_SDK_CALL(CGRectGetMidY, r520, r60);

label_0x0675b8: ;

label_0x0675c0: ;
    r522 = [(id)r4 chatInputMarqueeEnabled];
    if (!(r522 & 1)) goto label_0x0675d4;
    goto label_0x0675e0;

label_0x0675d4: ;
    r523 = [(id)r4 chatInputGlowEnabled];

label_0x0675e0: ;
    r524 = [(id)r40 mainGlass];
    r525 = [(id)r524 setOrbitalRimEnabled:r523];
    r526 = [(id)r40 mainGlass];
    r527 = [(id)r526 setHidden:0];
    r528 = [(id)r40 leftOrbGlass];
    r529 = [(id)r528 setHidden:1];
    r530 = [(id)r40 rightOrbGlass];
    r531 = [(id)r530 setHidden:1];
    r532 = [(id)r40 avatarBadgeView];
    r533 = [(id)r532 setHidden:1];
    r534 = [0 countByEnumeratingWithState:&local_0x5a0 objects:&local_0xdd8 count:16];
    if (!r534) goto label_0x06773c;

label_0x06768c: ;

label_0x067690: ;
    if ((*v8) == (*v8)) goto label_0x0676a0;
    r535 = DY_SDK_CALL(objc_enumerationMutation, 0);

label_0x0676a0: ;
    r536 = [v8[0] superview];
    r537 = [v8[0] frame];
    r538 = [(id)r536 convertRect:r60 toView:v3];
    r539 = DY_SDK_CALL(CGRectIsNull, r536, r60);
    if (!(r539 & 1)) goto label_0x0676f8;
    goto label_0x06771c;
    r540 = DY_SDK_CALL(CGRectUnion, r539, r60);
    if ((0 + 1) < r534) goto label_0x067690;
    r541 = [0 countByEnumeratingWithState:&local_0x5a0 objects:&local_0xdd8 count:16];
    if (r541) goto label_0x06768c;
    r542 = [(0 + 1) lastObject];
    if (!r542) goto label_0x0677b4;
    r543 = [(id)r542 superview];
    r544 = [(id)r542 frame];
    r545 = [(id)r543 convertRect:r60 toView:&local_0xdd8];
    r546 = [UIView class];
    r547 = DY_SDK_CALL(objc_opt_isKindOfClass, r16, r546, r60, &local_0xdd8);
    if (!(r547 & 1)) goto label_0x0678a8;
    r548 = [(id)r16 superview];
    if (((r548 == 0) & 1)) goto label_0x0678a8;
    r549 = [(id)r16 superview];
    r550 = [(id)r16 frame];
    r551 = [(id)r549 convertRect:r60 toView:&local_0xdd8];
    r552 = [(id)r60 bounds];
    r553 = DY_SDK_CALL(CGRectIntersection, r552, r546, r60, &local_0xdd8);
    r554 = DY_SDK_CALL(CGRectIsNull, r553, r546, r60, &local_0xdd8);
    if ((r554 & 1)) goto label_0x0678a0;
    r555 = DY_SDK_CALL(CGRectGetWidth, r554, r546, r60, &local_0xdd8);
    if (d0 <= 1) goto label_0x0678a0;
    r556 = DY_SDK_CALL(CGRectGetHeight, r555, r546, r60, &local_0xdd8);
    if (d0 <= 1) goto label_0x0678a8;
    goto label_0x0678a8;

label_0x0678a0: ;

label_0x0678a8: ;
    if (!((((r224 != 5) ? w9 : (0 + 1)) != 0) ? 0 : ((0 == 0) ? 0 : 2))) goto label_0x067a5c;
    if (!((((((r224 != 5) ? w9 : (0 + 1)) != 0) ? 0 : ((0 == 0) ? 0 : 2)) == 2) ? 0 : 0)) goto label_0x0678e8;
    r557 = [0 bounds];
    r558 = [0 convertRect:r60 toView:v3];
    goto label_0x067908;

label_0x0678e8: ;
    r559 = [(id)r60 bounds];
    r560 = DY_SDK_CALL(CGRectIsEmpty, r559);
    if ((r560 & 1)) goto label_0x0679bc;
    r561 = DY_SDK_CALL(CGRectGetHeight, r560);
    r562 = DY_SDK_CALL(CGRectGetMaxX, r561);
    r563 = DY_SDK_CALL(CGRectGetMidY, r562);

label_0x0679bc: ;
    if (!((((((r224 != 5) ? w9 : (0 + 1)) != 0) ? 0 : ((0 == 0) ? 0 : 2)) == 2) ? 0 : 0)) goto label_0x067a5c;
    r564 = DY_SDK_CALL(CGRectIsNull);
    if ((r564 & 1)) goto label_0x067a50;
    r565 = DY_SDK_CALL(CGRectGetMidX, r564);
    r566 = DY_SDK_CALL(CGRectGetMidY, r565);
    r567 = [0 superview];
    r568 = [(id)r60 convertPoint:r567 toView:v3];
    r569 = [0 center];
    r570 = [0 center];
    r571 = [(id)r40 nudgeButton:0 dx:v3 dy:v4];

label_0x067a50: ;

label_0x067a5c: ;
    r572 = DY_SDK_CALL(CGRectIsNull);
    r573 = [(0 + 1) count];
    tmp574 = (((((((r224 != 5) ? w9 : (0 + 1)) != 0) ? 0 : ((0 == 0) ? 0 : 2)) == 2) ? 0 : 0) != 0);
    r575 = [(id)r60 bounds];
    r576 = DY_SDK_CALL(CGRectGetMaxX, r575);
    r577 = DY_SDK_CALL(CGRectIsNull, r576);
    if ((r577 & 1)) goto label_0x067ac0;
    r578 = DY_SDK_CALL(CGRectGetMinX, r577);
    if (!(((r21 != r22) ? r26 : r6) & 1)) goto label_0x067af8;
    r579 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    goto label_0x067b10;

label_0x067af8: ;
    r580 = [(id)v0 colorWithWhite:v2 alpha:v3];

label_0x067b10: ;
    if (0 != 1) goto label_0x067c48;
    r581 = [(id)r40 setInkEditor:r17];
    r582 = [(id)r7 window];
    r583 = [(id)r582 traitCollection];
    if (r583) goto label_0x067b80;
    r584 = [(id)r7 traitCollection];

label_0x067b80: ;
    r585 = [(id)r4 isDarkActiveForTraitCollection:r584];
    if (!(r583 == 0)) goto label_0x067ba0;
    if (!r585) goto label_0x067bc0;
    r586 = [UIColor whiteColor];
    goto label_0x067bcc;

label_0x067bc0: ;
    r587 = [(id)v0 blackColor];

label_0x067bcc: ;
    r588 = hook_or_fn_0x071e14(r17, v0, ((r21 != r22) ? r26 : r6));
    r589 = DY_SDK_CALL(objc_getAssociatedObject, r17, g_data_0x88b1e0, ((r21 != r22) ? r26 : r6));
    r590 = [(id)r589 inputController];
    if (((r590 == r2) & 1)) goto label_0x067c24;
    r591 = [(id)r589 setInputController:r2];

label_0x067c24: ;
    r592 = [(id)r17 hasText];
    r593 = [(id)r589 setHadText:r592];
    r594 = [(id)r589 setComposing:(r263 != 0)];
    if (!(((r21 != r22) ? r26 : r6) & 1)) goto label_0x067c80;
    r595 = [UIColor colorWithRed:(r263 != 0) green:v3 blue:v4 alpha:v5];
    goto label_0x067c98;

label_0x067c80: ;
    r596 = [(id)v0 colorWithWhite:v2 alpha:v3];

label_0x067c98: ;
    if (!(r492 == 1)) goto label_0x067fc4;
    r597 = DY_SDK_CALL(CGRectIsNull, v0);
    if ((v8 & 1)) goto label_0x067e84;
    if (d8 hi 88) goto label_0x067e84;
    if ((d15 - ((88 + 9) + 8)) < 80) goto label_0x067e84;
    r598 = [(id)r40 leftOrbGlass];
    r599 = [(id)r598 setHidden:0];
    r600 = [(id)r40 leftOrbGlass];
    r601 = [(id)r600 frame];
    r602 = DY_SDK_CALL(CGRectEqualToRect, r601, 0);
    if ((r602 & 1)) goto label_0x067d8c;
    r603 = [(id)r40 leftOrbGlass];
    r604 = [(id)r603 setFrame:CGRectMake(9, 80, 9, d3)];

label_0x067d8c: ;
    r605 = [(id)r40 leftOrbGlass];
    r606 = [(id)r605 setCornerRadius:d0];
    r607 = DY_SDK_CALL(CGRectGetMidX, r605);
    r608 = DY_SDK_CALL(CGRectGetMidX, r607);
    r609 = DY_SDK_CALL(CGRectGetMidY, r608);
    r610 = DY_SDK_CALL(CGRectGetMidY, r609);
    r611 = [0 countByEnumeratingWithState:&local_0x560 objects:&local_0xd58 count:16];
    if (!r611) goto label_0x067e6c;

label_0x067e24: ;

label_0x067e28: ;
    if ((*v8) == (*v8)) goto label_0x067e38;
    r612 = DY_SDK_CALL(objc_enumerationMutation, 0);

label_0x067e38: ;
    r613 = [(id)r40 nudgeButton:v8[0] dx:v3 dy:v4];
    if ((0 + 1) < r611) goto label_0x067e28;
    r614 = [0 countByEnumeratingWithState:&local_0x560 objects:&local_0xd58 count:16];
    if (r614) goto label_0x067e24;
    r615 = DY_SDK_CALL(CGRectGetMaxX, 0, &local_0x560, &local_0xd58);

label_0x067e84: ;
    if ((r542 != 0) != 1) goto label_0x068004;
    r616 = DY_SDK_CALL(CGRectIsNull);
    if ((v8 & 1)) goto label_0x06815c;
    if (d1 hi 88) goto label_0x06815c;
    r617 = [(id)r40 rightOrbGlass];
    r618 = [(id)r617 setHidden:0];
    r619 = [(id)r40 rightOrbGlass];
    r620 = [(id)r619 frame];
    r621 = DY_SDK_CALL(CGRectEqualToRect, r620, 0);
    if ((r621 & 1)) goto label_0x067f44;
    r622 = [(id)r40 rightOrbGlass];
    r623 = [(id)r622 setFrame:CGRectMake(88, d1, d2, d3)];

label_0x067f44: ;
    r624 = [(id)r40 rightOrbGlass];
    r625 = [(id)r624 setCornerRadius:d0];
    if (!w9) goto label_0x067f6c;
    r626 = [(id)r1 isMultiselectMode];
    if (!(r626 & 1)) goto label_0x068140;

label_0x067f6c: ;
    if (!r542) goto label_0x067fbc;
    r627 = DY_SDK_CALL(CGRectGetMidX);
    r628 = DY_SDK_CALL(CGRectGetMidX, r627);
    r629 = DY_SDK_CALL(CGRectGetMidY, r628);
    r630 = DY_SDK_CALL(CGRectGetMidY, r629);
    r631 = [(id)r40 nudgeButton:r542 dx:v3 dy:v4];

label_0x067fbc: ;
    goto label_0x06814c;

label_0x067fc4: ;
    goto label_0x068b44;

label_0x068004: ;
    goto label_0x06815c;

label_0x06800c: ;
    r632 = [(id)r16 bounds];
    if (((d3 hi r624[0x7b8]) & 1)) goto label_0x065054;
    r633 = [(id)r16 superview];
    if (r633 == r60) goto label_0x069d44;
    r634 = [(id)r16 superview];
    r635 = [(id)r16 frame];
    r636 = [(id)r634 convertRect:r60 toView:v3];
    goto label_0x069d50;

label_0x068074: ;

label_0x06807c: ;
    if (0) goto label_0x0680a4;
    if (!0) goto label_0x0680a4;
    if (0 != 1) goto label_0x0680a4;

label_0x0680a4: ;
    goto label_0x066b50;

label_0x0680b0: ;
    r637 = [(id)r9 frame];
    r638 = DY_SDK_CALL(CGRectGetMidY, 0);
    goto label_0x069d5c;

label_0x0680d0: ;

label_0x0680d4: ;
    r639 = [NSCharacterSet newlineCharacterSet];
    r640 = [(id)r261 rangeOfCharacterFromSet:r639];
    r641 = [(id)r17 font];
    if (!r641) goto label_0x068658;
    r642 = [(id)r17 font];
    r643 = [(id)r642 lineHeight];
    goto label_0x06865c;

label_0x068140: ;

label_0x06814c: ;
    r644 = DY_SDK_CALL(CGRectGetMinX);

label_0x06815c: ;
    if ((w9 & 1)) goto label_0x0684cc;
    if (1 < 150) goto label_0x0684cc;
    r645 = [(id)r40 avatarBadgeView];
    r646 = [(id)r645 setHidden:0];
    r647 = [(id)r40 avatarBadgeView];
    r648 = [(id)r647 setFrame:CGRectMake(6, 0.5, d2, d3)];
    r649 = [(id)r40 avatarBadgeView];
    r650 = [(id)r649 layer];
    r651 = [(id)r650 setCornerRadius:(d8 * 0.5)];
    r652 = [UIColor colorWithWhite:0 alpha:v3];
    r653 = [(id)r652 CGColor];
    r654 = [(id)r40 avatarBadgeView];
    r655 = [(id)r654 layer];
    r656 = [(id)r655 setBorderColor:r653];
    r657 = [TKKSRuntime safeObjectFrom:NSClassFromString(@"AWEUserService") selectors:@[@"sharedService"]];
    r658 = [TKKSRuntime safeObjectFrom:r657 selectors:@[@"currentLoginUser"]];
    if (!r658) goto label_0x068324;
    r659 = [TKKSRuntime safeObjectFrom:r658 selectors:@[@"avatarThumb", @"avatarMedium", @"avatarURLModel", @"avatarLarger"]];
    r660 = hook_or_fn_0x0708f8(r659, r658, @[@"avatarThumb", @"avatarMedium", @"avatarURLModel", @"avatarLarger"]);
    goto label_0x068328;

label_0x068324: ;
    r661 = [0 length];
    if (!r661) goto label_0x06835c;
    r662 = [(id)r40 loadedSelfAvatarURL];
    r663 = [(id)r662 isEqualToString:0];
    if (!(r663 & 1)) goto label_0x0683d8;

label_0x06835c: ;
    r664 = [(id)r40 avatarBadgeView];
    r665 = [(id)r664 image];
    if (!(r665 == 0)) goto label_0x068480;
    r666 = [(id)r1 cachedPeerAvatarImage];
    if (!r666) goto label_0x069cac;
    r667 = [(id)r1 cachedPeerAvatarImage];
    r668 = [(id)r40 avatarBadgeView];
    r669 = [(id)r668 setImage:r667];
    goto label_0x068478;

label_0x0683d8: ;
    r670 = [(id)r40 setLoadedSelfAvatarURL:0];
    r671 = [TKKSImageLoader shared];
    r672 = [(id)r40 avatarBadgeView];
    r673 = [(id)r672 image];
    if (r673) goto label_0x068438;
    r674 = [(id)r1 cachedPeerAvatarImage];

label_0x068438: ;
    r675 = [(id)r40 avatarBadgeView];
    r676 = [(id)r671 loadURL:0 placeholder:r674 title:@"我" intoImageView:r675];
    if (!(r673 == 0)) goto label_0x068474;
    r677 = DY_SDK_CALL(CGRectIsNull, r671, 0, r674);
    if (!(r677 & 1)) goto label_0x0684b0;
    goto label_0x0684c4;

label_0x0684b0: ;

label_0x0684c4: ;

label_0x0684cc: ;
    if (!r572) goto label_0x0684f0;
    r678 = [0 count];
    if (!r678) goto label_0x0684ec;
    r679 = [0 count];
    goto label_0x0684f0;

label_0x0684ec: ;

label_0x0684f0: ;
    r680 = [(id)r40 rightOrbGlass];
    r681 = [(id)r680 isHidden];
    if (!(r572 & 1)) goto label_0x068520;
    goto label_0x068b38;

label_0x068520: ;
    if (((0 == 0) & 1)) goto label_0x068590;
    r682 = [0 objectAtIndexedSubscript:(0 - 1)];
    r683 = [0 firstObject];
    r684 = [(id)r683 bounds];
    r685 = [(id)r683 convertRect:r60 toView:v3];
    r686 = DY_SDK_CALL(CGRectIsNull, r685, r60);
    if (!r686) goto label_0x068598;
    goto label_0x0685b4;
    goto label_0x068b3c;
    r687 = DY_SDK_CALL(CGRectGetMinX, r686, r60);

label_0x0685b4: ;
    r688 = DY_SDK_CALL(CGRectGetMinX);
    if (w9 != 1) goto label_0x068604;
    r689 = [0 containsObject:0];
    goto label_0x068608;

label_0x068604: ;
    if (!0) goto label_0x068650;
    r690 = [0 containsObject:0];
    if (!r690) goto label_0x0687b4;
    if ((((0 != r542) ? 0 : r572) & 1)) goto label_0x0687b8;
    goto label_0x0687b8;

label_0x068650: ;
    goto label_0x0687b8;

label_0x068658: ;
    if ((9223372036854775807 & 1)) goto label_0x0686a8;
    r691 = [(id)r17 bounds];
    r692 = DY_SDK_CALL(CGRectGetWidth, r691);
    r693 = [(id)r17 sizeThatFits:v2];
    r694 = [(id)r17 textContainerInset];
    r695 = [(id)r17 textContainerInset];
    if (0 != 9223372036854775807) goto label_0x068714;
    r696 = hook_or_fn_0x071cec(r695);
    if (!r696) goto label_0x06870c;
    r697 = hook_or_fn_0x071cec(r696);
    if (!r697) goto label_0x06870c;
    r698 = DY_SDK_CALL(CGRectGetMidY, r697);
    r699 = DY_SDK_CALL(CGRectGetMidY, r698);
    r700 = DY_SDK_CALL(CGRectGetHeight, r699);
    if (1.79769e+308 > ((0.0 - d13) * 0.45)) goto label_0x068714;

label_0x068704: ;
    goto label_0x068780;

label_0x06870c: ;
    if (d12 <= d14) goto label_0x068704;

label_0x068714: ;
    if (!r673) goto label_0x068740;
    r701 = DY_SDK_CALL(CGRectUnion);
    goto label_0x068744;
    r702 = [(id)r17 bounds];
    r703 = [(id)r17 clipsToBounds];
    if ((r703 & 1)) goto label_0x068760;
    r704 = [(id)r17 isScrollEnabled];
    if (!r704) goto label_0x068770;
    r705 = [(id)r17 bounds];
    r706 = DY_SDK_CALL(CGRectIntersection, r705);
    r707 = DY_SDK_CALL(CGRectIsEmpty, r706);
    if (!(r707 & 1)) goto label_0x068788;
    goto label_0x06879c;

label_0x068788: ;
    r708 = [(id)r17 convertRect:r60 toView:v3];
    goto label_0x0671c0;

label_0x0687a8: ;
    goto label_0x06756c;

label_0x0687b4: ;
    if (!1) goto label_0x0688e8;
    if (!0) goto label_0x0688e8;
    r709 = [1 layoutIfNeeded];
    r710 = [0 layoutIfNeeded];
    r711 = [1 bounds];
    r712 = [1 convertRect:r60 toView:v3];
    r713 = [0 bounds];
    r714 = [0 convertRect:r60 toView:v3];
    r715 = hook_or_fn_0x058bd0(0, r60);
    r716 = [((r715 == 0) ? 0 : r715) bounds];
    r717 = [((r715 == 0) ? 0 : r715) convertRect:r60 toView:v3];
    r718 = DY_SDK_CALL(CGRectGetWidth, r717, r60);
    r719 = DY_SDK_CALL(CGRectGetWidth, r718, r60);
    r720 = DY_SDK_CALL(CGRectGetWidth, r719, r60);
    r721 = DY_SDK_CALL(CGRectGetMaxX, r720, r60);
    r722 = DY_SDK_CALL(CGRectGetMidX, r721, r60);
    r723 = DY_SDK_CALL(CGRectGetMidX, r722, r60);
    r724 = DY_SDK_CALL(CGRectGetMinX, r723, r60);
    if ((d0 + (((d8 - 0.5) - (((d9 + d14) * 0.5) + 4)) - d10)) <= d15) goto label_0x068954;

label_0x0688e8: ;
    r725 = hook_or_fn_0x058bd0(r682);
    if (!r725) goto label_0x068914;
    r726 = [(id)r725 bounds];
    r727 = [(id)r725 convertRect:r60 toView:v3];
    goto label_0x068920;

label_0x068914: ;
    r728 = hook_or_fn_0x072164(r682, r60);
    if (!0) goto label_0x0689b8;
    r729 = hook_or_fn_0x058bd0(0, r60);
    if (!r729) goto label_0x068988;
    r730 = [(id)r729 bounds];
    r731 = [(id)r729 convertRect:r60 toView:v3];
    goto label_0x068994;
    r732 = DY_SDK_CALL(CGRectGetMidX, r731, r60, r60);
    r733 = DY_SDK_CALL(CGRectGetMidX, r732, r60, r60);
    r734 = DY_SDK_CALL(CGRectGetMinX, r733, r60, r60);
    goto label_0x068ad0;

label_0x068988: ;
    r735 = hook_or_fn_0x072164(0, r60);
    r736 = DY_SDK_CALL(CGRectUnion, r735, r60);
    r737 = DY_SDK_CALL(CGRectGetMinX, 1, r60);
    r738 = DY_SDK_CALL(CGRectGetMaxX, r737, r60);
    r739 = DY_SDK_CALL(CGRectGetMaxX, r738, r60);
    if (d12 <= 0.5) goto label_0x068ab4;

label_0x068a28: ;
    if (0 == 0) goto label_0x068abc;
    r740 = [0 objectAtIndexedSubscript:0];
    r741 = hook_or_fn_0x058bd0(r740, 0);
    r742 = [((r741 == 0) ? r740 : r741) bounds];
    r743 = [((r741 == 0) ? r740 : r741) convertRect:r60 toView:v3];
    r744 = DY_SDK_CALL(CGRectGetMidY, r743, r60);
    r745 = DY_SDK_CALL(CGRectGetMidY, r744, r60);
    r746 = [(id)r40 nudgeButton:r740 dx:v3 dy:v4 maxHorizontalShift:v5];
    goto label_0x068a28;

label_0x068ab4: ;
    goto label_0x068acc;
    r747 = DY_SDK_CALL(CGRectGetMinX);

label_0x068acc: ;

label_0x068ad0: ;
    r748 = DY_SDK_CALL(CGRectIsNull);
    if ((r748 & 1)) goto label_0x068b2c;
    if ((0 & 1)) goto label_0x068b14;
    r749 = DY_SDK_CALL(CGRectGetMinX, r748);
    if (-0.5 <= (0.0 + -0.5)) goto label_0x068b2c;
    r750 = DY_SDK_CALL(CGRectGetMaxX, r749);

label_0x068b3c: ;

label_0x068b44: ;
    if ((((r573 - tmp574) == 0) ? 0 : w9) != 1) goto label_0x068ce0;
    if (!(r740 & 1)) goto label_0x068ce0;
    r751 = [0 objectAtIndexedSubscript:((r573 - tmp574) - 1)];
    r752 = hook_or_fn_0x058bd0(r751, ((r573 - tmp574) - 1));
    r753 = [((r752 == 0) ? r751 : r752) bounds];
    r754 = [((r752 == 0) ? r751 : r752) convertRect:r60 toView:v3];
    r755 = DY_SDK_CALL(CGRectGetMaxX, r754, r60);
    r756 = DY_SDK_CALL(CGRectGetMaxX, r755, r60);

label_0x068bec: ;
    if ((r573 - tmp574) == 0) goto label_0x068c30;
    r757 = [0 objectAtIndexedSubscript:0];
    r758 = [(id)r40 nudgeButton:r757 dx:v3 dy:v4 maxHorizontalShift:v5];
    goto label_0x068bec;
    r759 = DY_SDK_CALL(CGRectIsNull, r757, r757);
    if ((r759 & 1)) goto label_0x068cd8;
    r760 = [0 firstObject];
    r761 = [(id)r760 bounds];
    r762 = [(id)r760 convertRect:r60 toView:v3];
    r763 = DY_SDK_CALL(CGRectGetMinX, r762, r60);
    r764 = DY_SDK_CALL(CGRectGetMidX, r763, r60);
    if (d10 <= d0) goto label_0x068cd4;
    r765 = DY_SDK_CALL(CGRectGetMaxX, r764, r60);
    r766 = DY_SDK_CALL(CGRectGetMinX, r765, r60);
    r767 = [(id)r60 bounds];
    r768 = DY_SDK_CALL(CGRectGetWidth, r767, r60);

label_0x068ce0: ;
    if (!(((r224 != 5) ? w9 : (0 + 1)) & 1)) goto label_0x068cf4;
    goto label_0x068d10;
    r769 = [(id)r1 isMultiselectMode];

label_0x068d10: ;
    r770 = [(id)r40 anchorEmoji:((0 != 0) ? 0 : ((0 == 0) ? 0 : 0)) voice:1 trailing:r542 spacing:r60 inView:v6 capsule:v7];
    if (((0 != 0) ? 0 : ((0 == 0) ? 0 : 0))) goto label_0x068d78;
    r771 = [NSNull null];

label_0x068d78: ;
    if (1) goto label_0x068da0;
    r772 = [NSNull null];

label_0x068da0: ;
    r773 = [NSArray arrayWithObjects:&local_0xcc8 count:2];
    if (((v8 != 0) & 1)) goto label_0x068dd0;

label_0x068dd0: ;
    if (((0 != 0) ? 0 : ((0 == 0) ? 0 : 0))) goto label_0x068ddc;

label_0x068ddc: ;
    r774 = [(id)r773 countByEnumeratingWithState:&local_0x520 objects:&local_0xcd8 count:16];
    if (!r774) goto label_0x068ee8;

label_0x068e04: ;

label_0x068e08: ;
    if ((*v8) == (*v8)) goto label_0x068e18;
    r775 = DY_SDK_CALL(objc_enumerationMutation, r773);

label_0x068e18: ;
    r776 = [NSNull null];
    if (v8[0] == r776) goto label_0x068ec8;
    r777 = DY_SDK_CALL(CGRectIsNull, r776);
    if ((r777 & 1)) goto label_0x068ecc;
    r778 = [v8[0] bounds];
    r779 = [v8[0] convertRect:r60 toView:v3];
    r780 = DY_SDK_CALL(CGRectGetMinX, r779, r60);
    r781 = DY_SDK_CALL(CGRectGetMidX, r780, r60);
    if (d10 ls d0) goto label_0x068ecc;
    r782 = DY_SDK_CALL(CGRectGetMaxX, r781, r60);
    r783 = DY_SDK_CALL(CGRectGetMinX, r782, r60);
    r784 = [(id)r60 bounds];
    r785 = DY_SDK_CALL(CGRectGetWidth, r784, r60);
    goto label_0x068ecc;
    if ((0 + 1) < r774) goto label_0x068e08;
    r786 = [(id)r773 countByEnumeratingWithState:&local_0x520 objects:&local_0xcd8 count:16];
    if (r786) goto label_0x068e04;
    r787 = [(id)r1 didLogDockPair];
    if ((r787 & 1)) goto label_0x069010;
    r788 = [(id)r60 window];
    if (!((0 != 0) ? 0 : ((0 == 0) ? 0 : 0))) goto label_0x069010;
    r789 = [(id)r1 setDidLogDockPair:1];
    r790 = hook_or_fn_0x058bd0(1, 1, &local_0xcd8);
    r791 = hook_or_fn_0x058bd0(((0 != 0) ? 0 : ((0 == 0) ? 0 : 0)), 1, &local_0xcd8);
    r792 = [((r790 == 0) ? 1 : r790) bounds];
    r793 = [((r790 == 0) ? 1 : r790) convertRect:r60 toView:&local_0xcd8];
    r794 = [((r791 == 0) ? ((0 != 0) ? 0 : ((0 == 0) ? 0 : 0)) : r791) bounds];
    r795 = [((r791 == 0) ? ((0 != 0) ? 0 : ((0 == 0) ? 0 : 0)) : r791) convertRect:r60 toView:&local_0xcd8];
    r796 = DY_SDK_CALL(CGRectGetMidX, r795, r60, &local_0xcd8);
    r797 = DY_SDK_CALL(CGRectGetMidY, r796, r60, &local_0xcd8);
    r798 = DY_SDK_CALL(CGRectGetMidX, r797, r60, &local_0xcd8);
    r799 = DY_SDK_CALL(CGRectGetMidY, r798, r60, &local_0xcd8);
    r800 = DY_SDK_CALL(CGRectGetMidY, r799, r60, &local_0xcd8);
    r801 = [TKKSRuntime log:@"[ChatDock] tool centers voice=(%.1f,%.1f) emoji=(%.1f,%.1f) targetY=%.1f"];

label_0x069010: ;
    r802 = DY_SDK_CALL(CGRectIsEmpty, r60);
    if ((r802 & 1)) goto label_0x0690c4;
    r803 = hook_or_fn_0x071d58(r802);

label_0x06903c: ;
    if (v0 == r7) goto label_0x0690c0;
    r804 = [(id)v0 superview];
    if (!r804) goto label_0x0690b8;
    r805 = [(id)v0 isDescendantOfView:r7];
    if (!(r805 & 1)) goto label_0x0690b8;
    r806 = [(id)v0 bounds];
    r807 = DY_SDK_CALL(CGRectContainsRect, r806, r7);
    if ((r807 & 1)) goto label_0x0690c4;
    r808 = [(id)v0 superview];
    r809 = [(id)v0 convertRect:r808 toView:v3];
    goto label_0x06903c;
    goto label_0x0690c4;

label_0x0690c0: ;

label_0x0690c4: ;
    r810 = [(id)r40 mainGlass];
    r811 = [(id)r810 superview];
    if (((r811 == v0) & 1)) goto label_0x069114;
    r812 = [(id)r40 mainGlass];
    r813 = [(id)v0 insertSubview:r812 atIndex:0];

label_0x069114: ;
    r814 = [(id)r40 mainGlass];
    r815 = [(id)r814 frame];
    r816 = DY_SDK_CALL(CGRectEqualToRect, r815);
    if ((r816 & 1)) goto label_0x069158;
    r817 = [(id)r40 mainGlass];
    r818 = [(id)r817 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x069158: ;
    r819 = [(id)r40 mainGlass];
    r820 = [(id)r819 setCapsuleShape:v2];
    if (!(0.0 > 56)) goto label_0x06919c;
    r821 = DY_SDK_CALL(CGRectGetHeight, r819);

label_0x06919c: ;
    r822 = [(id)r40 mainGlass];
    r823 = [(id)r822 cornerRadius];
    if (!(d0 > 0.2)) goto label_0x0691e4;
    r824 = [(id)r40 mainGlass];
    r825 = [(id)r824 setCornerRadius:d0];
    r826 = [(id)r40 mainGlass];
    r827 = [(id)r40 leftOrbGlass];
    r828 = [(id)r40 rightOrbGlass];
    r829 = [NSArray arrayWithObjects:&local_0xc30 count:3];
    r830 = [(id)r829 countByEnumeratingWithState:&local_0x4e0 objects:&local_0xc48 count:16];
    if (!r830) goto label_0x06930c;

label_0x06927c: ;

label_0x069280: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x069290;
    r831 = DY_SDK_CALL(objc_enumerationMutation, r829);

label_0x069290: ;
    r832 = [v8[0] isHidden];
    if ((r832 & 1)) goto label_0x0692f0;
    r833 = [v8[0] setGlassTintColor:0];
    r834 = [v8[0] setTintAlpha:0];
    r835 = [v8[0] setOverrideUserInterfaceStyle:1];
    r836 = [TKKSConfig shared];
    r837 = [(id)r836 liquidGlassMode];
    r838 = [v8[0] setPrefersClearGlass:(r837 != 2)];
    r839 = [v8[0] layoutIfNeeded];
    r840 = [v8[0] refreshGlassAppearance];
    if ((0 + 1) < r830) goto label_0x069280;
    r841 = [(id)r829 countByEnumeratingWithState:&local_0x4e0 objects:&local_0xc48 count:16];
    if (r841) goto label_0x06927c;
    if (g_data_0x88cf68 != -1) goto label_0x069d90;

label_0x06935c: ;
    r842 = DY_SDK_CALL(CGRectGetMinX, &local_0x4b8);
    r843 = DY_SDK_CALL(CGRectGetMaxX, r842);
    r844 = DY_SDK_CALL(CGRectGetWidth, r843);
    if (((d10 + -40) - d8) <= (d9 * 0.55)) goto label_0x069464;

label_0x069464: ;
    r845 = DY_SDK_CALL(CGRectGetMinY);
    r846 = DY_SDK_CALL(CGRectGetHeight, r845);
    if (g_data_0x88cf70 > 11) goto label_0x069500;
    g_data_0x88cf70 = (g_data_0x88cf70 + 1);
    r847 = DY_SDK_CALL(CGRectGetWidth, r846);
    r848 = DY_SDK_CALL(CGRectGetMinX, r847);
    r849 = DY_SDK_CALL(CGRectGetWidth, r848);
    r850 = [TKKSRuntime log:@"[ChatDockGeom] capsule=%.1f@%.1f zone=%.1f@%.1f tvX=%.1f tvW=%.1f padL=%.1f padR=%.1f multi=%d style=%ld"];

label_0x069500: ;
    if (!((56 hi 1) ? 0 : (0.0 > 56))) goto label_0x069510;
    r851 = [(id)r1 isMultiselectMode];
    if (!(r851 & 1)) goto label_0x06951c;

label_0x069510: ;
    goto label_0x069544;
    r852 = DY_SDK_CALL(CGRectGetMidX);
    r853 = DY_SDK_CALL(CGRectGetMidY, r852);
    r854 = [(id)v0 convertPoint:r17 toView:v3];

label_0x069544: ;
    r855 = [(id)r1 applyTextViewExtraLeftPadding:r60 rightPadding:r16 caretCenter:v4 textZone:v5 inHost:v6 toTextViewWrapper:v7];
    if ((0 & 1)) goto label_0x0695a8;
    if (d1 hi 1) goto label_0x0695a8;
    r856 = [(id)r1 isMultiselectMode];

label_0x0695a8: ;
    r857 = [(id)r40 setHasFoldedTail:v2];
    r858 = [(id)r40 hasFoldedTail];
    if (!r858) goto label_0x069644;
    r859 = [(id)r1 usesNativeKeyboardLayout];
    if ((r859 & 1)) goto label_0x069644;
    r860 = [(id)r1 baseVC];
    r861 = [(id)r860 viewIfLoaded];
    r862 = [(id)r1 foldedDockTopInChatView:r861];
    r863 = [(id)r1 setKeyboardFoldedDockTop:r861];
    r864 = [(id)r861 bounds];
    r865 = [(id)r1 setKeyboardFoldedRootSize:r861];
    r866 = [(id)r1 resolvedTableView];
    r867 = [(id)r1 setKeyboardFoldedTable:r866];

label_0x069644: ;
    r868 = [(id)r40 hasFoldedTail];
    r869 = [(id)r1 syncTableBottomSpacingForDock:r40 idle:r868];
    if ((r572 & 1)) goto label_0x06967c;
    r870 = [(id)r60 convertRect:r7 toView:r868];

label_0x06967c: ;
    r871 = [(id)r40 applySlotVisuals:r339 inactiveControls:r335];
    r872 = [(id)r40 styleSendButton:((((((r224 != 5) ? w9 : (0 + 1)) != 0) ? 0 : ((0 == 0) ? 0 : 2)) == 2) ? 0 : 0) inView:r7 frame:((r21 != r22) ? r26 : r6) light:v0 color:v6];
    if (!v0) goto label_0x0696e8;
    r873 = [(id)r40 slotVisualStates];
    r874 = [(id)r873 objectForKey:v0];
    goto label_0x0696ec;

label_0x0696e8: ;

label_0x0696ec: ;
    if (!v0) goto label_0x069728;
    r875 = [(id)r40 slotVisualStates];
    r876 = [(id)r875 objectForKey:v0];
    goto label_0x06972c;

label_0x069728: ;

label_0x06972c: ;
    if (!0) goto label_0x069758;
    r877 = [0 inputController];
    if (((r877 == r2) & 1)) goto label_0x069758;
    r878 = [0 setInputController:r2];

label_0x069758: ;
    if (!0) goto label_0x069784;
    r879 = [0 inputController];
    if (((r879 == r2) & 1)) goto label_0x069784;
    r880 = [0 setInputController:r2];

label_0x069784: ;
    r881 = [(id)r40 composerLogCount];
    if (r881 hi 63) goto label_0x069a64;
    r882 = [(id)r7 window];
    if (((r882 == 0) & 1)) goto label_0x069a64;
    tmp883 = (((((((r224 != 5) ? w9 : (0 + 1)) != 0) ? 0 : ((0 == 0) ? 0 : 2)) == 2) ? 0 : 0) != 0);
    r884 = [(id)r268 count];
    r885 = [(id)r269 count];
    r886 = [(id)r339 count];
    if (((0 == 0) & 1)) goto label_0x069870;
    r887 = [(id)v0 layer];
    r888 = [(id)r887 mask];
    r889 = [0 appliedLayerMask];
    goto label_0x069874;

label_0x069870: ;

label_0x069874: ;
    if (!0) goto label_0x0698c8;
    r890 = [(id)v0 layer];
    r891 = [(id)r890 mask];
    r892 = [0 appliedLayerMask];
    goto label_0x0698cc;

label_0x0698c8: ;

label_0x0698cc: ;
    r893 = [(id)r2 class];
    r894 = DY_SDK_CALL(NSStringFromClass, r893);
    r895 = [(id)r40 buttonLayout];
    r896 = [NSString stringWithFormat:@"slot=%ld focused=%d draft=%d marked=%d mode=%ld multiline=%d sender=%d enabled=%d sendViews=%lu plusViews=%lu plusFallback=%d masked=%lu sendGuard=%d plusGuard=%d input=%@ componentLayout=%d listPlus=%d"];
    if (((0 == 0) & 1)) goto label_0x069990;

label_0x069990: ;
    if (!0) goto label_0x0699a0;

label_0x0699a0: ;
    r897 = [(id)r40 lastComposerLog];
    r898 = [(id)r897 isEqualToString:r896];
    if ((r898 & 1)) goto label_0x069a60;
    r899 = [(id)r40 setLastComposerLog:r896];
    r900 = [(id)r40 composerLogCount];
    r901 = [(id)r40 setComposerLogCount:(r900 + 1)];
    r902 = DY_SDK_CALL(CGRectIsNull, r901, (r900 + 1));
    if (!(r902 & 1)) goto label_0x069a04;
    goto label_0x069a1c;

label_0x069a04: ;
    r903 = DY_SDK_CALL(NSStringFromCGRect);
    r904 = DY_SDK_CALL(CGRectGetHeight, r903);
    r905 = [0 count];
    r906 = [TKKSRuntime log:@"[ChatComposer %@] %@ glass=%@ inputHeight=%.0f trailing=%d voiceLayers=%lu"];
    if ((r902 & 1)) goto label_0x069a60;

label_0x069a64: ;
    r907 = [(id)r1 applyContrastToInputSubtree:r60 primaryColor:v0 secondaryColor:0 skipButton:0 panels:r64 depth:5];
    r908 = [0 countByEnumeratingWithState:&local_0x470 objects:&local_0xbb0 count:16];
    if (!r908) goto label_0x069af4;

label_0x069ab4: ;

label_0x069ab8: ;
    if ((*v8) == (*v8)) goto label_0x069ac8;
    r909 = DY_SDK_CALL(objc_enumerationMutation, 0);

label_0x069ac8: ;
    r910 = [(id)r1 applyContrastToInputSubtree:v8[0] primaryColor:v0 secondaryColor:0 skipButton:0 panels:r64 depth:2];
    if ((0 + 1) < r908) goto label_0x069ab8;
    r911 = [0 countByEnumeratingWithState:&local_0x470 objects:&local_0xbb0 count:16];
    if (r911) goto label_0x069ab4;
    r912 = [0 countByEnumeratingWithState:&local_0x430 objects:&local_0xb30 count:16];
    if (!r912) goto label_0x069b68;

label_0x069b24: ;

label_0x069b28: ;
    if ((*v8) == (*v8)) goto label_0x069b3c;
    r913 = DY_SDK_CALL(objc_enumerationMutation, 0);

label_0x069b3c: ;
    r914 = [(id)r1 applyContrastToInputSubtree:v8[0] primaryColor:v0 secondaryColor:0 skipButton:0 panels:r64 depth:2];
    if ((0 + 1) < r912) goto label_0x069b28;
    r915 = [0 countByEnumeratingWithState:&local_0x430 objects:&local_0xb30 count:16];
    if (r915) goto label_0x069b24;
    if ((*stack_chk_guard) != v8) goto label_0x069da4;
    return;

label_0x069cac: ;
    r916 = [(id)r1 cachedPeerAvatarURL];
    r917 = [(id)r916 length];
    if (((r917 == 0) & 1)) goto label_0x068480;
    r918 = [r40[0x80] shared];
    r919 = [(id)r1 cachedPeerAvatarURL];
    r920 = [(id)r1 cachedPeerTitle];
    r921 = [(id)r40 avatarBadgeView];
    r922 = [(id)r918 loadURL:r919 placeholder:0 title:((r920 == 0) ? @"我" : r920) intoImageView:r921];
    goto label_0x068478;
    r923 = [(id)r16 frame];
    r924 = DY_SDK_CALL(CGRectGetMidY, r60, r919, 0);

label_0x069d5c: ;
    goto label_0x065088;
    r925 = DY_SDK_CALL(CGRectGetMinY);
    goto label_0x064978;

label_0x069d90: ;
    r926 = DY_SDK_CALL(dispatch_once, 0x88cf68, &local_0x4b8);
    goto label_0x06935c;

label_0x069da4: ;
    if (w1 != 1) goto label_0x069e2c;
    r927 = DY_SDK_CALL(objc_begin_catch);
    r928 = DY_SDK_CALL(objc_end_catch, r927);
    goto label_0x06708c;
    if (w1 != 1) goto label_0x069e2c;
    r929 = DY_SDK_CALL(objc_begin_catch, r928);
    r930 = DY_SDK_CALL(objc_end_catch, r929);
    goto label_0x06704c;
    if (w1 != 1) goto label_0x069e2c;
    r931 = DY_SDK_CALL(objc_begin_catch, r930);
    r932 = DY_SDK_CALL(objc_end_catch, r931);
    goto label_0x06464c;
    if (w1 != 1) goto label_0x069e2c;
    r933 = DY_SDK_CALL(objc_begin_catch, r932);
    r934 = DY_SDK_CALL(objc_end_catch, r933);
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
    r1 = [panels containsObject:applyContrastToInputSubtree];
    if ((r1 & 1)) goto label_0x06a000;
    r2 = [TKKSGlassCardView class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, applyContrastToInputSubtree, r2, applyContrastToInputSubtree, primaryColor);
    if ((r3 & 1)) goto label_0x06a000;
    r4 = [applyContrastToInputSubtree tag];
    if (applyContrastToInputSubtree == skipButton) goto label_0x06a000;
    r5 = [UITextView class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, applyContrastToInputSubtree, r5, applyContrastToInputSubtree, primaryColor);
    if ((r6 & 1)) goto label_0x06a000;
    r7 = [UILabel class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, applyContrastToInputSubtree, r7, applyContrastToInputSubtree, primaryColor);
    if (!(r8 & 1)) goto label_0x069ef4;
    r9 = [applyContrastToInputSubtree text];
    r10 = [(id)r9 length];
    if (!r10) goto label_0x069f7c;
    r11 = applyContrastToInputSubtree.bounds;
    if (d8 hi 36) goto label_0x069f80;
    r12 = [applyContrastToInputSubtree setTextColor:secondaryColor];
    goto label_0x069f80;
    r13 = [UIButton class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, applyContrastToInputSubtree, r13, secondaryColor, primaryColor);
    if (!(r14 & 1)) goto label_0x069f84;
    r15 = applyContrastToInputSubtree.bounds;
    if (secondaryColor hi 12) goto label_0x069f80;
    r16 = [applyContrastToInputSubtree imageForState:0];
    if (!r16) goto label_0x069f54;
    r17 = [(id)r16 renderingMode];
    if (r17 != 2) goto label_0x069f5c;
    r18 = [applyContrastToInputSubtree setTintColor:primaryColor];
    goto label_0x069f7c;
    r19 = [(id)r16 imageWithTintColor:primaryColor renderingMode:1];
    r20 = [applyContrastToInputSubtree setImage:r19 forState:0];

label_0x069f84: ;
    if (!depth) goto label_0x06a000;
    r21 = applyContrastToInputSubtree.subviews;
    r22 = [(id)r21 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r22) goto label_0x069ff8;

label_0x069fb4: ;
    if ((*v8) == (*v8)) goto label_0x069fc4;
    r23 = DY_SDK_CALL(objc_enumerationMutation, r21);

label_0x069fc4: ;
    r24 = [self applyContrastToInputSubtree:v8[0] primaryColor:primaryColor secondaryColor:secondaryColor skipButton:skipButton panels:panels depth:(depth - 1)];
    if ((0 + 1) < r22) goto label_0x069fb8;
    r25 = [(id)r21 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r25) goto label_0x069fb4;
    if ((*stack_chk_guard) != v8) goto label_0x06a024;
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
    r1 = [clearCellBackground backgroundColor];
    r2 = [UIColor clearColor];
    r3 = [(id)r1 isEqual:r2];
    if ((r3 & 1)) goto label_0x06a0dc;
    r4 = [clearCellBackground backgroundColor];
    if (r4) goto label_0x06a0b0;
    r5 = [NSNull null];
    r6 = DY_SDK_CALL(objc_setAssociatedObject, clearCellBackground, g_data_0x88b200, r5, 1);
    if (r4) goto label_0x06a0c0;
    r7 = [UIColor clearColor];
    r8 = [clearCellBackground setBackgroundColor:r7];

label_0x06a0dc: ;
    return;

label_0x06a0b0: ;
label_0x06a0c0: ;
    return;
}

// [0x06a0e8..0x06a1a4]
- (void)restoreCellToNative:(id)restoreCellToNative container:(id)container {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, restoreCellToNative, g_data_0x88b208, restoreCellToNative, container);
    r2 = DY_SDK_CALL(objc_getAssociatedObject, restoreCellToNative, g_data_0x88b210, restoreCellToNative, container);
    r3 = DY_SDK_CALL(objc_getAssociatedObject, restoreCellToNative, g_data_0x88b218, restoreCellToNative, container);
    r4 = [(id)r1 setHidden:1];
    r5 = [(id)r2 setHidden:1];
    r6 = [(id)r3 setHidden:1];
    r7 = DY_SDK_CALL(objc_getAssociatedObject, restoreCellToNative, g_data_0x88b220, 1, container);
    r8 = [(id)r7 setHidden:1];
    r9 = hook_or_fn_0x070618(restoreCellToNative, g_data_0x88b220, 1, container);
    r10 = [self restoreHiddenAvatarsAndBubblesIn:restoreCellToNative depth:8];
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
    r2 = DY_SDK_CALL(objc_getAssociatedObject, restoreHiddenAvatarsAndBubblesIn, g_data_0x88b200, 0, depth);
    if (!r2) goto label_0x06a224;
    r3 = [NSNull null];
    r4 = [restoreHiddenAvatarsAndBubblesIn setBackgroundColor:((r2 == r3) ? 0 : r2)];
    r5 = DY_SDK_CALL(objc_setAssociatedObject, restoreHiddenAvatarsAndBubblesIn, g_data_0x88b200, 0, 1);

label_0x06a224: ;
    r6 = DY_SDK_CALL(objc_getAssociatedObject, restoreHiddenAvatarsAndBubblesIn, g_data_0x88b228);
    if (!r6) goto label_0x06a4f4;
    r7 = [(id)r6 objectForKeyedSubscript:@"radius"];
    r8 = [(id)r7 doubleValue];
    r9 = restoreHiddenAvatarsAndBubblesIn.layer;
    r10 = [(id)r9 setCornerRadius:d0];
    r11 = [(id)r6 objectForKeyedSubscript:@"curve"];
    r12 = restoreHiddenAvatarsAndBubblesIn.layer;
    r13 = [(id)r12 setCornerCurve:r11];
    r14 = [(id)r6 objectForKeyedSubscript:@"clip"];
    r15 = [(id)r14 boolValue];
    r16 = [restoreHiddenAvatarsAndBubblesIn setClipsToBounds:r15];
    r17 = [(id)r6 objectForKeyedSubscript:@"borderWidth"];
    r18 = [(id)r17 doubleValue];
    r19 = restoreHiddenAvatarsAndBubblesIn.layer;
    r20 = [(id)r19 setBorderWidth:d0];
    r21 = [(id)r6 objectForKeyedSubscript:@"borderColor"];
    r22 = [NSNull null];
    if (r21 == r22) goto label_0x06a36c;
    r23 = [(id)r6 objectForKeyedSubscript:@"borderColor"];
    goto label_0x06a370;

label_0x06a36c: ;

label_0x06a370: ;
    r24 = restoreHiddenAvatarsAndBubblesIn.layer;
    r25 = [(id)r24 setBorderColor:0];
    if (r21 == r22) goto label_0x06a394;
    r26 = [(id)r6 objectForKeyedSubscript:@"shadowColor"];
    r27 = [NSNull null];
    if (r26 == r27) goto label_0x06a3f0;
    r28 = [(id)r6 objectForKeyedSubscript:@"shadowColor"];
    goto label_0x06a3f4;

label_0x06a3f0: ;

label_0x06a3f4: ;
    r29 = restoreHiddenAvatarsAndBubblesIn.layer;
    r30 = [(id)r29 setShadowColor:0];
    if (r26 == r27) goto label_0x06a41c;
    r31 = [(id)r6 objectForKeyedSubscript:@"shadowOpacity"];
    r32 = [(id)r31 floatValue];
    r33 = restoreHiddenAvatarsAndBubblesIn.layer;
    r34 = [(id)r33 setShadowOpacity:@"shadowOpacity"];
    r35 = [(id)r6 objectForKeyedSubscript:@"shadowRadius"];
    r36 = [(id)r35 doubleValue];
    r37 = restoreHiddenAvatarsAndBubblesIn.layer;
    r38 = [(id)r37 setShadowRadius:@"shadowRadius"];
    r39 = [(id)r6 objectForKeyedSubscript:@"shadowOffset"];
    r40 = [(id)r39 CGSizeValue];
    r41 = restoreHiddenAvatarsAndBubblesIn.layer;
    r42 = [(id)r41 setShadowOffset:@"shadowOffset"];
    r43 = DY_SDK_CALL(objc_setAssociatedObject, restoreHiddenAvatarsAndBubblesIn, g_data_0x88b228, 0, 1);

label_0x06a4f4: ;
    r44 = DY_SDK_CALL(objc_getAssociatedObject, restoreHiddenAvatarsAndBubblesIn, g_data_0x88b230);
    if (!r44) goto label_0x06a534;
    r45 = [UILabel class];
    r46 = DY_SDK_CALL(objc_opt_isKindOfClass, restoreHiddenAvatarsAndBubblesIn, r45);
    if (!(r46 & 1)) goto label_0x06a534;
    r47 = [restoreHiddenAvatarsAndBubblesIn setTextColor:r44];
    r48 = DY_SDK_CALL(objc_setAssociatedObject, restoreHiddenAvatarsAndBubblesIn, g_data_0x88b230, 0, 1);

label_0x06a534: ;
    r49 = DY_SDK_CALL(objc_getAssociatedObject, restoreHiddenAvatarsAndBubblesIn, g_data_0x88b238);
    if (!r49) goto label_0x06a570;
    r50 = [UILabel class];
    r51 = DY_SDK_CALL(objc_opt_isKindOfClass, restoreHiddenAvatarsAndBubblesIn, r50);
    if (!(r51 & 1)) goto label_0x06a570;
    r52 = [restoreHiddenAvatarsAndBubblesIn setFont:r49];
    r53 = DY_SDK_CALL(objc_setAssociatedObject, restoreHiddenAvatarsAndBubblesIn, g_data_0x88b238, 0, 1);

label_0x06a570: ;
    if (!depth) goto label_0x06a5e0;
    r54 = restoreHiddenAvatarsAndBubblesIn.subviews;
    r55 = [(id)r54 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r55) goto label_0x06a5d8;

label_0x06a5a0: ;
    if ((*v8) == (*v8)) goto label_0x06a5b0;
    r56 = DY_SDK_CALL(objc_enumerationMutation, r54);

label_0x06a5b0: ;
    r57 = [self restoreHiddenAvatarsAndBubblesIn:v8[0] depth:(depth - 1)];
    if ((0 + 1) < r55) goto label_0x06a5a4;
    r58 = [(id)r54 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r58) goto label_0x06a5a0;
    if ((*stack_chk_guard) != v8) goto label_0x06a604;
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
    r1 = inspectCellSubtree.isHidden;
    if ((r1 & 1)) goto label_0x06ad40;
    r2 = inspectCellSubtree.alpha;
    if (inspectCellSubtree <= 0.02) goto label_0x06a6a0;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, inspectCellSubtree, g_data_0x88b240, inspectCellSubtree, inContainer);
    if (!r3) goto label_0x06ad40;

label_0x06a6a0: ;
    if (inspectCellSubtree == inContainer) goto label_0x06a7cc;
    r4 = DY_SDK_CALL(objc_getAssociatedObject, inspectCellSubtree, g_data_0x88b248);
    r5 = DY_SDK_CALL(objc_getAssociatedObject, inspectCellSubtree, g_data_0x88b250);
    if (!r4) goto label_0x06a704;
    r6 = [(id)r4 doubleValue];

label_0x06a704: ;
    if (!r5) goto label_0x06a710;
    r7 = [(id)r5 doubleValue];

label_0x06a710: ;
    r8 = inspectCellSubtree.superview;
    r9 = inspectCellSubtree.frame;
    r10 = [(id)r8 convertRect:inContainer toView:v3];
    if (d11 > 4) goto label_0x06ad38;
    r11 = [inspectCellSubtree class];
    r12 = DY_SDK_CALL(NSStringFromClass, r11, inContainer);
    if (!cellWidth) goto label_0x06a958;
    r13 = [UIControl class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, inspectCellSubtree, r13, inContainer);
    if (!(r14 & 1)) goto label_0x06a854;
    r15 = DY_SDK_CALL(objc_getAssociatedObject, inspectCellSubtree, g_data_0x88b258, inContainer);
    if (!r15) goto label_0x06a854;
    *(r3 + 0x8) = inspectCellSubtree;
    goto label_0x06ad34;
    r16 = inspectCellSubtree.subviews;
    r17 = [(id)r16 countByEnumeratingWithState:&local_0xb0 objects:&local_0x1b0 count:16];
    if (!r17) goto label_0x06a84c;

label_0x06a800: ;

label_0x06a808: ;
    if ((*v8) == g_data_0x88b000) goto label_0x06a818;
    r18 = DY_SDK_CALL(objc_enumerationMutation, r16);

label_0x06a818: ;
    r19 = [self inspectCellSubtree:v8[0] inContainer:v3 cellWidth:cellWidth hideAvatars:hideAvatars inheritedShiftX:inheritedShiftX outBodyRect:v7 outDressRect:v8 outTailViews:v9 stickerParts:v10 outAvatarSideTag:v11 depth:v12];
    if ((0 + 1) < r17) goto label_0x06a808;
    r20 = [(id)r16 countByEnumeratingWithState:&local_0xb0 objects:&local_0x1b0 count:16];
    if (r20) goto label_0x06a800;

label_0x06a84c: ;
    goto label_0x06ad3c;

label_0x06a854: ;
    r21 = [(id)g_data_0x88b000 isEqualToString:@"AWEIMGiphyContentView"];
    if (!r21) goto label_0x06a880;
    if (d11 < 48) goto label_0x06a880;
    *r3 = inspectCellSubtree;

label_0x06a880: ;
    r22 = hook_or_fn_0x07116c(inspectCellSubtree);
    if (!r22) goto label_0x06a898;
    goto label_0x06ad34;
    if (d10 > 56) goto label_0x06a954;
    r23 = [inspectCellSubtree class];
    r24 = DY_SDK_CALL(NSStringFromClass, r23);
    r25 = [(id)r24 isEqualToString:@"AWEIMPresenterIESIMButton"];
    if (!(r25 & 1)) goto label_0x06a8f0;
    r26 = [outBodyRect addObject:inspectCellSubtree];
    goto label_0x06ad34;

label_0x06a8f0: ;
    r27 = inspectCellSubtree.layer;
    r28 = [(id)r27 zPosition];
    if (d0 < 33) goto label_0x06a940;
    r29 = inspectCellSubtree.layer;
    r30 = [(id)r29 zPosition];
    if (d0 ls 36) goto label_0x06ad60;

label_0x06a940: ;

label_0x06a944: ;
    r31 = DY_SDK_CALL(CGRectGetMinX, inspectCellSubtree);
    r32 = DY_SDK_CALL(CGRectGetMaxX, r31);
    if (d11 ls 28) goto label_0x06aa8c;

label_0x06a9c0: ;
    r33 = [UILabel class];
    r34 = DY_SDK_CALL(objc_opt_isKindOfClass, inspectCellSubtree, r33);
    if ((r12 & 1)) goto label_0x06ac74;
    if ((r34 & 1)) goto label_0x06ac74;
    if (d11 hi 26) goto label_0x06ac74;
    r35 = [inspectCellSubtree backgroundColor];
    if (!r35) goto label_0x06ab40;
    r36 = [inspectCellSubtree backgroundColor];
    r37 = [UIColor clearColor];
    if (r36 == r37) goto label_0x06ab48;
    r38 = [inspectCellSubtree backgroundColor];
    r39 = [(id)r38 getRed:0 green:0 blue:0 alpha:&local_0x230];
    if (!(r39 & 1)) goto label_0x06ab50;
    goto label_0x06ab74;

label_0x06aa8c: ;
    if (d0 hi 4) goto label_0x06a9c0;
    if (!((d14 <= d13) ? (d15 > d0) : (0 + 1))) goto label_0x06a9c0;
    r40 = [(id)r36 containsString:@"Avatar"];
    if ((r40 & 1)) goto label_0x06ad10;
    r41 = [1[0xca0] class];
    r42 = DY_SDK_CALL(objc_opt_isKindOfClass, r38, r41, @"Avatar");
    if (!(r42 & 1)) goto label_0x06ab04;
    r43 = [(id)r38 layer];
    r44 = [(id)r43 cornerRadius];
    if (d0 >= (d11 * 0.35)) goto label_0x06ad08;

label_0x06ab04: ;
    r45 = DY_SDK_CALL(objc_getAssociatedObject, v8, g_data_0x88b240);
    if (!(r42 & 1)) goto label_0x06ab2c;

label_0x06ab2c: ;
    if (r45) goto label_0x06ad10;
    goto label_0x06a9c0;

label_0x06ab40: ;
    goto label_0x06ab90;

label_0x06ab48: ;
    goto label_0x06ab8c;

label_0x06ab50: ;
    r46 = [inspectCellSubtree backgroundColor];
    r47 = [(id)r46 getWhite:0 alpha:&local_0x230];

label_0x06ab8c: ;
    r48 = [UIImageView class];
    r49 = DY_SDK_CALL(objc_opt_isKindOfClass, inspectCellSubtree, r48);
    r50 = inspectCellSubtree.layer;
    r51 = [(id)r50 cornerRadius];
    if ((((d10 < 48) ? 0 : (d11 >= 48)) & 1)) goto label_0x06ac3c;
    if ((((d10 < 30) ? 0 : ((d11 < 44) ? 0 : (48 >= 6))) & 1)) goto label_0x06ac3c;
    if ((((d11 >= 28) ? ((d11 < 44) ? 0 : (48 >= 6)) : (0 + 1)) & 1)) goto label_0x06ac14;
    if (d10 >= 24) goto label_0x06ac3c;

label_0x06ac14: ;
    r52 = [(id)r12 containsString:@"Bubble"];
    if (d11 < d13) goto label_0x06ac74;
    if (!r52) goto label_0x06ac74;
    if (d10 < 24) goto label_0x06ac74;
    r53 = DY_SDK_CALL(CGRectIsEmpty, r52, @"Bubble");
    if (!(r53 & 1)) goto label_0x06ac50;
    goto label_0x06ac6c;
    r54 = DY_SDK_CALL(CGRectUnion, r53, @"Bubble");

label_0x06ac6c: ;

label_0x06ac74: ;
    if (!((d0 <= 0.08) ? 0 : r47)) goto label_0x06ad34;
    r55 = [(id)r50 subviews];
    r56 = [(id)r55 countByEnumeratingWithState:&local_0x70 objects:&local_0x130 count:16];
    if (!r56) goto label_0x06acf8;

label_0x06acb8: ;
    if ((*v8) == (*v8)) goto label_0x06acc8;
    r57 = DY_SDK_CALL(objc_enumerationMutation, r55);

label_0x06acc8: ;
    r58 = [self inspectCellSubtree:v8[0] inContainer:v3 cellWidth:cellWidth hideAvatars:hideAvatars inheritedShiftX:inheritedShiftX outBodyRect:v7 outDressRect:v8 outTailViews:v9 stickerParts:v10 outAvatarSideTag:v11 depth:v12];
    if ((0 + 1) < r56) goto label_0x06acbc;
    r59 = [(id)r55 countByEnumeratingWithState:&local_0x70 objects:&local_0x130 count:16];
    if (r59) goto label_0x06acb8;
    goto label_0x06ad34;

label_0x06ad10: ;
    if (!(((*outBodyRect) >> 63) & 1)) goto label_0x06ad24;
    *outBodyRect = (d14 > d13);

label_0x06ad24: ;
    r60 = hook_or_fn_0x070fec(inspectCellSubtree, cellWidth, 1);
    if ((*stack_chk_guard) != v8) goto label_0x06ae84;
    return;

label_0x06ad60: ;
    r61 = inspectCellSubtree.subviews;
    r62 = [(id)r61 count];
    if (!r62) goto label_0x06ae64;
    r63 = inspectCellSubtree.subviews;
    r64 = [(id)r63 count];
    if (r64 hi 3) goto label_0x06a94c;
    r65 = inspectCellSubtree.subviews;
    r66 = [(id)r65 countByEnumeratingWithState:&local_0xf0 objects:&local_0x230 count:16];
    if (!r66) goto label_0x06ae5c;

label_0x06ade8: ;

label_0x06adec: ;
    if ((*v8) == (*r64)) goto label_0x06adfc;
    r67 = DY_SDK_CALL(objc_enumerationMutation, r65);

label_0x06adfc: ;
    r68 = [v8[0] class];
    r69 = DY_SDK_CALL(NSStringFromClass, r68);
    r70 = [(id)r69 isEqualToString:@"AWEIMPresenterIESIMButton"];
    if ((r70 & 1)) goto label_0x06ae74;
    r71 = [(id)r69 containsString:@"QuickQuoteReply"];
    if ((r71 & 1)) goto label_0x06ae74;
    if ((0 + 1) < r66) goto label_0x06adec;
    r72 = [(id)r65 countByEnumeratingWithState:&local_0xf0 objects:&local_0x230 count:16];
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
    r1 = alignStackedChildrenIn.isHidden;
    if ((r1 & 1)) goto label_0x06b318;
    r2 = alignStackedChildrenIn.alpha;
    if (alignStackedChildrenIn > 0.02) goto label_0x06b318;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, alignStackedChildrenIn, g_data_0x88b240, alignStackedChildrenIn, inRoot);
    if (r3) goto label_0x06b318;
    if ((d8 - d10) > 80) goto label_0x06b318;
    if (alignStackedChildrenIn == inRoot) goto label_0x06af68;
    r4 = alignStackedChildrenIn.superview;
    r5 = alignStackedChildrenIn.frame;
    r6 = [(id)r4 convertRect:inRoot toView:inRoot];
    r7 = DY_SDK_CALL(objc_getAssociatedObject, alignStackedChildrenIn, g_data_0x88b248, inRoot, inRoot);
    if (!r7) goto label_0x06afe4;
    r8 = [(id)r7 doubleValue];
    goto label_0x06afe8;

label_0x06af68: ;
    if (!unionMaxX) goto label_0x06b318;
    r9 = alignStackedChildrenIn.subviews;
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (!r10) goto label_0x06b314;

label_0x06af98: ;
    if ((*v8) == (*v8)) goto label_0x06afa8;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);

label_0x06afa8: ;
    r12 = [self alignStackedChildrenIn:v8[0] inRoot:inRoot unionMinX:unionMinX unionMaxX:(unionMaxX - 1) cellWidth:v6 alignRight:v7 depth:v8];
    if ((0 + 1) < r10) goto label_0x06af9c;
    r13 = [(id)r9 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (r13) goto label_0x06af98;
    goto label_0x06b314;

label_0x06afe4: ;

label_0x06afe8: ;
    r14 = DY_SDK_CALL(CGRectGetMinX);
    r15 = DY_SDK_CALL(CGRectGetMaxX, r14);
    if (d12 > 24) goto label_0x06b314;
    if (d12 hi 52) goto label_0x06b04c;
    if ((d13 - 20) > 34) goto label_0x06b314;
    r16 = [alignStackedChildrenIn class];
    r17 = DY_SDK_CALL(NSStringFromClass, r16);
    r18 = [(id)r17 containsString:@"QuickEmoticonBox"];
    if (!(r18 & 1)) goto label_0x06b078;
    goto label_0x06b088;

label_0x06b078: ;
    r19 = [(id)r17 containsString:@"CardBelowQuickEmoticon"];

label_0x06b088: ;
    r20 = [alignStackedChildrenIn backgroundColor];
    if (!r20) goto label_0x06b144;
    r21 = [alignStackedChildrenIn backgroundColor];
    r22 = [UIColor clearColor];
    if (r21 == r22) goto label_0x06b144;
    r23 = [alignStackedChildrenIn backgroundColor];
    r24 = [(id)r23 getRed:0 green:0 blue:0 alpha:&local_0x98];
    if (!(r24 & 1)) goto label_0x06b100;
    goto label_0x06b120;

label_0x06b100: ;
    r25 = [alignStackedChildrenIn backgroundColor];
    r26 = [(id)r25 getWhite:0 alpha:&local_0x98];
    if (!r26) goto label_0x06b144;
    if (d0 <= 0.08) goto label_0x06b144;
    goto label_0x06b190;

label_0x06b144: ;
    r27 = alignStackedChildrenIn.layer;
    r28 = [(id)r27 cornerRadius];
    if (d0 >= 6) goto label_0x06b170;
    r29 = [(id)r17 containsString:@"Bubble"];
    if (!(r29 & 1)) goto label_0x06b178;

label_0x06b170: ;
    goto label_0x06b18c;

label_0x06b178: ;
    r30 = [(id)r17 containsString:@"Quote"];

label_0x06b190: ;
    if (!(1 & 1)) goto label_0x06b1c4;
    if (d12 < 72) goto label_0x06b1c4;
    if ((unionMinX & 1)) goto label_0x06b1b4;
    if (d14 ls (d10 + 8)) goto label_0x06b310;

label_0x06b1b4: ;
    if (!unionMinX) goto label_0x06b1c4;
    if (d11 >= (d8 + -8)) goto label_0x06b310;
    r31 = [UILabel class];
    r32 = DY_SDK_CALL(objc_opt_isKindOfClass, alignStackedChildrenIn, r31);
    if (!(r32 & 1)) goto label_0x06b1d8;
    goto label_0x06b200;
    r33 = [UIImageView class];
    r34 = DY_SDK_CALL(objc_opt_isKindOfClass, alignStackedChildrenIn, r33);

label_0x06b200: ;
    if (!(1 & 1)) goto label_0x06b20c;
    goto label_0x06b228;

label_0x06b20c: ;
    r35 = alignStackedChildrenIn.subviews;
    r36 = [(id)r35 count];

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
    r37 = [UIView performWithoutAnimation:&local_0x60];
    if ((*stack_chk_guard) != &hook_or_fn_0x071280) goto label_0x06b330;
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, saveMessageLayerForView, g_data_0x88b228, saveMessageLayerForView);
    if (r1) goto label_0x06b5b0;
    r2 = saveMessageLayerForView.layer;
    r3 = [(id)r2 cornerRadius];
    r4 = [NSNumber numberWithDouble:saveMessageLayerForView];
    r5 = [(id)r2 cornerCurve];
    r6 = [saveMessageLayerForView clipsToBounds];
    r7 = [NSNumber numberWithBool:r6];
    r8 = [(id)r2 borderWidth];
    r9 = [NSNumber numberWithDouble:saveMessageLayerForView];
    r10 = [(id)r2 borderColor];
    if (!r10) goto label_0x06b46c;
    r11 = [(id)r2 borderColor];
    goto label_0x06b47c;

label_0x06b46c: ;
    r12 = [NSNull null];

label_0x06b47c: ;
    r13 = [(id)r2 shadowColor];
    if (!r13) goto label_0x06b4ac;
    r14 = [(id)r2 shadowColor];
    goto label_0x06b4bc;

label_0x06b4ac: ;
    r15 = [NSNull null];

label_0x06b4bc: ;
    r16 = [(id)r2 shadowOpacity];
    r17 = [NSNumber numberWithFloat:d0];
    r18 = [(id)r2 shadowRadius];
    r19 = [NSNumber numberWithDouble:d0];
    r20 = [(id)r2 shadowOffset];
    r21 = [NSValue valueWithCGSize:v2];
    r22 = [NSDictionary dictionaryWithObjects:&local_0x68 forKeys:&local_0x20 count:9];
    if (!r13) goto label_0x06b5c4;
    if (!r10) goto label_0x06b5cc;
    r23 = DY_SDK_CALL(objc_setAssociatedObject, saveMessageLayerForView, g_data_0x88b228, r22, 1);
    if ((*stack_chk_guard) != 0x88b000) goto label_0x06b5d4;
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
    r1 = styleBubblesAndTextIn.isHidden;
    if ((r1 & 1)) goto label_0x06b67c;
    r2 = styleBubblesAndTextIn.alpha;
    if (styleBubblesAndTextIn > 0.02) goto label_0x06b67c;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, styleBubblesAndTextIn, g_data_0x88b240, styleBubblesAndTextIn, isFromMe);
    if (r3) goto label_0x06b67c;
    r4 = [styleBubblesAndTextIn class];
    r5 = DY_SDK_CALL(NSStringFromClass, r4, g_data_0x88b240, styleBubblesAndTextIn, isFromMe);
    r6 = styleBubblesAndTextIn.bounds;
    r7 = hook_or_fn_0x07116c(styleBubblesAndTextIn, g_data_0x88b240, styleBubblesAndTextIn, isFromMe);
    if (!(r7 & 1)) goto label_0x06b690;
    if ((*stack_chk_guard) != 0x88b000) goto label_0x06c314;
    return;
    r8 = [UIControl class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, styleBubblesAndTextIn, r8, styleBubblesAndTextIn, isFromMe);
    if (!(r9 & 1)) goto label_0x06b6bc;
    r10 = DY_SDK_CALL(objc_getAssociatedObject, styleBubblesAndTextIn, g_data_0x88b258, styleBubblesAndTextIn, isFromMe);
    goto label_0x06b6c0;

label_0x06b6bc: ;

label_0x06b6c0: ;
    if ((cellWidth & 1)) goto label_0x06b678;
    if ((0 & 1)) goto label_0x06b678;
    r11 = [(id)r5 containsString:@"POI"];
    if ((r11 & 1)) goto label_0x06b678;
    r12 = [(id)r5 containsString:@"Location"];
    if ((r12 & 1)) goto label_0x06b678;
    r13 = [(id)r5 containsString:@"Anchor"];
    if ((r13 & 1)) goto label_0x06b678;
    r14 = [(id)r5 containsString:@"Video"];
    if ((r14 & 1)) goto label_0x06b678;
    r15 = [(id)r5 containsString:@"Player"];
    if ((r15 & 1)) goto label_0x06b678;
    r16 = [UIImageView class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, styleBubblesAndTextIn, r16, @"Player");
    if (!(r17 & 1)) goto label_0x06b750;
    if (d11 < 80) goto label_0x06b750;
    r18 = [(id)r5 containsString:@"Bubble"];
    if (!(r18 & 1)) goto label_0x06b7ac;

label_0x06b750: ;
    r19 = [UIImageView class];
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, styleBubblesAndTextIn, r19);
    if (!(r20 & 1)) goto label_0x06b834;
    if (d11 < 34) goto label_0x06b834;
    if (d11 < (d9 + -44)) goto label_0x06b834;
    if (d10 hi 260) goto label_0x06b834;
    r21 = [(id)r5 containsString:@"Bubble"];
    if (!(r21 & 1)) goto label_0x06b818;
    goto label_0x06b834;

label_0x06b7ac: ;
    r22 = styleBubblesAndTextIn.layer;
    r23 = [(id)r22 cornerRadius];
    if (d8 <= 14) goto label_0x06b678;
    r24 = [self saveMessageLayerForView:styleBubblesAndTextIn];
    r25 = styleBubblesAndTextIn.layer;
    r26 = [(id)r25 setCornerRadius:16];
    r27 = styleBubblesAndTextIn.layer;
    r28 = [(id)r27 setCornerCurve:(*kCACornerCurveContinuous)];
    r29 = [styleBubblesAndTextIn setClipsToBounds:1];
    goto label_0x06b678;

label_0x06b818: ;
    r30 = styleBubblesAndTextIn.subviews;
    r31 = [(id)r30 count];
    r32 = [UILabel class];
    r33 = DY_SDK_CALL(objc_opt_isKindOfClass, styleBubblesAndTextIn, r32);
    if ((r33 & 1)) goto label_0x06b870;
    r34 = [UIImageView class];
    r35 = DY_SDK_CALL(objc_opt_isKindOfClass, styleBubblesAndTextIn, r34);
    if ((r35 & 1)) goto label_0x06b870;
    if (d11 >= 30) goto label_0x06bb48;

label_0x06b870: ;
    if (!((r31 != 0) & 1)) goto label_0x06bc94;

label_0x06b878: ;
    r36 = DY_SDK_CALL(objc_getAssociatedObject, styleBubblesAndTextIn, g_data_0x88b200);
    r37 = [NSNull null];
    if (r36 == r37) goto label_0x06b8d4;
    if (r36) goto label_0x06b8d8;
    r38 = [styleBubblesAndTextIn backgroundColor];
    goto label_0x06b8dc;

label_0x06b8d4: ;
    if (!0) goto label_0x06b950;
    r39 = [UIColor clearColor];
    if (0 == r39) goto label_0x06b94c;
    r40 = [0 getRed:0 green:0 blue:0 alpha:&local_0x68];
    if ((r40 & 1)) goto label_0x06b92c;
    r41 = [0 getWhite:0 alpha:&local_0x68];
    if (!(r41 & 1)) goto label_0x06b94c;

label_0x06b92c: ;
    if ((d0 < 0.45)) goto label_0x06b950;
    goto label_0x06b990;

label_0x06b950: ;
    if (!r36) goto label_0x06b988;
    r42 = [NSNull null];
    if ((r36 & 1)) goto label_0x06b990;
    goto label_0x06bc8c;

label_0x06b988: ;
    if (!((r31 != 0) & 1)) goto label_0x06bc8c;
    r43 = [(*kCACornerCurveContinuous) saveMessageLayerForView:styleBubblesAndTextIn];
    if ((((r36 == 0) ? (0 == 0) : (0 + 1)) & 1)) goto label_0x06b9c4;
    r44 = DY_SDK_CALL(objc_setAssociatedObject, styleBubblesAndTextIn, g_data_0x88b200, 0, 1);

label_0x06b9c4: ;
    if (!(r31 != 0)) goto label_0x06ba88;
    r45 = styleBubblesAndTextIn.layer;
    r46 = [(id)r45 setCornerRadius:16];
    r47 = styleBubblesAndTextIn.layer;
    r48 = [(id)r47 setCornerCurve:(*kCACornerCurveContinuous)];
    r49 = [styleBubblesAndTextIn setClipsToBounds:1];
    r50 = styleBubblesAndTextIn.layer;
    r51 = [(id)r50 setBorderWidth:0.75];
    r52 = [UIColor colorWithWhite:1 alpha:v3];
    r53 = [(id)r52 CGColor];
    r54 = styleBubblesAndTextIn.layer;
    r55 = [(id)r54 setBorderColor:r53];
    goto label_0x06bc80;

label_0x06ba88: ;
    if (!0) goto label_0x06bb84;
    r56 = [styleBubblesAndTextIn traitCollection];
    r57 = [0 resolvedColorWithTraitCollection:r56];
    r58 = hook_or_fn_0x13f7c0(r57, &local_0x60, r56);
    if ((isFromMe & 1)) goto label_0x06bb88;
    if (d11 <= 0.3) goto label_0x06bbc4;
    if (d10 <= 0.36) goto label_0x06bbc4;
    r59 = [UIColor colorWithRed:r56 green:v3 blue:v4 alpha:v5];
    goto label_0x06bbec;

label_0x06bb48: ;
    r60 = styleBubblesAndTextIn.layer;
    r61 = [(id)r60 cornerRadius];
    if (d0 >= 6) goto label_0x06bb7c;
    r62 = [(id)r5 containsString:@"Bubble"];
    if ((r59 & 1)) goto label_0x06b878;
    goto label_0x06bc94;
    goto label_0x06b878;

label_0x06bb84: ;
    if (!isFromMe) goto label_0x06bbc4;
    r63 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    goto label_0x06bbec;
    r64 = [UIColor colorWithWhite:v2 alpha:v3];
    r65 = [UIColor colorWithWhite:v2 alpha:v3];
    r66 = [styleBubblesAndTextIn setBackgroundColor:r64];
    r67 = styleBubblesAndTextIn.layer;
    r68 = [(id)r67 setBorderWidth:0.75];
    r69 = [(id)r65 CGColor];
    r70 = styleBubblesAndTextIn.layer;
    r71 = [(id)r70 setBorderColor:r69];
    r72 = styleBubblesAndTextIn.layer;
    r73 = [(id)r72 setCornerRadius:16];
    r74 = styleBubblesAndTextIn.layer;
    r75 = [(id)r74 setCornerCurve:(*kCACornerCurveContinuous)];

label_0x06bc94: ;
    r76 = [(id)r5 isEqualToString:@"IESIMTextKitLabel"];
    if (!r76) goto label_0x06bcb8;
    if (!(isFromMe & 1)) goto label_0x06bcf0;
    r77 = hook_or_fn_0x394f40(r76, @"IESIMTextKitLabel");
    goto label_0x06bcfc;

label_0x06bcb8: ;
    r78 = [UILabel class];
    r79 = DY_SDK_CALL(objc_opt_isKindOfClass, styleBubblesAndTextIn, r78);
    if (!(r79 & 1)) goto label_0x06bd7c;
    if (!isMediaCell) goto label_0x06becc;
    if (!(isFromMe & 1)) goto label_0x06be08;
    r80 = hook_or_fn_0x394f40(styleBubblesAndTextIn, r78);
    goto label_0x06be14;

label_0x06bcf0: ;
    r81 = hook_or_fn_0x394f1c();

label_0x06bcfc: ;
    if (!v0) goto label_0x06c300;
    r82 = DY_SDK_CALL(objc_opt_respondsToSelector, styleBubblesAndTextIn, @selector(textLayout));
    if (!(r82 & 1)) goto label_0x06c25c;
    r83 = DY_SDK_CALL(objc_opt_respondsToSelector, styleBubblesAndTextIn, @selector(setTextLayout:));
    if (!(r83 & 1)) goto label_0x06c25c;
    r84 = [styleBubblesAndTextIn valueForKey:@"textLayout"];
    if (!r84) goto label_0x06c180;
    r85 = DY_SDK_CALL(objc_opt_respondsToSelector, r84, @selector(text), @"textLayout");
    if (!(r85 & 1)) goto label_0x06c18c;
    r86 = [(id)r84 valueForKey:@"text"];
    goto label_0x06c190;

label_0x06bd7c: ;
    if (!bubbleTone) goto label_0x06b678;
    r87 = styleBubblesAndTextIn.subviews;
    r88 = [(id)r87 countByEnumeratingWithState:&local_0x20 objects:&local_0x70 count:16];
    if (!r88) goto label_0x06be00;

label_0x06bdb0: ;
    if ((*v8) == (*v8)) goto label_0x06bdc0;
    r89 = DY_SDK_CALL(objc_enumerationMutation, r87);

label_0x06bdc0: ;
    r90 = [(id)v0 styleBubblesAndTextIn:v8[0] isFromMe:r86 isLight:r84 cellWidth:0 isMediaCell:0x88b000 bubbleTone:(bubbleTone - 1) depth:v8];
    if ((0 + 1) < r88) goto label_0x06bdb4;
    r91 = [(id)r87 countByEnumeratingWithState:&local_0x20 objects:&local_0x70 count:16];
    if (r91) goto label_0x06bdb0;
    goto label_0x06c304;

label_0x06be08: ;
    r92 = hook_or_fn_0x394f1c();

label_0x06be14: ;
    if (!v0) goto label_0x06bebc;
    r93 = DY_SDK_CALL(objc_getAssociatedObject, styleBubblesAndTextIn, g_data_0x88b230);
    if (r93) goto label_0x06be74;
    r94 = [styleBubblesAndTextIn textColor];
    if (((r94 == 0) & 1)) goto label_0x06be78;
    r95 = [styleBubblesAndTextIn textColor];
    r96 = DY_SDK_CALL(objc_setAssociatedObject, styleBubblesAndTextIn, g_data_0x88b230, r95, 1);

label_0x06be78: ;
    r97 = [styleBubblesAndTextIn textColor];
    r98 = [(id)r97 isEqual:v0];
    if ((r98 & 1)) goto label_0x06bea0;
    r99 = [styleBubblesAndTextIn setTextColor:v0];

label_0x06bea0: ;
    r100 = styleBubblesAndTextIn.layer;
    r101 = [(id)r100 setShadowOpacity:v2];
    goto label_0x06c170;

label_0x06bebc: ;
    if (r87 != 1) goto label_0x06becc;
    goto label_0x06bed4;

label_0x06becc: ;

label_0x06bed4: ;
    r102 = DY_SDK_CALL(objc_getAssociatedObject, styleBubblesAndTextIn, g_data_0x88b230);
    if (!r102) goto label_0x06befc;
    goto label_0x06bf14;

label_0x06befc: ;
    r103 = [styleBubblesAndTextIn textColor];
    if (!r103) goto label_0x06c30c;
    r104 = [styleBubblesAndTextIn traitCollection];
    r105 = [(id)r103 resolvedColorWithTraitCollection:r104];
    r106 = hook_or_fn_0x13f7c0(r105, &local_0x68, r104);
    if (((d1 <= 0.3) ? 0 : ((r87 == 2) ? 0 : r98)) != 1) goto label_0x06bfb4;
    if (d0 <= 0.72) goto label_0x06bfb4;
    r107 = [UIColor colorWithRed:r104 green:v3 blue:v4 alpha:v5];
    goto label_0x06bffc;

label_0x06bfb4: ;
    if ((((r87 == 2) ? 0 : r98) & 1)) goto label_0x06c058;
    if (d1 <= d2) goto label_0x06c058;
    if (d0 <= 0.55) goto label_0x06c058;
    r108 = [UIColor colorWithWhite:v2 alpha:v3];

label_0x06bffc: ;
    if (!v0) goto label_0x06c058;
    if (r102) goto label_0x06c02c;
    r109 = [styleBubblesAndTextIn textColor];
    r110 = DY_SDK_CALL(objc_setAssociatedObject, styleBubblesAndTextIn, g_data_0x88b230, r109, 1);

label_0x06c02c: ;
    r111 = [styleBubblesAndTextIn textColor];
    r112 = [(id)r111 isEqual:v0];
    if ((r112 & 1)) goto label_0x06c090;
    r113 = [styleBubblesAndTextIn setTextColor:v0];
    goto label_0x06c090;

label_0x06c058: ;
    if (!r102) goto label_0x06c08c;
    r114 = [styleBubblesAndTextIn textColor];
    r115 = [(id)r114 isEqual:r102];
    if ((r115 & 1)) goto label_0x06c08c;
    r116 = [styleBubblesAndTextIn setTextColor:r102];
    r117 = DY_SDK_CALL(objc_setAssociatedObject, styleBubblesAndTextIn, r112[0x230], 0, 1);

label_0x06c08c: ;

label_0x06c090: ;
    r118 = [(id)r97 saveMessageLayerForView:styleBubblesAndTextIn];
    if (!(v8 & 1)) goto label_0x06c0c0;
    r119 = styleBubblesAndTextIn.layer;
    r120 = [(id)r119 setShadowOpacity:styleBubblesAndTextIn];
    goto label_0x06c164;
    r121 = [UIColor colorWithRed:styleBubblesAndTextIn green:v3 blue:v4 alpha:v5];
    r122 = [(id)r121 CGColor];
    r123 = styleBubblesAndTextIn.layer;
    r124 = [(id)r123 setShadowColor:r122];
    r125 = styleBubblesAndTextIn.layer;
    r126 = [(id)r125 setShadowOpacity:r122];
    r127 = styleBubblesAndTextIn.layer;
    r128 = [(id)r127 setShadowRadius:r122];
    r129 = styleBubblesAndTextIn.layer;
    r130 = [(id)r129 setShadowOffset:r122];
    goto label_0x06c304;

label_0x06c180: ;
    goto label_0x06c1c4;

label_0x06c18c: ;

label_0x06c190: ;
    r131 = DY_SDK_CALL(objc_opt_respondsToSelector, r122, @selector(container));
    if (!(r131 & 1)) goto label_0x06c1c0;
    r132 = [(id)r122 valueForKey:@"container"];
    goto label_0x06c1c4;

label_0x06c1c0: ;

label_0x06c1c4: ;
    r133 = [NSAttributedString class];
    r134 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r133);
    if (!(r134 & 1)) goto label_0x06c250;
    r135 = [0 length];
    if (!r135) goto label_0x06c250;
    r136 = [0 mutableCopy];
    r137 = [(id)r136 length];
    r138 = [(id)r136 addAttribute:(*(r87 != 0)) value:r129 range:0];
    r139 = [(id)r122 class];
    r140 = DY_SDK_CALL(NSSelectorFromString, @"layoutWithContainer:text:", r133, (*(r87 != 0)), r129);
    if (!0) goto label_0x06c24c;
    r141 = DY_SDK_CALL(objc_opt_respondsToSelector, r139, r140, (*(r87 != 0)), r129);
    if (!(r141 & 1)) goto label_0x06c24c;
    r142 = objc_msgSend(r139, r140, 0);
    if (!r142) goto label_0x06c248;
    r143 = objc_msgSend(styleBubblesAndTextIn, r123, r142);

label_0x06c25c: ;
    r144 = DY_SDK_CALL(objc_opt_respondsToSelector, styleBubblesAndTextIn, @selector(attributedText));
    if (!(r144 & 1)) goto label_0x06c2e4;
    r145 = DY_SDK_CALL(objc_opt_respondsToSelector, styleBubblesAndTextIn, @selector(setAttributedText:));
    if (!(r145 & 1)) goto label_0x06c2e4;
    r146 = [styleBubblesAndTextIn valueForKey:@"attributedText"];
    r147 = [NSAttributedString class];
    r148 = DY_SDK_CALL(objc_opt_isKindOfClass, r146, r147, @"attributedText");
    if (!(r148 & 1)) goto label_0x06c2e0;
    r149 = [(id)r146 length];
    if (!r149) goto label_0x06c2e0;
    r150 = [(id)r146 mutableCopy];
    r151 = [(id)r150 length];
    r152 = [(id)r150 addAttribute:(*(r87 != 0)) value:r129 range:0];
    r153 = [styleBubblesAndTextIn setAttributedText:r150];
    r154 = [styleBubblesAndTextIn setNeedsDisplay];
    r155 = styleBubblesAndTextIn.layer;
    r156 = [(id)r155 setNeedsDisplay];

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
    r157 = DY_SDK_CALL(objc_begin_catch);
    r158 = DY_SDK_CALL(objc_end_catch, r157);
    goto label_0x06c25c;

label_0x06c348: ;
    if (w1 != 1) goto label_0x06c35c;
    r159 = DY_SDK_CALL(objc_begin_catch);
    r160 = DY_SDK_CALL(objc_end_catch, r159);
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
    r1 = hideNativeSenderNicknameLabelsIn.isHidden;
    if ((r1 & 1)) goto label_0x06c65c;
    if (hideNativeSenderNicknameLabelsIn == inContainer) goto label_0x06c5f4;
    r2 = [hideNativeSenderNicknameLabelsIn class];
    r3 = DY_SDK_CALL(NSStringFromClass, r2, v30, hideNativeSenderNicknameLabelsIn, inContainer);
    r4 = [UILabel class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, hideNativeSenderNicknameLabelsIn, r4, hideNativeSenderNicknameLabelsIn, inContainer);
    if ((r5 & 1)) goto label_0x06c3e4;
    r6 = [(id)r3 containsString:@"Label"];
    if (!r6) goto label_0x06c5f0;

label_0x06c3e4: ;
    r7 = hideNativeSenderNicknameLabelsIn.superview;
    r8 = hideNativeSenderNicknameLabelsIn.frame;
    r9 = [(id)r7 convertRect:inContainer toView:v3];
    r10 = [UILabel class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, hideNativeSenderNicknameLabelsIn, r10, inContainer);
    if (!(r11 & 1)) goto label_0x06c43c;
    r12 = [hideNativeSenderNicknameLabelsIn text];
    if (!r12) goto label_0x06c460;
    goto label_0x06c48c;
    r13 = [TKKSRuntime safeStringFrom:hideNativeSenderNicknameLabelsIn selectors:@[@"text"]];
    goto label_0x06c490;

label_0x06c460: ;
    r14 = [hideNativeSenderNicknameLabelsIn attributedText];
    r15 = [(id)r14 string];
    r16 = [(id)r15 length];
    if (!r16) goto label_0x06c50c;
    r17 = [(id)r15 length];
    if (r17 hi 14) goto label_0x06c50c;
    r18 = [(id)r15 containsString:@":"];
    if ((r18 & 1)) goto label_0x06c504;
    r19 = [(id)r15 containsString:@"昨天"];
    if ((r19 & 1)) goto label_0x06c504;
    r20 = [(id)r15 containsString:@"今天"];
    if ((r20 & 1)) goto label_0x06c504;
    r21 = [(id)r15 containsString:@"星期"];
    if ((r21 & 1)) goto label_0x06c504;
    r22 = [(id)r15 containsString:@"已读"];
    if ((r22 & 1)) goto label_0x06c504;
    r23 = [(id)r15 containsString:@"未读"];
    if (!(r23 & 1)) goto label_0x06c50c;

label_0x06c504: ;
    goto label_0x06c54c;
    r24 = [(id)r15 length];
    if (!r24) goto label_0x06c54c;
    if (d12 < 6) goto label_0x06c54c;
    r25 = DY_SDK_CALL(CGRectGetMaxY, r24);

label_0x06c54c: ;
    r26 = [(id)r3 containsString:@"NickName"];
    if ((r26 & 1)) goto label_0x06c580;
    r27 = [(id)r3 containsString:@"SenderName"];
    if ((r27 & 1)) goto label_0x06c580;
    r28 = [(id)r3 containsString:@"UserName"];
    if (!(v8 & 1)) goto label_0x06c5ec;

label_0x06c580: ;
    r29 = hook_or_fn_0x070fec(hideNativeSenderNicknameLabelsIn, aboveBodyY, 0);
    r30 = hideNativeSenderNicknameLabelsIn.superview;
    if (!r30) goto label_0x06c5e0;
    if (r30 == inContainer) goto label_0x06c5e0;
    r31 = [(id)r30 subviews];
    r32 = [(id)r31 count];
    if (r32 != 1) goto label_0x06c5dc;
    r33 = [(id)r30 bounds];
    if (d2 ls 110) goto label_0x06c688;
    goto label_0x06c658;

label_0x06c5f4: ;
    if (!r31) goto label_0x06c65c;
    r34 = hideNativeSenderNicknameLabelsIn.subviews;
    r35 = [(id)r34 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r35) goto label_0x06c658;

label_0x06c618: ;
    if ((*v8) == (*v8)) goto label_0x06c628;
    r36 = DY_SDK_CALL(objc_enumerationMutation, r34);
    r37 = [(id)r30 hideNativeSenderNicknameLabelsIn:(*v8)[0] inContainer:inContainer aboveBodyY:aboveBodyY hide:(r31 - 1) depth:v6];
    if ((0 + 1) < r35) goto label_0x06c61c;
    r38 = [(id)r34 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r38) goto label_0x06c618;
    if ((*stack_chk_guard) != (*v8)) goto label_0x06c6b0;
    return;
    r39 = [(id)r30 bounds];
    if (d8 hi 26) goto label_0x06c5e0;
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
    r1 = [UILabel class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, applyNativeTimePillHiddenIn, r1, applyNativeTimePillHiddenIn, container);
    if (!(r2 & 1)) goto label_0x06c704;
    goto label_0x06c724;
    r3 = [applyNativeTimePillHiddenIn class];
    r4 = DY_SDK_CALL(NSStringFromClass, r3, r1, applyNativeTimePillHiddenIn, container);
    r5 = [(id)r4 isEqualToString:@"YYLabel"];

label_0x06c724: ;
    if (applyNativeTimePillHiddenIn == container) goto label_0x06cb0c;
    if ((v8 & 1)) goto label_0x06cb0c;
    r6 = [applyNativeTimePillHiddenIn valueForKey:@"text"];
    r7 = [NSString class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r7, @"text");
    if (!(r8 & 1)) goto label_0x06c780;
    r9 = [(id)r6 length];
    if (r9) goto label_0x06c7d0;

label_0x06c780: ;
    r10 = [applyNativeTimePillHiddenIn valueForKey:@"attributedText"];
    r11 = [NSAttributedString class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r11, @"attributedText");
    if (!(r12 & 1)) goto label_0x06c7cc;
    r13 = [(id)r10 string];

label_0x06c7d0: ;
    r14 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r15 = [(id)r13 stringByTrimmingCharactersInSet:r14];
    if (g_data_0x88cf80 != -1) goto label_0x06cbd4;
    r16 = applyNativeTimePillHiddenIn.bounds;
    r17 = [applyNativeTimePillHiddenIn convertRect:container toView:v3];
    r18 = DY_SDK_CALL(CGRectGetMidX, r17, container);
    r19 = [container class];
    r20 = DY_SDK_CALL(NSStringFromClass, r19, container);
    r21 = [(id)r20 containsString:@"MessageBaseHeaderView"];
    r22 = [(id)r15 length];
    if (!r22) goto label_0x06c894;
    r23 = [(id)r15 length];
    r24 = [(id)g_data_0x88cf78 firstMatchInString:r15 options:0 range:0];

label_0x06c894: ;
    if (d9 <= 48) goto label_0x06cb04;
    r25 = DY_SDK_CALL(CGRectGetWidth);
    if (48 <= 180) goto label_0x06cb04;
    r26 = DY_SDK_CALL(CGRectGetHeight, r25);
    if ((48 > 30) != 1) goto label_0x06cb04;
    r27 = hook_or_fn_0x070fec(applyNativeTimePillHiddenIn, cellWidth, 0);
    r28 = applyNativeTimePillHiddenIn.superview;
    if (!r28) goto label_0x06c974;

label_0x06c900: ;
    if (r28 == container) goto label_0x06c974;
    r29 = [(id)r28 bounds];
    r30 = DY_SDK_CALL(CGRectGetWidth, r29);
    if (d0 <= d9) goto label_0x06c974;
    r31 = [(id)r28 bounds];
    r32 = DY_SDK_CALL(CGRectGetHeight, r31);
    if (d0 <= 44) goto label_0x06c974;
    r33 = [(id)r28 subviews];
    r34 = [(id)r33 count];
    if (r34 hi 2) goto label_0x06c974;
    r35 = hook_or_fn_0x070fec(r28, cellWidth, 0);
    r36 = [(id)r28 superview];
    if (r36) goto label_0x06c900;

label_0x06c974: ;

label_0x06c988: ;
    r37 = applyNativeTimePillHiddenIn.superview;
    if (!r37) goto label_0x06cbc0;
    r38 = [(id)r37 subviews];
    r39 = [(id)r38 countByEnumeratingWithState:&local_0x90 objects:&local_0x150 count:16];
    if (!r39) goto label_0x06cae4;

label_0x06c9cc: ;
    if ((*v8) == (*v8)) goto label_0x06c9dc;
    r40 = DY_SDK_CALL(objc_enumerationMutation, r38);

label_0x06c9dc: ;
    if (v8[0] == applyNativeTimePillHiddenIn) goto label_0x06cacc;
    r41 = [TKKSChatTelegramCellDecorView class];
    r42 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r41);
    if ((r42 & 1)) goto label_0x06cacc;
    r43 = [UILabel class];
    r44 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r43);
    if ((r44 & 1)) goto label_0x06cacc;
    r45 = [v8[0] class];
    r46 = DY_SDK_CALL(NSStringFromClass, r45, r43);
    r47 = [(id)r46 isEqualToString:@"YYLabel"];
    if ((r47 & 1)) goto label_0x06cacc;
    r48 = [v8[0] bounds];
    r49 = [v8[0] convertRect:container toView:v3];
    r50 = DY_SDK_CALL(CGRectGetWidth, r49, r43, container);
    if (d0 > d10) goto label_0x06cacc;
    r51 = DY_SDK_CALL(CGRectGetWidth, r50, r43, container);
    if (d0 > d9) goto label_0x06cacc;
    r52 = DY_SDK_CALL(CGRectGetHeight, r51, r43, container);
    if (d0 > d11) goto label_0x06cacc;
    r53 = DY_SDK_CALL(CGRectGetHeight, r52, r43, container);
    if (d0 > 44) goto label_0x06cacc;
    r54 = DY_SDK_CALL(CGRectGetMidX, r53, r43, container);
    if (d0 >= 48) goto label_0x06cacc;
    r55 = DY_SDK_CALL(CGRectInset, r54, r43, container);
    r56 = DY_SDK_CALL(CGRectIntersectsRect, r55, r43, container);
    if (!r56) goto label_0x06cacc;
    r57 = hook_or_fn_0x070fec(v8[0], cellWidth, 0);
    if ((0 + 1) < r39) goto label_0x06c9d0;
    r58 = [(id)r38 countByEnumeratingWithState:&local_0x90 objects:&local_0x150 count:16];
    if (r58) goto label_0x06c9cc;
    if (r37 == container) goto label_0x06cbc0;
    goto label_0x06c988;

label_0x06cb0c: ;
    if (!r37) goto label_0x06cba4;
    r59 = applyNativeTimePillHiddenIn.subviews;
    r60 = [(id)r59 countByEnumeratingWithState:&local_0x50 objects:&local_0xd0 count:16];
    if (!r60) goto label_0x06cba0;

label_0x06cb40: ;
    if ((*v8) == (*v8)) goto label_0x06cb50;
    r61 = DY_SDK_CALL(objc_enumerationMutation, r59);

label_0x06cb50: ;
    r62 = [TKKSChatTelegramCellDecorView class];
    r63 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r62);
    if ((r63 & 1)) goto label_0x06cb88;
    r64 = [v8[0] applyNativeTimePillHiddenIn:v8[0] container:container cellWidth:cellWidth hide:(r37 - 1) depth:v6];
    if ((0 + 1) < r60) goto label_0x06cb44;
    r65 = [(id)r59 countByEnumeratingWithState:&local_0x50 objects:&local_0xd0 count:16];
    if (r65) goto label_0x06cb40;
    if ((*stack_chk_guard) != TKKSChatBackingState) goto label_0x06cbec;
    return;

label_0x06cbc0: ;
    goto label_0x06cba0;

label_0x06cbd4: ;
    r66 = DY_SDK_CALL(dispatch_once, 0x88cf80, __global_block_0x07112c);
    goto label_0x06c80c;

label_0x06cbec: ;
    goto label_0x06cbf8;

label_0x06cbf8: ;
    if (w1 != 1) goto label_0x06cc14;
    r67 = DY_SDK_CALL(objc_begin_catch);
    r68 = DY_SDK_CALL(objc_end_catch, r59);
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
    r1 = [self resolvedTableView];
    if (!r1) goto label_0x06cd34;
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 chatGlassEnabled];
    if (!r3) goto label_0x06cc7c;
    r4 = [(id)r2 chatStyle];
    if (r4 != 2) goto label_0x06cc7c;
    r5 = [(id)r2 telegramHideNativeTime];
    if ((r5 & 1)) goto label_0x06cc84;

label_0x06cc7c: ;
    r6 = hook_or_fn_0x1f988c();
    if (!r6) goto label_0x06cc90;
    r7 = [self isMultiselectMode];
    goto label_0x06cc94;

label_0x06cc90: ;
    r8 = [(id)r1 subviews];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r9) goto label_0x06cd28;

label_0x06ccc4: ;
    if ((*v8) == (*v8)) goto label_0x06ccd4;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);
    r11 = [(*v8)[0] class];
    r12 = DY_SDK_CALL(NSStringFromClass, r11);
    r13 = [(id)r12 containsString:@"MessageBaseHeaderView"];
    if (!r13) goto label_0x06cd14;
    r14 = [(*v8)[0] bounds];
    r15 = DY_SDK_CALL(CGRectGetWidth, r14, @"MessageBaseHeaderView");
    r16 = [self applyNativeTimePillHiddenIn:(*v8)[0] container:(*v8)[0] cellWidth:0 hide:5 depth:v6];
    if ((0 + 1) < r9) goto label_0x06ccc8;
    r17 = [(id)r8 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r17) goto label_0x06ccc4;
    if ((*stack_chk_guard) != (*v8)) goto label_0x06cd48;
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
    r1 = [TKKSConfig shared];
    r2 = [TKKSRuntime safeObjectFrom:polishMessageCell selectors:@[@"containerView"]];
    r3 = [UIView class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, polishMessageCell, @[@"containerView"]);
    if (!(r4 & 1)) goto label_0x06cdc0;
    goto label_0x06cdc8;

label_0x06cdc8: ;
    r5 = [TKKSRuntime safeBoolFrom:polishMessageCell selectors:@[@"isMultiselect"] defaultValue:0];
    if (!(r5 & 1)) goto label_0x06cde4;
    goto label_0x06cdf0;

label_0x06cde4: ;
    r6 = [self isMultiselectMode];

label_0x06cdf0: ;
    r7 = hook_or_fn_0x06fc8c();
    if (!r7) goto label_0x06ce7c;
    if (r6) goto label_0x06ce7c;
    r8 = [self clearCellBackground:polishMessageCell];
    r9 = polishMessageCell.contentView;
    r10 = [self clearCellBackground:r9];
    r11 = [TKKSRuntime safeObjectFrom:polishMessageCell selectors:@[@"currentContext"]];
    r12 = [TKKSRuntime safeObjectFrom:polishMessageCell selectors:@[@"viewModel"]];
    if (!r12) goto label_0x06ce94;
    goto label_0x06cebc;

label_0x06ce7c: ;
    r13 = [self restoreCellToNative:polishMessageCell container:0];
    goto label_0x06f23c;

label_0x06ce94: ;
    r14 = [TKKSRuntime safeObjectFrom:0 selectors:@[@"messageViewModel"]];
    r15 = [TKKSRuntime safeObjectFrom:polishMessageCell selectors:@[@"message"]];
    if (!r15) goto label_0x06cef0;
    goto label_0x06cf50;

label_0x06cef0: ;
    r16 = [TKKSRuntime safeObjectFrom:r11 selectors:@[@"message"]];
    if (!r16) goto label_0x06cf20;
    goto label_0x06cf48;

label_0x06cf20: ;
    r17 = [TKKSRuntime safeObjectFrom:r14 selectors:@[@"message", @"iesMessage"]];
    r18 = [TKKSRuntime safeObjectFrom:r14 selectors:@[@"iesMessage"]];
    r19 = [TKKSRuntime safeObjectFrom:r11 selectors:@[@"fromUserViewModel"]];
    r20 = [TKKSRuntime safeBoolFrom:r17 selectors:@[@"sendFromMe", @"realSendFromMe", @"sendFromMeOpt", @"isFromMe"] defaultValue:0];
    if ((r20 & 1)) goto label_0x06cfd8;
    if (!r18) goto label_0x06cfd8;
    if (r18 == r17) goto label_0x06cfd8;
    r21 = [TKKSRuntime safeBoolFrom:r18 selectors:@[@"sendFromMe", @"isFromMe"] defaultValue:0];

label_0x06cfd8: ;
    r22 = [TKKSRuntime safeStringFrom:r17 selectors:@[@"fromUid", @"sender"]];
    if (!r22) goto label_0x06d008;
    goto label_0x06d030;

label_0x06d008: ;
    r23 = [TKKSRuntime safeStringFrom:r18 selectors:@[@"sender", @"fromUid"]];
    if (!(r21 & 1)) goto label_0x06d044;
    goto label_0x06d13c;
    r24 = [(id)r23 length];
    if (!r24) goto label_0x06d07c;
    r25 = [TKKSRuntime safeObjectFrom:r11 selectors:@[@"conversation"]];
    if (!r25) goto label_0x06d084;
    goto label_0x06d0f4;

label_0x06d07c: ;
    goto label_0x06d13c;

label_0x06d084: ;
    r26 = [TKKSRuntime safeObjectFrom:polishMessageCell selectors:@[@"conversation"]];
    if (!r26) goto label_0x06d0b4;
    goto label_0x06d0f0;

label_0x06d0b4: ;
    r27 = [self baseVC];
    r28 = [TKKSRuntime safeObjectFrom:r27 selectors:@[@"conversation"]];
    r29 = [TKKSRuntime safeStringFrom:r28 selectors:@[@"peerUserID"]];
    r30 = [(id)r29 length];
    if (!r30) goto label_0x06d130;
    r31 = [(id)r23 isEqualToString:r29];
    goto label_0x06d134;

label_0x06d130: ;

label_0x06d13c: ;
    r32 = hook_or_fn_0x06fcc0(r17, @[@"createTime", @"modifiedCreateTime", @"createdAt", @"serverCreateTime", @"timestamp"]);
    if (d0 hi 0.0) goto label_0x06d174;
    if (!r18) goto label_0x06d174;
    r33 = hook_or_fn_0x06fcc0(r18, @[@"createdAt", @"createTime", @"serverCreatedAt", @"serverCreateTime", @"timestamp"]);
    if (d0 hi 0.0) goto label_0x06d198;
    if (!r14) goto label_0x06d198;
    r34 = hook_or_fn_0x06fcc0(r14, @[@"createTime", @"displayTime", @"timestamp"]);
    if (d0 hi 0.0) goto label_0x06d1b4;
    r35 = hook_or_fn_0x06fcc0(polishMessageCell, @[@"displayTime"]);

label_0x06d1b4: ;
    r36 = polishMessageCell.contentView;
    r37 = [(id)r36 bounds];
    r38 = DY_SDK_CALL(CGRectGetWidth, r37);
    if (d8 <= 120) goto label_0x06d1e8;
    r39 = polishMessageCell.bounds;
    r40 = DY_SDK_CALL(CGRectGetWidth, r39);

label_0x06d1e8: ;
    if (d8 > 120) goto label_0x06f220;
    r41 = [(id)r1 chatStyle];
    r42 = [(id)r1 chatStyle];
    r43 = polishMessageCell.contentView;
    r44 = [NSMutableArray array];
    r45 = [self inspectCellSubtree:r43 inContainer:r43 cellWidth:(r41 == 0) hideAvatars:&local_0x370 inheritedShiftX:&local_0x350 outBodyRect:r44 outDressRect:&local_0x338 outTailViews:&local_0x340 stickerParts:v10 outAvatarSideTag:v11 depth:v12];
    if (!0) goto label_0x06d2e0;
    if (0) goto label_0x06d304;
    r46 = DY_SDK_CALL(CGRectIsEmpty, r45, r43, r43);
    if ((r46 & 1)) goto label_0x06d304;
    r47 = DY_SDK_CALL(CGRectGetHeight, r46, r43, r43);
    r48 = [0 bounds];
    r49 = DY_SDK_CALL(CGRectGetHeight, r48, r43, r43);
    if (d8 ls (120 + 8)) goto label_0x06d304;

label_0x06d2e0: ;
    r50 = hook_or_fn_0x070108(0, 0);
    goto label_0x06d588;
    r51 = DY_SDK_CALL(objc_getAssociatedObject, r50, g_data_0x88b260, 0);
    if (!r51) goto label_0x06d338;
    r52 = hook_or_fn_0x06ff10(r51, 6, 0);
    r53 = DY_SDK_CALL(objc_setAssociatedObject, r52, g_data_0x88b260, 0, 1);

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
    r56 = [0 superview];
    r57 = [0 superview];
    if (r56 != r57) goto label_0x06d3f4;
    r58 = [0 bounds];
    r59 = [0 bounds];
    if (d8 ls (d2 + 36)) goto label_0x06e8f0;

label_0x06d3fc: ;
    goto label_0x06d410;

label_0x06d40c: ;

label_0x06d410: ;
    r60 = hook_or_fn_0x070108();
    r61 = [0 bounds];
    r62 = [0 convertRect:v2 toView:v3];
    if (!0) goto label_0x06d55c;
    r63 = [0 bounds];
    r64 = [0 convertRect:v2 toView:v3];
    if (!(0 & 1)) goto label_0x06d4c8;
    r65 = DY_SDK_CALL(objc_getAssociatedObject, r64, g_data_0x88b270);
    r66 = hook_or_fn_0x070244(0, r65);
    r67 = [0 center];
    r68 = hook_or_fn_0x070244(0, r65);
    r69 = [0 center];
    if ((d14 + (d15 + (d8 - d0))) ls (d10 + (d1 - d9))) goto label_0x06d4e8;
    if ((d15 + (d8 - d0)) <= (d12 + (d10 + (d1 - d9)))) goto label_0x06d4f4;
    goto label_0x06d4f0;

label_0x06d4c8: ;
    r70 = DY_SDK_CALL(CGRectUnion);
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
    r72 = [NSMapTable weakToStrongObjectsMapTable];
    r73 = DY_SDK_CALL(objc_setAssociatedObject, r72, g_data_0x88b270, r72, 1);

label_0x06d538: ;
    r74 = hook_or_fn_0x0702a8(0, r72);
    r75 = hook_or_fn_0x0702a8(0, r72);
    r76 = DY_SDK_CALL(CGRectIsEmpty, 0, r72);
    if (!r76) goto label_0x06d5a8;
    r77 = DY_SDK_CALL(CGRectIsEmpty, r76, r72);
    if ((r77 & 1)) goto label_0x06d5a8;

label_0x06d5a8: ;
    if (-1 == 1) goto label_0x06d5c0;
    if (-1) goto label_0x06d5c8;
    goto label_0x06d5c8;

label_0x06d5c0: ;

label_0x06d5c8: ;
    r78 = [TKKSRuntime safeBoolFrom:r17 selectors:@[@"isUserCellType"] defaultValue:0];
    if (!(r78 & 1)) goto label_0x06d5e8;
    if (((-1 >> 63) & 1)) goto label_0x06d604;
    goto label_0x06d634;

label_0x06d5e8: ;
    r79 = [TKKSRuntime safeBoolFrom:r14 selectors:@[@"isUserCellType"] defaultValue:0];
    if (!((-1 >> 63) & 1)) goto label_0x06d634;
    if (!r79) goto label_0x06d610;
    r80 = DY_SDK_CALL(CGRectIsEmpty, r79, r14, @[@"isUserCellType"]);
    if (!r80) goto label_0x06d634;

label_0x06d610: ;
    if (!r17) goto label_0x06d628;
    r81 = [(id)r23 length];
    if (r81) goto label_0x06e8a8;
    if (d0 > 0.0) goto label_0x06e8a8;

label_0x06d628: ;

label_0x06d62c: ;
    goto label_0x06d63c;

label_0x06d634: ;

label_0x06d63c: ;
    r82 = DY_SDK_CALL(objc_getAssociatedObject, polishMessageCell, g_data_0x88b208);
    r83 = DY_SDK_CALL(objc_getAssociatedObject, polishMessageCell, g_data_0x88b210);
    r84 = DY_SDK_CALL(objc_getAssociatedObject, polishMessageCell, g_data_0x88b218);
    if ((r41 == 0) != 1) goto label_0x06d6fc;
    r85 = DY_SDK_CALL(CGRectIsEmpty, r84, g_data_0x88b218);
    if ((r85 & 1)) goto label_0x06d6c4;
    r86 = DY_SDK_CALL(CGRectGetMinY, r85, g_data_0x88b218);
    r87 = [self hideNativeSenderNicknameLabelsIn:v2 inContainer:v2 aboveBodyY:1 hide:6 depth:v6];

label_0x06d6c4: ;
    if (!r82) goto label_0x06d7fc;
    r88 = [(id)r82 superview];
    if (((r88 == polishMessageCell) & 1)) goto label_0x06d858;
    r89 = [polishMessageCell addSubview:r82];
    goto label_0x06d858;
    if ((r42 == 2) != 1) goto label_0x06d780;
    r90 = [(id)r82 setHidden:1];
    r91 = [(id)r83 setHidden:1];
    r92 = [(id)r84 setHidden:1];
    r93 = DY_SDK_CALL(CGRectIsEmpty, r92, 1);
    if ((r93 & 1)) goto label_0x06d748;
    r94 = DY_SDK_CALL(CGRectGetMinY, r93, 1);
    r95 = [self hideNativeSenderNicknameLabelsIn:1 inContainer:1 aboveBodyY:1 hide:6 depth:v6];
    r96 = [(id)r23 length];
    if (!((r96 != 0) & 1)) goto label_0x06db4c;
    goto label_0x06db78;

label_0x06d780: ;
    r97 = [(id)r82 setHidden:1];
    r98 = [(id)r83 setHidden:1];
    r99 = [(id)r84 setHidden:1];
    r100 = DY_SDK_CALL(objc_getAssociatedObject, polishMessageCell, g_data_0x88b220, 1);
    r101 = [(id)r100 setHidden:1];
    r102 = hook_or_fn_0x070618(polishMessageCell, g_data_0x88b220, 1);
    if (r42 != 2) goto label_0x06e95c;
    r103 = [self resolvedTableView];
    if (!r103) goto label_0x06e928;
    r104 = [(id)r103 indexPathForCell:polishMessageCell];
    goto label_0x06e92c;

label_0x06d7fc: ;
    r105 = [[polishMessageCell[0xbf8] alloc] init];
    r106 = [UIFont monospacedDigitSystemFontOfSize:v2 weight:v3];
    r107 = [(id)r105 setFont:r106];
    r108 = [(id)r105 setTextAlignment:2];
    r109 = [(id)r105 setUserInteractionEnabled:0];
    r110 = [polishMessageCell addSubview:r105];
    r111 = DY_SDK_CALL(objc_setAssociatedObject, polishMessageCell, g_data_0x88b208, r105, 1);

label_0x06d858: ;
    if (!r83) goto label_0x06d888;
    r112 = [(id)r83 superview];
    if (((r112 == polishMessageCell) & 1)) goto label_0x06d8e8;
    r113 = [polishMessageCell addSubview:r83];
    goto label_0x06d8e8;
    r114 = [[UIView alloc] init];
    r115 = [(id)r114 layer];
    r116 = [(id)r115 setCornerRadius:3.5];
    r117 = [(id)r114 layer];
    r118 = [(id)r117 setBorderWidth:1.5];
    r119 = [(id)r114 setUserInteractionEnabled:0];
    r120 = [polishMessageCell addSubview:r114];
    r121 = DY_SDK_CALL(objc_setAssociatedObject, polishMessageCell, (r112 == polishMessageCell)[0x210], r114, 1);

label_0x06d8e8: ;
    if (!r84) goto label_0x06d914;
    r122 = [(id)r84 superview];
    if (((r122 == polishMessageCell) & 1)) goto label_0x06d974;
    r123 = [polishMessageCell addSubview:r84];
    goto label_0x06d974;

label_0x06d914: ;
    r124 = [[polishMessageCell[0xbf8] alloc] init];
    r125 = [UIFont systemFontOfSize:v2 weight:v3];
    r126 = [(id)r124 setFont:r125];
    r127 = [(id)r124 setTextAlignment:0];
    r128 = [(id)r124 setLineBreakMode:4];
    r129 = [(id)r124 setUserInteractionEnabled:0];
    r130 = [polishMessageCell addSubview:r124];
    r131 = DY_SDK_CALL(objc_setAssociatedObject, polishMessageCell, r104[0x218], r124, 1);
    r132 = [self effectiveLightBackdrop];
    r133 = hook_or_fn_0x1f9880(r132, r104[0x218], r124, 1);
    if (!r133) goto label_0x06d9a0;
    r134 = hook_or_fn_0x1f9b44(r133, r104[0x218], r124, 1);
    goto label_0x06da1c;

label_0x06d9a0: ;
    if (d1 > 1e+09) goto label_0x06da1c;
    if (g_data_0x88cfa8 != -1) goto label_0x06f278;

label_0x06d9d0: ;
    r135 = [NSDate dateWithTimeIntervalSince1970:v2];
    r136 = [(id)g_data_0x88cfa0 stringFromDate:r135];
    r137 = [((r136 == 0) ? @"" : r136) length];
    r138 = [(id)r105 setHidden:(r137 == 0)];
    r139 = [(id)r105 setText:((r136 == 0) ? @"" : r136)];
    if (!r133) goto label_0x06daf4;
    r140 = hook_or_fn_0x1f98bc(r139, ((r136 == 0) ? @"" : r136));
    r141 = [(id)r140 pointSize];
    r142 = [UIFont monospacedDigitSystemFontOfSize:((r136 == 0) ? @"" : r136) weight:v3];
    r143 = [(id)r105 setFont:r142];
    r144 = hook_or_fn_0x1f9970(r132, r142);
    r145 = [(id)r105 setTextColor:r144];
    r146 = hook_or_fn_0x1f9918(r144, r144);
    r147 = [(id)r105 setAlpha:d0];
    r148 = [(id)r105 setAdjustsFontSizeToFitWidth:1];
    r149 = [(id)r105 setMinimumScaleFactor:1];
    goto label_0x06dd14;

label_0x06daf4: ;
    r150 = [UIFont monospacedDigitSystemFontOfSize:v2 weight:v3];
    r151 = [(id)r105 setFont:r150];
    if (!r132) goto label_0x06dcd0;
    r152 = [UIColor colorWithRed:r150 green:v3 blue:v4 alpha:v5];
    goto label_0x06dce8;

label_0x06db4c: ;
    r153 = [self cachedPeerTitle];

label_0x06db78: ;
    r154 = [self resolvedTableView];
    if (!r154) goto label_0x06e89c;
    r155 = [(id)r154 indexPathForCell:polishMessageCell];
    if (!r155) goto label_0x06e8e8;
    r156 = [(id)r155 row];
    if (r156 < 1) goto label_0x06e9e0;
    r157 = [(id)r155 section];
    r158 = [(id)r155 row];
    r159 = [NSString stringWithFormat:@"%ld:%ld"];
    r160 = [self telegramRowInfo];
    r161 = [(id)r160 objectForKeyedSubscript:r159];
    if (!r161) goto label_0x06eb6c;
    r162 = [(id)r161 objectForKeyedSubscript:@"sender"];
    r163 = [(id)r162 isEqualToString:((r153 == 0) ? @"__peer__" : r153)];
    r164 = [(id)r161 objectForKeyedSubscript:@"ts"];
    r165 = [(id)r164 doubleValue];
    r166 = [(id)r161 objectForKeyedSubscript:@"sender"];
    r167 = [(id)r166 isEqualToString:((r153 == 0) ? @"__peer__" : r153)];
    goto label_0x06e9f4;

label_0x06dcd0: ;
    r168 = [(id)v0 colorWithWhite:v2 alpha:v3];

label_0x06dce8: ;
    r169 = [(id)r105 setTextColor:v0];
    r170 = [(id)r105 setAlpha:1];

label_0x06dd14: ;
    r171 = hook_or_fn_0x1f9f9c(1, @selector(iconOnlyMode), 1);
    r172 = [(id)r114 setHidden:0];
    if (!1) goto label_0x06dd70;
    r173 = [r167[0xbb0] colorWithRed:0 green:1 blue:v4 alpha:v5];
    goto label_0x06dd90;

label_0x06dd70: ;
    r174 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x06dd90: ;
    r175 = [(id)r114 setBackgroundColor:v0];
    r176 = [r167[0xbb0] colorWithWhite:v0 alpha:v3];
    r177 = [(id)r176 CGColor];
    r178 = [(id)r114 layer];
    r179 = [(id)r178 setBorderColor:r177];
    if (!(1 & 1)) goto label_0x06de04;
    goto label_0x06df04;

label_0x06de04: ;
    r180 = [TKKSRuntime safeStringFrom:r19 selectors:@[@"displayName", @"alias", @"nickname", @"name"]];
    r181 = [(id)r180 length];
    if (r181) goto label_0x06de6c;
    r182 = [TKKSRuntime safeObjectFrom:r17 selectors:@[@"fromUser"]];
    r183 = [TKKSRuntime safeStringFrom:r182 selectors:@[@"alias", @"nickname", @"name"]];
    r184 = [(id)r183 length];
    if (r184) goto label_0x06de98;
    r185 = [TKKSRuntime safeStringFrom:r17 selectors:@[@"tempQuoteNickname", @"quoteNickname", @"liveCustomServiceSenderName"]];
    r186 = [(id)r185 length];
    if (r186) goto label_0x06dee8;
    r187 = [self isGroupChat];
    if ((r187 & 1)) goto label_0x06dee8;
    r188 = [self cachedPeerTitle];
    r189 = [(id)r188 length];
    if (((r189 == 0) & 1)) goto label_0x06dee8;
    r190 = [self cachedPeerTitle];
    r191 = [(id)r190 length];

label_0x06df04: ;
    r192 = [(id)r124 setHidden:0];
    r193 = [(id)r124 setText:((r191 == 0) ? @"对方" : r190)];
    if (!@selector(iconOnlyMode)) goto label_0x06df58;
    if (!1) goto label_0x06e0c4;
    r194 = [r167[0xbb0] colorWithRed:((r191 == 0) ? @"对方" : r190) green:v3 blue:v4 alpha:v5];
    goto label_0x06e0e8;

label_0x06df58: ;
    r195 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r196 = [(id)r124 setTextColor:r195];
    r197 = [r167[0xbb0] colorWithRed:r195 green:v3 blue:v4 alpha:v5];
    r198 = [(id)r197 CGColor];
    r199 = [(id)r124 layer];
    r200 = [(id)r199 setShadowColor:r198];
    r201 = [(id)r124 layer];
    r202 = [(id)r201 setShadowOpacity:r198];
    r203 = [(id)r124 layer];
    r204 = [(id)r203 setShadowRadius:r198];
    r205 = [(id)r124 layer];
    r206 = [(id)r205 setShadowOffset:r198];
    r207 = [(id)r197 CGColor];
    r208 = [(id)r105 layer];
    r209 = [(id)r208 setShadowColor:r207];
    r210 = [(id)r105 layer];
    r211 = [(id)r210 setShadowOpacity:r207];
    r212 = [(id)r105 layer];
    r213 = [(id)r212 setShadowRadius:r207];
    r214 = [(id)r105 layer];
    r215 = [(id)r214 setShadowOffset:r207];
    goto label_0x06e12c;

label_0x06e0c4: ;
    r216 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x06e0e8: ;
    r217 = [(id)r124 setTextColor:v0];
    r218 = [(id)r124 layer];
    r219 = [(id)r218 setShadowOpacity:v0];
    r220 = [(id)r105 layer];
    r221 = [(id)r220 setShadowOpacity:v0];
    r222 = [TKKSConfig shared];
    r223 = [(id)r222 chatTimelineNicknameColor];
    if (!r223) goto label_0x06e258;
    r224 = [(id)r124 setTextColor:r223];
    r225 = [(id)r223 getRed:&local_0x330 green:&local_0x328 blue:&local_0x320 alpha:&local_0x318];
    if ((r225 & 1)) goto label_0x06e1c0;
    r226 = [(id)r223 getWhite:&local_0x310 alpha:&local_0x318];
    if (!r226) goto label_0x06e1c0;

label_0x06e1c0: ;
    r227 = [(id)r124 layer];
    r228 = [(id)r227 setShadowOpacity:v2];
    r229 = [(id)r124 layer];
    r230 = [(id)r229 setShadowRadius:v2];
    r231 = [TKKSConfig shared];
    r232 = [(id)r231 chatTimelineSide];
    r233 = DY_SDK_CALL(CGRectIsEmpty, r231);
    if (!(r233 & 1)) goto label_0x06e30c;
    *&local_0x330 = /* weak */ self;
    *&local_0x328 = /* weak */ polishMessageCell;
    r234 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x1c8);
    goto label_0x06e7f4;

label_0x06e30c: ;
    r235 = [(id)v0 frame];
    r236 = DY_SDK_CALL(CGRectGetMinX, r235);
    r237 = [(id)r236 frame];
    r238 = DY_SDK_CALL(CGRectGetMinY, r237);
    r239 = DY_SDK_CALL(CGRectGetMinX, r238);
    r240 = DY_SDK_CALL(CGRectGetWidth, r239);
    r241 = DY_SDK_CALL(CGRectGetMinX, r240);
    r242 = DY_SDK_CALL(CGRectGetWidth, r241);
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
    r243 = DY_SDK_CALL(CGRectGetMinY);
    r244 = [(id)r243 bounds];
    if (((d9 + (d10 + 8)) + d10) <= 0.5) goto label_0x06e53c;
    r245 = [UIView performWithoutAnimation:&local_0x2b8];

label_0x06e53c: ;
    if (d12 <= 0.0) goto label_0x06e5c0;
    r246 = DY_SDK_CALL(objc_getAssociatedObject, g_data_0x88b260);
    if (((r246 == 0) & 1)) goto label_0x06e5c0;
    r247 = [UIView performWithoutAnimation:&local_0x290];
    r248 = DY_SDK_CALL(objc_setAssociatedObject, r247, g_data_0x88b260, 0, 1);

label_0x06e5c0: ;
    if (w8 != 1) goto label_0x06e5f4;
    r249 = DY_SDK_CALL(CGRectGetMaxX);
    r250 = [self alignStackedChildrenIn:v2 inRoot:v2 unionMinX:(dispatch_main_q == 1) unionMaxX:6 cellWidth:v6 alignRight:v7 depth:v8];
    r251 = [((d13 < 80) ? 0 : (d12 <= 0.0)) countByEnumeratingWithState:&local_0x250 objects:&local_0x3c0 count:16];
    if (!r251) goto label_0x06e7dc;

label_0x06e648: ;

label_0x06e64c: ;
    if ((*v8) == (*v9)) goto label_0x06e65c;
    r252 = DY_SDK_CALL(objc_enumerationMutation);

label_0x06e65c: ;
    r253 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], g_data_0x88b250);
    if (!r253) goto label_0x06e68c;
    r254 = [(id)r253 doubleValue];
    goto label_0x06e690;

label_0x06e68c: ;

label_0x06e690: ;
    r255 = [v8[0] superview];
    r256 = [v8[0] frame];
    r257 = [(id)r255 convertRect:v2 toView:v3];
    r258 = DY_SDK_CALL(CGRectGetMinX, r255);
    r259 = DY_SDK_CALL(CGRectGetMaxX, r258);
    if (!0x5c0000) goto label_0x06e6f4;
    r260 = DY_SDK_CALL(CGRectGetMinX, r259);
    goto label_0x06e6f8;

label_0x06e6f4: ;

label_0x06e6f8: ;
    if (!(r155 & 1)) goto label_0x06e708;
    goto label_0x06e71c;
    r261 = DY_SDK_CALL(CGRectGetMaxX);

label_0x06e71c: ;
    if (!(v8 & 1)) goto label_0x06e73c;
    if (!0) goto label_0x06e774;
    r262 = DY_SDK_CALL(CGRectGetMaxX);
    if (r253) goto label_0x06e780;
    goto label_0x06e78c;

label_0x06e73c: ;
    if (!r253) goto label_0x06e7bc;
    r263 = [UIView performWithoutAnimation:&local_0x1f8];
    goto label_0x06e7bc;

label_0x06e774: ;
    r264 = DY_SDK_CALL(CGRectGetMinX);
    if (!r253) goto label_0x06e78c;

label_0x06e780: ;
    if (d1 <= 0.5) goto label_0x06e7bc;
    r265 = [UIView performWithoutAnimation:&local_0x220];
    if ((0 + 1) < r251) goto label_0x06e64c;
    r266 = [(id)r253 countByEnumeratingWithState:&local_0x250 objects:&local_0x3c0 count:16];
    if (r266) goto label_0x06e648;

label_0x06e7f4: ;
    r267 = [UIView performWithoutAnimation:&local_0x170];
    goto label_0x06e9d0;

label_0x06e89c: ;
    goto label_0x06ec94;
    r268 = DY_SDK_CALL(CGRectIsEmpty);
    if ((((d0 >= 26) ? r268 : (0 + 1)) & 1)) goto label_0x06d62c;
    goto label_0x06d63c;

label_0x06e8e8: ;
    goto label_0x06ec90;
    r269 = [(id)r266 bounds];
    r270 = [0 bounds];
    if (!((d8 ls (d2 + 36)) & 1)) goto label_0x06d3fc;
    goto label_0x06d410;

label_0x06e928: ;

label_0x06e92c: ;
    r271 = [self noteTelegramRowAtIndexPath:0 sender:@"" timestamp:0 groupStart:0 groupEnd:0 normal:0x88b000 table:v8];

label_0x06e95c: ;
    if (!1) goto label_0x06e970;
    r272 = DY_SDK_CALL(CGRectIsEmpty);
    if (!(r272 & 1)) goto label_0x06e994;
    r273 = hook_or_fn_0x1f9f9c(polishMessageCell, 0, 0, 1);
    goto label_0x06e9d0;
    r274 = [(id)r273 convertRect:polishMessageCell toView:1];
    r275 = [self effectiveLightBackdrop];
    r276 = hook_or_fn_0x1f9f9c(polishMessageCell, 1, r275, 0);
    if (r42 == 2) goto label_0x06f17c;
    goto label_0x06f190;
    r277 = [0 row];

label_0x06e9f4: ;
    r278 = [0 section];
    r279 = [0 row];
    r280 = [(id)g_data_0x88bb88 stringWithFormat:@"%ld:%ld"];
    r281 = [self telegramRowInfo];
    r282 = [(id)r281 objectForKeyedSubscript:r280];
    if (!r282) goto label_0x06eaf4;

label_0x06ea50: ;
    r283 = [(id)r282 objectForKeyedSubscript:@"ts"];
    r284 = [(id)r283 doubleValue];
    r285 = [(id)r282 objectForKeyedSubscript:@"normal"];
    r286 = [(id)r285 isEqual:kCFBooleanFalse];
    if (!(r286 & 1)) goto label_0x06eaa4;
    goto label_0x06ec84;
    r287 = [(id)r282 objectForKeyedSubscript:@"sender"];
    r288 = [(id)r287 isEqualToString:((r153 == 0) ? @"__peer__" : r153)];
    if (!r288) goto label_0x06ebdc;
    if (d0 <= 0.0) goto label_0x06ec80;
    if (d10 <= 0.0) goto label_0x06ec80;
    goto label_0x06ebe0;

label_0x06eaf4: ;
    r289 = [0 row];
    r290 = [0 section];
    r291 = [NSIndexPath indexPathForRow:(r289 + 1) inSection:r290];
    r292 = [(r232 == 1) cellForRowAtIndexPath:r291];
    if (!r292) goto label_0x06ebe8;
    r293 = DY_SDK_CALL(objc_getAssociatedObject, r292, g_data_0x88b268, r291, r290);
    if (r293) goto label_0x06ea50;
    goto label_0x06ebf0;

label_0x06eb6c: ;
    r294 = [0 row];
    r295 = [0 section];
    r296 = [NSIndexPath indexPathForRow:(r294 - 1) inSection:r295];
    r297 = [(r232 == 1) cellForRowAtIndexPath:r296];
    if (!r297) goto label_0x06f26c;
    r298 = DY_SDK_CALL(objc_getAssociatedObject, r297, g_data_0x88b268, r296, r295);
    if (r298) goto label_0x06dc24;
    goto label_0x06dcc4;

label_0x06ebdc: ;

label_0x06ebe0: ;
    goto label_0x06ec80;

label_0x06ebf0: ;
    r299 = [0 row];
    r300 = [0 section];
    r301 = [(r232 == 1) numberOfRowsInSection:r300];
    if ((r299 + 1) >= r301) goto label_0x06f260;
    r302 = [0 section];
    r303 = [0 row];
    r304 = [(id)g_data_0x88bb88 stringWithFormat:@"%ld:%ld"];
    r305 = [self telegramRowInfo];
    r306 = [(id)r305 objectForKeyedSubscript:r304];
    r307 = [(id)r306 objectForKeyedSubscript:@"groupEnd"];
    r308 = [(id)r307 boolValue];

label_0x06ec90: ;

label_0x06ec94: ;
    r309 = [NSNumber numberWithDouble:d0];
    r310 = [NSDictionary dictionaryWithObjects:&local_0x3a8 forKeys:&local_0x390 count:3];
    r311 = DY_SDK_CALL(objc_setAssociatedObject, polishMessageCell, g_data_0x88b268, r310, 1);
    r312 = [self noteTelegramRowAtIndexPath:0 sender:((r153 == 0) ? @"__peer__" : r153) timestamp:3 groupStart:r308 groupEnd:1 normal:(r232 == 1) table:(v8[0] == -1)];
    r313 = [(id)r1 telegramMessageSpacing];
    r314 = [(id)r1 telegramAvatarAlign];
    if (r314 != 1) goto label_0x06ed78;
    if (((v8[0] == -1) & 1)) goto label_0x06ed98;
    goto label_0x06edb0;

label_0x06ed78: ;
    r315 = [(id)r1 telegramAvatarAlign];
    if (!((r315 == 2) & 1)) goto label_0x06edb0;

label_0x06ed98: ;
    r316 = [(id)r1 telegramGroupHeaderEnabled];
    if (!r316) goto label_0x06edb0;
    r317 = [(id)r1 telegramGroupSpacing];

label_0x06edb0: ;
    r318 = DY_SDK_CALL(CGRectIsEmpty);
    if (!r318) goto label_0x06edd0;
    r319 = hook_or_fn_0x070618(polishMessageCell);
    r320 = DY_SDK_CALL(CGRectIsEmpty, r319);
    if ((r320 & 1)) goto label_0x06eef4;
    r321 = [(id)r1 telegramBubbleMargin];
    if (!1) goto label_0x06ee08;
    r322 = DY_SDK_CALL(CGRectGetMaxX, r321);
    goto label_0x06ee10;

label_0x06ee08: ;
    r323 = DY_SDK_CALL(CGRectGetMinX);
    r324 = DY_SDK_CALL(CGRectGetMaxX, r323);
    r325 = DY_SDK_CALL(CGRectGetMinX, r324);
    r326 = [(id)r325 bounds];
    if ((d0 + -2) <= 0.5) goto label_0x06eef0;
    r327 = [UIView performWithoutAnimation:&local_0x118];
    goto label_0x06eef4;

label_0x06eef0: ;

label_0x06eef4: ;
    r328 = DY_SDK_CALL(objc_getAssociatedObject, polishMessageCell, g_data_0x88b220);
    if (!r328) goto label_0x06ef40;
    r329 = [(id)r328 superview];
    if (((r329 == polishMessageCell) & 1)) goto label_0x06ef68;
    r330 = [polishMessageCell addSubview:r328];
    goto label_0x06ef68;

label_0x06ef40: ;
    r331 = [[TKKSChatTelegramCellDecorView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r332 = [(r329 == polishMessageCell) addSubview:r331];
    r333 = DY_SDK_CALL(objc_setAssociatedObject, (r329 == polishMessageCell), g_data_0x88b220, r331, 1);
    r334 = [(id)r331 setHidden:0];
    r335 = hook_or_fn_0x0706e4(r334, 6, 0, 1);
    if (!r335) goto label_0x06efa4;
    r336 = hook_or_fn_0x070810(r335, 4, 0, 1);
    goto label_0x06efa8;

label_0x06efa8: ;
    if (((0 != 0) & 1)) goto label_0x06efd0;
    r337 = [self cachedPeerAvatarImage];

label_0x06efd0: ;
    r338 = [(0 + 1)[0xf60] safeObjectFrom:r17 selectors:@[@"fromUser"]];
    r339 = [(0 + 1)[0xf60] safeObjectFrom:r19 selectors:@[@"avatarThumb", @"avatarMedium", @"avatarURLModel", @"avatarURL"]];
    r340 = hook_or_fn_0x0708f8(r339, r19, @[@"avatarThumb", @"avatarMedium", @"avatarURLModel", @"avatarURL"]);
    if (!r340) goto label_0x06f030;
    goto label_0x06f068;

label_0x06f030: ;
    r341 = [(0 + 1)[0xf60] safeObjectFrom:r338 selectors:@[@"avatarThumb", @"avatarMedium", @"avatarURLModel", @"avatarURL"]];
    r342 = hook_or_fn_0x0708f8(r341, r338, @[@"avatarThumb", @"avatarMedium", @"avatarURLModel", @"avatarURL"]);
    r343 = [(id)r342 length];
    if (((r343 != 0) & 1)) goto label_0x06f0a0;
    r344 = [self cachedPeerAvatarURL];

label_0x06f0a0: ;
    *&local_0x330 = /* weak */ r336;
    r345 = [(id)r331 setOnTapAvatar:&local_0xf0];
    r346 = [self effectiveLightBackdrop];
    r347 = [(id)r331 configureWithFromMe:1 groupStart:v3 groupEnd:r308 timestamp:r337 avatarImage:r344 avatarURL:r346 bodyRect:(v8[0] == -1) cellWidth:0x7516e0 lightBackdrop:v10];
    r348 = [polishMessageCell bringSubviewToFront:r331];
    r349 = [self effectiveLightBackdrop];
    r350 = hook_or_fn_0x1f9f9c(polishMessageCell, 1, r349, 0);

label_0x06f17c: ;
    r351 = [(id)r1 telegramHideNativeTime];
    if (!(r351 & 1)) goto label_0x06f190;
    goto label_0x06f198;

label_0x06f190: ;
    r352 = hook_or_fn_0x1f988c();
    r353 = [self applyNativeTimePillHiddenIn:v2 container:v2 cellWidth:r352 hide:7 depth:v6];
    r354 = [self applyNativeTimeHeadersHidden];
    if (!1) goto label_0x06f1cc;
    r355 = hook_or_fn_0x070a9c(r354, 6, v2);
    if (!(r355 & 1)) goto label_0x06f1d8;
    goto label_0x06f204;

label_0x06f1cc: ;
    if ((0 & 1)) goto label_0x06f204;
    if (r42 == 2) goto label_0x06f204;
    r356 = [self effectiveLightBackdrop];
    r357 = [self styleBubblesAndTextIn:v2 isFromMe:1 isLight:r356 cellWidth:0 isMediaCell:0 bubbleTone:7 depth:r42];
    r358 = hook_or_fn_0x070bf4(&local_0x340, 1);
    if ((*stack_chk_guard) != r42) goto label_0x06f290;
    return;

label_0x06f260: ;
    goto label_0x06ec8c;
    goto label_0x06dcc0;

label_0x06f278: ;
    r359 = DY_SDK_CALL(dispatch_once, 0x88cfa8, __global_block_0x070fb0);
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

// [0x06fb80..0x06fc8c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
