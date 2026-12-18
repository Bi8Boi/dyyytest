// ============================================================================
//  DKChatStreakTips.mm
//  Subsystem : DK / Chat
//  Hierarchy : DKChatStreakTips : NSObject
//  Layout    : Binary Class @ 0x880200 | Instance Size: 9 bytes
//  Members   : 1 ivars, 1 properties, 2 methods, 39 helper/hook funcs
//  Class Refs: AWEDPlayerViewController_Merge, AWEGradientView, AWEStoryContainerCollectionView, NSMutableArray, NSMutableSet, NSNull, NSSet, NSValue (+2 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x021810..0x0218c0]
DYVal hook_or_fn_0x021810(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)g_data_0x88cb70 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x0218a0;

label_0x021850: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x021860;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = hook_or_fn_0x022e10((*v8)[0], 0x88bdc5);
    r5 = hook_or_fn_0x022e10((*v8)[0], 0x88bdc6);
    r6 = hook_or_fn_0x022e10((*v8)[0], 0x88bdc7);
    r7 = hook_or_fn_0x022e10((*v8)[0], 0x88bdc8);
    r8 = hook_or_fn_0x0232f4((*v8)[0], 0x88bdc8);
    if ((0 + 1) < r2) goto label_0x021854;
    r9 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r9) goto label_0x021850;
    r10 = [(id)g_data_0x88cb70 removeAllObjects];
    if ((*stack_chk_guard) != (*v8)) goto label_0x0218bc;
    return r10;

label_0x0218bc: ;

label_0x021854: ;
label_0x021860: ;
label_0x0218a0: ;
    return (DYVal)DYVal();
}

// [0x0218c0..0x021900]
DYVal hook_or_fn_0x0218c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88cb90)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x023968(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x0218f8;
    g_data_0x88cb60 = (g_data_0x88cb60 + 1);

label_0x0218f8: ;
    return v0;
}

// [0x021900..0x021940]
DYVal hook_or_fn_0x021900(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88cb98)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x023968(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x021938;
    g_data_0x88cb68 = (g_data_0x88cb68 + 1);

label_0x021938: ;
    return v0;
}

// [0x021940..0x0219b0]
DYVal hook_or_fn_0x021940(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    double d0 = 0.0;
    r1 = hook_or_fn_0x020fc8(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x02196c;

label_0x021958: ;
    return (g_data_0x88cba0)(arg0, arg1, g_data_0x88cba0);

label_0x02196c: ;
    r2 = hook_or_fn_0x020708();
    if ((r2 & 1)) goto label_0x02197c;
    r3 = hook_or_fn_0x020734(r2);
    if (!(r3 & 1)) goto label_0x021958;

label_0x02197c: ;
    r4 = [(id)arg0 gradientBackgroundView];
    if (!r4) goto label_0x0219a4;
    r5 = [(id)r4 alpha];
    if (d0 <= 1) goto label_0x0219a4;
    r6 = [(id)r4 setAlpha:1];

label_0x0219a4: ;
    return r4;
}

// [0x0219b0..0x0219d8]
DYVal hook_or_fn_0x0219b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88cbb0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x023580(arg0, arg1, arg2, arg3);
}

// [0x0219d8..0x021a00]
DYVal hook_or_fn_0x0219d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88cbb8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x023580(arg0, arg1, arg2, arg3);
}

// [0x021a00..0x021a28]
DYVal hook_or_fn_0x021a00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88cbc0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x023580(arg0, arg1, arg2, arg3);
}

// [0x021a28..0x021a94]
DYVal hook_or_fn_0x021a28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    if (!arg2) goto label_0x021a68;
    r1 = hook_or_fn_0x020708(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x021a60;
    r2 = hook_or_fn_0x020734(r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x021a68;

label_0x021a60: ;
    return v0;

label_0x021a68: ;
    return (g_data_0x88cbd0)(arg0, arg1, arg2, arg3);
}

// [0x021a94..0x021b08]
DYVal hook_or_fn_0x021a94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    if (!arg2) goto label_0x021ad8;
    r1 = hook_or_fn_0x020708(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x021ad0;
    r2 = hook_or_fn_0x020734(r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x021ad8;

label_0x021ad0: ;
    return v0;

label_0x021ad8: ;
    return (g_data_0x88cbd8)(arg0, arg1, arg2, arg3);
}

// [0x021b08..0x021b34]
DYVal hook_or_fn_0x021b08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88cbe0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x023364(arg0, arg1, arg2, arg3);
}

// [0x021b34..0x021bdc]
DYVal hook_or_fn_0x021b34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x30, local_0x8;
    DYVal v29, v30;
    r1 = (g_data_0x88cbe8)(arg0, arg1, v30, arg3);
    r2 = hook_or_fn_0x023364(arg0, arg1, v30, arg3);
    *(v29 - 0x48) = /* weak */ arg0;
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x30, v30, arg3);
    r4 = DY_SDK_CALL(dispatch_time, 0, 0x7270e00, v30, arg3);
    r5 = DY_SDK_CALL(dispatch_after, r4, dispatch_main_q, &local_0x8, arg3);
    return (v29 - 0x48);
}

// [0x021bdc..0x021c0c]
DYVal hook_or_fn_0x021bdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88cbf0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x023364(arg0, arg1, arg2, arg3);
    return r1;
}

// [0x021c0c..0x021c4c]
DYVal hook_or_fn_0x021c0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x88cbf8)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 viewIfLoaded];
    r3 = hook_or_fn_0x0233f8(r2, arg1, arg2, arg3);
    return r2;
}

// [0x021c4c..0x021c78]
DYVal hook_or_fn_0x021c4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88cc00)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x023364(arg0, arg1, arg2, arg3);
}

// [0x021c78..0x021d10]
DYVal hook_or_fn_0x021c78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d9 = 0.0;
    r1 = (g_data_0x88cc10)(arg0, arg1, arg2, arg3);
    if (!arg0) goto label_0x021d04;
    r2 = [(id)arg0 bounds];
    r3 = DY_SDK_CALL(CGRectGetHeight, r2, arg1, arg2, arg3);
    r4 = hook_or_fn_0x020708(r3, arg1, arg2, arg3);
    if (!r4) goto label_0x021cbc;
    r5 = hook_or_fn_0x02ccd0(arg0, arg1, arg2, arg3);

label_0x021cbc: ;
    if (d9 <= 0.0) goto label_0x021cf4;
    r6 = hook_or_fn_0x022fe8(arg0, 0x88bdc5);
    if (!r6) goto label_0x021cf4;
    r7 = [(id)g_data_0x88cb70 addObject:arg0];
    goto label_0x021d04;

label_0x021cf4: ;
    r8 = hook_or_fn_0x022e10(arg0, 0x88bdc5);

label_0x021d04: ;
    return arg0;
}

// [0x021d10..0x022020] // Refs: UIView
DYVal hook_or_fn_0x021d10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x10, local_0x50, local_0x58, local_0x60, local_0x68, local_0x70, local_0x78;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0, d14 = 0.0, d15 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = (g_data_0x88cc20)(arg0, arg1, v30, arg3);
    r2 = [(id)arg0 viewIfLoaded];
    if (!r2) goto label_0x021ffc;
    r3 = hook_or_fn_0x020708(r2, arg1, v30, arg3);
    if ((r3 & 1)) goto label_0x021d60;
    r4 = hook_or_fn_0x020734(r3, arg1, v30, arg3);
    if (!r4) goto label_0x021f74;
    r5 = [(id)r2 window];
    r6 = [((r5 == 0) ? r2 : r5) safeAreaInsets];
    r7 = [(id)r2 bounds];
    r8 = DY_SDK_CALL(CGRectGetWidth, r7, arg1, v30, arg3);
    if (d8 ls 1) goto label_0x021f58;
    if (d9 ls 0.0) goto label_0x021f58;
    r9 = [(id)r2 subviews];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x10 objects:&local_0x78 count:16];
    if (!r10) goto label_0x021f50;

label_0x021dec: ;
    if ((*v8) == (*g_data_0x88cc20)) goto label_0x021dfc;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);

label_0x021dfc: ;
    r12 = DY_SDK_CALL(object_getClass, v8[0]);
    r13 = [UIView class];
    if (r12 != r13) goto label_0x021f38;
    r14 = [v8[0] isOpaque];
    if (!r14) goto label_0x021f38;
    r15 = [v8[0] isHidden];
    if ((r15 & 1)) goto label_0x021f38;
    r16 = [v8[0] frame];
    r17 = DY_SDK_CALL(CGRectGetMinX, r16);
    if (d0 > d14) goto label_0x021f38;
    r18 = DY_SDK_CALL(CGRectGetMinY, r17);
    if (d0 > d14) goto label_0x021f38;
    r19 = DY_SDK_CALL(CGRectGetWidth, r18);
    if (d0 > d14) goto label_0x021f38;
    r20 = DY_SDK_CALL(CGRectGetHeight, r19);
    if (d0 > 2) goto label_0x021f38;
    r21 = [v8[0] backgroundColor];
    if (!r21) goto label_0x021eec;
    r22 = [(id)r21 getRed:&local_0x70 green:&local_0x68 blue:&local_0x60 alpha:&local_0x58];
    if (!r22) goto label_0x021ef8;
    if (d0 hi d15) goto label_0x021eec;
    if (d0 hi d15) goto label_0x021eec;
    if (d0 hi d15) goto label_0x021eec;
    goto label_0x021f2c;
    goto label_0x021f38;

label_0x021ef8: ;
    r23 = [(id)r21 getWhite:&local_0x50 alpha:&local_0x58];
    if (!r23) goto label_0x021f28;
    goto label_0x021f2c;

label_0x021f28: ;
    if ((0 & 1)) goto label_0x022014;
    if ((0 + 1) < r10) goto label_0x021df0;
    r24 = [(id)r9 countByEnumeratingWithState:&local_0x10 objects:&local_0x78 count:16];
    if (r24) goto label_0x021dec;

label_0x021f50: ;
    if (!0) goto label_0x021ff8;
    r25 = [0 setHidden:1];
    r26 = DY_SDK_CALL(objc_setAssociatedObject, 0, 0x88bdc4, kCFBooleanTrue, 1);
    goto label_0x021ff8;
    r27 = [(id)r2 subviews];
    r28 = [(id)r27 countByEnumeratingWithState:&local_0x10 objects:&local_0x78 count:16];
    if (!r28) goto label_0x021ff8;

label_0x021fa0: ;
    if ((*v8) == (*v8)) goto label_0x021fb0;
    r29 = DY_SDK_CALL(objc_enumerationMutation, r27);

label_0x021fb0: ;
    r30 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88bdc4);
    if (!r30) goto label_0x021fdc;
    r31 = [v8[0] setHidden:0];
    r32 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88bdc4, 0, 1);
    if ((0 + 1) < r28) goto label_0x021fa4;
    r33 = [(id)r27 countByEnumeratingWithState:&local_0x10 objects:&local_0x78 count:16];
    if (r33) goto label_0x021fa0;
    if ((*stack_chk_guard) != v8) goto label_0x02201c;
    return r2;
    goto label_0x021f54;

label_0x02201c: ;

label_0x021d60: ;
label_0x021df0: ;
label_0x021eec: ;
label_0x021f2c: ;
label_0x021f38: ;
label_0x021f54: ;
label_0x021f58: ;
label_0x021f74: ;
label_0x021fa4: ;
label_0x021fdc: ;
label_0x021ff8: ;
label_0x021ffc: ;
label_0x022014: ;
    return (DYVal)DYVal();
}

// [0x022020..0x0220f4]
DYVal hook_or_fn_0x022020(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v0;
    double d8 = 0.0, d9 = 0.0;
    r1 = (g_data_0x88cc30)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x020708(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x0220ec;
    r3 = [(id)arg0 model];
    r4 = [(id)r3 video];
    r5 = [(id)r4 width];
    r6 = [(id)r5 doubleValue];
    r7 = [(id)r4 height];
    r8 = [(id)r7 doubleValue];
    r9 = [(id)r3 awemeType];
    if (r9 == 0x44) goto label_0x0220dc;
    if (d8 ls 0.0) goto label_0x0220dc;
    if (d9 ls 0.0) goto label_0x0220dc;
    r10 = [(id)arg0 playerController];
    r11 = [(id)arg0 hideGradientViewIfNeeded:r10];
    return r3;

label_0x0220ec: ;
    return v0;

label_0x0220dc: ;
    return (DYVal)DYVal();
}

// [0x0220f4..0x0222f0]
DYVal hook_or_fn_0x0220f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal v30;
    double d0 = 0.0, d8 = 0.0;
    r1 = (g_data_0x88cc40)(arg0, arg1, v30, arg3);
    if (g_data_0x88cca0 != -1) goto label_0x0222d8;

label_0x02212c: ;
    if (!g_data_0x88cc98) goto label_0x02218c;
    r2 = [(id)arg0 nextResponder];

label_0x022154: ;
    if (!r2) goto label_0x02219c;
    if (0 hi 39) goto label_0x02219c;
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, g_data_0x88cc98);
    if ((r3 & 1)) goto label_0x022194;
    r4 = [(id)r2 nextResponder];
    goto label_0x022154;

label_0x02218c: ;
    goto label_0x0221a0;
    if (!r4) goto label_0x0222a8;
    r5 = [(id)r4 isViewLoaded];
    if (!r5) goto label_0x0222b8;
    r6 = [(id)r4 view];
    r7 = hook_or_fn_0x020fec(r6);
    r8 = DY_SDK_CALL(CGRectIsNull, r7);
    if ((r8 & 1)) goto label_0x0222b0;
    r9 = [(id)r6 superview];
    if (!r9) goto label_0x0222b0;
    r10 = DY_SDK_CALL(CGRectGetHeight, r9);
    r11 = [(id)r6 superview];
    r12 = [(id)r11 bounds];
    r13 = DY_SDK_CALL(CGRectGetHeight, r12);
    if (d8 <= (d0 + 0.5)) goto label_0x0222bc;
    r14 = [(id)arg0 superview];
    r15 = [(id)arg0 bounds];
    r16 = DY_SDK_CALL(CGRectGetHeight, r15);
    if (!r14) goto label_0x0222b8;
    if (d0 <= 0.0) goto label_0x0222b8;
    r17 = [(id)arg0 center];
    r18 = [(id)r14 bounds];
    r19 = DY_SDK_CALL(CGRectGetHeight, r18);
    if ((0.5 + (d8 * -0.5)) <= 1) goto label_0x0222b8;
    r20 = hook_or_fn_0x022fe8(arg0, 0x88bdc7);
    if (!r20) goto label_0x0222b8;
    r21 = [(id)g_data_0x88cb70 addObject:arg0];
    goto label_0x0222cc;

label_0x0222a8: ;
    goto label_0x0222b8;

label_0x0222bc: ;
    r22 = hook_or_fn_0x022e10(arg0, 0x88bdc7);

label_0x0222cc: ;
    return r4;

label_0x0222d8: ;
    r23 = DY_SDK_CALL(dispatch_once, 0x88cca0, __global_block_0x023340);
    goto label_0x02212c;

label_0x022194: ;
label_0x02219c: ;
label_0x0221a0: ;
label_0x0222b0: ;
label_0x0222b8: ;
    return (DYVal)DYVal();
}

// [0x0222f0..0x022af0] // Refs: NSMutableArray, NSMutableSet, NSSet
DYVal hook_or_fn_0x0222f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97;
    DYVal local_0x120, local_0x150, local_0x190, local_0x210, local_0x30, local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v29, v3, v30, v8;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = (g_data_0x88cc50)(arg0, arg1, v30, arg3);
    r2 = [NSMutableArray array];
    r3 = [(id)arg0 visibleCells];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x150 objects:(v29 - 0xf0) count:16];
    if (!r4) goto label_0x022544;

label_0x022374: ;

label_0x022378: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x022388;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x022388: ;
    r6 = [v8[0] subviews];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0xb0 objects:&local_0x210 count:16];
    if (!r7) goto label_0x022520;

label_0x0223bc: ;
    if ((*v8) == (*v8)) goto label_0x0223cc;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x0223cc: ;
    if (g_data_0x88c9d8 != -1) goto label_0x0224f8;

label_0x0223e8: ;
    r9 = [(id)g_data_0x88c9d0 countByEnumeratingWithState:&local_0x70 objects:&local_0x190 count:16];
    if (!r9) goto label_0x0224e8;

label_0x022408: ;
    if ((*v8) == g_data_0x88c000) goto label_0x022418;
    r10 = DY_SDK_CALL(objc_enumerationMutation, g_data_0x88c9d0);

label_0x022418: ;
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], v8[0]);
    if ((r11 & 1)) goto label_0x022444;
    if ((0 + 1) < r9) goto label_0x02240c;
    r12 = [(id)g_data_0x88c9d0 countByEnumeratingWithState:&local_0x70 objects:&local_0x190 count:16];
    if (r12) goto label_0x022408;
    goto label_0x0224e8;
    r13 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88bdc0, &local_0x70, &local_0x190);
    if (!v8[0]) goto label_0x0224ac;
    r14 = [v8[0] transform];
    if (!r13) goto label_0x0224b4;

label_0x02246c: ;
    r15 = [(id)r13 applied];
    r16 = DY_SDK_CALL(CGAffineTransformEqualToTransform, &local_0x120, &local_0xf0);
    goto label_0x0224b8;
    if (r13) goto label_0x02246c;

label_0x0224b4: ;
    r17 = [v8[0] setTransform:&local_0x120];
    r18 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88bdc0, &local_0x120);
    if (!r18) goto label_0x0224e8;
    r19 = [(id)r2 addObject:v8[0]];
    if ((0 + 1) < r7) goto label_0x0223c0;
    goto label_0x022510;

label_0x0224f8: ;
    r20 = DY_SDK_CALL(dispatch_once, 0x88c9d8, __global_block_0x01f0b0);
    goto label_0x0223e8;
    r21 = [(id)r6 countByEnumeratingWithState:&local_0xb0 objects:&local_0x210 count:16];
    if (r21) goto label_0x0223bc;
    if (((*v8) + 1) < v8) goto label_0x022378;
    r22 = [(id)r3 countByEnumeratingWithState:&local_0x150 objects:(v29 - 0xf0) count:16];
    if (r22) goto label_0x022374;
    r23 = [(id)arg0 bounds];
    r24 = DY_SDK_CALL(CGRectGetHeight, r23, __global_block_0x01f0b0, &local_0x150, (v29 - 0xf0));
    r25 = hook_or_fn_0x020708(r24, __global_block_0x01f0b0, &local_0x150, (v29 - 0xf0));
    if (!r25) goto label_0x022570;
    r26 = hook_or_fn_0x02ccd0(arg0, __global_block_0x01f0b0, &local_0x150, (v29 - 0xf0));

label_0x022570: ;
    if (d9 hi 0.0) goto label_0x0225c4;
    r27 = [NSSet set];
    r28 = [NSSet set];
    r29 = hook_or_fn_0x022e68(arg0, r27, r28);
    goto label_0x022acc;

label_0x0225c4: ;
    r30 = [NSMutableSet set];
    r31 = [NSMutableSet set];
    r32 = hook_or_fn_0x02cc08(arg0);
    if (!arg0) goto label_0x022658;

label_0x022610: ;
    if (arg0 == r32) goto label_0x022658;
    r33 = hook_or_fn_0x022f88(arg0);
    r34 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdc9);
    if (!r34) goto label_0x02263c;
    r35 = [(id)r31 addObject:arg0];

label_0x02263c: ;
    r36 = [(id)arg0 superview];
    if (r36) goto label_0x022610;

label_0x022658: ;
    r37 = [(id)r2 countByEnumeratingWithState:&local_0xb0 objects:&local_0x210 count:16];
    if (!r37) goto label_0x022728;

label_0x022684: ;
    if ((*v8) == (*v8)) goto label_0x022694;
    r38 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x022694: ;
    r39 = hook_or_fn_0x02cc08(v8[0]);
    r40 = [v8[0] superview];
    if (!r40) goto label_0x022708;

label_0x0226c0: ;
    if (r40 == r39) goto label_0x022708;
    r41 = hook_or_fn_0x022f88(r40);
    r42 = DY_SDK_CALL(objc_getAssociatedObject, r40, 0x88bdc9);
    if (!r42) goto label_0x0226ec;
    r43 = [(id)r31 addObject:r40];

label_0x0226ec: ;
    r44 = [(id)r40 superview];
    if (r44) goto label_0x0226c0;
    if ((0 + 1) < r37) goto label_0x022688;
    r45 = [(id)r2 countByEnumeratingWithState:&local_0xb0 objects:&local_0x210 count:16];
    if (r45) goto label_0x022684;
    r46 = [(id)arg0 visibleCells];
    r47 = [(id)r46 countByEnumeratingWithState:&local_0x70 objects:&local_0x190 count:16];
    if (!r47) goto label_0x0228e0;

label_0x022764: ;

label_0x022768: ;
    if ((*v8) == (*v8)) goto label_0x022778;
    r48 = DY_SDK_CALL(objc_enumerationMutation, r46);

label_0x022778: ;
    r49 = [v8[0] layoutIfNeeded];
    r50 = [v8[0] contentView];
    r51 = [NSMutableArray arrayWithObject:r50];
    r52 = [(id)r51 count];
    if (!r52) goto label_0x0228c4;
    if (!40) goto label_0x0228c4;
    r53 = [(id)r51 firstObject];
    r54 = [(id)r51 removeObjectAtIndex:0];
    r55 = [(id)r53 class];
    r56 = DY_SDK_CALL(NSStringFromClass, r55, 0);
    r57 = [(id)r56 containsString:@"ImageContentBackgroundColorView"];
    if (!r57) goto label_0x022800;
    r58 = [(id)r53 isHidden];
    if (!(r58 & 1)) goto label_0x022838;

label_0x022800: ;
    r59 = [(id)r53 subviews];
    r60 = [(id)r59 count];
    if (!r60) goto label_0x0228b8;
    r61 = [(id)r53 subviews];
    r62 = [(id)r51 addObjectsFromArray:r61];
    goto label_0x0228b4;

label_0x022838: ;
    r63 = hook_or_fn_0x02cc08(r53);
    r64 = [(id)r53 superview];
    if (!r63) goto label_0x0228b0;
    if (!r64) goto label_0x0228b0;
    r65 = [(id)r53 bounds];
    r66 = DY_SDK_CALL(CGRectGetHeight, r65);
    if (d0 <= 0.0) goto label_0x0228b0;
    r67 = [(id)r53 bounds];
    r68 = DY_SDK_CALL(CGRectGetHeight, r67);
    if (d8 <= (d0 + d9)) goto label_0x0228b0;
    r69 = hook_or_fn_0x022d88(r53);
    r70 = [(id)r64 convertPoint:r63 toView:v3];
    r71 = hook_or_fn_0x022fe8(r53, 0x88bdc6, r63);
    if (!r71) goto label_0x0228b0;
    r72 = [(id)g_data_0x88cb70 addObject:r53];
    r73 = [(id)r30 addObject:r53];
    goto label_0x0227b4;
    if ((0 + 1) < r47) goto label_0x022768;
    r74 = [(id)r46 countByEnumeratingWithState:&local_0x70 objects:&local_0x190 count:16];
    if (r74) goto label_0x022764;
    r75 = [NSMutableArray array];
    r76 = [(id)arg0 visibleCells];
    r77 = [(id)r76 countByEnumeratingWithState:&local_0x150 objects:(v29 - 0xf0) count:16];
    if (!r77) goto label_0x02296c;

label_0x022930: ;

label_0x022934: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x022944;
    r78 = DY_SDK_CALL(objc_enumerationMutation, r76);

label_0x022944: ;
    r79 = hook_or_fn_0x023114(v8[0], r75);
    if ((0 + 1) < r77) goto label_0x022934;
    r80 = [(id)r76 countByEnumeratingWithState:&local_0x150 objects:(v29 - 0xf0) count:16];
    if (r80) goto label_0x022930;
    r81 = [(id)r75 countByEnumeratingWithState:&local_0x30 objects:(v29 - 0xf0) count:16];
    if (!r81) goto label_0x022aa8;

label_0x022998: ;
    if ((*v8) == (*v8)) goto label_0x0229a8;
    r82 = DY_SDK_CALL(objc_enumerationMutation, r75);

label_0x0229a8: ;
    r83 = hook_or_fn_0x02cc08(v8[0]);
    r84 = [v8[0] superview];
    if (!r83) goto label_0x022a84;
    if (!r84) goto label_0x022a84;
    r85 = [v8[0] isDescendantOfView:arg0];
    if (!r85) goto label_0x022a84;
    r86 = hook_or_fn_0x022d88(v8[0], arg0);
    r87 = [(id)r84 convertPoint:r83 toView:v3];
    r88 = hook_or_fn_0x022fe8(v8[0], 0x88bdc6, r83);
    if (!r88) goto label_0x022a84;
    r89 = [(id)g_data_0x88cb70 addObject:v8[0]];
    r90 = [(id)r30 addObject:v8[0]];
    if (!r84) goto label_0x022a7c;

label_0x022a24: ;
    r91 = [(id)r84 clipsToBounds];
    if ((r91 & 1)) goto label_0x022a48;
    r92 = DY_SDK_CALL(objc_getAssociatedObject, r84, 0x88bdc9);
    if (!r92) goto label_0x022a54;

label_0x022a48: ;
    r93 = hook_or_fn_0x022f88(r84);
    r94 = [(id)r31 addObject:r84];

label_0x022a54: ;
    if (r84 == arg0) goto label_0x022a80;
    r95 = [(id)r84 superview];
    if (r95) goto label_0x022a24;

label_0x022a7c: ;
    if ((0 + 1) < r81) goto label_0x02299c;
    r96 = [(id)r75 countByEnumeratingWithState:&local_0x30 objects:(v29 - 0xf0) count:16];
    if (r96) goto label_0x022998;
    r97 = hook_or_fn_0x022e68(arg0, r30, r31, (v29 - 0xf0));

label_0x022acc: ;
    if ((*stack_chk_guard) != v8) goto label_0x022aec;
    return arg0;

label_0x022aec: ;

label_0x0223c0: ;
label_0x02240c: ;
label_0x022444: ;
label_0x0224ac: ;
label_0x0224b8: ;
label_0x0224e8: ;
label_0x022510: ;
label_0x022520: ;
label_0x022544: ;
label_0x022688: ;
label_0x022708: ;
label_0x022728: ;
label_0x0227b4: ;
label_0x0228b0: ;
label_0x0228b4: ;
label_0x0228b8: ;
label_0x0228c4: ;
label_0x0228e0: ;
label_0x02296c: ;
label_0x02299c: ;
label_0x022a80: ;
label_0x022a84: ;
label_0x022aa8: ;
    return (DYVal)DYVal();
}

// [0x022af0..0x022c84]
DYVal hook_or_fn_0x022af0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v3, v30;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = (g_data_0x88cc60)(arg0, arg1, v30, arg3);
    g_data_0x88cb78 = (g_data_0x88cb78 + 1);
    r2 = hook_or_fn_0x020708(arg0, arg1, v30, arg3);
    if (!r2) goto label_0x022b9c;
    r3 = hook_or_fn_0x020054(arg0, arg1, v30, arg3);
    r4 = hook_or_fn_0x0200e0(r3, arg1, v30, arg3);
    r5 = hook_or_fn_0x02cc08(arg0, arg1, v30, arg3);
    if (!r4) goto label_0x022b90;
    if (!r5) goto label_0x022b90;
    r6 = [(id)r5 bounds];
    r7 = DY_SDK_CALL(CGRectGetHeight, r6, arg1, v30, arg3);
    r8 = [(id)arg0 bounds];
    r9 = DY_SDK_CALL(CGRectGetHeight, r8, arg1, v30, arg3);
    if (d0 > (d9 + -0.5)) goto label_0x022b90;
    r10 = [(id)r4 doubleValue];

label_0x022b9c: ;
    r11 = [(id)arg0 bottomDarkWatermark];
    r12 = [(id)arg0 controlContainer];
    r13 = hook_or_fn_0x022c84(r12, (d8 > 0.5));
    if (!r11) goto label_0x022c5c;
    r14 = [(id)r11 isHidden];
    if (d8 ls 0.5) goto label_0x022c60;
    if ((r14 & 1)) goto label_0x022c60;
    r15 = hook_or_fn_0x022d88(r11, (d8 > 0.5));
    r16 = [(id)r11 superview];
    r17 = DY_SDK_CALL(CGRectGetMaxY, r11, (d8 > 0.5));
    r18 = [(id)r16 convertPoint:arg0 toView:v3];
    r19 = [(id)arg0 bounds];
    r20 = DY_SDK_CALL(CGRectGetHeight, r19, (d8 > 0.5), arg0);
    goto label_0x022c60;

label_0x022c5c: ;
    r21 = hook_or_fn_0x022c84(r11, 0);
    return arg0;

label_0x022b90: ;
label_0x022c60: ;
    return (DYVal)DYVal();
}

// [0x022c84..0x022d88] // Refs: NSValue
DYVal hook_or_fn_0x022c84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x30, local_0x60;
    DYVal v30;
    double d8 = 0.0;
    if (!arg0) goto label_0x022d7c;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdc8, v30, arg3);
    if (!arg1) goto label_0x022d74;
    if (d8 ls 0.5) goto label_0x022d70;
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdc8, v30, arg3);
    if (r2) goto label_0x022d28;
    r3 = [(id)arg0 transform];
    r4 = DY_SDK_CALL(CGAffineTransformIsIdentity, &local_0x60, 0x88bdc8, v30, arg3);
    if (!r4) goto label_0x022d70;
    r5 = [(id)arg0 transform];
    r6 = [NSValue valueWithCGAffineTransform:&local_0x60];
    r7 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdc8, r6, 1);

label_0x022d28: ;
    r8 = DY_SDK_CALL(CGAffineTransformMakeTranslation);
    r9 = [(id)arg0 transform];
    r10 = DY_SDK_CALL(CGAffineTransformEqualToTransform, &local_0x30, &local_0x0);
    if ((r10 & 1)) goto label_0x022d48;
    r11 = [(id)arg0 setTransform:&local_0x30];
    r12 = [(id)g_data_0x88cb70 addObject:arg0];
    if (r1) goto label_0x022d7c;
    g_data_0x88cb80 = (g_data_0x88cb80 + 1);
    goto label_0x022d7c;
    r13 = hook_or_fn_0x022e10(arg0, 0x88bdc8, arg0);
    return arg0;

label_0x022d48: ;
label_0x022d70: ;
label_0x022d74: ;
label_0x022d7c: ;
    return (DYVal)DYVal();
}

// [0x022d88..0x022e10]
DYVal hook_or_fn_0x022d88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [(id)arg0 bounds];
    r2 = DY_SDK_CALL(CGRectGetWidth, r1, arg1, arg2, arg3);
    r3 = [(id)arg0 bounds];
    r4 = DY_SDK_CALL(CGRectGetHeight, r3, arg1, arg2, arg3);
    r5 = [(id)arg0 center];
    r6 = [(id)arg0 layer];
    r7 = [(id)r6 anchorPoint];
    r8 = [(id)arg0 center];
    r9 = [(id)arg0 layer];
    r10 = [(id)r9 anchorPoint];
    return r9;
}

// [0x022e10..0x022e68]
DYVal hook_or_fn_0x022e10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x022e58;
    r2 = [(id)r1 CGAffineTransformValue];
    r3 = [(id)arg0 setTransform:&local_0x0];
    r4 = DY_SDK_CALL(objc_setAssociatedObject, arg0, arg1, 0, 1);
    return arg0;

label_0x022e58: ;
    return (DYVal)DYVal();
}

// [0x022e68..0x022f88]
DYVal hook_or_fn_0x022e68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = [(id)g_data_0x88cb70 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r2) goto label_0x022f64;

label_0x022ec8: ;
    if ((*v8) == g_data_0x88c000) goto label_0x022ed8;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    if ((*v8)[0] == arg0) goto label_0x022ef0;
    r4 = [(*v8)[0] isDescendantOfView:arg0];
    if (!r4) goto label_0x022f50;
    r5 = DY_SDK_CALL(objc_getAssociatedObject, (*v8)[0], 0x88bdc6, arg0);
    if (!r5) goto label_0x022f20;
    r6 = [(id)arg1 containsObject:(*v8)[0]];
    if ((r6 & 1)) goto label_0x022f20;
    r7 = hook_or_fn_0x022e10((*v8)[0], 0x88bdc6, (*v8)[0]);
    r8 = DY_SDK_CALL(objc_getAssociatedObject, (*v8)[0], 0x88bdc9, (*v8)[0]);
    if (!r8) goto label_0x022f50;
    r9 = [(id)arg2 containsObject:(*v8)[0]];
    if ((r9 & 1)) goto label_0x022f50;
    r10 = hook_or_fn_0x0232f4((*v8)[0], 0x88bdc9, (*v8)[0]);
    if ((0 + 1) < r2) goto label_0x022ecc;
    r11 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r11) goto label_0x022ec8;
    if ((*stack_chk_guard) != (*v8)) goto label_0x022f84;
    return arg0;

label_0x022f84: ;

label_0x022ecc: ;
label_0x022ed8: ;
label_0x022ef0: ;
label_0x022f20: ;
label_0x022f50: ;
label_0x022f64: ;
    return (DYVal)DYVal();
}

// [0x022f88..0x022fe8]
DYVal hook_or_fn_0x022f88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdc9, arg2, arg3);
    if (r1) goto label_0x022fd0;
    r2 = [(id)arg0 clipsToBounds];
    if (!r2) goto label_0x022fdc;
    r3 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdc9, kCFBooleanTrue, 1);
    r4 = [(id)g_data_0x88cb70 addObject:arg0];
    r5 = [(id)arg0 clipsToBounds];
    if (!r5) goto label_0x022fdc;
    r6 = [(id)arg0 setClipsToBounds:0];

label_0x022fdc: ;
    return arg0;

label_0x022fd0: ;
    return (DYVal)DYVal();
}

// [0x022fe8..0x023114] // Refs: NSValue
DYVal hook_or_fn_0x022fe8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x30;
    double d0 = 0.0, d10 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x0230f0;
    r1 = [(id)arg0 bounds];
    r2 = DY_SDK_CALL(CGRectGetHeight, r1, arg1, arg2, arg3);
    if (d0 ls 0.0) goto label_0x0230f0;
    if (d9 ls ((d10 + d0) + 0.5)) goto label_0x0230f0;
    if (((d9 - d10) / d8) ls 1.0001) goto label_0x0230f0;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, arg0, arg1, arg2, arg3);
    if (r3) goto label_0x023098;
    r4 = [(id)arg0 transform];
    r5 = DY_SDK_CALL(CGAffineTransformIsIdentity, &local_0x30, arg1, arg2, arg3);
    if (!r5) goto label_0x0230f0;
    r6 = [(id)arg0 transform];
    r7 = [NSValue valueWithCGAffineTransform:&local_0x30];
    r8 = DY_SDK_CALL(objc_setAssociatedObject, arg0, arg1, r7, 1);
    r9 = [(id)arg0 transform];
    r10 = DY_SDK_CALL(CGAffineTransformEqualToTransform, &local_0x30, &local_0x0, r7, 1);
    if ((r10 & 1)) goto label_0x0230e4;
    r11 = [(id)arg0 setTransform:&local_0x30];
    goto label_0x0230f4;

label_0x0230f0: ;
    return 0;

label_0x023098: ;
label_0x0230e4: ;
label_0x0230f4: ;
    return (DYVal)DYVal();
}

// [0x023114..0x0232d0]
DYVal hook_or_fn_0x023114(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d14 = 0.0, d15 = 0.0, d8 = 0.0;
    r1 = [(id)arg0 subviews];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r2) goto label_0x0232b4;

label_0x02316c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x02317c;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x02317c: ;
    r4 = [v8[0] isHidden];
    if ((r4 & 1)) goto label_0x023264;
    r5 = [v8[0] alpha];
    if (d0 ls d14) goto label_0x023264;
    if (g_data_0x88cc70 != -1) goto label_0x023290;

label_0x0231a8: ;
    r6 = [v8[0] superview];
    if (!g_data_0x88cc68) goto label_0x023254;
    if (!r6) goto label_0x023254;
    r7 = [v8[0] isHidden];
    if ((r7 & 1)) goto label_0x023254;
    r8 = [v8[0] alpha];
    if (d0 ls d14) goto label_0x023254;
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], g_data_0x88cc68);
    if (!(r9 & 1)) goto label_0x023254;
    r10 = [(id)r6 bounds];
    r11 = DY_SDK_CALL(CGRectGetWidth, r10, g_data_0x88cc68);
    r12 = [(id)r6 bounds];
    r13 = DY_SDK_CALL(CGRectGetHeight, r12, g_data_0x88cc68);
    if (d8 ls 0.0) goto label_0x023254;
    if (d0 ls 0.0) goto label_0x023254;
    r14 = hook_or_fn_0x022d88(v8[0], g_data_0x88cc68);
    r15 = DY_SDK_CALL(CGRectGetMinX, r14, g_data_0x88cc68);
    if (d0 hi d15) goto label_0x023254;
    r16 = DY_SDK_CALL(CGRectGetWidth, r15, g_data_0x88cc68);
    if (d0 hi d15) goto label_0x023254;
    r17 = DY_SDK_CALL(CGRectGetMaxY, r16, g_data_0x88cc68);
    if (d0 ls d15) goto label_0x023270;
    r18 = hook_or_fn_0x023114(v8[0], arg1);
    if ((0 + 1) < r2) goto label_0x023170;
    goto label_0x0232a8;
    r19 = DY_SDK_CALL(CGRectGetMinY, r18, arg1);
    if (d8 <= d15) goto label_0x02325c;
    r20 = [(id)arg1 addObject:v8[0]];
    goto label_0x023264;

label_0x023290: ;
    r21 = DY_SDK_CALL(dispatch_once, 0x88cc70, __global_block_0x0232d0);
    goto label_0x0231a8;
    r22 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r22) goto label_0x02316c;
    if ((*stack_chk_guard) != v8) goto label_0x0232cc;
    return arg1;

label_0x0232cc: ;

label_0x023170: ;
label_0x023254: ;
label_0x02325c: ;
label_0x023264: ;
label_0x023270: ;
label_0x0232a8: ;
label_0x0232b4: ;
    return (DYVal)DYVal();
}

// [0x0232d0..0x0232f4] // GlobalBlock struct @ 0x739b58 | Refs: AWEGradientView
DYVal __global_block_invoke_0x0232d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88cc68 = DY_SDK_CALL(NSClassFromString, @"AWEGradientView");
    return DY_SDK_CALL(NSClassFromString, @"AWEGradientView");
}

// [0x0232f4..0x023340]
DYVal hook_or_fn_0x0232f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdc9, arg2, arg3);
    if (!r1) goto label_0x023334;
    r2 = [(id)arg0 setClipsToBounds:1];
    r3 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdc9, 0, 1);

label_0x023334: ;
    return arg0;
}

// [0x023340..0x023364] // GlobalBlock struct @ 0x739bb8 | Refs: AWEDPlayerViewController_Merge
DYVal __global_block_invoke_0x023340(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88cc98 = DY_SDK_CALL(NSClassFromString, @"AWEDPlayerViewController_Merge");
    return DY_SDK_CALL(NSClassFromString, @"AWEDPlayerViewController_Merge");
}

// [0x023364..0x0233f8]
DYVal hook_or_fn_0x023364(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!arg0) goto label_0x0233ec;
    r1 = [(id)arg0 viewIfLoaded];
    r2 = hook_or_fn_0x0233f8(r1, arg1, arg2, arg3);
    r3 = hook_or_fn_0x020708(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x0233e8;
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(contentListViewController), arg2, arg3);
    if (!(r4 & 1)) goto label_0x0233e8;
    r5 = [(id)arg0 contentListViewController];
    r6 = [(id)r5 viewIfLoaded];
    if (!r6) goto label_0x0233e8;
    r7 = hook_or_fn_0x0233f8(r6, @selector(contentListViewController), arg2, arg3);
    r8 = hook_or_fn_0x023450(r6, @selector(contentListViewController), arg2, arg3);

label_0x0233ec: ;
    return arg0;

label_0x0233e8: ;
    return (DYVal)DYVal();
}

// [0x0233f8..0x023450]
DYVal hook_or_fn_0x0233f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    double d0 = 0.0;
    if (!arg0) goto label_0x023444;
    r1 = hook_or_fn_0x020708(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x023420;
    r2 = hook_or_fn_0x02ccd0(arg0, arg1, arg2, arg3);
    r3 = [(id)arg0 bounds];
    r4 = DY_SDK_CALL(CGRectGetHeight, r3, arg1, arg2, arg3);
    if (0.0 <= (d0 + 0.5)) goto label_0x023440;
    r5 = hook_or_fn_0x022f88(arg0, arg1, arg2, arg3);
    goto label_0x023444;

label_0x023440: ;
    r6 = hook_or_fn_0x0232f4();

label_0x023444: ;
    return arg0;

label_0x023420: ;
    return (DYVal)DYVal();
}

// [0x023450..0x023514]
DYVal hook_or_fn_0x023450(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (g_data_0x88cc90 != -1) goto label_0x0234f8;
    r1 = [(id)arg0 subviews];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x0234e0;

label_0x023498: ;
    if ((*v8) == (*g_data_0x88cc90)) goto label_0x0234a8;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    if (!g_data_0x88cc88) goto label_0x0234c4;
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], g_data_0x88cc88);
    if (!(r4 & 1)) goto label_0x0234c4;
    r5 = [(*v8)[0] setNeedsLayout];
    goto label_0x0234cc;

label_0x0234c4: ;
    r6 = hook_or_fn_0x023450((*v8)[0]);
    if ((0 + 1) < r2) goto label_0x02349c;
    r7 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x023498;
    if ((*stack_chk_guard) != v8) goto label_0x023510;
    return arg0;

label_0x0234f8: ;
    r8 = DY_SDK_CALL(dispatch_once, 0x88cc90, __global_block_0x023514);
    goto label_0x023478;

label_0x023510: ;

label_0x023478: ;
label_0x02349c: ;
label_0x0234a8: ;
label_0x0234cc: ;
label_0x0234e0: ;
    return (DYVal)DYVal();
}

// [0x023514..0x023538] // GlobalBlock struct @ 0x739b98 | Refs: AWEStoryContainerCollectionView
DYVal __global_block_invoke_0x023514(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88cc88 = DY_SDK_CALL(NSClassFromString, @"AWEStoryContainerCollectionView");
    return DY_SDK_CALL(NSClassFromString, @"AWEStoryContainerCollectionView");
}

// [0x023538..0x02355c]
DYVal hook_or_fn_0x023538(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x023364(*(arg0 + 0x20), arg1, arg2, arg3);
    return *(arg0 + 0x20);
}

// [0x02355c..0x023580]
DYVal hook_or_fn_0x02355c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x023364(*(arg0 + 0x20), arg1, arg2, arg3);
    return *(arg0 + 0x20);
}

// [0x023580..0x023944] // Refs: NSNull
DYVal hook_or_fn_0x023580(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal v3, v8;
    double d0 = 0.0, d12 = 0.0;
    if (g_data_0x88cc80 != -1) goto label_0x02392c;

label_0x0235b0: ;
    if (!g_data_0x88cc78) goto label_0x023604;
    if (!arg0) goto label_0x023604;

label_0x0235d4: ;
    if (0 hi 11) goto label_0x023604;
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, g_data_0x88cc78);
    if ((r1 & 1)) goto label_0x023910;
    r2 = [(id)arg0 parentViewController];
    if (r2) goto label_0x0235d4;
    r3 = [(id)arg0 viewIfLoaded];
    r4 = hook_or_fn_0x020708(r3, g_data_0x88cc78);
    if (!r4) goto label_0x023650;
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(getPlayerBackgroundView));
    if (!(r5 & 1)) goto label_0x023658;
    r6 = [(id)arg0 getPlayerBackgroundView];
    goto label_0x023668;

label_0x023650: ;
    goto label_0x0236b0;

label_0x023658: ;
    r7 = [(id)arg0 playerBackgroundView];
    r8 = [(id)r7 superview];
    if (!r8) goto label_0x02368c;
    r9 = [(id)r7 isHidden];
    if (!(r9 & 1)) goto label_0x023694;

label_0x02368c: ;
    goto label_0x0236a8;

label_0x023694: ;
    r10 = [(id)r7 backgroundColor];
    r11 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdca);
    if (!r3) goto label_0x0238fc;
    if (!v8) goto label_0x0238fc;
    if (!r10) goto label_0x023780;
    r12 = hook_or_fn_0x020708(r11, 0x88bdca);
    if (!r12) goto label_0x023780;
    r13 = hook_or_fn_0x02cc08(r3, 0x88bdca);
    if (!r13) goto label_0x02378c;
    r14 = [(id)r3 superview];
    if (!r14) goto label_0x023790;
    r15 = [(id)r3 bounds];
    r16 = [(id)r3 convertRect:r14 toView:v3];
    r17 = [(id)r14 bounds];
    r18 = DY_SDK_CALL(CGRectGetHeight, r17, 0x88bdca, r14);
    r19 = DY_SDK_CALL(CGRectGetMaxY, r18, 0x88bdca, r14);
    if (d12 > (d0 + 0.5)) goto label_0x023790;
    if (r14 == r13) goto label_0x023788;
    r20 = [(id)r14 superview];
    if (!r20) goto label_0x023790;
    goto label_0x02372c;

label_0x023780: ;
    goto label_0x023798;

label_0x02378c: ;
    r21 = [(id)r3 superview];
    if (!r21) goto label_0x02383c;

label_0x0237c8: ;
    if (0 hi 11) goto label_0x02383c;
    if (r21 == 0) goto label_0x02381c;
    r22 = DY_SDK_CALL(objc_getAssociatedObject, r21, 0x88bdcb);
    if (!r22) goto label_0x023818;
    r23 = [NSNull null];
    r24 = [(id)r21 setBackgroundColor:((r22 == r23) ? 0 : r22)];
    r25 = DY_SDK_CALL(objc_setAssociatedObject, r21, 0x88bdcb, 0, 1);

label_0x02381c: ;
    r26 = [(id)r21 superview];
    if (r26) goto label_0x0237c8;
    if (!0) goto label_0x0238e4;
    r27 = DY_SDK_CALL(objc_getAssociatedObject, 0, 0x88bdcb);
    if (r27) goto label_0x0238b8;
    r28 = [0 backgroundColor];
    if (r28) goto label_0x02389c;
    r29 = [NSNull null];

label_0x02389c: ;
    r30 = DY_SDK_CALL(objc_setAssociatedObject, 0, 0x88bdcb, r29, 1);
    if (r28) goto label_0x0238b4;

label_0x0238b8: ;
    r31 = [0 backgroundColor];
    r32 = [(id)r31 isEqual:r10];
    if ((r32 & 1)) goto label_0x0238dc;
    r33 = [0 setBackgroundColor:r10];
    goto label_0x0238ec;

label_0x0238e4: ;

label_0x0238ec: ;
    r34 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdca, 1);
    if (!r4) goto label_0x023910;
    return arg0;

label_0x02392c: ;
    r35 = DY_SDK_CALL(dispatch_once, 0x88cc80, __global_block_0x023944);
    goto label_0x0235b0;

label_0x023604: ;
label_0x023668: ;
label_0x0236a8: ;
label_0x0236b0: ;
label_0x02372c: ;
label_0x023788: ;
label_0x023790: ;
label_0x023798: ;
label_0x023818: ;
label_0x02383c: ;
label_0x0238b4: ;
label_0x0238dc: ;
label_0x0238fc: ;
label_0x023910: ;
    return (DYVal)DYVal();
}

// [0x023944..0x023968] // GlobalBlock struct @ 0x739b78 | Refs: RichContentContainerViewController
DYVal __global_block_invoke_0x023944(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88cc78 = DY_SDK_CALL(NSClassFromString, @"RichContentContainerViewController");
    return DY_SDK_CALL(NSClassFromString, @"RichContentContainerViewController");
}

// [0x023968..0x023ac0]
DYVal hook_or_fn_0x023968(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v30;
    double d0 = 0.0, d1 = 0.0, d12 = 0.0, d13 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [(id)arg0 viewIfLoaded];
    if (!r1) goto label_0x023a9c;
    r2 = hook_or_fn_0x020fc8(r1, v30, arg2, arg3);
    if (!r2) goto label_0x023a78;
    r3 = [(id)r1 superview];
    if (!r3) goto label_0x023a78;
    r4 = [(id)r1 frame];
    r5 = [(id)r1 superview];
    r6 = [(id)r5 bounds];
    r7 = DY_SDK_CALL(CGRectGetWidth, r6, v30, arg2, arg3);
    r8 = [(id)r1 superview];
    r9 = [(id)r8 bounds];
    r10 = DY_SDK_CALL(CGRectGetHeight, r9, v30, arg2, arg3);
    if (d13 <= 300) goto label_0x023a20;
    r11 = DY_SDK_CALL(CGRectGetHeight, r8, v30, arg2, arg3);
    if (300 <= 20) goto label_0x023a20;
    r12 = DY_SDK_CALL(CGRectGetHeight, r11, v30, arg2, arg3);
    if (300 > (d13 * 0.9)) goto label_0x023a9c;
    if (d12 <= 200) goto label_0x023a50;
    r13 = DY_SDK_CALL(CGRectGetWidth, r12, v30, arg2, arg3);
    if (200 <= 20) goto label_0x023a50;
    r14 = DY_SDK_CALL(CGRectGetWidth, r13, v30, arg2, arg3);
    if (200 > (d12 * 0.95)) goto label_0x023a9c;
    r15 = DY_SDK_CALL(CGRectGetMinX, r14, v30, arg2, arg3);
    if (200 > 1) goto label_0x023a9c;
    r16 = DY_SDK_CALL(CGRectGetMinY, r15, v30, arg2, arg3);
    if (200 > 1) goto label_0x023a9c;

label_0x023a78: ;
    r17 = hook_or_fn_0x020fec(r1);
    r18 = DY_SDK_CALL(CGRectIsNull, r17);
    if ((r18 & 1)) goto label_0x023a9c;
    r19 = [(id)r1 frame];
    r20 = hook_or_fn_0x0211f4(r19);
    if (!(r20 & 1)) goto label_0x023ab0;

label_0x023a9c: ;
    return 0;

label_0x023ab0: ;
    r21 = [(id)r1 setFrame:CGRectMake(d0, d1, d2, d3)];
    goto label_0x023aa0;

label_0x023a20: ;
label_0x023a50: ;
label_0x023aa0: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKChatStreakTips

@implementation DKChatStreakTips

// [0x023ac0..0x023ac4]
- (BOOL)ended {
    return self->_ended;
}

// [0x023ac4..0x023ac8]
- (void)setEnded:(BOOL)ended {
    self->_ended = ended;
    return;
}

@end
