// ============================================================================
//  DKNoteSegmentedOverflow.mm
//  Subsystem : DK / Features
//  Hierarchy : DKNoteSegmentedOverflow : NSObject
//  Layout    : Binary Class @ 0x889f30 | Instance Size: 64 bytes
//  Members   : 7 ivars, 7 properties, 17 methods, 38 helper/hook funcs
//  Pref Keys : DYInsInnerNotiGlass, DYInsInnerNotiGlassClear
//  Class Refs: AWEInnerNotificationContainerView, AWEInnerNotificationWindow, AWEInnerPushCommonView, DITopDropCustomizeVC, DKNoteNativeGlassItem, NSCharacterSet, NSNumber, UIButtonConfiguration (+6 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4f2a10..0x4f2cdc]
DYVal hook_or_fn_0x4f2a10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x0;
    DYVal v30;
    r1 = DYMsg(arg0, @selector(parts));
    r2 = DYMsg(r1, @selector(back));
    r3 = DYMsg(arg1, @selector(back));
    if (r2 == r3) goto label_0x4f2a88;
    r4 = DYMsg(r1, @selector(back));
    r5 = hook_or_fn_0x02cf4c(r4, &local_0x0, v30, arg3);

label_0x4f2a88: ;
    r6 = DYMsg(r1, @selector(search));
    r7 = DYMsg(arg1, @selector(search));
    if (r6 == r7) goto label_0x4f2ad0;
    r8 = DYMsg(r1, @selector(search));
    r9 = hook_or_fn_0x02cf4c(r8, &local_0x0);

label_0x4f2ad0: ;
    r10 = DYMsg(r1, @selector(avatar));
    r11 = DYMsg(arg1, @selector(avatar));
    if (r10 == r11) goto label_0x4f2b18;
    r12 = DYMsg(r1, @selector(avatar));
    r13 = hook_or_fn_0x02cf4c(r12, &local_0x0);

label_0x4f2b18: ;
    r14 = DYMsg(r1, @selector(name));
    r15 = DYMsg(arg1, @selector(name));
    if (r14 == r15) goto label_0x4f2b60;
    r16 = DYMsg(r1, @selector(name));
    r17 = hook_or_fn_0x02cf4c(r16, &local_0x0);

label_0x4f2b60: ;
    r18 = DYMsg(r1, @selector(title));
    r19 = DYMsg(arg1, @selector(title));
    if (r18 == r19) goto label_0x4f2ba8;
    r20 = DYMsg(r1, @selector(title));
    r21 = hook_or_fn_0x02cf4c(r20, &local_0x0);

label_0x4f2ba8: ;
    r22 = DYMsg(r1, @selector(follow));
    r23 = DYMsg(arg1, @selector(follow));
    if (r22 == r23) goto label_0x4f2c20;
    r24 = DYMsg(r1, @selector(follow));
    r25 = hook_or_fn_0x02cf4c(r24, &local_0x0);
    r26 = DYMsg(arg0, @selector(followBorderCleared));
    if (!r26) goto label_0x4f2c1c;
    r27 = DYMsg(arg0, @selector(setFollowBorderCleared:), 0);
    r28 = DYMsg(r24, @selector(relationItem));
    r29 = DYMsg(r24, @selector(setRelationItem:), r28);

label_0x4f2c20: ;
    r30 = DYMsg(r1, @selector(separator));
    r31 = DYMsg(arg1, @selector(separator));
    if (r30 == r31) goto label_0x4f2c78;
    r32 = DYMsg(r1, @selector(separator));
    r33 = hook_or_fn_0x02d0ac(r32);

label_0x4f2c78: ;
    r34 = DYMsg(r1, @selector(indicator));
    r35 = DYMsg(arg1, @selector(indicator));
    if (r34 == r35) goto label_0x4f2cc8;
    r36 = DYMsg(r1, @selector(indicator));
    r37 = hook_or_fn_0x02d0ac(r36);
    return arg0;

label_0x4f2c1c: ;
label_0x4f2cc8: ;
    return (DYVal)DYVal();
}

// [0x4f2cdc..0x4f2d48]
DYVal hook_or_fn_0x4f2cdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v30;
    if (!arg0) goto label_0x4f2d38;
    r1 = DYMsg(arg0, @selector(superview));
    r2 = hook_or_fn_0x02cef0(arg0, arg1, v30, arg3);
    r3 = DYMsg(r1, @selector(convertRect:toView:), arg1, arg3);
    goto label_0x4f2d3c;
    return r1;

label_0x4f2d38: ;
label_0x4f2d3c: ;
    return (DYVal)DYVal();
}

// [0x4f2d48..0x4f2ef8]
DYVal hook_or_fn_0x4f2d48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x40;
    DYVal v3;
    double d1 = 0.0;
    if (!arg0) goto label_0x4f2ed0;
    r1 = DYMsg(arg0, @selector(superview));
    if (!r1) goto label_0x4f2ed0;
    r2 = DYCallSDK(CGRectIsEmpty, r1, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x4f2ed0;
    r3 = hook_or_fn_0x02b334(arg0, arg1, arg2, arg3);
    r4 = DYCallSDK(CGRectIsNull, r3, arg1, arg2, arg3);
    if (!r4) goto label_0x4f2ddc;
    r5 = DYMsg(arg0, @selector(bounds));
    goto label_0x4f2de4;

label_0x4f2ddc: ;

label_0x4f2de4: ;
    r6 = DYMsg(arg0, @selector(superview));
    r7 = DYCallSDK(CGRectGetMidX, r6);
    r8 = DYCallSDK(CGRectGetMidY, r7);
    r9 = DYMsg(r6, @selector(convertPoint:fromView:), arg1, v3);
    r10 = hook_or_fn_0x02cef0(arg0, arg1);
    r11 = DYCallSDK(CGRectGetMinX, r10, arg1);
    r12 = DYCallSDK(CGRectGetMidX, r11, arg1);
    r13 = DYCallSDK(CGRectGetMinY, r12, arg1);
    r14 = DYCallSDK(CGRectGetMidY, r13, arg1);
    if (d1 <= 96) goto label_0x4f2eb8;
    goto label_0x4f2ec8;

label_0x4f2eb8: ;
    r15 = DYCallSDK(CGAffineTransformMakeTranslation);

label_0x4f2ec8: ;
    r16 = hook_or_fn_0x02cf4c(arg0, &local_0x40);
    return arg0;

label_0x4f2ed0: ;
    return (DYVal)DYVal();
}

// [0x4f2ef8..0x4f2f44] // Refs: DKNoteNativeGlassItem
DYVal hook_or_fn_0x4f2ef8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(objc_getClass("DKNoteNativeGlassItem"), @selector(new));
    r2 = DYMsg(r1, @selector(setSource:), arg0);
    r3 = DYMsg(r1, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    return r1;
}

// [0x4f2f44..0x4f3040]
DYVal hook_or_fn_0x4f2f44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0;
    DYVal v30;
    double d1 = 0.0;
    if (!arg0) goto label_0x4f3020;
    r1 = DYMsg(arg0, @selector(superview));
    if (!r1) goto label_0x4f3020;
    r2 = DYCallSDK(CGRectIsEmpty, r1, arg1, v30, arg3);
    if ((r2 & 1)) goto label_0x4f3020;
    r3 = DYCallSDK(CGRectGetMidX, r1, arg1, v30, arg3);
    r4 = DYCallSDK(CGRectGetMidY, r3, arg1, v30, arg3);
    r5 = DYMsg(arg0, @selector(superview));
    r6 = DYMsg(r5, @selector(convertPoint:fromView:), arg1, arg3);
    r7 = hook_or_fn_0x02cef0(arg0, arg1, arg1, arg3);
    r8 = DYCallSDK(CGRectGetMidX, r7, arg1, arg1, arg3);
    r9 = DYCallSDK(CGRectGetMidY, r8, arg1, arg1, arg3);
    if (d1 <= 96) goto label_0x4f3008;
    goto label_0x4f3018;

label_0x4f3008: ;
    r10 = DYCallSDK(CGAffineTransformMakeTranslation);
    r11 = hook_or_fn_0x02cf4c(arg0, &local_0x0);
    return v30;

label_0x4f3018: ;
label_0x4f3020: ;
    return (DYVal)DYVal();
}

// [0x4f3040..0x4f3084]
DYVal hook_or_fn_0x4f3040(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0) goto label_0x4f3080;
    r1 = DYMsg(arg0, @selector(bounds));
    r2 = DYMsg(arg0, @selector(sizeThatFits:), arg2);
    return arg0;
    return arg0;

label_0x4f3080: ;
    return (DYVal)DYVal();
}

// [0x4f3084..0x4f313c] // Refs: UILabel
DYVal hook_or_fn_0x4f3084(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v8;
    r1 = DYMsg(arg0, @selector(subviews));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x4f310c;

label_0x4f30b8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4f30c8;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r4 & 1)) goto label_0x4f30f8;
    r5 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r5);
    if ((r6 & 1)) goto label_0x4f3114;
    r7 = hook_or_fn_0x4f3084((*DYVal(v8))[0], r5);
    if (r7) goto label_0x4f311c;
    if ((0 + 1) < r2) goto label_0x4f30bc;
    r8 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x4f30b8;

label_0x4f310c: ;
    goto label_0x4f3120;
    goto label_0x4f3120;

label_0x4f311c: ;
    if (stack_chk_guard != v8) goto label_0x4f3138;
    return v0;

label_0x4f3138: ;

label_0x4f30bc: ;
label_0x4f30c8: ;
label_0x4f30f8: ;
label_0x4f3114: ;
label_0x4f3120: ;
    return (DYVal)DYVal();
}

// [0x4f313c..0x4f3184] // Refs: UIVisualEffectView
DYVal hook_or_fn_0x4f313c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(bounds));
    r2 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r3 = DYMsg(r2, @selector(setUserInteractionEnabled:), 0);
    r4 = DYMsg(arg0[0x20], @selector(insertSubview:atIndex:), r2, 0);
    r5 = DYMsg(arg0[0x28], @selector(setGlassContainer:), r2);
    return r2;
}

// [0x4f3184..0x4f3188]
DYVal hook_or_fn_0x4f3184(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0, @selector(setEffect:), arg2);
}

// [0x4f3188..0x4f3278]
DYVal hook_or_fn_0x4f3188(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x4f3244;

label_0x4f31c0: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4f31d0;
    r2 = DYCallSDK(objc_enumerationMutation, arg1);
    if ((*DYVal(v8))[0] == arg0) goto label_0x4f322c;
    r3 = DYMsg((*DYVal(v8))[0], @selector(frame));
    r4 = DYCallSDK(CGRectGetMidX, r3);
    r5 = DYMsg(arg0, @selector(frame));
    r6 = DYCallSDK(CGRectGetMidX, r5);
    r7 = DYMsg((*DYVal(v8))[0], @selector(frame));
    r8 = DYCallSDK(CGRectGetMidY, r7);
    r9 = DYMsg(arg0, @selector(frame));
    r10 = DYCallSDK(CGRectGetMidY, r9);
    if (d8 >= d9) goto label_0x4f322c;
    if ((0 + 1) < r1) goto label_0x4f31c4;
    r11 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r11) goto label_0x4f31c0;
    goto label_0x4f3248;

label_0x4f3244: ;
    if (stack_chk_guard != v8) goto label_0x4f3274;
    return 0;

label_0x4f3274: ;

label_0x4f31c4: ;
label_0x4f31d0: ;
label_0x4f322c: ;
label_0x4f3248: ;
    return (DYVal)DYVal();
}

// [0x4f3278..0x4f3390]
DYVal hook_or_fn_0x4f3278(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg2) goto label_0x4f330c;
    r1 = hook_or_fn_0x4efe54(arg0, arg1, arg2, v30);
    r2 = DYMsg(r1, @selector(subviews));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x4f3304;

label_0x4f32d0: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4f32e0;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], g_data_0x891928);
    if ((r5 & 1)) goto label_0x4f3314;
    if ((0 + 1) < r3) goto label_0x4f32d4;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x4f32d0;

label_0x4f3304: ;
    goto label_0x4f3318;

label_0x4f330c: ;
    goto label_0x4f331c;

label_0x4f331c: ;
    r7 = DYMsg(arg1, @selector(listHeader));
    if (0 == r7) goto label_0x4f3364;
    r8 = DYMsg(arg1, @selector(listHeader));
    r9 = hook_or_fn_0x02d0ac(r8);
    r10 = DYMsg(arg1, @selector(setListHeader:), 0);

label_0x4f3364: ;
    r11 = hook_or_fn_0x02d0ac(0);
    if (stack_chk_guard != v8) goto label_0x4f338c;
    return arg0;

label_0x4f338c: ;

label_0x4f32d4: ;
label_0x4f32e0: ;
label_0x4f3314: ;
label_0x4f3318: ;
    return (DYVal)DYVal();
}

// [0x4f3390..0x4f33ec] // GlobalBlock struct @ 0x751690
DYVal __global_block_invoke_0x4f3390(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(arg1, @selector(frame));
    r2 = DYCallSDK(CGRectGetMidX, r1, arg1, arg2, arg3);
    r3 = DYMsg(arg2, @selector(frame));
    r4 = DYCallSDK(CGRectGetMidX, arg2, arg1, arg2, arg3);
    return ((d8 <= d0) ? (d8 > d0) : 0);
}

// [0x4f33ec..0x4f34ec] // Refs: NSNumber
DYVal hook_or_fn_0x4f33ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x38, local_0x8;
    DYVal v30;
    if (!arg0) goto label_0x4f34e0;
    r1 = hook_or_fn_0x4efcdc(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x4f34e0;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd4b, arg2, arg3);
    r3 = DYMsg(r2, @selector(unsignedLongLongValue));
    r4 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLongLong:), (r3 + 1));
    r5 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd4b, r4, 1);
    *&local_0x38 = /* weak */ arg0;

label_0x4f3490: ;
    if (0 == 24) goto label_0x4f34d8;
    r6 = DYCallSDK(dispatch_time, 0);
    r7 = DYCallSDK(dispatch_after, r6, dispatch_main_q, &local_0x8);
    goto label_0x4f3490;
    return arg0;

label_0x4f34d8: ;
label_0x4f34e0: ;
    return (DYVal)DYVal();
}

// [0x4f34ec..0x4f355c]
DYVal hook_or_fn_0x4f34ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!*(arg0 + 0x20)) goto label_0x4f3550;
    r1 = DYMsg(*(arg0 + 0x20), @selector(window));
    if (!r1) goto label_0x4f3550;
    r2 = DYCallSDK(objc_getAssociatedObject, *(arg0 + 0x20), 0x88bd4b, arg2, arg3);
    r3 = DYMsg(r2, @selector(unsignedLongLongValue));
    if (r3 != arg0[0x28]) goto label_0x4f354c;
    r4 = hook_or_fn_0x4f0c80(*(arg0 + 0x20), 0x88bd4b, arg2, arg3);

label_0x4f3550: ;
    return *(arg0 + 0x20);

label_0x4f354c: ;
    return (DYVal)DYVal();
}

// [0x4f3770..0x4f3ac4] // Refs: DITopDropCustomizeVC, DKNoteSegmentedOverflow
DYVal hook_or_fn_0x4f3770(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v2, v29, v30, v8;
    if (!arg1) goto label_0x4f37ac;
    r1 = hook_or_fn_0x4efe54(arg0, arg1, v30, arg3);
    goto label_0x4f37b0;

label_0x4f37ac: ;

label_0x4f37b0: ;
    r2 = DYMsg(0, @selector(delegate));
    r3 = DYCallSDK(objc_opt_respondsToSelector, r2, @selector(tabSelectedScrollView));
    if (!(r3 & 1)) goto label_0x4f3840;
    r4 = DYMsg(0, @selector(subviews));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xf0), 16);
    if (!r5) goto label_0x4f3838;

label_0x4f3800: ;
    if ((*DYVal(v8)) == @selector(showingFollowedFeedback)) goto label_0x4f3810;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], g_data_0x8919b0);
    if ((r7 & 1)) goto label_0x4f3848;
    if ((0 + 1) < r5) goto label_0x4f3804;
    r8 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xf0), 16);
    if (r8) goto label_0x4f3800;

label_0x4f3838: ;
    goto label_0x4f384c;

label_0x4f3840: ;
    goto label_0x4f3850;

label_0x4f3850: ;
    r9 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf71);
    if (!r9) goto label_0x4f38d0;
    if (!0) goto label_0x4f38b4;
    r10 = DYMsg(r9, @selector(pager));
    if (r10 == 0) goto label_0x4f3894;
    goto label_0x4f38b4;

label_0x4f3894: ;
    r11 = DYMsg(r9, @selector(holder));
    if (r11 == r2) goto label_0x4f3a7c;

label_0x4f38b4: ;
    (*DYVal(0x8919a0)) = /* weak */ 0;
    r12 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf71, 0, 1);

label_0x4f38d0: ;
    if (!0) goto label_0x4f3a9c;
    if (!(*DYVal(0x8919a0))) goto label_0x4f38e8;
    r13 = hook_or_fn_0x4f3770((*DYVal(0x8919a0)), 0);

label_0x4f38e8: ;
    r14 = DYMsg(objc_getClass("DKNoteSegmentedOverflow"), @selector(new));
    r15 = DYMsg(r14, @selector(setHolder:), r2);
    r16 = DYMsg(r14, @selector(setPager:), 0);
    r17 = DYMsg(0, @selector(clipsToBounds));
    r18 = DYMsg(r14, @selector(setClipsToBounds:), r17);
    r19 = DYMsg(0, @selector(layer));
    r20 = DYMsg(r19, @selector(zPosition));
    r21 = DYMsg(r14, @selector(setOriginalZ:), r17);
    r22 = DYMsg(0, @selector(subviews));
    r23 = DYMsg(r22, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r23) goto label_0x4f39c4;

label_0x4f3960: ;
    if ((*DYVal(v8)) == objc_getClass("DITopDropCustomizeVC")) goto label_0x4f3970;
    r24 = DYCallSDK(objc_enumerationMutation, r22);
    if ((*DYVal(v8))[0] == 0) goto label_0x4f399c;
    r25 = DYMsg((*DYVal(v8))[0], @selector(layer));
    r26 = DYMsg(r25, @selector(zPosition));
    if ((0 + 1) < r23) goto label_0x4f3964;
    r27 = DYMsg(r22, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r27) goto label_0x4f3960;
    goto label_0x4f39c8;

label_0x4f39c4: ;
    r28 = DYMsg(r14, @selector(originalZ));
    r29 = DYMsg(r14, @selector(setAppliedZ:), v2);
    r30 = DYMsg(0, @selector(setClipsToBounds:), 0);
    r31 = DYMsg(r14, @selector(appliedZ));
    r32 = DYMsg(0, @selector(layer));
    r33 = DYMsg(r32, @selector(setZPosition:), 0);
    r34 = DYCallSDK(objc_opt_respondsToSelector, r2, @selector(headerView), 0);
    if (!(r34 & 1)) goto label_0x4f3a60;
    r35 = DYMsg(r2, @selector(headerView));
    r36 = DYMsg(r14, @selector(setHeader:), r35);
    r37 = DYMsg(r14, @selector(header));
    r38 = hook_or_fn_0x02d0ac(r37, @selector(headerView), r35);

label_0x4f3a60: ;
    r39 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf71, r14, 1);
    (*DYVal(0x8919a0)) = /* weak */ arg0;

label_0x4f3a7c: ;
    r40 = DYMsg(r2, @selector(tabSelectedScrollView));
    r41 = DYMsg(r14, @selector(selectList:), r40);
    if (stack_chk_guard != v8) goto label_0x4f3ac0;
    return arg0;

label_0x4f3ac0: ;

label_0x4f3804: ;
label_0x4f3810: ;
label_0x4f3848: ;
label_0x4f384c: ;
label_0x4f3964: ;
label_0x4f3970: ;
label_0x4f399c: ;
label_0x4f39c8: ;
label_0x4f3a9c: ;
    return (DYVal)DYVal();
}

// [0x4f3ac4..0x4f3b70]
DYVal hook_or_fn_0x4f3ac4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v30;
    r1 = (g_data_0x8919c0)(arg0, arg1, v30, arg3);
    if (arg0 != g_data_0x8919a8) goto label_0x4f3b60;
    if (arg0 != (*DYVal(0x891998))) goto label_0x4f3b60;
    if (!(*DYVal(0x8919a0))) goto label_0x4f3b5c;
    r2 = DYMsg((*DYVal(0x8919a0)), @selector(bounds));
    r3 = DYMsg(arg0, @selector(convertRect:fromView:), (*DYVal(0x8919a0)), arg3);
    r4 = DYMsg(arg0, @selector(bounds));
    r5 = DYCallSDK(CGRectGetMinY, r4, arg1, (*DYVal(0x8919a0)), arg3);
    r6 = DYCallSDK(CGRectGetMinY, r5, arg1, (*DYVal(0x8919a0)), arg3);
    return (*DYVal(0x8919a0));

label_0x4f3b5c: ;
label_0x4f3b60: ;
    return (DYVal)DYVal();
}

// [0x4f3b70..0x4f3c14]
DYVal hook_or_fn_0x4f3b70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = (g_data_0x8919d0)(arg0, arg1, arg2, arg3);
    if (!(*DYVal(0x8919a0))) goto label_0x4f3c08;
    r2 = DYCallSDK(objc_getAssociatedObject, (*DYVal(0x8919a0)), 0x88bf71, arg2, arg3);
    r3 = DYMsg(r2, @selector(holder));
    if (r3 != arg0) goto label_0x4f3c04;
    r4 = DYMsg(r2, @selector(holder));
    r5 = DYMsg(r4, @selector(tabSelectedScrollView));
    r6 = DYMsg(r2, @selector(selectList:), r5);

label_0x4f3c08: ;
    return (*DYVal(0x8919a0));

label_0x4f3c04: ;
    return (DYVal)DYVal();
}

// [0x4f3db8..0x4f3df4]
DYVal hook_or_fn_0x4f3db8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x891a08)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x4f3dec;
    return hook_or_fn_0x4f55f4(arg0, 26, 0, 0);

label_0x4f3dec: ;
    return v0;
}

// [0x4f3df4..0x4f3e30]
DYVal hook_or_fn_0x4f3df4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x891a10)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x4f3e28;
    return hook_or_fn_0x4f55f4(arg0, 26, 0, 0);

label_0x4f3e28: ;
    return v0;
}

// [0x4f3e30..0x4f3e7c]
DYVal hook_or_fn_0x4f3e30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x891a18)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x4f3e6c;
    return r2;

label_0x4f3e6c: ;
    return hook_or_fn_0x4f58f4(arg0);
}

// [0x4f3e7c..0x4f3f48] // Refs: AWEInnerNotificationContainerView
DYVal hook_or_fn_0x4f3e7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = (g_data_0x891a28)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x4f3f34;
    r3 = hook_or_fn_0x4f45bc(arg0, 26, 0, 0);
    if (!arg0) goto label_0x4f3f30;

label_0x4f3edc: ;
    if (g_data_0x891a70) goto label_0x4f3ef4;
    g_data_0x891a70 = DYCallSDK(objc_getClass, "AWEInnerNotificationContainerView");
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(objc_getClass, "AWEInnerNotificationContainerView"));
    if ((r4 & 1)) goto label_0x4f3f28;
    r5 = DYMsg(arg0, @selector(superview));
    if (!r5) goto label_0x4f3f30;
    goto label_0x4f3edc;

label_0x4f3f28: ;
    r6 = hook_or_fn_0x4f55f4(r5);
    return arg2;

label_0x4f3ef4: ;
label_0x4f3f30: ;
label_0x4f3f34: ;
    return (DYVal)DYVal();
}

// [0x4f3f48..0x4f3f84]
DYVal hook_or_fn_0x4f3f48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x891a30)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x4f3f7c;
    return hook_or_fn_0x4f45bc(arg0, 26, 0, 0);

label_0x4f3f7c: ;
    return v0;
}

// [0x4f3f84..0x4f3fec]
DYVal hook_or_fn_0x4f3f84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    return (g_data_0x891a40)(arg0, arg1, arg2, arg3);
    r1 = hook_or_fn_0x4f4178(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4f3fd8;
    r2 = hook_or_fn_0x4f41a0(arg2, arg1, arg2, arg3);
    if (!r2) goto label_0x4f3fd8;
    r3 = hook_or_fn_0x4f44c4(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x4f3fd8;
    r4 = hook_or_fn_0x4f4540(arg0, arg1, arg2, arg3);

label_0x4f3fd8: ;
    r5 = hook_or_fn_0x4f42cc(arg0);
    return arg2;
}

// [0x4f3fec..0x4f4070]
DYVal hook_or_fn_0x4f3fec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    return (g_data_0x891a48)(arg0, arg1, arg2, arg3);
    r1 = hook_or_fn_0x4f4178(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4f405c;
    r2 = DYMsg(arg2, @selector(string));
    r3 = hook_or_fn_0x4f41a0(r2, arg1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x4f4058;
    r4 = hook_or_fn_0x4f44c4(arg0, arg1, arg2, arg3);
    if (!r4) goto label_0x4f405c;
    r5 = hook_or_fn_0x4f4540(arg0, arg1, arg2, arg3);
    goto label_0x4f405c;

label_0x4f405c: ;
    r6 = hook_or_fn_0x4f42cc(arg0);
    return arg2;

label_0x4f4058: ;
    return (DYVal)DYVal();
}

// [0x4f4070..0x4f409c]
DYVal hook_or_fn_0x4f4070(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891a50)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4f42cc(arg0, arg1, arg2, arg3);
}

// [0x4f409c..0x4f4178]
DYVal hook_or_fn_0x4f409c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if ((arg2 & 1)) goto label_0x4f4160;
    r1 = hook_or_fn_0x4f4178(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4f4160;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf80, arg2, arg3);
    if (!r2) goto label_0x4f4160;
    r3 = DYMsg(arg0, @selector(text));
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x4f410c;
    r5 = DYMsg(arg0, @selector(text));
    goto label_0x4f4130;

label_0x4f410c: ;
    r6 = DYMsg(arg0, @selector(attributedText));
    r7 = DYMsg(r6, @selector(string));
    r8 = hook_or_fn_0x4f41a0(r7);
    if (!(r8 & 1)) goto label_0x4f415c;
    return (g_data_0x891a58)(arg0, arg1, 1);
    return r7;

label_0x4f4160: ;
    return (g_data_0x891a58)(arg0, arg1, arg2, g_data_0x891a58);

label_0x4f4130: ;
label_0x4f415c: ;
    return (DYVal)DYVal();
}

// [0x4f4178..0x4f41a0] // Keys: DYInsInnerNotiGlass
DYVal hook_or_fn_0x4f4178(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x02b0e4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4f4198;
    return DKPrefBool(@"DYInsInnerNotiGlass", arg1, arg2, arg3);

label_0x4f4198: ;
    return v0;
}

// [0x4f41a0..0x4f4290] // Refs: NSCharacterSet
DYVal hook_or_fn_0x4f41a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(arg0, @selector(length));
    r2 = DYMsg(@"私信了你", @selector(length));
    if (r1 >= r2) goto label_0x4f41d4;
    goto label_0x4f4268;

label_0x4f41d4: ;
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(arg0, @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = DYMsg(r4, @selector(hasPrefix:), @"私信了你");
    if (!r5) goto label_0x4f4260;
    r6 = DYMsg(@"私信了你", @selector(length));
    r7 = DYMsg(r4, @selector(substringFromIndex:), r6);
    if (g_data_0x891a68 != -1) goto label_0x4f4278;

label_0x4f4234: ;
    r8 = DYMsg(r7, @selector(stringByTrimmingCharactersInSet:), g_data_0x891a60);
    r9 = DYMsg(r8, @selector(length));
    goto label_0x4f4264;

label_0x4f4260: ;
    return 0;

label_0x4f4278: ;
    r10 = DYCallSDK(dispatch_once, 0x891a68, __global_block_0x4f4290);
    goto label_0x4f4234;

label_0x4f4264: ;
label_0x4f4268: ;
    return (DYVal)DYVal();
}

// [0x4f4290..0x4f42cc] // GlobalBlock struct @ 0x751870 | Refs: NSCharacterSet
DYVal __global_block_invoke_0x4f4290(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @":： ");
    g_data_0x891a60 = r1;
    return g_data_0x891a60;
}

// [0x4f42cc..0x4f4404] // Refs: AWEInnerNotificationContainerView, AWEInnerNotificationWindow, UIControl
DYVal hook_or_fn_0x4f42cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    if ((g_data_0x88bf84 & 1)) goto label_0x4f43f8;
    r1 = DYMsg(arg0, @selector(window));
    if (g_data_0x891a78) goto label_0x4f4324;
    g_data_0x891a78 = DYCallSDK(objc_getClass, "AWEInnerNotificationWindow");
    r2 = DYCallSDK(objc_opt_isKindOfClass, r1, DYCallSDK(objc_getClass, "AWEInnerNotificationWindow"), arg2, arg3);
    if ((r2 & 1)) goto label_0x4f4340;
    r3 = DYMsg(g_data_0x8919e0, @selector(count));
    if (!r3) goto label_0x4f43bc;

label_0x4f4344: ;
    r4 = hook_or_fn_0x4f4178();
    if (!r4) goto label_0x4f43f8;
    if (!arg0) goto label_0x4f43f4;

label_0x4f4368: ;
    r5 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, arg0, r5);
    if ((r6 & 1)) goto label_0x4f43f4;
    if (g_data_0x891a70) goto label_0x4f438c;
    g_data_0x891a70 = DYCallSDK(objc_getClass, "AWEInnerNotificationContainerView");
    r7 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(objc_getClass, "AWEInnerNotificationContainerView"));
    if ((r7 & 1)) goto label_0x4f43d0;
    r8 = DYMsg(arg0, @selector(superview));
    if (!r8) goto label_0x4f43f4;
    goto label_0x4f4368;
    r9 = DYMsg(g_data_0x8919e8, @selector(count));
    if (r9) goto label_0x4f4344;
    goto label_0x4f43f8;

label_0x4f43d0: ;
    g_data_0x88bf84 = 1;
    r10 = hook_or_fn_0x4f4404();
    r11 = hook_or_fn_0x4f442c(arg0);
    r12 = hook_or_fn_0x02c8b0(arg0, r10, r11);
    g_data_0x88bf84 = 0;

label_0x4f43f8: ;
    return arg0;

label_0x4f4324: ;
label_0x4f4340: ;
label_0x4f438c: ;
label_0x4f43bc: ;
label_0x4f43f4: ;
    return (DYVal)DYVal();
}

// [0x4f4404..0x4f442c] // Keys: DYInsInnerNotiGlassClear
DYVal hook_or_fn_0x4f4404(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x02b0e4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4f4424;
    return DKPrefBool(@"DYInsInnerNotiGlassClear", arg1, arg2, arg3);

label_0x4f4424: ;
    return v0;
}

// [0x4f442c..0x4f44c4]
DYVal hook_or_fn_0x4f442c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg0, @selector(window));
    r2 = DYMsg(r1, @selector(windowScene));
    r3 = DYMsg(r2, @selector(traitCollection));
    r4 = DYMsg(r3, @selector(userInterfaceStyle));
    if (((r4 == 0) ? DYVal(g_data_0x8919f8 ) : DYVal(r4))) goto label_0x4f44ac;
    r5 = DYMsg(arg0, @selector(traitCollection));
    r6 = DYMsg(r5, @selector(userInterfaceStyle));

label_0x4f44ac: ;
    return ((r6 > 1) ? r6 : (0 + 1));
}

// [0x4f44c4..0x4f4540] // Refs: AWEInnerPushCommonView
DYVal hook_or_fn_0x4f44c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0) goto label_0x4f4530;

label_0x4f44e8: ;
    if (g_data_0x88bd50) goto label_0x4f44fc;
    g_data_0x88bd50 = DYCallSDK(objc_getClass, "AWEInnerPushCommonView");
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(objc_getClass, "AWEInnerPushCommonView"));
    if ((r1 & 1)) goto label_0x4f452c;
    r2 = DYMsg(arg0, @selector(superview));
    if (!r2) goto label_0x4f4530;
    goto label_0x4f44e8;
    return r2;

label_0x4f44fc: ;
label_0x4f452c: ;
label_0x4f4530: ;
    return (DYVal)DYVal();
}

// [0x4f4540..0x4f45bc] // Refs: NSNumber
DYVal hook_or_fn_0x4f4540(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0) goto label_0x4f45b0;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf80, arg2, arg3);
    if (r1) goto label_0x4f4598;
    r2 = DYMsg(arg0, @selector(isHidden));
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r2);
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf80, r3, 1);
    r5 = DYMsg(arg0, @selector(isHidden));
    if ((r5 & 1)) goto label_0x4f45a4;
    r6 = DYMsg(arg0, @selector(setHidden:), 1);

label_0x4f45a4: ;
    g_data_0x88bf82 = 1;

label_0x4f45b0: ;
    return arg0;

label_0x4f4598: ;
    return (DYVal)DYVal();
}

// [0x4f45bc..0x4f4be8] // Refs: NSNumber, UIButtonConfiguration, UIColor, UICornerConfiguration
DYVal hook_or_fn_0x4f45bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87;
    DYVal v0, v30;
    double d0 = 0.0;
    if (!arg0) goto label_0x4f4bdc;
    r1 = hook_or_fn_0x4f4178(arg0, v30, arg2, arg3);
    if ((r1 & 1)) goto label_0x4f45ec;
    if (!g_data_0x88bf82) goto label_0x4f4bdc;

label_0x4f45ec: ;
    if (!(v0 & 1)) goto label_0x4f463c;
    r2 = DYMsg(g_data_0x8919e8, @selector(addObject:), arg0);
    r3 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(middleContentTextStackView), arg0);
    if (!(r3 & 1)) goto label_0x4f4648;
    r4 = DYMsg(arg0, @selector(middleContentTextStackView));
    if (!r4) goto label_0x4f4654;
    r5 = DYMsg(arg0, @selector(middleContentTextStackView));
    goto label_0x4f465c;

label_0x4f463c: ;
    r6 = hook_or_fn_0x4f4be8(arg0);
    goto label_0x4f4bdc;
    goto label_0x4f4660;

label_0x4f4660: ;
    r7 = hook_or_fn_0x4f4ce4(arg0, 0, __global_block_0x4f54e8);
    r8 = hook_or_fn_0x4f4404(arg0, 0, __global_block_0x4f54e8);
    r9 = hook_or_fn_0x4f442c(arg0, 0, __global_block_0x4f54e8);
    r10 = hook_or_fn_0x02c8b0(arg0, r8, r9);
    r11 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(rightActionButton), r9);
    if (!(r11 & 1)) goto label_0x4f4a2c;
    r12 = DYMsg(arg0, @selector(rightActionButton));
    if (!r12) goto label_0x4f4a24;
    r13 = DYMsg(r12, @selector(isHidden));
    if ((r13 & 1)) goto label_0x4f46d8;
    r14 = DYMsg(r12, @selector(alpha));
    if (d0 <= 0.01) goto label_0x4f46e4;

label_0x4f46d8: ;
    r15 = hook_or_fn_0x4f4d9c(r12);
    goto label_0x4f4a24;
    r16 = hook_or_fn_0x4f4ed0(r12);
    if ((r16 & 1)) goto label_0x4f4868;
    r17 = DYMsg(r12, @selector(configuration));
    if (!r17) goto label_0x4f4754;
    r18 = DYCallSDK(objc_getAssociatedObject, r12, 0x88bf77);
    if (r18) goto label_0x4f4754;
    r19 = DYMsg(r12, @selector(configuration));
    r20 = DYCallSDK(objc_setAssociatedObject, r12, 0x88bf77, r19, 1);

label_0x4f4754: ;
    r21 = DYMsg(r12, @selector(backgroundColor));
    if (!r21) goto label_0x4f4790;
    r22 = DYMsg(r12, @selector(backgroundColor));
    r23 = DYCallSDK(objc_setAssociatedObject, r12, 0x88bf78, r22, 1);

label_0x4f4790: ;
    r24 = DYMsg(r12, @selector(currentAttributedTitle));
    r25 = DYMsg(r24, @selector(length));
    if (!r25) goto label_0x4f47b8;
    r26 = DYCallSDK(objc_setAssociatedObject, r12, 0x88bf79, r24, 3);

label_0x4f47b8: ;
    r27 = DYMsg(r12, @selector(currentTitle));
    r28 = DYMsg(r27, @selector(length));
    if (!r28) goto label_0x4f47e4;
    r29 = DYMsg(r12, @selector(currentTitle));
    goto label_0x4f47f4;

label_0x4f47e4: ;
    r30 = DYMsg(r24, @selector(string));
    r31 = DYMsg(r30, @selector(length));
    if (!r31) goto label_0x4f4810;
    r32 = DYCallSDK(objc_setAssociatedObject, r12, 0x88bf7a, r30, 3);
    r33 = DYMsg(r24, @selector(length));
    if (!r33) goto label_0x4f4834;
    r34 = DYMsg(r24, @selector(attribute:atIndex:effectiveRange:), DYVal(NSForegroundColorAttributeName), 0, 0);
    if (r34) goto label_0x4f4848;
    r35 = DYMsg(r12, @selector(titleColorForState:), 0);
    if (!r35) goto label_0x4f4860;

label_0x4f4848: ;
    r36 = DYCallSDK(objc_setAssociatedObject, r12, 0x88bf76, v0, 1);
    r37 = DYCallSDK(objc_getAssociatedObject, r12, 0x88bf78, v0, 1);
    if (!r37) goto label_0x4f48a4;
    r38 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r39 = DYMsg(r12, @selector(setBackgroundColor:), r38);

label_0x4f48a4: ;
    r40 = hook_or_fn_0x4f4404();
    r41 = DYCallSDK(objc_getAssociatedObject, r12, 0x88bf7b);
    r42 = hook_or_fn_0x4f4ed0(r12, 0x88bf7b);
    if (!r42) goto label_0x4f48dc;
    r43 = DYMsg(r41, @selector(boolValue));
    if (r40 == r43) goto label_0x4f4a20;

label_0x4f48dc: ;
    if (!r40) goto label_0x4f490c;
    r44 = DYCallSDK(objc_opt_respondsToSelector, UIButtonConfiguration, @selector(clearGlassButtonConfiguration));
    if (!(r44 & 1)) goto label_0x4f490c;
    r45 = DYMsg(objc_getClass("UIButtonConfiguration"), @selector(clearGlassButtonConfiguration));
    goto label_0x4f4930;

label_0x4f490c: ;
    r46 = DYCallSDK(objc_opt_respondsToSelector, UIButtonConfiguration, @selector(glassButtonConfiguration));
    if (!(r46 & 1)) goto label_0x4f4a20;
    r47 = DYMsg(objc_getClass("UIButtonConfiguration"), @selector(glassButtonConfiguration));

label_0x4f4930: ;
    if (!v0) goto label_0x4f4a20;
    r48 = DYMsg(v0, @selector(setCornerStyle:), 4);
    r49 = DYCallSDK(objc_getAssociatedObject, r12, 0x88bf79, 4);
    r50 = DYCallSDK(objc_getAssociatedObject, r12, 0x88bf7a, 4);
    r51 = DYCallSDK(objc_getAssociatedObject, r12, 0x88bf76, 4);
    r52 = DYMsg(r49, @selector(length));
    if (!r52) goto label_0x4f49ac;
    r53 = DYMsg(v0, @selector(setAttributedTitle:), r49);
    goto label_0x4f49bc;
    r54 = DYMsg(r50, @selector(length));
    if (!r54) goto label_0x4f49bc;
    r55 = DYMsg(v0, @selector(setTitle:), r50);

label_0x4f49bc: ;
    if (!r51) goto label_0x4f49c8;
    r56 = DYMsg(v0, @selector(setBaseForegroundColor:), r51);
    r57 = DYMsg(r12, @selector(setConfiguration:), v0);
    r58 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r40);
    r59 = DYCallSDK(objc_setAssociatedObject, r12, 0x88bf7b, r58, 1);
    g_data_0x88bf82 = 1;

label_0x4f4a2c: ;
    r60 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(leftExtraIconBackgroundView));
    if (!(r60 & 1)) goto label_0x4f4bdc;
    r61 = DYMsg(arg0, @selector(leftExtraIconBackgroundView));
    if (!r61) goto label_0x4f4bd4;
    r62 = DYMsg(r61, @selector(isHidden));
    if ((r62 & 1)) goto label_0x4f4a6c;
    r63 = DYMsg(r61, @selector(alpha));
    if (d0 <= 0.01) goto label_0x4f4a78;

label_0x4f4a6c: ;
    r64 = hook_or_fn_0x4f4f34(r61);
    goto label_0x4f4bd4;

label_0x4f4a78: ;
    r65 = DYMsg(r61, @selector(backgroundColor));
    r66 = hook_or_fn_0x4f4fb8(r65);
    r67 = DYCallSDK(objc_getAssociatedObject, r61, 0x88bf7d);
    if (!r66) goto label_0x4f4ae0;
    if (r67) goto label_0x4f4ac4;
    r68 = DYCallSDK(objc_setAssociatedObject, r61, 0x88bf7d, r65, 1);

label_0x4f4ac4: ;
    r69 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r70 = DYMsg(r61, @selector(setBackgroundColor:), r69);
    goto label_0x4f4ae4;

label_0x4f4ae0: ;
    if (!r69) goto label_0x4f4bd0;

label_0x4f4ae4: ;
    r71 = DYCallSDK(objc_getAssociatedObject, r61, 0x88bf7c);
    if (r71) goto label_0x4f4b54;
    r72 = hook_or_fn_0x4f4fe8(r71, 0x88bf7c);
    r73 = DYMsg(objc_getClass("UICornerConfiguration"), @selector(capsuleConfiguration));
    r74 = DYMsg(r72, @selector(setCornerConfiguration:), r73);
    r75 = DYMsg(r72, @selector(setFlexSourceView:), r61);
    r76 = DYCallSDK(objc_setAssociatedObject, r61, 0x88bf7c, r72, 1);
    r77 = DYMsg(g_data_0x8919d8, @selector(addObject:), r72);
    g_data_0x88bf82 = 1;
    r78 = hook_or_fn_0x4f501c(r61, 0x88bf7c, r72, 1);
    r79 = DYCallSDK(objc_opt_respondsToSelector, r61, @selector(setCornerConfiguration:), r72, 1);
    if (!(r79 & 1)) goto label_0x4f4b8c;
    r80 = DYMsg(objc_getClass("UICornerConfiguration"), @selector(capsuleConfiguration));
    r81 = DYMsg(r61, @selector(setCornerConfiguration:), r80);
    r82 = DYMsg(r61, @selector(bounds));
    r83 = DYCallSDK(CGRectGetHeight, r82, @selector(setCornerConfiguration:), r80, 1);
    if (d0 < 1) goto label_0x4f4bb8;
    r84 = DYMsg(r61, @selector(layer));
    r85 = DYMsg(r84, @selector(setCornerRadius:), d0);
    r86 = hook_or_fn_0x4f50d4(r72, r61, r80, 1);
    r87 = hook_or_fn_0x4f51a8(r72, r61, r80, 1);

label_0x4f4bdc: ;
    return arg0;

label_0x4f4648: ;
label_0x4f4654: ;
label_0x4f465c: ;
label_0x4f46e4: ;
label_0x4f47f4: ;
label_0x4f4810: ;
label_0x4f4834: ;
label_0x4f4860: ;
label_0x4f4868: ;
label_0x4f49ac: ;
label_0x4f49c8: ;
label_0x4f4a20: ;
label_0x4f4a24: ;
label_0x4f4b54: ;
label_0x4f4b8c: ;
label_0x4f4bb8: ;
label_0x4f4bd0: ;
label_0x4f4bd4: ;
    return (DYVal)DYVal();
}

// [0x4f4be8..0x4f4ce4]
DYVal hook_or_fn_0x4f4be8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(rightActionButton), arg2, arg3);
    if (!(r1 & 1)) goto label_0x4f4c28;
    r2 = DYMsg(arg0, @selector(rightActionButton));
    r3 = hook_or_fn_0x4f4d9c(r2, @selector(rightActionButton), arg2, arg3);

label_0x4f4c28: ;
    r4 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(leftExtraIconBackgroundView));
    if (!(r4 & 1)) goto label_0x4f4c54;
    r5 = DYMsg(arg0, @selector(leftExtraIconBackgroundView));
    r6 = hook_or_fn_0x4f4f34(r5, @selector(leftExtraIconBackgroundView));
    r7 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(middleContentTextStackView));
    if (!(r7 & 1)) goto label_0x4f4c98;
    r8 = DYMsg(arg0, @selector(middleContentTextStackView));
    if (!r8) goto label_0x4f4ca4;
    r9 = DYMsg(arg0, @selector(middleContentTextStackView));
    goto label_0x4f4cac;
    goto label_0x4f4cb0;

label_0x4f4cb0: ;
    r10 = hook_or_fn_0x4f4ce4(arg0, 0, __global_block_0x4f55ac);
    r11 = hook_or_fn_0x02cba4(arg0, 0, __global_block_0x4f55ac);
    r12 = DYMsg(g_data_0x8919e8, @selector(removeObject:), arg0);
    return arg0;

label_0x4f4c54: ;
label_0x4f4c98: ;
label_0x4f4ca4: ;
label_0x4f4cac: ;
    return (DYVal)DYVal();
}

// [0x4f4ce4..0x4f4d9c] // Refs: UILabel
DYVal hook_or_fn_0x4f4ce4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x4f4d80;
    if (arg1 > 8) goto label_0x4f4d80;
    if (!arg2) goto label_0x4f4d80;
    r1 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x4f4d2c;
    return (arg2[0x10])(arg2, arg0, arg2, v30);
    r3 = DYMsg(arg0, @selector(subviews));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x4f4d7c;

label_0x4f4d48: ;
    if ((*DYVal(v8)) == (*arg2[0x10])) goto label_0x4f4d58;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = hook_or_fn_0x4f4ce4((*DYVal(v8))[0], (arg1 + 1), arg2);
    if ((0 + 1) < r4) goto label_0x4f4d4c;
    r7 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x4f4d48;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4f4d98;
    return arg0;

label_0x4f4d98: ;

label_0x4f4d2c: ;
label_0x4f4d4c: ;
label_0x4f4d58: ;
label_0x4f4d7c: ;
label_0x4f4d80: ;
    return (DYVal)DYVal();
}

// [0x4f4d9c..0x4f4ed0]
DYVal hook_or_fn_0x4f4d9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    if (!arg0) goto label_0x4f4ec4;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf76, arg2, arg3);
    if (!r1) goto label_0x4f4ec4;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf77, arg2, arg3);
    r3 = DYMsg(arg0, @selector(setConfiguration:), r2);
    r4 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf78, r2, arg3);
    if (!r4) goto label_0x4f4e14;
    r5 = DYMsg(arg0, @selector(setBackgroundColor:), r4);

label_0x4f4e14: ;
    if (r2) goto label_0x4f4e90;
    r6 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf79);
    r7 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf7a);
    r8 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf76);
    if (!r6) goto label_0x4f4e6c;
    r9 = DYMsg(arg0, @selector(setAttributedTitle:forState:), r6, 0);
    goto label_0x4f4e78;

label_0x4f4e6c: ;
    if (!r7) goto label_0x4f4e78;
    r10 = DYMsg(arg0, @selector(setTitle:forState:), r7, 0);

label_0x4f4e78: ;
    if (!r8) goto label_0x4f4e84;
    r11 = DYMsg(arg0, @selector(setTitleColor:forState:), r8, 0);

label_0x4f4e90: ;
    r12 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf77, 0, 1);
    r13 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf78, 0, 1);
    r14 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf7a, 0, 1);
    r15 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf79, 0, 1);
    r16 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf76, 0, 1);
    r17 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf7b, 0, 1);

label_0x4f4ec4: ;
    return arg0;

label_0x4f4e84: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKNoteSegmentedOverflow

@implementation DKNoteSegmentedOverflow

// [0x4f355c..0x4f35e0]
- (void)selectList:(id)selectList {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal cond;
    r1 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, selectList, r1, selectList);
    r3 = DYMsg(self, @selector(list));
    if (((cond != 0) ? DYVal(selectList ) : DYVal(0)) == r3) goto label_0x4f35d0;
    r4 = DYMsg(self, @selector(list));
    r5 = DYMsg(self, @selector(setList:), ((cond != 0) ? DYVal(selectList ) : DYVal(0)));
    (*DYVal(0x891998)) = /* weak */ ((cond != 0) ? DYVal(selectList ) : DYVal(0));
    g_data_0x8919a8 = ((cond != 0) ? DYVal(selectList ) : DYVal(0));
    r6 = DYMsg(r4, @selector(setNeedsLayout));
    r7 = DYMsg(((cond != 0) ? DYVal(selectList ) : DYVal(0)), @selector(setNeedsLayout));
    return;

label_0x4f35d0: ;
    return;
}

// [0x4f35e0..0x4f36d4]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v2;
    double d0 = 0.0, d1 = 0.0, d8 = 0.0;
    if ((*DYVal(0x891998)) != *(self + 0x38)) goto label_0x4f3624;
    (*DYVal(0x891998)) = /* weak */ 0;
    g_data_0x8919a8 = 0;
    r1 = DYMsg(*(self + 0x38), @selector(setNeedsLayout));
    r2 = DYMsg(*(self + 0x18), @selector(clipsToBounds));
    if ((r2 & 1)) goto label_0x4f3644;
    if (self[0x8] != 1) goto label_0x4f3644;
    r3 = DYMsg(*(self + 0x18), @selector(setClipsToBounds:), 1);

label_0x4f3644: ;
    if (d0 == d1) goto label_0x4f3698;
    r4 = DYMsg(*(self + 0x18), @selector(layer));
    r5 = DYMsg(r4, @selector(zPosition));
    if (d8 != self[0x30]) goto label_0x4f3698;
    r6 = DYMsg(*(self + 0x18), @selector(layer));
    r7 = DYMsg(r6, @selector(setZPosition:), v2);
    r8 = hook_or_fn_0x02d0ac(*(self + 0x20));
    r9 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DKNoteSegmentedOverflow")), @selector(dealloc));
    return;

label_0x4f3624: ;
label_0x4f3698: ;
    return;
}

// [0x4f36d4..0x4f36e8]
- (id)holder {
    return self->_holder;
}

// [0x4f36e8..0x4f36ec]
- (void)setHolder:(id)holder {
    self->_holder = holder;
    return;
}

// [0x4f36ec..0x4f3700]
- (id)pager {
    return self->_pager;
}

// [0x4f3700..0x4f3704]
- (void)setPager:(id)pager {
    self->_pager = pager;
    return;
}

// [0x4f3704..0x4f3718]
- (id)header {
    return self->_header;
}

// [0x4f3718..0x4f371c]
- (void)setHeader:(id)header {
    self->_header = header;
    return;
}

// [0x4f371c..0x4f3720]
- (BOOL)clipsToBounds {
    return self->_clipsToBounds;
}

// [0x4f3720..0x4f3724]
- (void)setClipsToBounds:(BOOL)clipsToBounds {
    self->_clipsToBounds = clipsToBounds;
    return;
}

// [0x4f3724..0x4f3728]
- (double)originalZ {
    return self->_originalZ;
}

// [0x4f3728..0x4f372c]
- (void)setOriginalZ:(double)originalZ {
    self->_originalZ = originalZ;
    return;
}

// [0x4f372c..0x4f3730]
- (double)appliedZ {
    return self->_appliedZ;
}

// [0x4f3730..0x4f3734]
- (void)setAppliedZ:(double)appliedZ {
    self->_appliedZ = appliedZ;
    return;
}

// [0x4f3734..0x4f3748]
- (id)list {
    return self->_list;
}

// [0x4f3748..0x4f374c]
- (void)setList:(id)list {
    self->_list = list;
    return;
}


@end
