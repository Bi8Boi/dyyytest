// ============================================================================
//  DKNoteNativeGlassState.mm
//  Subsystem : DK / SharedAndSettings
//  Hierarchy : DKNoteNativeGlassState : NSObject
//  Layout    : Binary Class @ 0x889eb8 | Instance Size: 64 bytes
//  Members   : 8 ivars, 8 properties, 18 methods, 16 helper/hook funcs
//  Pref Keys : DYInsNoteDetailGlassClear
//  Class Refs: CAMediaTimingFunction, CAPropertyAnimation, DITopDropCustomizeVC, DKChatGlassStore, DKNoteGlassHit, DKNoteNativeParts, NSArray, NSMutableArray (+8 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4f06c8..0x4f0734] // Refs: NSThread
DYVal hook_or_fn_0x4f06c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = (g_data_0x891950)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x4f072c;
    r3 = DYMsg(arg0, @selector(window));
    if (!r3) goto label_0x4f072c;
    r4 = hook_or_fn_0x038560(r3, 26, 0, 0);
    if (!r4) goto label_0x4f072c;
    r5 = DYMsg(g_data_0x891908, @selector(addObject:), arg0);
    r6 = hook_or_fn_0x4f0c80(arg0, 26, arg0, 0);
    return hook_or_fn_0x4f33ec(arg0, 26, arg0, 0);

label_0x4f072c: ;
    return v0;
}

// [0x4f0734..0x4f081c] // Refs: NSThread
DYVal hook_or_fn_0x4f0734(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v0;
    r1 = (g_data_0x891958)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x4f07dc;
    r3 = hook_or_fn_0x038560(r2, 26, 0, 0);
    if (!r3) goto label_0x4f07dc;
    r4 = DYMsg(g_data_0x891908, @selector(addObject:), arg0);
    r5 = hook_or_fn_0x4f0c80(arg0, 26, arg0, 0);
    r6 = hook_or_fn_0x4f0ba0(arg0, 26, arg0, 0);
    r7 = DYMsg(arg0, @selector(window));
    if (!r7) goto label_0x4f07d0;
    if (!r6) goto label_0x4f07c4;
    r8 = DYMsg(r6, @selector(middleItems));
    r9 = DYMsg(r8, @selector(count));
    if (r9 >= 2) goto label_0x4f07e4;

label_0x4f07c8: ;
    r10 = hook_or_fn_0x4f33ec(arg0);

label_0x4f07d0: ;
    return r6;

label_0x4f07dc: ;
    return v0;

label_0x4f07e4: ;
    r11 = DYMsg(r6, @selector(parts));
    r12 = DYMsg(r11, @selector(search));
    if (!r12) goto label_0x4f07c8;
    goto label_0x4f07d0;

label_0x4f07c4: ;
    return (DYVal)DYVal();
}

// [0x4f081c..0x4f08c4] // Refs: NSThread
DYVal hook_or_fn_0x4f081c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0;
    r1 = (g_data_0x891960)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x4f08bc;
    r3 = hook_or_fn_0x4efcdc(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x4f08bc;
    r4 = hook_or_fn_0x038560(r3, 26, 0, 0);
    if (!r4) goto label_0x4f08bc;
    r5 = hook_or_fn_0x4f0ba0(arg0, 26, 0, 0);
    r6 = DYMsg(r5, @selector(parts));
    r7 = DYMsg(r6, @selector(visibleMiddle));
    r8 = DYMsg(r5, @selector(middle));
    if (r7 == r8) goto label_0x4f08b0;
    r9 = hook_or_fn_0x4f0c80(arg0, 26, 0, 0);

label_0x4f08b0: ;
    return r5;

label_0x4f08bc: ;
    return v0;
}

// [0x4f08c4..0x4f0934] // Refs: NSThread
DYVal hook_or_fn_0x4f08c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x891968)(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4f091c;
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r2 & 1)) goto label_0x4f091c;
    r3 = hook_or_fn_0x4efd18(arg0, arg1, arg2, arg3);
    goto label_0x4f0924;
    return r1;

label_0x4f091c: ;
label_0x4f0924: ;
    return (DYVal)DYVal();
}

// [0x4f0934..0x4f09f0] // Refs: NSThread
DYVal hook_or_fn_0x4f0934(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x28;
    DYVal v0;
    r1 = (g_data_0x891978)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x4f09e8;
    r3 = hook_or_fn_0x4efcdc(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x4f09e8;
    r4 = hook_or_fn_0x4f0b2c(arg0, arg1, arg2, arg3);
    if (!r4) goto label_0x4f09e4;
    r5 = DYMsg(r4, @selector(window));
    if (!r5) goto label_0x4f09e4;
    r6 = hook_or_fn_0x4f0ba0(r4, arg1, arg2, arg3);
    r7 = DYMsg(r6, @selector(syncing));
    if ((r7 & 1)) goto label_0x4f09e0;
    r8 = hook_or_fn_0x038560(r7, 26, 0, 0);
    if (!r8) goto label_0x4f09e0;
    *&local_0x28 = /* weak */ r4;
    r9 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, 0, 0);

label_0x4f09e8: ;
    return v0;

label_0x4f09e0: ;
label_0x4f09e4: ;
    return (DYVal)DYVal();
}

// [0x4f09f0..0x4f0aa0] // Refs: NSThread
DYVal hook_or_fn_0x4f09f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v0;
    r1 = (g_data_0x891988)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x4f0a98;
    r3 = hook_or_fn_0x4efcdc(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x4f0a98;
    r4 = hook_or_fn_0x4f0b2c(arg0, arg1, arg2, arg3);
    r5 = hook_or_fn_0x4f0ba0(r4, arg1, arg2, arg3);
    r6 = DYMsg(r5, @selector(syncing));
    if ((r6 & 1)) goto label_0x4f0a88;
    r7 = DYMsg(r5, @selector(parts));
    r8 = DYMsg(r7, @selector(follow));
    if (r8 != arg0) goto label_0x4f0a84;
    r9 = hook_or_fn_0x4f0bc8(r5, arg1, arg2, arg3);
    r10 = DYMsg(r4, @selector(setNeedsLayout));
    return r4;

label_0x4f0a98: ;
    return v0;

label_0x4f0a84: ;
label_0x4f0a88: ;
    return (DYVal)DYVal();
}

// [0x4f0aa0..0x4f0b2c] // Refs: NSThread
DYVal hook_or_fn_0x4f0aa0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = (g_data_0x891990)(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4f0acc;
    goto label_0x4f0b20;
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x4f0b10;
    r3 = hook_or_fn_0x4f0b2c(1, arg1, arg2, arg3);
    if (!r3) goto label_0x4f0b18;
    r4 = DYMsg(1, @selector(convertPoint:toView:), r3, arg3);
    r5 = hook_or_fn_0x4efd18(r3, arg1, r3, arg3);
    goto label_0x4f0b1c;

label_0x4f0b10: ;
    goto label_0x4f0b20;

label_0x4f0b18: ;

label_0x4f0b20: ;
    return 0;

label_0x4f0acc: ;
label_0x4f0b1c: ;
    return (DYVal)DYVal();
}

// [0x4f0b2c..0x4f0ba0]
DYVal hook_or_fn_0x4f0b2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0, @selector(superview));
    if (!r1) goto label_0x4f0b8c;

label_0x4f0b5c: ;
    r2 = DYCallSDK(objc_opt_isKindOfClass, r1, g_data_0x891910);
    if ((r2 & 1)) goto label_0x4f0b88;
    r3 = DYMsg(r1, @selector(superview));
    if (!r3) goto label_0x4f0b8c;
    goto label_0x4f0b5c;
    return r3;

label_0x4f0b88: ;
label_0x4f0b8c: ;
    return (DYVal)DYVal();
}

// [0x4f0ba0..0x4f0bc8]
DYVal hook_or_fn_0x4f0ba0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!arg0) goto label_0x4f0bc4;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf70, arg2, arg3);

label_0x4f0bc4: ;
    return v0;
}

// [0x4f0bc8..0x4f0c40]
DYVal hook_or_fn_0x4f0bc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    double d0 = 0.0;
    r1 = DYMsg(arg0, @selector(parts));
    r2 = DYMsg(r1, @selector(follow));
    r3 = DYMsg(r2, @selector(layer));
    r4 = DYMsg(r3, @selector(borderWidth));
    if (d0 == 0.0) goto label_0x4f0c30;
    r5 = DYMsg(r3, @selector(setBorderWidth:), 0.0);
    r6 = DYMsg(arg0, @selector(setFollowBorderCleared:), 1);
    return arg0;

label_0x4f0c30: ;
    return (DYVal)DYVal();
}

// [0x4f0c40..0x4f0c80]
DYVal hook_or_fn_0x4f0c40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!*(arg0 + 0x20)) goto label_0x4f0c74;
    r1 = DYMsg(*(arg0 + 0x20), @selector(window));
    if (!r1) goto label_0x4f0c74;
    r2 = hook_or_fn_0x4f0c80(*(arg0 + 0x20), arg1, arg2, arg3);

label_0x4f0c74: ;
    return *(arg0 + 0x20);
}

// [0x4f0c80..0x4f1774] // Refs: CAMediaTimingFunction, DITopDropCustomizeVC, DKNoteNativeGlassState, DKNoteNativeParts
DYVal hook_or_fn_0x4f0c80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120;
    DYVal local_0x130, local_0x170, local_0x1b0, local_0x1f0, local_0x230, local_0x270, local_0x2b0, local_0x2f0, local_0x370, local_0x3f0, local_0x40, local_0x470;
    DYVal local_0x4f0, local_0x570, local_0x5f0, local_0x670, local_0x6f0, local_0x80, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d12 = 0.0, d13 = 0.0, d14 = 0.0, d15 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = hook_or_fn_0x4f0ba0(arg0, v30, arg2, arg3);
    r2 = DYMsg(r1, @selector(syncing));
    if ((r2 & 1)) goto label_0x4f1754;
    r3 = hook_or_fn_0x4efcdc(r2, v30, arg2, arg3);
    if (!r3) goto label_0x4f1540;
    r4 = DYMsg(r1, @selector(glassContainer));
    r5 = DYMsg(arg0, @selector(bounds));
    r6 = DYCallSDK(CGRectGetWidth, r5, v30, arg2, arg3);
    r7 = DYMsg(arg0, @selector(bounds));
    r8 = DYCallSDK(CGRectGetHeight, r7, v30, arg2, arg3);
    r9 = DYMsg(arg0, @selector(window));
    if (!r9) goto label_0x4f0d30;
    r10 = DYMsg(arg0, @selector(window));
    r11 = DYMsg(r10, @selector(safeAreaInsets));
    goto label_0x4f0d38;
    r12 = DYMsg(arg0, @selector(safeAreaInsets));
    if (d9 > 200) goto label_0x4f0d60;
    if (d10 <= (d1 + 34)) goto label_0x4f0d68;

label_0x4f0d60: ;
    goto label_0x4f14c0;

label_0x4f0d68: ;
    r13 = DYMsg(objc_getClass("DKNoteNativeParts"), @selector(new));
    r14 = DYMsg(arg0, @selector(subviews));
    r15 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x2b0, &local_0x6f0, 16);
    if (!r15) goto label_0x4f10cc;

label_0x4f0df8: ;

label_0x4f0dfc: ;
    if ((*DYVal(v8)) == objc_getClass("DITopDropCustomizeVC")) goto label_0x4f0e0c;
    r16 = DYCallSDK(objc_enumerationMutation, r14);

label_0x4f0e0c: ;
    if (v8[0] == r4) goto label_0x4f0f80;
    r17 = hook_or_fn_0x02cef0(v8[0]);
    r18 = DYCallSDK(CGRectGetHeight, r17);
    if (d0 > d8) goto label_0x4f0f80;
    r19 = DYCallSDK(CGRectGetWidth, r18);
    if (d0 > d13) goto label_0x4f0f80;
    if (d0 <= 20) goto label_0x4f0e60;
    r20 = DYCallSDK(CGRectGetMinY, r19);
    if (d0 > 20) goto label_0x4f0f80;
    r21 = DYMsg(v8[0], @selector(subviews));
    r22 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x270, &local_0x670, 16);
    if (!r22) goto label_0x4f0f74;

label_0x4f0e9c: ;

label_0x4f0ea0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4f0eb0;
    r23 = DYCallSDK(objc_enumerationMutation, r21);

label_0x4f0eb0: ;
    r24 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r24);
    if (!(r25 & 1)) goto label_0x4f0f40;
    r26 = hook_or_fn_0x02cef0(v8[0], r24);
    r27 = DYCallSDK(CGRectIsEmpty, r26, r24);
    if ((r27 & 1)) goto label_0x4f0f3c;
    r28 = DYCallSDK(CGRectGetMidX, r27, r24);
    if (d0 <= d15) goto label_0x4f0f14;
    if (!0) goto label_0x4f0f08;
    r29 = hook_or_fn_0x02cef0(0, r24);
    r30 = DYCallSDK(CGRectGetMidX, r29, r24);
    if (d9 <= d0) goto label_0x4f0f14;

label_0x4f0f14: ;
    if (d9 <= d14) goto label_0x4f0f3c;
    if (!0) goto label_0x4f0f30;
    r31 = hook_or_fn_0x02cef0(0);
    r32 = DYCallSDK(CGRectGetMidX, r31);
    if (d9 <= d0) goto label_0x4f0f3c;
    if ((0 + 1) < r22) goto label_0x4f0ea0;
    r33 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x270, &local_0x670, 16);
    if (r33) goto label_0x4f0e9c;
    if (v8[0]) goto label_0x4f0fac;
    goto label_0x4f0f7c;
    if ((0 + 1) < r15) goto label_0x4f0dfc;
    r34 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x2b0, &local_0x6f0, 16);
    if (r34) goto label_0x4f0df8;
    goto label_0x4f14b4;

label_0x4f0fac: ;
    r35 = DYMsg(r13, @selector(setBack:), r14);
    r36 = DYMsg(r13, @selector(setSearch:), 0);
    if (!v8[0]) goto label_0x4f10d8;
    r37 = DYMsg(arg0, @selector(subviews));
    r38 = DYMsg(r37, @selector(countByEnumeratingWithState:objects:count:), &local_0x230, &local_0x5f0, 16);
    if (!r38) goto label_0x4f10f4;

label_0x4f1014: ;

label_0x4f1018: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4f1028;
    r39 = DYCallSDK(objc_enumerationMutation, r37);

label_0x4f1028: ;
    if (v8[0] == v8[0]) goto label_0x4f10ac;
    r40 = DYMsg(v8[0], @selector(class));
    r41 = DYMsg(objc_getClass("UIView"), @selector(class));
    if (r40 != r41) goto label_0x4f10ac;
    r42 = hook_or_fn_0x02cef0(v8[0]);
    r43 = DYCallSDK(CGRectGetHeight, r42);
    if (d0 <= 0.0) goto label_0x4f10ac;
    r44 = DYCallSDK(CGRectGetHeight, r43);
    if (d0 > d13) goto label_0x4f10ac;
    r45 = DYCallSDK(CGRectGetWidth, r44);
    r46 = DYMsg(arg0, @selector(bounds));
    r47 = DYCallSDK(CGRectGetWidth, r46);
    if (d12 < d0) goto label_0x4f10ac;
    r48 = DYCallSDK(CGRectGetMaxY, r47);
    r49 = DYMsg(arg0, @selector(bounds));
    r50 = DYCallSDK(CGRectGetMaxY, r49);
    if (d8 >= (d0 + d14)) goto label_0x4f10ec;
    if ((0 + 1) < r38) goto label_0x4f1018;
    r51 = DYMsg(r37, @selector(countByEnumeratingWithState:objects:count:), &local_0x230, &local_0x5f0, 16);
    if (r51) goto label_0x4f1014;
    goto label_0x4f10f4;

label_0x4f10cc: ;
    goto label_0x4f14b4;

label_0x4f10d8: ;
    goto label_0x4f14b8;
    r52 = DYMsg(r13, @selector(setSeparator:), v8[0]);
    r53 = DYMsg(v8[0], @selector(subviews));
    r54 = DYMsg(r53, @selector(countByEnumeratingWithState:objects:count:), &local_0x1f0, &local_0x570, 16);
    if (!r54) goto label_0x4f121c;

label_0x4f1134: ;

label_0x4f1138: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4f1148;
    r55 = DYCallSDK(objc_enumerationMutation, r53);

label_0x4f1148: ;
    r56 = DYMsg(v8[0], @selector(subviews));
    r57 = DYMsg(r56, @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, &local_0x4f0, 16);
    if (!r57) goto label_0x4f11fc;

label_0x4f1180: ;

label_0x4f1184: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4f1194;
    r58 = DYCallSDK(objc_enumerationMutation, r56);

label_0x4f1194: ;
    r59 = DYCallSDK(objc_opt_isKindOfClass, v8[0], g_data_0x891918);
    if (!(r59 & 1)) goto label_0x4f11b4;
    r60 = DYMsg(r13, @selector(setAuthor:), v8[0]);
    goto label_0x4f11e0;

label_0x4f11b4: ;
    r61 = DYCallSDK(objc_opt_isKindOfClass, v8[0], g_data_0x891920);
    if (!(r61 & 1)) goto label_0x4f11cc;
    r62 = DYMsg(r13, @selector(setRecommend:), v8[0]);
    goto label_0x4f11e0;

label_0x4f11cc: ;
    r63 = DYCallSDK(objc_opt_isKindOfClass, v8[0], g_data_0x891928);
    if (!(r63 & 1)) goto label_0x4f11e0;
    r64 = DYMsg(r13, @selector(setSegmented:), v8[0]);
    if ((0 + 1) < r57) goto label_0x4f1184;
    r65 = DYMsg(r56, @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, &local_0x4f0, 16);
    if (r65) goto label_0x4f1180;
    if ((0 + 1) < r54) goto label_0x4f1138;
    r66 = DYMsg(r53, @selector(countByEnumeratingWithState:objects:count:), &local_0x1f0, &local_0x570, 16);
    if (r66) goto label_0x4f1134;
    r67 = DYMsg(r13, @selector(author));
    r68 = DYMsg(r67, @selector(subviews));
    r69 = DYMsg(r68, @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x470, 16);
    if (!r69) goto label_0x4f12e8;

label_0x4f1268: ;

label_0x4f126c: ;
    if ((*DYVal(v8)) == (*DYVal(r54))) goto label_0x4f127c;
    r70 = DYCallSDK(objc_enumerationMutation, r68);

label_0x4f127c: ;
    r71 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r72 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r71);
    if (!(r72 & 1)) goto label_0x4f129c;
    r73 = DYMsg(r13, @selector(setAvatar:), v8[0]);
    goto label_0x4f12cc;

label_0x4f129c: ;
    r74 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r75 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r74);
    if (!(r75 & 1)) goto label_0x4f12b8;
    r76 = DYMsg(r13, @selector(setName:), v8[0]);
    goto label_0x4f12cc;

label_0x4f12b8: ;
    r77 = DYCallSDK(objc_opt_isKindOfClass, v8[0], g_data_0x891940);
    if (!(r77 & 1)) goto label_0x4f12cc;
    r78 = DYMsg(r13, @selector(setFollow:), v8[0]);
    if ((0 + 1) < r69) goto label_0x4f126c;
    r79 = DYMsg(r68, @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x470, 16);
    if (r79) goto label_0x4f1268;
    r80 = DYMsg(r13, @selector(recommend));
    r81 = DYMsg(r80, @selector(subviews));
    r82 = DYMsg(r81, @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x3f0, 16);
    if (!r82) goto label_0x4f137c;

label_0x4f132c: ;

label_0x4f1330: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4f1340;
    r83 = DYCallSDK(objc_enumerationMutation, r81);

label_0x4f1340: ;
    r84 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r85 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r84);
    if (!(r85 & 1)) goto label_0x4f1360;
    r86 = DYMsg(r13, @selector(setTitle:), v8[0]);
    if ((0 + 1) < r82) goto label_0x4f1330;
    r87 = DYMsg(r81, @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x3f0, 16);
    if (r87) goto label_0x4f132c;
    r88 = DYMsg(r13, @selector(segmented));
    r89 = DYMsg(r88, @selector(subviews));
    r90 = DYMsg(r89, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x370, 16);
    if (!r90) goto label_0x4f149c;

label_0x4f13d0: ;

label_0x4f13d8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4f13e8;
    r91 = DYCallSDK(objc_enumerationMutation, r89);

label_0x4f13e8: ;
    r92 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r93 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r92);
    if (!(r93 & 1)) goto label_0x4f1480;
    r94 = DYMsg(v8[0], @selector(subviews));
    r95 = DYMsg(r94, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x2f0, 16);
    if (!r95) goto label_0x4f1478;

label_0x4f1430: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4f1440;
    r96 = DYCallSDK(objc_enumerationMutation, r94);

label_0x4f1440: ;
    r97 = DYCallSDK(objc_opt_isKindOfClass, v8[0], g_data_0x891938);
    if (!(r97 & 1)) goto label_0x4f145c;
    r98 = DYMsg(r13, @selector(setIndicator:), v8[0]);
    if ((0 + 1) < r95) goto label_0x4f1434;
    r99 = DYMsg(r94, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x2f0, 16);
    if (r99) goto label_0x4f1430;
    if ((0 + 1) < r90) goto label_0x4f13d8;
    r100 = DYMsg(r89, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x370, 16);
    if (r100) goto label_0x4f13d0;

label_0x4f14b4: ;
    if (!r13) goto label_0x4f1540;
    if (r1) goto label_0x4f14f4;
    r101 = DYMsg(objc_getClass("DKNoteNativeGlassState"), @selector(new));
    r102 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf70, r101, 1);

label_0x4f14f4: ;
    r103 = DYMsg(r13, @selector(visibleMiddle));
    r104 = DYMsg(r101, @selector(parts));
    if (!r104) goto label_0x4f158c;
    r105 = DYMsg(r101, @selector(middle));
    goto label_0x4f1594;

label_0x4f1540: ;
    if (!(r103 != r105)) goto label_0x4f1754;
    r106 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x80);
    goto label_0x4f1750;

label_0x4f158c: ;
    r107 = DYMsg(objc_getClass("UIView"), @selector(inheritedAnimationDuration));
    if (!0) goto label_0x4f161c;
    if (d8 > 0.0) goto label_0x4f161c;
    r108 = hook_or_fn_0x4f180c(r103);
    if (!r108) goto label_0x4f15d0;
    goto label_0x4f15f8;

label_0x4f15d0: ;
    r109 = DYMsg((r103 != r105), @selector(middle));
    r110 = hook_or_fn_0x4f180c(r109);
    if (!r110) goto label_0x4f161c;

label_0x4f15f8: ;
    r111 = DYMsg(r110, @selector(timingFunction));
    if (!r111) goto label_0x4f163c;
    goto label_0x4f1660;

label_0x4f161c: ;
    r112 = hook_or_fn_0x4f1930(arg0, (r103 != r105), (r103 != r105), r103);
    goto label_0x4f174c;

label_0x4f163c: ;
    r113 = DYMsg(objc_getClass("CAMediaTimingFunction"), @selector(functionWithName:), DYVal(kCAMediaTimingFunctionDefault));
    r114 = DYMsg(r113, @selector(getControlPointAtIndex:values:), 1, &local_0x6f0);
    r115 = DYMsg(r113, @selector(getControlPointAtIndex:values:), 2, &local_0x670);
    r116 = DYMsg(DYMsg(objc_getClass("UICubicTimingParameters"), @selector(alloc)), @selector(initWithControlPoint1:controlPoint2:), 2, &local_0x670);
    r117 = DYMsg(r110, @selector(duration));
    r118 = DYMsg(DYMsg(objc_getClass("UIViewPropertyAnimator"), @selector(alloc)), @selector(initWithDuration:timingParameters:), r116, &local_0x670);
    r119 = DYMsg(r118, @selector(addAnimations:), &local_0x40);
    r120 = DYMsg(r118, @selector(startAnimation));
    if (stack_chk_guard != &hook_or_fn_0x4f191c) goto label_0x4f1770;
    return arg0;

label_0x4f1770: ;

label_0x4f0d30: ;
label_0x4f0d38: ;
label_0x4f0e60: ;
label_0x4f0f08: ;
label_0x4f0f30: ;
label_0x4f0f3c: ;
label_0x4f0f40: ;
label_0x4f0f74: ;
label_0x4f0f7c: ;
label_0x4f0f80: ;
label_0x4f10ac: ;
label_0x4f10ec: ;
label_0x4f10f4: ;
label_0x4f11e0: ;
label_0x4f11fc: ;
label_0x4f121c: ;
label_0x4f12cc: ;
label_0x4f12e8: ;
label_0x4f1360: ;
label_0x4f137c: ;
label_0x4f1434: ;
label_0x4f145c: ;
label_0x4f1478: ;
label_0x4f1480: ;
label_0x4f149c: ;
label_0x4f14b8: ;
label_0x4f14c0: ;
label_0x4f1594: ;
label_0x4f1660: ;
label_0x4f174c: ;
label_0x4f1750: ;
label_0x4f1754: ;
    return (DYVal)DYVal();
}

// [0x4f1774..0x4f180c] // Refs: DKChatGlassStore
DYVal hook_or_fn_0x4f1774(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(arg0[0x20], @selector(setSyncing:), 1);
    r2 = DYMsg(objc_getClass("DKChatGlassStore"), @selector(removeStoreForOwner:), arg0[0x28]);
    r3 = DYMsg(arg0[0x20], @selector(glassContainer));
    r4 = DYMsg(r3, @selector(removeFromSuperview));
    r5 = hook_or_fn_0x4f2a10(arg0[0x20], 0, arg0[0x28], arg3);
    r6 = hook_or_fn_0x4f3278(r5, 0, 0, arg3);
    r7 = hook_or_fn_0x4f3770(arg0[0x28], 0, 0, arg3);
    r8 = hook_or_fn_0x4efd04(arg0[0x28], 0, 0, arg3);
    r9 = hook_or_fn_0x4effa4(arg0[0x28], 0, 0, arg3);
    return DYCallSDK(objc_setAssociatedObject, arg0[0x28], 0x88bf70, 0, 1);
}

// [0x4f180c..0x4f191c] // Refs: CAPropertyAnimation
DYVal hook_or_fn_0x4f180c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d8 = 0.0;
    r1 = DYMsg(arg0, @selector(layer));
    r2 = DYMsg(r1, @selector(animationKeys));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x4f18f8;

label_0x4f1860: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4f1870;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg(arg0, @selector(layer));
    r6 = DYMsg(r5, @selector(animationForKey:), (*DYVal(v8))[0]);
    r7 = DYMsg(objc_getClass("CAPropertyAnimation"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7, (*DYVal(v8))[0]);
    if (!(r8 & 1)) goto label_0x4f18e0;
    r9 = DYMsg(r6, @selector(keyPath));
    r10 = DYMsg(r9, @selector(isEqualToString:), @"opacity");
    if (!(r10 & 1)) goto label_0x4f18dc;
    r11 = DYMsg(r6, @selector(duration));
    if (d8 > 0.0) goto label_0x4f18fc;
    goto label_0x4f18e0;
    if ((0 + 1) < r3) goto label_0x4f1864;
    r12 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r12) goto label_0x4f1860;

label_0x4f18f8: ;
    if (stack_chk_guard != v8) goto label_0x4f1918;
    return 0;

label_0x4f1918: ;

label_0x4f1864: ;
label_0x4f1870: ;
label_0x4f18dc: ;
label_0x4f18e0: ;
label_0x4f18fc: ;
    return (DYVal)DYVal();
}

// [0x4f191c..0x4f1930]
DYVal hook_or_fn_0x4f191c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return hook_or_fn_0x4f1930(v8, arg1, arg2, arg3);
}

// [0x4f1930..0x4f2a10] // Keys: DYInsNoteDetailGlassClear | Refs: DKChatGlassStore, DKNoteGlassHit, NSArray, NSMutableArray
DYVal hook_or_fn_0x4f1930(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r142, r143, r144, r145;
    DYVal r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160, r161;
    DYVal r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176, r177;
    DYVal r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, tmp141;
    DYVal local_0x120, local_0x160, local_0x1a8, local_0x228, local_0x230, local_0x2b0, local_0x330, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v2, v3, v4, v7, v8, v9;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d13 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(arg1, @selector(setSyncing:), 1);
    r2 = hook_or_fn_0x4f2a10(arg1, arg2, 1, arg3);
    r3 = DYMsg(arg1, @selector(setParts:), arg2);
    r4 = DYMsg(arg1, @selector(setMiddle:), arg3);
    r5 = DYMsg(objc_getClass("DKChatGlassStore"), @selector(storeForOwner:create:), arg0, 1);
    r6 = hook_or_fn_0x457224(arg0, arg2, arg0, 1);
    r7 = DKPrefBool(@"DYInsNoteDetailGlassClear", arg2, arg0, 1);
    r8 = DYMsg(r5, @selector(beginWithClear:style:animateSlotChanges:), r7, ((r6 == 0) ? 1 : (1 + 1)), v4);
    r9 = DYMsg(r5, @selector(clearBackingOfView:), arg0);
    r10 = DYMsg(arg2, @selector(separator));
    r11 = hook_or_fn_0x02d0ac(r10, arg2, arg0, ((r6 == 0) ? 1 : (1 + 1)));
    r12 = DYMsg(arg2, @selector(indicator));
    r13 = hook_or_fn_0x02d0ac(r12, arg2, arg0, ((r6 == 0) ? 1 : (1 + 1)));
    r14 = hook_or_fn_0x4f0bc8(arg1, arg2, arg0, ((r6 == 0) ? 1 : (1 + 1)));
    r15 = DYMsg(arg2, @selector(back));
    r16 = DYMsg(r15, @selector(superview));
    if (!r16) goto label_0x4f1a74;
    if (r16 == arg0) goto label_0x4f1a74;
    r17 = hook_or_fn_0x4f2cdc(r16, arg0, arg0, ((r6 == 0) ? 1 : (1 + 1)));
    goto label_0x4f1a94;

label_0x4f1a74: ;
    r18 = DYMsg(arg2, @selector(back));
    r19 = hook_or_fn_0x4f2cdc(r18, arg0);

label_0x4f1a94: ;
    r20 = DYMsg(arg0, @selector(window));
    if (!r20) goto label_0x4f1acc;
    r21 = DYMsg(arg0, @selector(window));
    r22 = DYMsg(r21, @selector(safeAreaInsets));
    goto label_0x4f1ad4;
    r23 = DYMsg(arg0, @selector(safeAreaInsets));

label_0x4f1ad4: ;
    r24 = DYCallSDK(CGRectGetMidY, r20);
    r25 = DYMsg(arg0, @selector(bounds));
    r26 = DYCallSDK(CGRectGetMinX, r25);
    r27 = DYMsg(arg0, @selector(bounds));
    r28 = DYCallSDK(CGRectGetMaxX, r27);
    r29 = DYMsg(arg2, @selector(back));
    r30 = hook_or_fn_0x4f2d48(r29, arg0);
    r31 = DYMsg(arg2, @selector(search));
    if (!r31) goto label_0x4f1b9c;
    r32 = DYMsg(arg2, @selector(search));
    r33 = hook_or_fn_0x4f2d48(r32, arg0);

label_0x4f1b9c: ;
    r34 = DYMsg(arg2, @selector(back));
    r35 = hook_or_fn_0x4f2ef8(r34);
    r36 = DYMsg(arg2, @selector(search));
    if (!r36) goto label_0x4f1c0c;
    r37 = DYMsg(arg2, @selector(search));
    r38 = DYMsg(r37, @selector(isHidden));
    if (!(r38 & 1)) goto label_0x4f1c14;
    goto label_0x4f1c78;

label_0x4f1c0c: ;
    goto label_0x4f1c7c;

label_0x4f1c14: ;
    r39 = DYMsg(arg2, @selector(search));
    r40 = DYMsg(r39, @selector(alpha));
    if (d0 <= 0.01) goto label_0x4f1c70;
    r41 = DYMsg(arg2, @selector(search));
    r42 = hook_or_fn_0x4f2ef8(r41);
    goto label_0x4f1c74;

label_0x4f1c70: ;
    if (!arg3) goto label_0x4f1ccc;
    r43 = DYMsg(arg2, @selector(author));
    r44 = DYMsg(arg2, @selector(segmented));
    if (arg3 == r43) goto label_0x4f1cdc;
    goto label_0x4f1cd4;

label_0x4f1ccc: ;

label_0x4f1cd4: ;
    goto label_0x4f1d00;

label_0x4f1cdc: ;
    r45 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), 3);

label_0x4f1d00: ;
    r46 = DYCallSDK(CGRectGetMaxX);
    r47 = DYCallSDK(CGRectGetMinX, r46);
    r48 = DYMsg(arg2, @selector(avatar));
    if (!r48) goto label_0x4f1da4;
    r49 = DYMsg(r48, @selector(isHidden));
    if ((r49 & 1)) goto label_0x4f1da4;
    r50 = hook_or_fn_0x4f2f44(r48, arg0);
    if (!r45) goto label_0x4f1d90;
    r51 = hook_or_fn_0x4f2ef8(r48, arg0);
    r52 = DYMsg(r45, @selector(addObject:), r51);

label_0x4f1d90: ;
    r53 = DYCallSDK(CGRectGetMaxX);

label_0x4f1da4: ;
    r54 = DYMsg(arg2, @selector(follow));
    r55 = hook_or_fn_0x4f2cdc(r54, arg0);
    if (!r54) goto label_0x4f1dec;
    r56 = DYMsg(r54, @selector(isHidden));
    if ((r56 & 1)) goto label_0x4f1dec;
    r57 = DYMsg(r54, @selector(alpha));
    if (d0 <= 0.01) goto label_0x4f1dec;
    r58 = DYCallSDK(CGRectIsEmpty, r57, arg0);
    if (!(r58 & 1)) goto label_0x4f29a8;

label_0x4f1dec: ;

label_0x4f1df0: ;
    r59 = DYMsg(arg2, @selector(name));
    r60 = hook_or_fn_0x4f3040(r59);
    if (d0 <= 0.0) goto label_0x4f1e34;
    if (d10 <= 0.0) goto label_0x4f1e34;
    r61 = DYMsg(r59, @selector(isHidden));
    if (!r61) goto label_0x4f21f0;
    r62 = hook_or_fn_0x02cf4c(r59, &local_0x330);
    if (!0) goto label_0x4f1e60;

label_0x4f1e58: ;
    r63 = DYMsg(r45, @selector(addObject:), 0);
    if (!1) goto label_0x4f1f24;
    r64 = DYMsg(r45, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x230, 16);
    if (!r64) goto label_0x4f228c;

label_0x4f1eb4: ;
    if ((*DYVal(v8)) == (*1)) goto label_0x4f1ec4;
    r65 = DYCallSDK(objc_enumerationMutation, r45);

label_0x4f1ec4: ;
    r66 = DYMsg(v8[0], @selector(source));
    r67 = DYMsg(arg2, @selector(name));
    if (r66 != r67) goto label_0x4f1f04;
    if ((0 + 1) < r64) goto label_0x4f1eb8;
    r68 = DYMsg(r45, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x230, 16);
    if (r68) goto label_0x4f1eb4;
    goto label_0x4f2290;

label_0x4f1f24: ;
    if (!arg3) goto label_0x4f1f4c;
    r69 = DYMsg(arg2, @selector(recommend));
    if (arg3 == r69) goto label_0x4f229c;

label_0x4f1f4c: ;
    if (!0) goto label_0x4f2388;
    r70 = DYMsg(arg2, @selector(segmented));
    r71 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r72 = DYMsg(r70, @selector(subviews));
    r73 = DYMsg(r72, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x330, 16);
    if (!r73) goto label_0x4f21b0;

label_0x4f1fc4: ;

label_0x4f1fcc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4f1fdc;
    r74 = DYCallSDK(objc_enumerationMutation, r72);

label_0x4f1fdc: ;
    r75 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r76 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r75);
    if (!(r76 & 1)) goto label_0x4f2198;
    r77 = DYMsg(v8[0], @selector(subviews));
    r78 = DYMsg(r77, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x2b0, 16);
    if (!r78) goto label_0x4f2188;

label_0x4f2024: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4f2034;
    r79 = DYCallSDK(objc_enumerationMutation, r77);

label_0x4f2034: ;
    r80 = DYCallSDK(objc_opt_isKindOfClass, v8[0], g_data_0x891930);
    if (!(r80 & 1)) goto label_0x4f216c;
    r81 = DYMsg(v8[0], @selector(isHidden));
    if ((r81 & 1)) goto label_0x4f216c;
    r82 = hook_or_fn_0x4f3084(v8[0], g_data_0x891930);
    r83 = hook_or_fn_0x4f3040(r82, g_data_0x891930);
    if (d0 <= 0.0) goto label_0x4f2168;
    r84 = hook_or_fn_0x4f2cdc(v8[0], arg0);
    r85 = DYMsg(r82, @selector(bounds));
    r86 = DYMsg(r82, @selector(numberOfLines));
    r87 = DYMsg(r82, @selector(textRectForBounds:limitedToNumberOfLines:), r86, v3);
    r88 = DYCallSDK(CGRectGetMidX, r87, arg0, r86);
    r89 = DYCallSDK(CGRectGetMidY, r88, arg0, r86);
    r90 = DYMsg(r82, @selector(convertPoint:toView:), arg0, v3);
    r91 = DYCallSDK(CGRectInset, r90, arg0, arg0);
    r92 = DYCallSDK(CGRectGetMinX, r91, arg0, arg0);
    r93 = DYCallSDK(CGRectGetMaxX, r92, arg0, arg0);
    if (12 <= 0.0) goto label_0x4f2168;
    r94 = hook_or_fn_0x4f2ef8(v8[0], arg0, arg0);
    r95 = DYMsg(r71, @selector(addObject:), r94);
    if ((0 + 1) < r78) goto label_0x4f2028;
    r96 = DYMsg(r77, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x2b0, 16);
    if (r96) goto label_0x4f2024;
    if ((0 + 1) < r82) goto label_0x4f1fcc;
    r97 = DYMsg(r72, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x330, 16);
    if (r97) goto label_0x4f1fc4;
    r98 = DYMsg(r71, @selector(sortUsingComparator:), __global_block_0x4f3390);
    r99 = DYMsg(r71, @selector(firstObject));
    goto label_0x4f2390;
    r100 = hook_or_fn_0x4f2cdc(@selector(iconOnlyMode), arg0, __global_block_0x4f3390, &local_0x330);
    r101 = DYCallSDK(CGRectGetMinY, r100, arg0, __global_block_0x4f3390, &local_0x330);
    r102 = DYCallSDK(CGRectGetWidth, r101, arg0, __global_block_0x4f3390, &local_0x330);
    r103 = DYCallSDK(CGRectGetHeight, r102, arg0, __global_block_0x4f3390, &local_0x330);
    r104 = hook_or_fn_0x4f2f44(@selector(iconOnlyMode), arg0, __global_block_0x4f3390, &local_0x330);
    if (!(0 + 1)) goto label_0x4f2278;
    r105 = hook_or_fn_0x4f2ef8(@selector(iconOnlyMode), arg0, __global_block_0x4f3390, &local_0x330);
    r106 = DYMsg((0 + 1), @selector(addObject:), r105);

label_0x4f2278: ;
    if ((*DYVal(v8))) goto label_0x4f1e58;
    goto label_0x4f1e60;

label_0x4f228c: ;
    goto label_0x4f2390;

label_0x4f229c: ;
    r107 = DYMsg((0 + 1), @selector(title));
    r108 = hook_or_fn_0x4f2cdc(r107, arg0);
    r109 = DYMsg((0 + 1), @selector(title));
    r110 = hook_or_fn_0x4f3040(r109, arg0);
    if (d13 <= 0.0) goto label_0x4f2388;
    r111 = DYCallSDK(CGRectGetMidX, r109, arg0);
    r112 = DYMsg((0 + 1), @selector(title));
    r113 = hook_or_fn_0x4f2f44(r112, arg0);
    r114 = DYMsg((0 + 1), @selector(title));
    r115 = hook_or_fn_0x4f2ef8(r114, arg0);
    r116 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x228, 1);
    goto label_0x4f2390;

label_0x4f2388: ;

label_0x4f2390: ;
    r117 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r35);
    r118 = DYMsg(r117, @selector(addObjectsFromArray:), NSArray0__struct);
    if (!0) goto label_0x4f23bc;
    r119 = DYMsg(r117, @selector(addObject:), 0);

label_0x4f23bc: ;
    r120 = DYMsg(arg1, @selector(glassContainer));
    if (r120) goto label_0x4f244c;
    r121 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x330);
    r122 = DYMsg(arg1, @selector(glassContainer));
    r123 = DYMsg(arg0, @selector(bounds));
    r124 = DYMsg(r122, @selector(setFrame:), CGRectMake(1.60807e-314, d1, d2, d3));
    r125 = DYMsg(r122, @selector(effect));
    if (r125) goto label_0x4f24cc;
    r126 = DYMsg(r122, @selector(bounds));
    r127 = DYCallSDK(CGRectIsEmpty, r126, &local_0x330);
    if ((r127 & 1)) goto label_0x4f24d0;
    r128 = DYMsg(objc_getClass("UIGlassContainerEffect"), @selector(new));
    r129 = DYMsg(r128, @selector(setSpacing:), &local_0x330);
    r130 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x2b0);

label_0x4f24d0: ;
    r131 = DYMsg(r122, @selector(contentView));
    if (!v4) goto label_0x4f27c0;
    r132 = DYMsg(arg1, @selector(middleItems));
    r133 = DYMsg(r132, @selector(mutableCopy));
    r134 = NSArray0__struct.mutableCopy;
    r135 = DYMsg(arg1, @selector(primaryItem));
    if (!0) goto label_0x4f2664;
    if (!r135) goto label_0x4f2664;
    r136 = DYMsg(arg1, @selector(primaryItem));
    r137 = DYMsg(r132, @selector(indexOfObjectIdenticalTo:), r136);
    r138 = DYMsg(NSArray0__struct, @selector(indexOfObjectIdenticalTo:), 0);
    r139 = DYMsg(r132, @selector(count));
    r140 = NSArray0__struct.count;
    tmp141 = (((((r139 - r137) < (r140 - r138)) ? (r139 - r137) : (r140 - r138)) > -((r137 < r138) ? DYVal(r137 ) : DYVal(r138))) ? (((r139 - r137) < (r140 - r138)) ? (r139 - r137) : (r140 - r138)) : (((r137 < r138) ? DYVal(r137 ) : DYVal(r138)) + 1));
    if (!(((r137 < r138) ? DYVal(r137 ) : DYVal(r138)) + tmp141)) goto label_0x4f2664;

label_0x4f25c8: ;
    r142 = DYMsg(r132, @selector(objectAtIndexedSubscript:), v2);
    r143 = DYMsg(NSArray0__struct, @selector(objectAtIndexedSubscript:), (r138 - ((r137 < r138) ? DYVal(r137 ) : DYVal(r138))));
    r144 = DYMsg(r142, @selector(source));
    r145 = DYMsg(r143, @selector(source));
    r146 = DYMsg(r5, @selector(moveSlotFromSource:toSource:), r144, r145);
    if (!r146) goto label_0x4f2640;
    r147 = DYMsg(r133, @selector(removeObjectIdenticalTo:), r142);
    r148 = DYMsg(r134, @selector(removeObjectIdenticalTo:), r143);
    if ((v8 - 1)) goto label_0x4f25c8;
    r149 = DYMsg(r133, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x330, 16);
    if (!r149) goto label_0x4f26f8;

label_0x4f2684: ;

label_0x4f2688: ;
    if ((*DYVal(v8)) == (*(v8 - 1))) goto label_0x4f2698;
    r150 = DYCallSDK(objc_enumerationMutation, r133);

label_0x4f2698: ;
    r151 = hook_or_fn_0x4f3188(v8[0], r117);
    if (!r151) goto label_0x4f26dc;
    r152 = DYMsg(v8[0], @selector(source));
    r153 = DYMsg(r151, @selector(frame));
    r154 = DYMsg(r5, @selector(retireGlassFor:toFrame:), r152, v3);
    if ((0 + 1) < r149) goto label_0x4f2688;
    r155 = DYMsg(r133, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x330, 16);
    if (r155) goto label_0x4f2684;
    r156 = DYMsg(r134, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x2b0, 16);
    if (!r156) goto label_0x4f2794;

label_0x4f271c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4f272c;
    r157 = DYCallSDK(objc_enumerationMutation, r134);

label_0x4f272c: ;
    r158 = hook_or_fn_0x4f3188(v8[0], r117);
    if (!r158) goto label_0x4f2774;
    r159 = DYMsg(v8[0], @selector(source));
    r160 = DYMsg(r158, @selector(frame));
    r161 = DYMsg(r5, @selector(prepareGlassFor:in:fromFrame:), r159, r131, v4);
    if ((0 + 1) < r156) goto label_0x4f2720;
    r162 = DYMsg(r134, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x2b0, 16);
    if (r162) goto label_0x4f271c;

label_0x4f27c0: ;
    r163 = DYMsg(r117, @selector(count));
    r164 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r163);
    r165 = DYMsg(r117, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x1a8, 16);
    if (!r165) goto label_0x4f28f4;

label_0x4f2810: ;

label_0x4f2814: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4f2824;
    r166 = DYCallSDK(objc_enumerationMutation, r117);

label_0x4f2824: ;
    r167 = DYMsg(v8[0], @selector(source));
    r168 = DYMsg(v8[0], @selector(frame));
    r169 = DYMsg(r5, @selector(placeGlassFor:in:frame:shape:radius:interactive:tint:), r167, r131, 0, 0, 0, v7, v8);
    if (!r169) goto label_0x4f28d0;
    if (((v8[0] != v9) ? 1 : (0 + 1)) != 1) goto label_0x4f28b4;
    r170 = DYMsg(v8[0], @selector(frame));
    r171 = DYMsg(objc_getClass("DKNoteGlassHit"), @selector(hitWithRect:target:), r167, r131);
    r172 = DYMsg(r164, @selector(addObject:), r171);

label_0x4f28b4: ;
    if (((v8[0] != 0) ? 0 : objc_getClass("NSMutableArray")) != 1) goto label_0x4f28d0;
    r173 = DYMsg(r5, @selector(maskView:toGlass:), r167, r169);
    if ((0 + 1) < r165) goto label_0x4f2814;
    r174 = DYMsg(r117, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x1a8, 16);
    if (r174) goto label_0x4f2810;

label_0x4f28f4: ;
    r175 = DYMsg(arg1, @selector(setMiddleItems:), NSArray0__struct);
    r176 = DYMsg(arg1, @selector(setPrimaryItem:), 0);
    r177 = hook_or_fn_0x4efd04(arg0, r164, 0);
    r178 = hook_or_fn_0x4effa4(arg0, 1, 0);
    r179 = DYMsg(r5, @selector(end));
    r180 = hook_or_fn_0x4f3278(arg0, arg1, 0);
    r181 = hook_or_fn_0x4f3770(arg0, 0, 0);
    r182 = DYMsg(arg1, @selector(setSyncing:), 0);
    if (stack_chk_guard != v8) goto label_0x4f2a0c;
    return arg0;
    r183 = DYCallSDK(CGRectGetMinX, arg0, 0, 0);
    r184 = DYCallSDK(CGRectGetWidth, r183, 0, 0);
    r185 = hook_or_fn_0x4f2f44(arg1, arg0, 0);
    if (!r164) goto label_0x4f29f0;
    r186 = hook_or_fn_0x4f2ef8(arg1, arg0, 0);
    goto label_0x4f29f4;

label_0x4f29f0: ;

label_0x4f29f4: ;
    r187 = DYCallSDK(CGRectGetMinX);
    goto label_0x4f1df0;

label_0x4f2a0c: ;

label_0x4f1acc: ;
label_0x4f1c74: ;
label_0x4f1c78: ;
label_0x4f1c7c: ;
label_0x4f1e34: ;
label_0x4f1e60: ;
label_0x4f1eb8: ;
label_0x4f1f04: ;
label_0x4f2028: ;
label_0x4f2168: ;
label_0x4f216c: ;
label_0x4f2188: ;
label_0x4f2198: ;
label_0x4f21b0: ;
label_0x4f21f0: ;
label_0x4f2290: ;
label_0x4f244c: ;
label_0x4f24cc: ;
label_0x4f2640: ;
label_0x4f2664: ;
label_0x4f26dc: ;
label_0x4f26f8: ;
label_0x4f2720: ;
label_0x4f2774: ;
label_0x4f2794: ;
label_0x4f28d0: ;
label_0x4f29a8: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKNoteNativeGlassState

@implementation DKNoteNativeGlassState

// [0x4f0324..0x4f0368]
- (void)dealloc {
    DYVal r1, r2;
    r1 = hook_or_fn_0x02d0ac(*(self + 0x20));
    r2 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DKNoteNativeGlassState")), @selector(dealloc));
    return;
}

// [0x4f0368..0x4f036c]
- (id)parts {
    return self->_parts;
}

// [0x4f036c..0x4f0388]
- (void)setParts:(id)parts {
    self->_parts = parts;
    return;
}

// [0x4f0388..0x4f039c]
- (id)middle {
    return self->_middle;
}

// [0x4f039c..0x4f03a0]
- (void)setMiddle:(id)middle {
    self->_middle = middle;
    return;
}

// [0x4f03a0..0x4f03b4]
- (id)listHeader {
    return self->_listHeader;
}

// [0x4f03b4..0x4f03b8]
- (void)setListHeader:(id)listHeader {
    self->_listHeader = listHeader;
    return;
}

// [0x4f03b8..0x4f03bc]
- (id)glassContainer {
    return self->_glassContainer;
}

// [0x4f03bc..0x4f03d8]
- (void)setGlassContainer:(id)glassContainer {
    self->_glassContainer = glassContainer;
    return;
}

// [0x4f03d8..0x4f03dc]
- (id)middleItems {
    return self->_middleItems;
}

// [0x4f03dc..0x4f03e0]
- (void)setMiddleItems:(id)middleItems {
    self->_middleItems = middleItems;
    return;
}

// [0x4f03e0..0x4f03e4]
- (id)primaryItem {
    return self->_primaryItem;
}

// [0x4f03e4..0x4f0400]
- (void)setPrimaryItem:(id)primaryItem {
    self->_primaryItem = primaryItem;
    return;
}

// [0x4f0400..0x4f0404]
- (BOOL)syncing {
    return self->_syncing;
}

// [0x4f0404..0x4f0408]
- (void)setSyncing:(BOOL)syncing {
    self->_syncing = syncing;
    return;
}

// [0x4f0408..0x4f040c]
- (BOOL)followBorderCleared {
    return self->_followBorderCleared;
}

// [0x4f040c..0x4f0410]
- (void)setFollowBorderCleared:(BOOL)followBorderCleared {
    self->_followBorderCleared = followBorderCleared;
    return;
}


@end
