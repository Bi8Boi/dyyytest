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
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x4f072c;
    r3 = [(id)arg0 window];
    if (!r3) goto label_0x4f072c;
    r4 = hook_or_fn_0x038560(r3, 26, 0, 0);
    if (!r4) goto label_0x4f072c;
    r5 = [(id)g_data_0x891908 addObject:arg0];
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
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x4f07dc;
    r3 = hook_or_fn_0x038560(r2, 26, 0, 0);
    if (!r3) goto label_0x4f07dc;
    r4 = [(id)g_data_0x891908 addObject:arg0];
    r5 = hook_or_fn_0x4f0c80(arg0, 26, arg0, 0);
    r6 = hook_or_fn_0x4f0ba0(arg0, 26, arg0, 0);
    r7 = [(id)arg0 window];
    if (!r7) goto label_0x4f07d0;
    if (!r6) goto label_0x4f07c4;
    r8 = [(id)r6 middleItems];
    r9 = [(id)r8 count];
    if (r9 >= 2) goto label_0x4f07e4;

label_0x4f07c8: ;
    r10 = hook_or_fn_0x4f33ec(arg0);

label_0x4f07d0: ;
    return r6;

label_0x4f07dc: ;
    return v0;

label_0x4f07e4: ;
    r11 = [(id)r6 parts];
    r12 = [(id)r11 search];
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
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x4f08bc;
    r3 = hook_or_fn_0x4efcdc(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x4f08bc;
    r4 = hook_or_fn_0x038560(r3, 26, 0, 0);
    if (!r4) goto label_0x4f08bc;
    r5 = hook_or_fn_0x4f0ba0(arg0, 26, 0, 0);
    r6 = [(id)r5 parts];
    r7 = [(id)r6 visibleMiddle];
    r8 = [(id)r5 middle];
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
    r2 = [NSThread isMainThread];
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
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x4f09e8;
    r3 = hook_or_fn_0x4efcdc(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x4f09e8;
    r4 = hook_or_fn_0x4f0b2c(arg0, arg1, arg2, arg3);
    if (!r4) goto label_0x4f09e4;
    r5 = [(id)r4 window];
    if (!r5) goto label_0x4f09e4;
    r6 = hook_or_fn_0x4f0ba0(r4, arg1, arg2, arg3);
    r7 = [(id)r6 syncing];
    if ((r7 & 1)) goto label_0x4f09e0;
    r8 = hook_or_fn_0x038560(r7, 26, 0, 0);
    if (!r8) goto label_0x4f09e0;
    *&local_0x28 = /* weak */ r4;
    r9 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, 0, 0);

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
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x4f0a98;
    r3 = hook_or_fn_0x4efcdc(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x4f0a98;
    r4 = hook_or_fn_0x4f0b2c(arg0, arg1, arg2, arg3);
    r5 = hook_or_fn_0x4f0ba0(r4, arg1, arg2, arg3);
    r6 = [(id)r5 syncing];
    if ((r6 & 1)) goto label_0x4f0a88;
    r7 = [(id)r5 parts];
    r8 = [(id)r7 follow];
    if (r8 != arg0) goto label_0x4f0a84;
    r9 = hook_or_fn_0x4f0bc8(r5, arg1, arg2, arg3);
    r10 = [(id)r4 setNeedsLayout];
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
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x4f0b10;
    r3 = hook_or_fn_0x4f0b2c(1, arg1, arg2, arg3);
    if (!r3) goto label_0x4f0b18;
    r4 = [1 convertPoint:r3 toView:arg3];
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
    r1 = [(id)arg0 superview];
    if (!r1) goto label_0x4f0b8c;

label_0x4f0b5c: ;
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, g_data_0x891910);
    if ((r2 & 1)) goto label_0x4f0b88;
    r3 = [(id)r1 superview];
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf70, arg2, arg3);

label_0x4f0bc4: ;
    return v0;
}

// [0x4f0bc8..0x4f0c40]
DYVal hook_or_fn_0x4f0bc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    double d0 = 0.0;
    r1 = [(id)arg0 parts];
    r2 = [(id)r1 follow];
    r3 = [(id)r2 layer];
    r4 = [(id)r3 borderWidth];
    if (d0 == 0.0) goto label_0x4f0c30;
    r5 = [(id)r3 setBorderWidth:0.0];
    r6 = [(id)arg0 setFollowBorderCleared:1];
    return arg0;

label_0x4f0c30: ;
    return (DYVal)DYVal();
}

// [0x4f0c40..0x4f0c80]
DYVal hook_or_fn_0x4f0c40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!*(arg0 + 0x20)) goto label_0x4f0c74;
    r1 = [(id)*(arg0 + 0x20) window];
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
    r2 = [(id)r1 syncing];
    if ((r2 & 1)) goto label_0x4f1754;
    r3 = hook_or_fn_0x4efcdc(r2, v30, arg2, arg3);
    if (!r3) goto label_0x4f1540;
    r4 = [(id)r1 glassContainer];
    r5 = [(id)arg0 bounds];
    r6 = DY_SDK_CALL(CGRectGetWidth, r5, v30, arg2, arg3);
    r7 = [(id)arg0 bounds];
    r8 = DY_SDK_CALL(CGRectGetHeight, r7, v30, arg2, arg3);
    r9 = [(id)arg0 window];
    if (!r9) goto label_0x4f0d30;
    r10 = [(id)arg0 window];
    r11 = [(id)r10 safeAreaInsets];
    goto label_0x4f0d38;
    r12 = [(id)arg0 safeAreaInsets];
    if (d9 > 200) goto label_0x4f0d60;
    if (d10 <= (d1 + 34)) goto label_0x4f0d68;

label_0x4f0d60: ;
    goto label_0x4f14c0;

label_0x4f0d68: ;
    r13 = [DKNoteNativeParts new];
    r14 = [(id)arg0 subviews];
    r15 = [(id)r14 countByEnumeratingWithState:&local_0x2b0 objects:&local_0x6f0 count:16];
    if (!r15) goto label_0x4f10cc;

label_0x4f0df8: ;

label_0x4f0dfc: ;
    if ((*v8) == DITopDropCustomizeVC) goto label_0x4f0e0c;
    r16 = DY_SDK_CALL(objc_enumerationMutation, r14);

label_0x4f0e0c: ;
    if (v8[0] == r4) goto label_0x4f0f80;
    r17 = hook_or_fn_0x02cef0(v8[0]);
    r18 = DY_SDK_CALL(CGRectGetHeight, r17);
    if (d0 > d8) goto label_0x4f0f80;
    r19 = DY_SDK_CALL(CGRectGetWidth, r18);
    if (d0 > d13) goto label_0x4f0f80;
    if (d0 <= 20) goto label_0x4f0e60;
    r20 = DY_SDK_CALL(CGRectGetMinY, r19);
    if (d0 > 20) goto label_0x4f0f80;
    r21 = [v8[0] subviews];
    r22 = [(id)r21 countByEnumeratingWithState:&local_0x270 objects:&local_0x670 count:16];
    if (!r22) goto label_0x4f0f74;

label_0x4f0e9c: ;

label_0x4f0ea0: ;
    if ((*v8) == (*v8)) goto label_0x4f0eb0;
    r23 = DY_SDK_CALL(objc_enumerationMutation, r21);

label_0x4f0eb0: ;
    r24 = [UIImageView class];
    r25 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r24);
    if (!(r25 & 1)) goto label_0x4f0f40;
    r26 = hook_or_fn_0x02cef0(v8[0], r24);
    r27 = DY_SDK_CALL(CGRectIsEmpty, r26, r24);
    if ((r27 & 1)) goto label_0x4f0f3c;
    r28 = DY_SDK_CALL(CGRectGetMidX, r27, r24);
    if (d0 <= d15) goto label_0x4f0f14;
    if (!0) goto label_0x4f0f08;
    r29 = hook_or_fn_0x02cef0(0, r24);
    r30 = DY_SDK_CALL(CGRectGetMidX, r29, r24);
    if (d9 <= d0) goto label_0x4f0f14;

label_0x4f0f14: ;
    if (d9 <= d14) goto label_0x4f0f3c;
    if (!0) goto label_0x4f0f30;
    r31 = hook_or_fn_0x02cef0(0);
    r32 = DY_SDK_CALL(CGRectGetMidX, r31);
    if (d9 <= d0) goto label_0x4f0f3c;
    if ((0 + 1) < r22) goto label_0x4f0ea0;
    r33 = [(id)r21 countByEnumeratingWithState:&local_0x270 objects:&local_0x670 count:16];
    if (r33) goto label_0x4f0e9c;
    if (v8[0]) goto label_0x4f0fac;
    goto label_0x4f0f7c;
    if ((0 + 1) < r15) goto label_0x4f0dfc;
    r34 = [(id)r14 countByEnumeratingWithState:&local_0x2b0 objects:&local_0x6f0 count:16];
    if (r34) goto label_0x4f0df8;
    goto label_0x4f14b4;

label_0x4f0fac: ;
    r35 = [(id)r13 setBack:r14];
    r36 = [(id)r13 setSearch:0];
    if (!v8[0]) goto label_0x4f10d8;
    r37 = [(id)arg0 subviews];
    r38 = [(id)r37 countByEnumeratingWithState:&local_0x230 objects:&local_0x5f0 count:16];
    if (!r38) goto label_0x4f10f4;

label_0x4f1014: ;

label_0x4f1018: ;
    if ((*v8) == (*v8)) goto label_0x4f1028;
    r39 = DY_SDK_CALL(objc_enumerationMutation, r37);

label_0x4f1028: ;
    if (v8[0] == v8[0]) goto label_0x4f10ac;
    r40 = [v8[0] class];
    r41 = [UIView class];
    if (r40 != r41) goto label_0x4f10ac;
    r42 = hook_or_fn_0x02cef0(v8[0]);
    r43 = DY_SDK_CALL(CGRectGetHeight, r42);
    if (d0 <= 0.0) goto label_0x4f10ac;
    r44 = DY_SDK_CALL(CGRectGetHeight, r43);
    if (d0 hi d13) goto label_0x4f10ac;
    r45 = DY_SDK_CALL(CGRectGetWidth, r44);
    r46 = [(id)arg0 bounds];
    r47 = DY_SDK_CALL(CGRectGetWidth, r46);
    if (d12 < d0) goto label_0x4f10ac;
    r48 = DY_SDK_CALL(CGRectGetMaxY, r47);
    r49 = [(id)arg0 bounds];
    r50 = DY_SDK_CALL(CGRectGetMaxY, r49);
    if (d8 >= (d0 + d14)) goto label_0x4f10ec;
    if ((0 + 1) < r38) goto label_0x4f1018;
    r51 = [(id)r37 countByEnumeratingWithState:&local_0x230 objects:&local_0x5f0 count:16];
    if (r51) goto label_0x4f1014;
    goto label_0x4f10f4;

label_0x4f10cc: ;
    goto label_0x4f14b4;

label_0x4f10d8: ;
    goto label_0x4f14b8;
    r52 = [(id)r13 setSeparator:v8[0]];
    r53 = [v8[0] subviews];
    r54 = [(id)r53 countByEnumeratingWithState:&local_0x1f0 objects:&local_0x570 count:16];
    if (!r54) goto label_0x4f121c;

label_0x4f1134: ;

label_0x4f1138: ;
    if ((*v8) == (*v8)) goto label_0x4f1148;
    r55 = DY_SDK_CALL(objc_enumerationMutation, r53);

label_0x4f1148: ;
    r56 = [v8[0] subviews];
    r57 = [(id)r56 countByEnumeratingWithState:&local_0x1b0 objects:&local_0x4f0 count:16];
    if (!r57) goto label_0x4f11fc;

label_0x4f1180: ;

label_0x4f1184: ;
    if ((*v8) == (*v8)) goto label_0x4f1194;
    r58 = DY_SDK_CALL(objc_enumerationMutation, r56);

label_0x4f1194: ;
    r59 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], g_data_0x891918);
    if (!(r59 & 1)) goto label_0x4f11b4;
    r60 = [(id)r13 setAuthor:v8[0]];
    goto label_0x4f11e0;

label_0x4f11b4: ;
    r61 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], g_data_0x891920);
    if (!(r61 & 1)) goto label_0x4f11cc;
    r62 = [(id)r13 setRecommend:v8[0]];
    goto label_0x4f11e0;

label_0x4f11cc: ;
    r63 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], g_data_0x891928);
    if (!(r63 & 1)) goto label_0x4f11e0;
    r64 = [(id)r13 setSegmented:v8[0]];
    if ((0 + 1) < r57) goto label_0x4f1184;
    r65 = [(id)r56 countByEnumeratingWithState:&local_0x1b0 objects:&local_0x4f0 count:16];
    if (r65) goto label_0x4f1180;
    if ((0 + 1) < r54) goto label_0x4f1138;
    r66 = [(id)r53 countByEnumeratingWithState:&local_0x1f0 objects:&local_0x570 count:16];
    if (r66) goto label_0x4f1134;
    r67 = [(id)r13 author];
    r68 = [(id)r67 subviews];
    r69 = [(id)r68 countByEnumeratingWithState:&local_0x170 objects:&local_0x470 count:16];
    if (!r69) goto label_0x4f12e8;

label_0x4f1268: ;

label_0x4f126c: ;
    if ((*v8) == (*r54)) goto label_0x4f127c;
    r70 = DY_SDK_CALL(objc_enumerationMutation, r68);

label_0x4f127c: ;
    r71 = [UIImageView class];
    r72 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r71);
    if (!(r72 & 1)) goto label_0x4f129c;
    r73 = [(id)r13 setAvatar:v8[0]];
    goto label_0x4f12cc;

label_0x4f129c: ;
    r74 = [UILabel class];
    r75 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r74);
    if (!(r75 & 1)) goto label_0x4f12b8;
    r76 = [(id)r13 setName:v8[0]];
    goto label_0x4f12cc;

label_0x4f12b8: ;
    r77 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], g_data_0x891940);
    if (!(r77 & 1)) goto label_0x4f12cc;
    r78 = [(id)r13 setFollow:v8[0]];
    if ((0 + 1) < r69) goto label_0x4f126c;
    r79 = [(id)r68 countByEnumeratingWithState:&local_0x170 objects:&local_0x470 count:16];
    if (r79) goto label_0x4f1268;
    r80 = [(id)r13 recommend];
    r81 = [(id)r80 subviews];
    r82 = [(id)r81 countByEnumeratingWithState:&local_0x130 objects:&local_0x3f0 count:16];
    if (!r82) goto label_0x4f137c;

label_0x4f132c: ;

label_0x4f1330: ;
    if ((*v8) == (*v8)) goto label_0x4f1340;
    r83 = DY_SDK_CALL(objc_enumerationMutation, r81);

label_0x4f1340: ;
    r84 = [UILabel class];
    r85 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r84);
    if (!(r85 & 1)) goto label_0x4f1360;
    r86 = [(id)r13 setTitle:v8[0]];
    if ((0 + 1) < r82) goto label_0x4f1330;
    r87 = [(id)r81 countByEnumeratingWithState:&local_0x130 objects:&local_0x3f0 count:16];
    if (r87) goto label_0x4f132c;
    r88 = [(id)r13 segmented];
    r89 = [(id)r88 subviews];
    r90 = [(id)r89 countByEnumeratingWithState:&local_0xf0 objects:&local_0x370 count:16];
    if (!r90) goto label_0x4f149c;

label_0x4f13d0: ;

label_0x4f13d8: ;
    if ((*v8) == (*v8)) goto label_0x4f13e8;
    r91 = DY_SDK_CALL(objc_enumerationMutation, r89);

label_0x4f13e8: ;
    r92 = [UICollectionView class];
    r93 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r92);
    if (!(r93 & 1)) goto label_0x4f1480;
    r94 = [v8[0] subviews];
    r95 = [(id)r94 countByEnumeratingWithState:&local_0xb0 objects:&local_0x2f0 count:16];
    if (!r95) goto label_0x4f1478;

label_0x4f1430: ;
    if ((*v8) == (*v8)) goto label_0x4f1440;
    r96 = DY_SDK_CALL(objc_enumerationMutation, r94);

label_0x4f1440: ;
    r97 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], g_data_0x891938);
    if (!(r97 & 1)) goto label_0x4f145c;
    r98 = [(id)r13 setIndicator:v8[0]];
    if ((0 + 1) < r95) goto label_0x4f1434;
    r99 = [(id)r94 countByEnumeratingWithState:&local_0xb0 objects:&local_0x2f0 count:16];
    if (r99) goto label_0x4f1430;
    if ((0 + 1) < r90) goto label_0x4f13d8;
    r100 = [(id)r89 countByEnumeratingWithState:&local_0xf0 objects:&local_0x370 count:16];
    if (r100) goto label_0x4f13d0;

label_0x4f14b4: ;
    if (!r13) goto label_0x4f1540;
    if (r1) goto label_0x4f14f4;
    r101 = [DKNoteNativeGlassState new];
    r102 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf70, r101, 1);

label_0x4f14f4: ;
    r103 = [(id)r13 visibleMiddle];
    r104 = [(id)r101 parts];
    if (!r104) goto label_0x4f158c;
    r105 = [(id)r101 middle];
    goto label_0x4f1594;

label_0x4f1540: ;
    if (!(r103 != r105)) goto label_0x4f1754;
    r106 = [UIView performWithoutAnimation:&local_0x80];
    goto label_0x4f1750;

label_0x4f158c: ;
    r107 = [UIView inheritedAnimationDuration];
    if (!0) goto label_0x4f161c;
    if (d8 > 0.0) goto label_0x4f161c;
    r108 = hook_or_fn_0x4f180c(r103);
    if (!r108) goto label_0x4f15d0;
    goto label_0x4f15f8;

label_0x4f15d0: ;
    r109 = [(r103 != r105) middle];
    r110 = hook_or_fn_0x4f180c(r109);
    if (!r110) goto label_0x4f161c;

label_0x4f15f8: ;
    r111 = [(id)r110 timingFunction];
    if (!r111) goto label_0x4f163c;
    goto label_0x4f1660;

label_0x4f161c: ;
    r112 = hook_or_fn_0x4f1930(arg0, (r103 != r105), (r103 != r105), r103);
    goto label_0x4f174c;

label_0x4f163c: ;
    r113 = [CAMediaTimingFunction functionWithName:(*kCAMediaTimingFunctionDefault)];
    r114 = [(id)r113 getControlPointAtIndex:1 values:&local_0x6f0];
    r115 = [(id)r113 getControlPointAtIndex:2 values:&local_0x670];
    r116 = [[UICubicTimingParameters alloc] initWithControlPoint1:2 controlPoint2:&local_0x670];
    r117 = [(id)r110 duration];
    r118 = [[UIViewPropertyAnimator alloc] initWithDuration:r116 timingParameters:&local_0x670];
    r119 = [(id)r118 addAnimations:&local_0x40];
    r120 = [(id)r118 startAnimation];
    if ((*stack_chk_guard) != &hook_or_fn_0x4f191c) goto label_0x4f1770;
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
    r1 = [arg0[0x20] setSyncing:1];
    r2 = [DKChatGlassStore removeStoreForOwner:arg0[0x28]];
    r3 = [arg0[0x20] glassContainer];
    r4 = [(id)r3 removeFromSuperview];
    r5 = hook_or_fn_0x4f2a10(arg0[0x20], 0, arg0[0x28], arg3);
    r6 = hook_or_fn_0x4f3278(r5, 0, 0, arg3);
    r7 = hook_or_fn_0x4f3770(arg0[0x28], 0, 0, arg3);
    r8 = hook_or_fn_0x4efd04(arg0[0x28], 0, 0, arg3);
    r9 = hook_or_fn_0x4effa4(arg0[0x28], 0, 0, arg3);
    return DY_SDK_CALL(objc_setAssociatedObject, arg0[0x28], 0x88bf70, 0, 1);
}

// [0x4f180c..0x4f191c] // Refs: CAPropertyAnimation
DYVal hook_or_fn_0x4f180c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d8 = 0.0;
    r1 = [(id)arg0 layer];
    r2 = [(id)r1 animationKeys];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x4f18f8;

label_0x4f1860: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4f1870;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = [(id)arg0 layer];
    r6 = [(id)r5 animationForKey:(*v8)[0]];
    r7 = [CAPropertyAnimation class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r7, (*v8)[0]);
    if (!(r8 & 1)) goto label_0x4f18e0;
    r9 = [(id)r6 keyPath];
    r10 = [(id)r9 isEqualToString:@"opacity"];
    if (!(r10 & 1)) goto label_0x4f18dc;
    r11 = [(id)r6 duration];
    if (d8 > 0.0) goto label_0x4f18fc;
    goto label_0x4f18e0;
    if ((0 + 1) < r3) goto label_0x4f1864;
    r12 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r12) goto label_0x4f1860;

label_0x4f18f8: ;
    if ((*stack_chk_guard) != v8) goto label_0x4f1918;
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
    r1 = [(id)arg1 setSyncing:1];
    r2 = hook_or_fn_0x4f2a10(arg1, arg2, 1, arg3);
    r3 = [(id)arg1 setParts:arg2];
    r4 = [(id)arg1 setMiddle:arg3];
    r5 = [DKChatGlassStore storeForOwner:arg0 create:1];
    r6 = hook_or_fn_0x457224(arg0, arg2, arg0, 1);
    r7 = DKPrefBool(@"DYInsNoteDetailGlassClear", arg2, arg0, 1);
    r8 = [(id)r5 beginWithClear:r7 style:((r6 == 0) ? 1 : (1 + 1)) animateSlotChanges:v4];
    r9 = [(id)r5 clearBackingOfView:arg0];
    r10 = [(id)arg2 separator];
    r11 = hook_or_fn_0x02d0ac(r10, arg2, arg0, ((r6 == 0) ? 1 : (1 + 1)));
    r12 = [(id)arg2 indicator];
    r13 = hook_or_fn_0x02d0ac(r12, arg2, arg0, ((r6 == 0) ? 1 : (1 + 1)));
    r14 = hook_or_fn_0x4f0bc8(arg1, arg2, arg0, ((r6 == 0) ? 1 : (1 + 1)));
    r15 = [(id)arg2 back];
    r16 = [(id)r15 superview];
    if (!r16) goto label_0x4f1a74;
    if (r16 == arg0) goto label_0x4f1a74;
    r17 = hook_or_fn_0x4f2cdc(r16, arg0, arg0, ((r6 == 0) ? 1 : (1 + 1)));
    goto label_0x4f1a94;

label_0x4f1a74: ;
    r18 = [(id)arg2 back];
    r19 = hook_or_fn_0x4f2cdc(r18, arg0);

label_0x4f1a94: ;
    r20 = [(id)arg0 window];
    if (!r20) goto label_0x4f1acc;
    r21 = [(id)arg0 window];
    r22 = [(id)r21 safeAreaInsets];
    goto label_0x4f1ad4;
    r23 = [(id)arg0 safeAreaInsets];

label_0x4f1ad4: ;
    r24 = DY_SDK_CALL(CGRectGetMidY, r20);
    r25 = [(id)arg0 bounds];
    r26 = DY_SDK_CALL(CGRectGetMinX, r25);
    r27 = [(id)arg0 bounds];
    r28 = DY_SDK_CALL(CGRectGetMaxX, r27);
    r29 = [(id)arg2 back];
    r30 = hook_or_fn_0x4f2d48(r29, arg0);
    r31 = [(id)arg2 search];
    if (!r31) goto label_0x4f1b9c;
    r32 = [(id)arg2 search];
    r33 = hook_or_fn_0x4f2d48(r32, arg0);

label_0x4f1b9c: ;
    r34 = [(id)arg2 back];
    r35 = hook_or_fn_0x4f2ef8(r34);
    r36 = [(id)arg2 search];
    if (!r36) goto label_0x4f1c0c;
    r37 = [(id)arg2 search];
    r38 = [(id)r37 isHidden];
    if (!(r38 & 1)) goto label_0x4f1c14;
    goto label_0x4f1c78;

label_0x4f1c0c: ;
    goto label_0x4f1c7c;

label_0x4f1c14: ;
    r39 = [(id)arg2 search];
    r40 = [(id)r39 alpha];
    if (d0 <= 0.01) goto label_0x4f1c70;
    r41 = [(id)arg2 search];
    r42 = hook_or_fn_0x4f2ef8(r41);
    goto label_0x4f1c74;

label_0x4f1c70: ;
    if (!arg3) goto label_0x4f1ccc;
    r43 = [(id)arg2 author];
    r44 = [(id)arg2 segmented];
    if (arg3 == r43) goto label_0x4f1cdc;
    goto label_0x4f1cd4;

label_0x4f1ccc: ;

label_0x4f1cd4: ;
    goto label_0x4f1d00;

label_0x4f1cdc: ;
    r45 = [NSMutableArray arrayWithCapacity:3];

label_0x4f1d00: ;
    r46 = DY_SDK_CALL(CGRectGetMaxX);
    r47 = DY_SDK_CALL(CGRectGetMinX, r46);
    r48 = [(id)arg2 avatar];
    if (!r48) goto label_0x4f1da4;
    r49 = [(id)r48 isHidden];
    if ((r49 & 1)) goto label_0x4f1da4;
    r50 = hook_or_fn_0x4f2f44(r48, arg0);
    if (!r45) goto label_0x4f1d90;
    r51 = hook_or_fn_0x4f2ef8(r48, arg0);
    r52 = [(id)r45 addObject:r51];

label_0x4f1d90: ;
    r53 = DY_SDK_CALL(CGRectGetMaxX);

label_0x4f1da4: ;
    r54 = [(id)arg2 follow];
    r55 = hook_or_fn_0x4f2cdc(r54, arg0);
    if (!r54) goto label_0x4f1dec;
    r56 = [(id)r54 isHidden];
    if ((r56 & 1)) goto label_0x4f1dec;
    r57 = [(id)r54 alpha];
    if (d0 <= 0.01) goto label_0x4f1dec;
    r58 = DY_SDK_CALL(CGRectIsEmpty, r57, arg0);
    if (!(r58 & 1)) goto label_0x4f29a8;

label_0x4f1dec: ;

label_0x4f1df0: ;
    r59 = [(id)arg2 name];
    r60 = hook_or_fn_0x4f3040(r59);
    if (d0 ls 0.0) goto label_0x4f1e34;
    if (d10 ls 0.0) goto label_0x4f1e34;
    r61 = [(id)r59 isHidden];
    if (!r61) goto label_0x4f21f0;
    r62 = hook_or_fn_0x02cf4c(r59, &local_0x330);
    if (!0) goto label_0x4f1e60;

label_0x4f1e58: ;
    r63 = [(id)r45 addObject:0];
    if (!1) goto label_0x4f1f24;
    r64 = [(id)r45 countByEnumeratingWithState:&local_0xe0 objects:&local_0x230 count:16];
    if (!r64) goto label_0x4f228c;

label_0x4f1eb4: ;
    if ((*v8) == (*1)) goto label_0x4f1ec4;
    r65 = DY_SDK_CALL(objc_enumerationMutation, r45);

label_0x4f1ec4: ;
    r66 = [v8[0] source];
    r67 = [(id)arg2 name];
    if (r66 != r67) goto label_0x4f1f04;
    if ((0 + 1) < r64) goto label_0x4f1eb8;
    r68 = [(id)r45 countByEnumeratingWithState:&local_0xe0 objects:&local_0x230 count:16];
    if (r68) goto label_0x4f1eb4;
    goto label_0x4f2290;

label_0x4f1f24: ;
    if (!arg3) goto label_0x4f1f4c;
    r69 = [(id)arg2 recommend];
    if (arg3 == r69) goto label_0x4f229c;

label_0x4f1f4c: ;
    if (!0) goto label_0x4f2388;
    r70 = [(id)arg2 segmented];
    r71 = [NSMutableArray array];
    r72 = [(id)r70 subviews];
    r73 = [(id)r72 countByEnumeratingWithState:&local_0x160 objects:&local_0x330 count:16];
    if (!r73) goto label_0x4f21b0;

label_0x4f1fc4: ;

label_0x4f1fcc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4f1fdc;
    r74 = DY_SDK_CALL(objc_enumerationMutation, r72);

label_0x4f1fdc: ;
    r75 = [UICollectionView class];
    r76 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r75);
    if (!(r76 & 1)) goto label_0x4f2198;
    r77 = [v8[0] subviews];
    r78 = [(id)r77 countByEnumeratingWithState:&local_0x120 objects:&local_0x2b0 count:16];
    if (!r78) goto label_0x4f2188;

label_0x4f2024: ;
    if ((*v8) == (*v8)) goto label_0x4f2034;
    r79 = DY_SDK_CALL(objc_enumerationMutation, r77);

label_0x4f2034: ;
    r80 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], g_data_0x891930);
    if (!(r80 & 1)) goto label_0x4f216c;
    r81 = [v8[0] isHidden];
    if ((r81 & 1)) goto label_0x4f216c;
    r82 = hook_or_fn_0x4f3084(v8[0], g_data_0x891930);
    r83 = hook_or_fn_0x4f3040(r82, g_data_0x891930);
    if (d0 ls 0.0) goto label_0x4f2168;
    r84 = hook_or_fn_0x4f2cdc(v8[0], arg0);
    r85 = [(id)r82 bounds];
    r86 = [(id)r82 numberOfLines];
    r87 = [(id)r82 textRectForBounds:r86 limitedToNumberOfLines:v3];
    r88 = DY_SDK_CALL(CGRectGetMidX, r87, arg0, r86);
    r89 = DY_SDK_CALL(CGRectGetMidY, r88, arg0, r86);
    r90 = [(id)r82 convertPoint:arg0 toView:v3];
    r91 = DY_SDK_CALL(CGRectInset, r90, arg0, arg0);
    r92 = DY_SDK_CALL(CGRectGetMinX, r91, arg0, arg0);
    r93 = DY_SDK_CALL(CGRectGetMaxX, r92, arg0, arg0);
    if (12 ls 0.0) goto label_0x4f2168;
    r94 = hook_or_fn_0x4f2ef8(v8[0], arg0, arg0);
    r95 = [(id)r71 addObject:r94];
    if ((0 + 1) < r78) goto label_0x4f2028;
    r96 = [(id)r77 countByEnumeratingWithState:&local_0x120 objects:&local_0x2b0 count:16];
    if (r96) goto label_0x4f2024;
    if ((0 + 1) < r82) goto label_0x4f1fcc;
    r97 = [(id)r72 countByEnumeratingWithState:&local_0x160 objects:&local_0x330 count:16];
    if (r97) goto label_0x4f1fc4;
    r98 = [(id)r71 sortUsingComparator:__global_block_0x4f3390];
    r99 = [(id)r71 firstObject];
    goto label_0x4f2390;
    r100 = hook_or_fn_0x4f2cdc(@selector(iconOnlyMode), arg0, __global_block_0x4f3390, &local_0x330);
    r101 = DY_SDK_CALL(CGRectGetMinY, r100, arg0, __global_block_0x4f3390, &local_0x330);
    r102 = DY_SDK_CALL(CGRectGetWidth, r101, arg0, __global_block_0x4f3390, &local_0x330);
    r103 = DY_SDK_CALL(CGRectGetHeight, r102, arg0, __global_block_0x4f3390, &local_0x330);
    r104 = hook_or_fn_0x4f2f44(@selector(iconOnlyMode), arg0, __global_block_0x4f3390, &local_0x330);
    if (!(0 + 1)) goto label_0x4f2278;
    r105 = hook_or_fn_0x4f2ef8(@selector(iconOnlyMode), arg0, __global_block_0x4f3390, &local_0x330);
    r106 = [(0 + 1) addObject:r105];

label_0x4f2278: ;
    if ((*v8)) goto label_0x4f1e58;
    goto label_0x4f1e60;

label_0x4f228c: ;
    goto label_0x4f2390;

label_0x4f229c: ;
    r107 = [(0 + 1) title];
    r108 = hook_or_fn_0x4f2cdc(r107, arg0);
    r109 = [(0 + 1) title];
    r110 = hook_or_fn_0x4f3040(r109, arg0);
    if (d13 <= 0.0) goto label_0x4f2388;
    r111 = DY_SDK_CALL(CGRectGetMidX, r109, arg0);
    r112 = [(0 + 1) title];
    r113 = hook_or_fn_0x4f2f44(r112, arg0);
    r114 = [(0 + 1) title];
    r115 = hook_or_fn_0x4f2ef8(r114, arg0);
    r116 = [NSArray arrayWithObjects:&local_0x228 count:1];
    goto label_0x4f2390;

label_0x4f2388: ;

label_0x4f2390: ;
    r117 = [NSMutableArray arrayWithObject:r35];
    r118 = [(id)r117 addObjectsFromArray:NSArray0__struct];
    if (!0) goto label_0x4f23bc;
    r119 = [(id)r117 addObject:0];

label_0x4f23bc: ;
    r120 = [(id)arg1 glassContainer];
    if (r120) goto label_0x4f244c;
    r121 = [UIView performWithoutAnimation:&local_0x330];
    r122 = [(id)arg1 glassContainer];
    r123 = [(id)arg0 bounds];
    r124 = [(id)r122 setFrame:CGRectMake(1.60807e-314, d1, d2, d3)];
    r125 = [(id)r122 effect];
    if (r125) goto label_0x4f24cc;
    r126 = [(id)r122 bounds];
    r127 = DY_SDK_CALL(CGRectIsEmpty, r126, &local_0x330);
    if ((r127 & 1)) goto label_0x4f24d0;
    r128 = [UIGlassContainerEffect new];
    r129 = [(id)r128 setSpacing:&local_0x330];
    r130 = [UIView performWithoutAnimation:&local_0x2b0];

label_0x4f24d0: ;
    r131 = [(id)r122 contentView];
    if (!v4) goto label_0x4f27c0;
    r132 = [(id)arg1 middleItems];
    r133 = [(id)r132 mutableCopy];
    r134 = NSArray0__struct.mutableCopy;
    r135 = [(id)arg1 primaryItem];
    if (!0) goto label_0x4f2664;
    if (!r135) goto label_0x4f2664;
    r136 = [(id)arg1 primaryItem];
    r137 = [(id)r132 indexOfObjectIdenticalTo:r136];
    r138 = [NSArray0__struct indexOfObjectIdenticalTo:0];
    r139 = [(id)r132 count];
    r140 = NSArray0__struct.count;
    tmp141 = (((((r139 - r137) < (r140 - r138)) ? (r139 - r137) : (r140 - r138)) > -((r137 < r138) ? r137 : r138)) ? (((r139 - r137) < (r140 - r138)) ? (r139 - r137) : (r140 - r138)) : (((r137 < r138) ? r137 : r138) + 1));
    if (!(((r137 < r138) ? r137 : r138) + tmp141)) goto label_0x4f2664;

label_0x4f25c8: ;
    r142 = [(id)r132 objectAtIndexedSubscript:v2];
    r143 = [NSArray0__struct objectAtIndexedSubscript:(r138 - ((r137 < r138) ? r137 : r138))];
    r144 = [(id)r142 source];
    r145 = [(id)r143 source];
    r146 = [(id)r5 moveSlotFromSource:r144 toSource:r145];
    if (!r146) goto label_0x4f2640;
    r147 = [(id)r133 removeObjectIdenticalTo:r142];
    r148 = [(id)r134 removeObjectIdenticalTo:r143];
    if ((v8 - 1)) goto label_0x4f25c8;
    r149 = [(id)r133 countByEnumeratingWithState:&local_0x160 objects:&local_0x330 count:16];
    if (!r149) goto label_0x4f26f8;

label_0x4f2684: ;

label_0x4f2688: ;
    if ((*v8) == (*(v8 - 1))) goto label_0x4f2698;
    r150 = DY_SDK_CALL(objc_enumerationMutation, r133);

label_0x4f2698: ;
    r151 = hook_or_fn_0x4f3188(v8[0], r117);
    if (!r151) goto label_0x4f26dc;
    r152 = [v8[0] source];
    r153 = [(id)r151 frame];
    r154 = [(id)r5 retireGlassFor:r152 toFrame:v3];
    if ((0 + 1) < r149) goto label_0x4f2688;
    r155 = [(id)r133 countByEnumeratingWithState:&local_0x160 objects:&local_0x330 count:16];
    if (r155) goto label_0x4f2684;
    r156 = [(id)r134 countByEnumeratingWithState:&local_0x120 objects:&local_0x2b0 count:16];
    if (!r156) goto label_0x4f2794;

label_0x4f271c: ;
    if ((*v8) == (*v8)) goto label_0x4f272c;
    r157 = DY_SDK_CALL(objc_enumerationMutation, r134);

label_0x4f272c: ;
    r158 = hook_or_fn_0x4f3188(v8[0], r117);
    if (!r158) goto label_0x4f2774;
    r159 = [v8[0] source];
    r160 = [(id)r158 frame];
    r161 = [(id)r5 prepareGlassFor:r159 in:r131 fromFrame:v4];
    if ((0 + 1) < r156) goto label_0x4f2720;
    r162 = [(id)r134 countByEnumeratingWithState:&local_0x120 objects:&local_0x2b0 count:16];
    if (r162) goto label_0x4f271c;

label_0x4f27c0: ;
    r163 = [(id)r117 count];
    r164 = [NSMutableArray arrayWithCapacity:r163];
    r165 = [(id)r117 countByEnumeratingWithState:&local_0xa0 objects:&local_0x1a8 count:16];
    if (!r165) goto label_0x4f28f4;

label_0x4f2810: ;

label_0x4f2814: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4f2824;
    r166 = DY_SDK_CALL(objc_enumerationMutation, r117);

label_0x4f2824: ;
    r167 = [v8[0] source];
    r168 = [v8[0] frame];
    r169 = [(id)r5 placeGlassFor:r167 in:r131 frame:0 shape:0 radius:0 interactive:v7 tint:v8];
    if (!r169) goto label_0x4f28d0;
    if (((v8[0] != v9) ? 1 : (0 + 1)) != 1) goto label_0x4f28b4;
    r170 = [v8[0] frame];
    r171 = [DKNoteGlassHit hitWithRect:r167 target:r131];
    r172 = [(id)r164 addObject:r171];

label_0x4f28b4: ;
    if (((v8[0] != 0) ? 0 : NSMutableArray) != 1) goto label_0x4f28d0;
    r173 = [(id)r5 maskView:r167 toGlass:r169];
    if ((0 + 1) < r165) goto label_0x4f2814;
    r174 = [(id)r117 countByEnumeratingWithState:&local_0xa0 objects:&local_0x1a8 count:16];
    if (r174) goto label_0x4f2810;

label_0x4f28f4: ;
    r175 = [(id)arg1 setMiddleItems:NSArray0__struct];
    r176 = [(id)arg1 setPrimaryItem:0];
    r177 = hook_or_fn_0x4efd04(arg0, r164, 0);
    r178 = hook_or_fn_0x4effa4(arg0, 1, 0);
    r179 = [(id)r5 end];
    r180 = hook_or_fn_0x4f3278(arg0, arg1, 0);
    r181 = hook_or_fn_0x4f3770(arg0, 0, 0);
    r182 = [(id)arg1 setSyncing:0];
    if ((*stack_chk_guard) != v8) goto label_0x4f2a0c;
    return arg0;
    r183 = DY_SDK_CALL(CGRectGetMinX, arg0, 0, 0);
    r184 = DY_SDK_CALL(CGRectGetWidth, r183, 0, 0);
    r185 = hook_or_fn_0x4f2f44(arg1, arg0, 0);
    if (!r164) goto label_0x4f29f0;
    r186 = hook_or_fn_0x4f2ef8(arg1, arg0, 0);
    goto label_0x4f29f4;

label_0x4f29f0: ;

label_0x4f29f4: ;
    r187 = DY_SDK_CALL(CGRectGetMinX);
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
    r2 = [super dealloc];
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

// [0x4f0410..0x4f043c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
