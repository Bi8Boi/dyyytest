// ============================================================================
//  DKShareCircleImageState.mm
//  Subsystem : DK / Features
//  Hierarchy : DKShareCircleImageState : NSObject
//  Layout    : Binary Class @ 0x87ffd0 | Instance Size: 40 bytes
//  Members   : 4 ivars, 4 properties, 9 methods, 49 helper/hook funcs
//  Pref Keys : DYInsSearchCameraMode, DYInsSearchRemoveAllRanks, DYInsSearchRemoveGuess, DYInsSearchRemoveHistory, DYInsSearchRemoveRankFooter, DYInsSearchRemoveVoice
//  Class Refs: AWESearchMiddleNATabViewComponent, AWESearchRootStateContext, AWESearchTopBarScanElement, AWESearchViewController, AWEVoiceSearchManager, CAPropertyAnimation, NSArray, NSDictionary (+6 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x00b0fc..0x00b164]
DYVal hook_or_fn_0x00b0fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = hook_or_fn_0x00b8ac(arg0, &local_0x0, arg2, arg3);
    return arg3;
}

// [0x00b164..0x00b1bc]
DYVal hook_or_fn_0x00b164(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = hook_or_fn_0x00b8ac(arg0, &local_0x8, arg2, arg3);
    return arg2;
}

// [0x00b1bc..0x00b1f0]
DYVal hook_or_fn_0x00b1bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88c238)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x00b6ac(arg0, arg1, arg2, arg3);
    return r2;
}

// [0x00b1f0..0x00b224]
DYVal hook_or_fn_0x00b1f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88c248)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x00b6ac(arg0, arg1, arg2, arg3);
    return r2;
}

// [0x00b224..0x00b320]
DYVal hook_or_fn_0x00b224(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30;
    double d0 = 0.0;
    if ((g_data_0x88bd7a & 1)) goto label_0x00b2f8;
    r1 = DYCallSDK(CGRectGetMinY, arg0, arg1, v30, arg3);
    r2 = DYMsg(arg0, @selector(frame));
    r3 = DYCallSDK(CGRectGetMinY, r2, arg1, v30, arg3);
    if (d0 > 0.5) goto label_0x00b2f8;
    r4 = DYMsg(arg0, @selector(superview));
    r5 = DYMsg(r4, @selector(nextResponder));
    r6 = hook_or_fn_0x4e4978(r5, @"AWEIMMessageListViewController", v30, arg3);
    if (!r6) goto label_0x00b2f4;
    r7 = DYMsg(r5, @selector(tableView));
    r8 = DYCallSDK(objc_getAssociatedObject, r7, 0x88bd79, v30, arg3);
    r9 = DYMsg(r8, @selector(doubleValue));
    return (g_data_0x88c258)(arg0, arg1, g_data_0x88c258, v30);

label_0x00b2f4: ;
label_0x00b2f8: ;
    return (DYVal)DYVal();
}

// [0x00b320..0x00b550] // Refs: NSNumber, UIView
DYVal hook_or_fn_0x00b320(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x40, local_0x8, local_0x88;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = (g_data_0x88c268)(arg0, arg1, v30, arg3);
    r2 = DYMsg(arg0, @selector(viewIfLoaded));
    r3 = DYMsg(arg0, @selector(tableView));
    if (!r2) goto label_0x00b534;
    r4 = DYMsg(r2, @selector(superview));
    if (!r4) goto label_0x00b530;
    if (!r3) goto label_0x00b530;
    r5 = DYMsg(r3, @selector(superview));
    if (r5 != r2) goto label_0x00b534;
    r6 = hook_or_fn_0x4e4b60(r2, arg1, v30, arg3);
    r7 = hook_or_fn_0x4e4be0(r6, arg1, v30, arg3);
    if (!r7) goto label_0x00b530;
    r8 = DYMsg(r6, @selector(currentInputType));
    if (r8 == 1) goto label_0x00b530;
    r9 = DYMsg(g_data_0x88c210, @selector(allObjects));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x88, 16);
    if (!r10) goto label_0x00b458;

label_0x00b40c: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x00b41c;
    r11 = DYCallSDK(objc_enumerationMutation, r9);

label_0x00b41c: ;
    r12 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bd76);
    if (r12) goto label_0x00b52c;
    if ((0 + 1) < r10) goto label_0x00b410;
    r13 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x88, 16);
    if (r13) goto label_0x00b40c;
    r14 = DYMsg(r2, @selector(superview));
    r15 = DYMsg(r14, @selector(bounds));
    r16 = DYCallSDK(CGRectGetMaxY, r15, 0x88bd76, &local_0x40, &local_0x88);
    r17 = DYMsg(r2, @selector(frame));
    r18 = DYCallSDK(CGRectGetMaxY, r17, 0x88bd76, &local_0x40, &local_0x88);
    if ((d8 - d0) < 2) goto label_0x00b530;
    if ((d8 - d0) > 180) goto label_0x00b530;
    r19 = DYCallSDK(objc_getAssociatedObject, r3, 0x88bd79, &local_0x40, &local_0x88);
    r20 = DYMsg(r19, @selector(doubleValue));
    r21 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), ((d8 - d0) + d8));
    r22 = DYCallSDK(objc_setAssociatedObject, r3, 0x88bd79, r21, 1);
    r23 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x8);
    if (stack_chk_guard != &hook_or_fn_0x00b550) goto label_0x00b54c;
    return r2;

label_0x00b54c: ;

label_0x00b410: ;
label_0x00b458: ;
label_0x00b52c: ;
label_0x00b530: ;
label_0x00b534: ;
    return (DYVal)DYVal();
}

// [0x00b550..0x00b560]
DYVal hook_or_fn_0x00b550(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return hook_or_fn_0x00b59c(v8, arg1, arg2, arg3);
}

// [0x00b560..0x00b57c]
DYVal hook_or_fn_0x00b560(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg1[0x28];
}

// [0x00b57c..0x00b59c]
DYVal hook_or_fn_0x00b57c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x20];
}

// [0x00b59c..0x00b6ac]
DYVal hook_or_fn_0x00b59c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    double d1 = 0.0, d10 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(arg1, @selector(contentOffset));
    r2 = DYMsg(arg0, @selector(frame));
    r3 = DYMsg(arg1, @selector(frame));
    r4 = DYMsg(arg1, @selector(contentInset));
    r5 = DYMsg(arg1, @selector(verticalScrollIndicatorInsets));
    r6 = DYMsg(arg0, @selector(setFrame:), CGRectMake((d10 + d2), d1, d2, d3));
    r7 = DYMsg(arg1, @selector(setFrame:), CGRectMake((d10 + d2), d1, d2, d3));
    r8 = DYMsg(arg1, @selector(setContentInset:), arg2);
    r9 = DYMsg(arg1, @selector(setVerticalScrollIndicatorInsets:), arg2);
    r10 = DYMsg(arg1, @selector(contentOffset));
    if ((d10 + d2) == d2) goto label_0x00b68c;
    r11 = DYMsg(arg1, @selector(setContentOffset:), arg2);

label_0x00b68c: ;
    return arg1;
}

// [0x00b6ac..0x00b724]
DYVal hook_or_fn_0x00b6ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    r1 = hook_or_fn_0x00b724(arg0, &local_0x8, arg2, arg3);
    r2 = DYCallSDK(objc_getAssociatedObject, r1, 0x88bd78, arg2, arg3);
    r3 = DYMsg(r2, @selector(doubleValue));
    r4 = DYCallSDK(objc_getAssociatedObject, r1, 0x88bd77, arg2, arg3);
    r5 = DYMsg(r4, @selector(doubleValue));
    return r1;
}

// [0x00b724..0x00b8a0]
DYVal hook_or_fn_0x00b724(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v30;
    r1 = DYMsg(arg0, @selector(context));
    r2 = DYMsg(r1, @selector(hostViewController));
    r3 = hook_or_fn_0x4e4978(r2, @"AWEIMMessageBaseViewController", v30, arg3);
    if (!r3) goto label_0x00b7e4;
    r4 = DYMsg(r2, @selector(messageListVC));
    r5 = hook_or_fn_0x4e4978(r4, @"AWEIMMessageListViewController", v30, arg3);
    if (!r5) goto label_0x00b7ec;
    r6 = DYMsg(r4, @selector(isViewLoaded));
    if (!r6) goto label_0x00b7ec;
    r7 = DYMsg(r4, @selector(tableView));
    r8 = DYMsg(r7, @selector(superview));
    r9 = DYMsg(r4, @selector(view));
    if (r8 == r9) goto label_0x00b804;

label_0x00b7d8: ;
    goto label_0x00b7f0;

label_0x00b7e4: ;
    goto label_0x00b7f4;

label_0x00b7ec: ;
    return 0;

label_0x00b804: ;
    r10 = DYMsg(r4, @selector(view));
    r11 = DYMsg(r10, @selector(superview));
    if (!r11) goto label_0x00b898;
    r12 = DYMsg(r4, @selector(view));
    r13 = DYMsg(r2, @selector(view));
    r14 = DYMsg(r12, @selector(isDescendantOfView:), r13);
    if (!r14) goto label_0x00b7d8;
    r15 = DYMsg(r4, @selector(view));
    *0 = r15;
    goto label_0x00b7dc;
    goto label_0x00b7d0;

label_0x00b7d0: ;
label_0x00b7dc: ;
label_0x00b7f0: ;
label_0x00b7f4: ;
label_0x00b898: ;
    return (DYVal)DYVal();
}

// [0x00b8a0..0x00b8ac]
DYVal hook_or_fn_0x00b8a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (g_data_0x88c228)(0x88c000, arg1, arg0[0x20], g_data_0x88c228);
}

// [0x00b8ac..0x00bfc4] // Refs: NSHashTable, NSMutableArray, UIView
DYVal hook_or_fn_0x00b8ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55;
    DYVal local_0x130, local_0x170, local_0x1a0, local_0x1e0, local_0x220, local_0x260, local_0x2e0, local_0x360, local_0x3e0, local_0x460, local_0x80, local_0xb8;
    DYVal local_0xe8, local_0xf0;
    DYVal stack_chk_guard, v3, v30, v8;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd76, v30, arg3);
    if (!r1) goto label_0x00b8fc;
    return (arg1[0x10])(arg1, 0x88bd76, v30, arg3);
    goto label_0x00bf98;

label_0x00b8fc: ;
    r2 = hook_or_fn_0x4e4a18(arg0);
    if (!r2) goto label_0x00ba48;
    r3 = hook_or_fn_0x00b724(arg0, &local_0xe8);
    if (!r3) goto label_0x00ba44;
    r4 = DYMsg(0, @selector(layer));
    r5 = hook_or_fn_0x00bfc4(r4, &local_0xe8);
    r6 = DYMsg(r3, @selector(layer));
    r7 = hook_or_fn_0x00bfc4(r6, &local_0xe8);
    r8 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd76, kCFBooleanTrue, 1);
    r9 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0xb8);
    r10 = DYMsg(arg0, @selector(context));
    r11 = DYMsg(r10, @selector(hostViewController));
    if (!r11) goto label_0x00ba38;
    r12 = DYCallSDK(objc_getAssociatedObject, r11, 0x88bdcd, &local_0xb8, 1);
    if (!r12) goto label_0x00ba54;

label_0x00ba38: ;
    return (arg1[0x10])(arg1);
    goto label_0x00bed4;

label_0x00ba44: ;

label_0x00ba48: ;
    return (arg1[0x10])(arg1);
    goto label_0x00bf94;

label_0x00ba54: ;
    r13 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r14 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r15 = DYMsg(g_data_0x88cca8, @selector(allObjects));
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x220, &local_0x460, 16);
    if (!r16) goto label_0x00bd80;

label_0x00bac4: ;

label_0x00bacc: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x00badc;
    r17 = DYCallSDK(objc_enumerationMutation, r15);

label_0x00badc: ;
    r18 = DYMsg(v8[0], @selector(context));
    r19 = DYMsg(r18, @selector(hostViewController));
    if (r19 != r11) goto label_0x00bd64;
    r20 = DYMsg(v8[0], @selector(naviBar));
    r21 = DYCallSDK(objc_getAssociatedObject, r20, 0x88bdcc);
    if (!r21) goto label_0x00bd5c;
    r22 = DYMsg(r14, @selector(addObject:), r20);
    r23 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    r24 = DYMsg(r21, @selector(moved));
    r25 = DYMsg(r24, @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, &local_0x3e0, 16);
    if (!r25) goto label_0x00bc04;

label_0x00bb98: ;

label_0x00bb9c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x00bbac;
    r26 = DYCallSDK(objc_enumerationMutation, r24);

label_0x00bbac: ;
    if (!v8[0]) goto label_0x00bbe4;

label_0x00bbbc: ;
    if (v8[0] == r20) goto label_0x00bbe4;
    r27 = DYMsg(r23, @selector(addObject:), v8[0]);
    r28 = DYMsg(v8[0], @selector(superview));
    if (r28) goto label_0x00bbbc;
    if ((0 + 1) < r25) goto label_0x00bb9c;
    r29 = DYMsg(r24, @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, &local_0x3e0, 16);
    if (r29) goto label_0x00bb98;

label_0x00bc04: ;
    r30 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x360, 16);
    if (!r30) goto label_0x00bd44;

label_0x00bc2c: ;

label_0x00bc30: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x00bc44;
    r31 = DYCallSDK(objc_enumerationMutation, r23);

label_0x00bc44: ;
    r32 = DYMsg(v8[0], @selector(superview));
    r33 = DYMsg(v8[0], @selector(bounds));
    r34 = DYMsg(v8[0], @selector(convertRect:toView:), r32, v3);
    r35 = DYMsg(v8[0], @selector(layer));
    r36 = DYMsg(r35, @selector(animationKeys));
    r37 = DYMsg(r13, @selector(addObject:), &local_0x2e0);
    if ((0 + 1) < r30) goto label_0x00bc30;
    r38 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x360, 16);
    if (r38) goto label_0x00bc2c;
    if ((0 + 1) < &local_0x2e0) goto label_0x00bacc;
    r39 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x220, &local_0x460, 16);
    if (r39) goto label_0x00bac4;
    r40 = DYMsg(v8[0], @selector(count));
    if (!r40) goto label_0x00bec0;
    r41 = DYCallSDK(objc_setAssociatedObject, ((r36 == 0) ? DYVal(NSArray0__struct ) : DYVal(r36)), 0x88bdcd, kCFBooleanTrue, 1);
    r42 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x170);
    return (arg1[0x10])(arg1, 0x88bdcd, &local_0x170, 1);
    r43 = DYCallSDK(objc_setAssociatedObject, ((r36 == 0) ? DYVal(NSArray0__struct ) : DYVal(r36)), 0x88bdcd, 0, 1);
    r44 = DYMsg(v8[0], @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x2e0, 16);
    if (!r44) goto label_0x00be4c;

label_0x00be10: ;

label_0x00be14: ;
    if ((*DYVal(v8)) == (*arg1[0x10])) goto label_0x00be24;
    r45 = DYCallSDK(objc_enumerationMutation, v8[0]);

label_0x00be24: ;
    r46 = hook_or_fn_0x0253c8(v8[0]);
    if ((0 + 1) < r44) goto label_0x00be14;
    r47 = DYMsg(v8[0], @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x2e0, 16);
    if (r47) goto label_0x00be10;
    r48 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x260, 16);
    if (!r48) goto label_0x00beac;

label_0x00be70: ;

label_0x00be74: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x00be84;
    r49 = DYCallSDK(objc_enumerationMutation, r13);

label_0x00be84: ;
    return (v8[0][0x10])(v8[0]);
    if ((0 + 1) < r48) goto label_0x00be74;
    r50 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x260, 16);
    if (r50) goto label_0x00be70;
    goto label_0x00becc;

label_0x00bec0: ;
    return (arg1[0x10])(arg1);
    r51 = DYMsg(g_data_0x88c210, @selector(addObject:), arg0);
    r52 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x80);
    r53 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd76, 0, 1);
    r54 = hook_or_fn_0x4e4a18(arg0, 0x88bd76, 0, 1);
    r55 = hook_or_fn_0x4e4be0(r54, 0x88bd76, 0, 1);
    if (!r55) goto label_0x00bf70;
    return (r5[0x10])(r5, 0x88bd76, 0, 1);
    return (r7[0x10])(r7, 0x88bd76, 0, 1);
    if (stack_chk_guard != r7[0x10]) goto label_0x00bfc0;
    return arg0;

label_0x00bfc0: ;

label_0x00bbe4: ;
label_0x00bd44: ;
label_0x00bd5c: ;
label_0x00bd64: ;
label_0x00bd80: ;
label_0x00be4c: ;
label_0x00beac: ;
label_0x00becc: ;
label_0x00bed4: ;
label_0x00bf70: ;
label_0x00bf94: ;
label_0x00bf98: ;
    return (DYVal)DYVal();
}

// [0x00bfc4..0x00c068]
DYVal hook_or_fn_0x00bfc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DYMsg(arg0, @selector(animationKeys));
    r2 = DYMsg(arg0, @selector(position));
    r3 = DYMsg(arg0, @selector(bounds));
    return &local_0x0;
}

// [0x00c068..0x00c074]
DYVal hook_or_fn_0x00c068(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return hook_or_fn_0x00c4b0(v8, arg1, arg2, arg3);
}

// [0x00c074..0x00c084]
DYVal hook_or_fn_0x00c074(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return hook_or_fn_0x00c0c8(v8, arg1, arg0[0x30], arg3);
}

// [0x00c084..0x00c0a4]
DYVal hook_or_fn_0x00c084(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg1[0x30];
}

// [0x00c0a4..0x00c0c8]
DYVal hook_or_fn_0x00c0a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x20];
}

// [0x00c0c8..0x00c2a4] // Refs: NSNumber
DYVal hook_or_fn_0x00c0c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal v30;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = hook_or_fn_0x4e4a18(arg0, arg1, arg2, v30);
    r2 = hook_or_fn_0x4e4be0(r1, arg1, arg2, v30);
    if (!r2) goto label_0x00c1dc;
    r3 = DYMsg(arg1, @selector(frame));
    r4 = DYCallSDK(CGRectGetMinY, r3, arg1, arg2, v30);
    r5 = DYMsg(arg1, @selector(superview));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYCallSDK(CGRectGetMinY, r6, arg1, arg2, v30);
    if ((d8 - d0) <= 0.0) goto label_0x00c170;
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r9 = DYCallSDK(objc_setAssociatedObject, arg2, 0x88bd78, r8, 1);
    r10 = hook_or_fn_0x00c2a4(arg1, arg2, r8, 1);

label_0x00c170: ;
    r11 = DYMsg(arg0, @selector(context));
    r12 = DYMsg(r11, @selector(hostViewController));
    r13 = hook_or_fn_0x02766c(r12);
    if (d8 <= 0.0) goto label_0x00c1dc;
    r14 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r15 = DYCallSDK(objc_setAssociatedObject, arg2, 0x88bd77, r14, 1);
    r16 = hook_or_fn_0x00c424(arg2, 0x88bd77, r14, 1);

label_0x00c1dc: ;
    r17 = hook_or_fn_0x4e4a18(arg0);
    r18 = hook_or_fn_0x4e4be0(r17);
    if (!(r18 & 1)) goto label_0x00c28c;
    r19 = DYMsg(r17, @selector(currentInputType));
    if (r19 == 1) goto label_0x00c290;
    r20 = DYMsg(arg1, @selector(superview));
    r21 = DYMsg(r20, @selector(bounds));
    r22 = DYCallSDK(CGRectGetMaxY, r21);
    r23 = DYMsg(arg1, @selector(frame));
    r24 = DYCallSDK(CGRectGetMaxY, r23);
    if ((d8 - d0) > 1) goto label_0x00c290;
    r25 = DYCallSDK(objc_getAssociatedObject, arg2, 0x88bd79);
    r26 = DYMsg(r25, @selector(doubleValue));
    r27 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), ((d8 - d0) + d9));
    r28 = DYCallSDK(objc_setAssociatedObject, arg2, 0x88bd79, r27, 1);
    r29 = hook_or_fn_0x00b59c(arg1, arg2, r27, 1);
    goto label_0x00c290;
    return arg0;

label_0x00c28c: ;
label_0x00c290: ;
    return (DYVal)DYVal();
}

// [0x00c2a4..0x00c424]
DYVal hook_or_fn_0x00c2a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x60, local_0xa0;
    DYVal stack_chk_guard, v2, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    r1 = DYMsg(arg1, @selector(contentOffset));
    r2 = DYMsg(arg0, @selector(frame));
    r3 = DYMsg(arg1, @selector(frame));
    r4 = DYMsg(arg1, @selector(contentInset));
    r5 = DYMsg(arg1, @selector(verticalScrollIndicatorInsets));
    r6 = DYMsg(arg0, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r7 = DYMsg(arg0, @selector(subviews));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (!r8) goto label_0x00c3b0;

label_0x00c360: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x00c370;
    r9 = DYCallSDK(objc_enumerationMutation, r7);

label_0x00c370: ;
    r10 = hook_or_fn_0x4e4978(v8[0], @"AWEIMBottomNewMessageTipsImageView");
    if (!r10) goto label_0x00c398;
    r11 = DYMsg(v8[0], @selector(frame));
    g_data_0x88bd7a = 1;
    r12 = DYMsg(v8[0], @selector(setFrame:), CGRectMake(d0, (d9 + d1), d2, d3));
    g_data_0x88bd7a = 0;
    if ((0 + 1) < r8) goto label_0x00c364;
    r13 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (r13) goto label_0x00c360;

label_0x00c3b0: ;
    r14 = DYMsg(arg1, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r15 = DYMsg(arg1, @selector(setContentInset:), v2);
    r16 = DYMsg(arg1, @selector(setVerticalScrollIndicatorInsets:), v2);
    r17 = DYMsg(arg1, @selector(setContentOffset:), v2);
    if (stack_chk_guard != v8) goto label_0x00c420;
    return arg0;

label_0x00c420: ;

label_0x00c364: ;
label_0x00c398: ;
    return (DYVal)DYVal();
}

// [0x00c424..0x00c4b0]
DYVal hook_or_fn_0x00c424(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    double d1 = 0.0, d8 = 0.0;
    r1 = DYMsg(arg0, @selector(contentInset));
    r2 = DYMsg(arg0, @selector(contentOffset));
    r3 = DYMsg(arg0, @selector(verticalScrollIndicatorInsets));
    r4 = DYMsg(arg0, @selector(setContentInset:), arg2);
    r5 = DYMsg(arg0, @selector(setVerticalScrollIndicatorInsets:), arg2);
    if ((0.5 - d8) > d1) goto label_0x00c4a4;
    r6 = DYMsg(arg0, @selector(contentOffset));
    r7 = DYMsg(arg0, @selector(setContentOffset:), arg2);

label_0x00c4a4: ;
    return arg0;
}

// [0x00c4b0..0x00c604]
DYVal hook_or_fn_0x00c4b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYCallSDK(objc_getAssociatedObject, arg1, 0x88bd77, arg2, arg3);
    r2 = DYMsg(r1, @selector(doubleValue));
    if (d8 <= 0.0) goto label_0x00c50c;
    r3 = DYCallSDK(objc_setAssociatedObject, arg1, 0x88bd77, 0, 1);
    r4 = hook_or_fn_0x00c424(arg1, 0x88bd77, 0, 1);

label_0x00c50c: ;
    r5 = DYCallSDK(objc_getAssociatedObject, arg1, 0x88bd78);
    r6 = DYMsg(r5, @selector(doubleValue));
    if (d8 <= 0.0) goto label_0x00c54c;
    r7 = DYCallSDK(objc_setAssociatedObject, arg1, 0x88bd78, 0, 1);
    r8 = hook_or_fn_0x00c2a4(arg0, arg1, 0, 1);

label_0x00c54c: ;
    r9 = DYCallSDK(objc_getAssociatedObject, arg1, 0x88bd79);
    r10 = DYMsg(r9, @selector(doubleValue));
    if (d8 <= 0.0) goto label_0x00c5f4;
    r11 = DYCallSDK(objc_setAssociatedObject, arg1, 0x88bd79, 0, 1);
    r12 = DYMsg(arg0, @selector(superview));
    r13 = DYMsg(r12, @selector(bounds));
    r14 = DYCallSDK(CGRectGetMaxY, r13, 0x88bd79, 0, 1);
    r15 = DYMsg(arg0, @selector(frame));
    r16 = DYCallSDK(CGRectGetMaxY, r15, 0x88bd79, 0, 1);
    if ((d9 - d0) >= (d8 + -2)) goto label_0x00c5c4;
    r17 = hook_or_fn_0x00b59c(arg0, arg1, 0, 1);
    goto label_0x00c5f4;
    r18 = DYMsg(arg1, @selector(contentInset));
    r19 = DYMsg(arg1, @selector(setContentInset:), 0);
    r20 = DYMsg(arg1, @selector(verticalScrollIndicatorInsets));
    r21 = DYMsg(arg1, @selector(setVerticalScrollIndicatorInsets:), 0);
    return arg0;

label_0x00c5c4: ;
label_0x00c5f4: ;
    return (DYVal)DYVal();
}

// [0x00c604..0x00c78c] // Refs: CAPropertyAnimation
DYVal hook_or_fn_0x00c604(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d2 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(animationKeys));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r2) goto label_0x00c774;

label_0x00c650: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x00c660;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x00c660: ;
    r4 = DYMsg(arg0[0x20], @selector(animationForKey:), v8[0]);
    r5 = DYMsg(arg0[0x28], @selector(containsObject:), v8[0]);
    if ((r5 & 1)) goto label_0x00c700;
    r6 = DYMsg(objc_getClass("CAPropertyAnimation"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r4, r6, v8[0]);
    if (!(r7 & 1)) goto label_0x00c700;
    r8 = DYMsg(r4, @selector(keyPath));
    r9 = DYMsg(r8, @selector(isEqualToString:), @"position");
    if (!r9) goto label_0x00c6c8;
    r10 = DYMsg(arg0[0x20], @selector(position));
    goto label_0x00c6e4;

label_0x00c6c8: ;
    r11 = DYMsg(r8, @selector(isEqualToString:), @"bounds.origin");
    if (!r11) goto label_0x00c710;
    r12 = DYMsg(arg0[0x20], @selector(bounds));

label_0x00c6e4: ;
    if (d0 != d2) goto label_0x00c6fc;

label_0x00c6f0: ;
    r13 = DYMsg(arg0[0x20], @selector(removeAnimationForKey:), v8[0]);
    if ((0 + 1) < r2) goto label_0x00c654;
    goto label_0x00c768;

label_0x00c710: ;
    r14 = DYMsg(r8, @selector(isEqualToString:), @"bounds.size");
    if (!r14) goto label_0x00c73c;
    r15 = DYMsg(arg0[0x20], @selector(bounds));
    if (d2 == d0) goto label_0x00c6f0;
    goto label_0x00c6fc;

label_0x00c73c: ;
    r16 = DYMsg(r8, @selector(isEqualToString:), @"bounds");
    if (!r16) goto label_0x00c6fc;
    r17 = DYMsg(arg0[0x20], @selector(bounds));
    r18 = DYCallSDK(CGRectEqualToRect, r17, @"bounds");
    if (r18) goto label_0x00c6f0;
    goto label_0x00c6fc;
    r19 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r19) goto label_0x00c650;
    if (stack_chk_guard != v8) goto label_0x00c788;
    return r1;

label_0x00c788: ;

label_0x00c654: ;
label_0x00c6fc: ;
label_0x00c700: ;
label_0x00c768: ;
label_0x00c774: ;
    return (DYVal)DYVal();
}

// [0x00c78c..0x00c7a8]
DYVal hook_or_fn_0x00c78c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (g_data_0x88c220)(0x88c000, arg1, arg0[0x38], arg0[0x20]);
}

// [0x00c7a8..0x00c8c4] // Refs: NSThread
DYVal hook_or_fn_0x00c7a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x10, local_0x58, local_0x8;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x00c898;
    r2 = DYMsg(g_data_0x88c210, @selector(allObjects));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (!r3) goto label_0x00c884;

label_0x00c804: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x00c814;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x00c814: ;
    r5 = hook_or_fn_0x00b724(v8[0], &local_0x8);
    if (!r5) goto label_0x00c868;
    r6 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bd76);
    if (r6) goto label_0x00c868;
    r7 = hook_or_fn_0x00c4b0(0, r5);
    r8 = hook_or_fn_0x00c0c8(v8[0], 0, r5);
    if ((0 + 1) < r3) goto label_0x00c808;
    r9 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (r9) goto label_0x00c804;
    if (stack_chk_guard != v8) goto label_0x00c8c0;
    return r2;
    if (stack_chk_guard != v8) goto label_0x00c8c0;
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x00c8c4, v30, &local_0x58);

label_0x00c8c0: ;

label_0x00c808: ;
label_0x00c868: ;
label_0x00c884: ;
label_0x00c898: ;
    return (DYVal)DYVal();
}

// [0x00c8c4..0x00c8c8] // GlobalBlock struct @ 0x739458
DYVal __global_block_invoke_0x00c8c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x00c7a8(arg0, arg1, arg2, arg3);
}

// [0x00c984..0x00cd1c] // Refs: NSDictionary
DYVal hook_or_fn_0x00c984(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x20, local_0x60, local_0x90, local_0xb0;
    DYVal stack_chk_guard, v30, v8;
    r1 = (g_data_0x88c298)(arg0, arg1, v30, arg3);
    r2 = DYMsg(arg0, @selector(originURL));
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r1, r3, v30, arg3);
    if (!(r4 & 1)) goto label_0x00ccb4;
    r5 = hook_or_fn_0x00a7f8(r2, @"search_transfer_growth", v30, arg3);
    if ((r5 & 1)) goto label_0x00ca54;
    r6 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"originUrl");
    r7 = hook_or_fn_0x00a7f8(r6, @"search_transfer_growth", @"originUrl", arg3);
    if (!r7) goto label_0x00ca1c;
    goto label_0x00ca54;

label_0x00ca1c: ;
    r8 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"resolvedUrl");
    r9 = hook_or_fn_0x00a7f8(r8, @"search_transfer_growth", @"resolvedUrl");
    if ((r9 & 1)) goto label_0x00ca54;
    r10 = hook_or_fn_0x00a9e0(r1, @"search_transfer_growth", @"resolvedUrl");
    if (!(r10 & 1)) goto label_0x00ccb4;

label_0x00ca54: ;
    r11 = hook_or_fn_0x00ab00();
    r12 = DYMsg(r11, @selector(count));
    if (!r12) goto label_0x00ccbc;
    r13 = DYMsg(r1, @selector(mutableCopy));
    r14 = DYMsg(@[@"abParams", @"settings"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xb0, 16);
    if (!r14) goto label_0x00cb98;

label_0x00cae4: ;
    if ((*DYVal(v8)) == g_data_0x00aef4) goto label_0x00cafc;
    r15 = DYCallSDK(objc_enumerationMutation, @[@"abParams", @"settings"]);

label_0x00cafc: ;
    r16 = DYMsg(r13, @selector(objectForKeyedSubscript:), v8[0]);
    r17 = hook_or_fn_0x00aac4(r16, v8[0]);
    r18 = DYMsg(r17, @selector(objectForKeyedSubscript:), @"search_transfer_v2_page_conf");
    r19 = hook_or_fn_0x00ab84(r18, r11, @"search_transfer_v2_page_conf");
    if (r19 == r18) goto label_0x00cb6c;
    return (DYVal(&local_0x60[0x10]))(&local_0x60, v8[0], @"search_transfer_v2_page_conf", r19);
    if ((0 + 1) < r14) goto label_0x00cae8;
    r20 = DYMsg(@[@"abParams", @"settings"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xb0, 16);
    if (r20) goto label_0x00cae4;

label_0x00cb98: ;
    r21 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"abParams");
    r22 = hook_or_fn_0x00aac4(r21, @"abParams");
    r23 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"search_transfer_experiments");
    r24 = hook_or_fn_0x00aac4(r23, @"search_transfer_experiments");
    r25 = DYMsg(r24, @selector(objectForKeyedSubscript:), @"force_enable_recom_search");
    r26 = DYMsg(r11, @selector(containsObject:), @"guessSearch");
    if (((r25 == 0) ? DYVal(0 ) : DYVal(r26)) != 1) goto label_0x00cc7c;
    r27 = DYMsg(r25, @selector(isEqual:), @(9007199261256542));
    if ((r27 & 1)) goto label_0x00cc7c;
    r28 = DYMsg(r24, @selector(mutableCopy));
    r29 = DYMsg(r28, @selector(setObject:forKeyedSubscript:), @(9007199261256542), @"force_enable_recom_search");
    return (DYVal(&local_0x60[0x10]))(&local_0x60, @"abParams", @"search_transfer_experiments", r28);

label_0x00cc7c: ;
    r30 = __Block_object_dispose(&local_0x90, 8);
    goto label_0x00ccc0;
    goto label_0x00ccc4;
    if (stack_chk_guard != v8[0x18]) goto label_0x00cce8;
    return ((v8[0x18] != 0) ? DYVal(r13 ) : DYVal(v8[0x18]));

label_0x00cce8: ;
    goto label_0x00cd08;
    goto label_0x00cd08;
    goto label_0x00cd08;
    goto label_0x00cd08;
    goto label_0x00cd08;
    goto label_0x00cd08;
    goto label_0x00cd08;

label_0x00cd08: ;
    r31 = __Block_object_dispose(&local_0x90, 8);
    goto label_0x00cd18;
    r32 = __Unwind_Resume(r31, 8);

label_0x00cae8: ;
label_0x00cb6c: ;
label_0x00ccb4: ;
label_0x00ccbc: ;
label_0x00ccc0: ;
label_0x00ccc4: ;
label_0x00cd18: ;
    return (DYVal)DYVal();
}

// [0x00cd1c..0x00cdcc]
DYVal hook_or_fn_0x00cd1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = (g_data_0x88c2a8)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg2, @selector(isEqualToString:), @"search_transfer_v2_page_conf");
    if (!r2) goto label_0x00cdbc;
    r3 = hook_or_fn_0x00ab00(r1, arg1, @"search_transfer_v2_page_conf", arg3);
    r4 = DYMsg(r3, @selector(count));
    if (!r4) goto label_0x00cdac;
    r5 = hook_or_fn_0x00ab84(r1, r3, @"search_transfer_v2_page_conf", arg3);
    goto label_0x00cdb4;
    return r1;

label_0x00cdac: ;
label_0x00cdb4: ;
label_0x00cdbc: ;
    return (DYVal)DYVal();
}

// [0x00cdcc..0x00ce04] // Keys: DYInsSearchRemoveAllRanks
DYVal hook_or_fn_0x00cdcc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DKPrefBool(@"DYInsSearchRemoveAllRanks", arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x00cdf0;
    return 1;

label_0x00cdf0: ;
    return (g_data_0x88c2b8)(arg0, arg1, g_data_0x88c2b8);
}

// [0x00ce04..0x00ce68] // Keys: DYInsSearchRemoveAllRanks | Refs: NSArray
DYVal hook_or_fn_0x00ce04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = (g_data_0x88c278)(arg0, arg1, arg2, arg3);
    r2 = DKPrefBool(@"DYInsSearchRemoveAllRanks", arg1, arg2, arg3);
    if (!r2) goto label_0x00ce50;
    if (!r1) goto label_0x00ce50;
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r1, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x00ce50;
    goto label_0x00ce58;
    return r1;

label_0x00ce50: ;
label_0x00ce58: ;
    return (DYVal)DYVal();
}

// [0x00ce68..0x00cec4] // Keys: DYInsSearchRemoveVoice
DYVal hook_or_fn_0x00ce68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKPrefBool(@"DYInsSearchRemoveVoice", arg1, arg2, arg3);
    if (!r1) goto label_0x00ceb0;
    r2 = DYMsg(arg0, @selector(isVoiceSearchMiddlePagePosition:), arg2);
    if ((r2 & 1)) goto label_0x00cea4;
    r3 = DYMsg(arg0, @selector(isVoiceSearchSugPagePosition:), arg2);
    if (!(r3 & 1)) goto label_0x00ceb0;

label_0x00cea4: ;
    return 1;

label_0x00ceb0: ;
    return (g_data_0x88c288)(arg0, arg1, arg2, g_data_0x88c288);
}

// [0x00cf58..0x00cfb8] // GlobalBlock struct @ 0x739568 | Keys: DYInsSearchCameraMode
DYVal __global_block_invoke_0x00cf58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4c37e0(@"DYInsSearchCameraMode", @"相机入口", @[@"显示", @"隐藏", @"移除"], arg3);
    r2 = hook_or_fn_0x4c30b8(r1, @"相机入口", @[@"显示", @"隐藏", @"移除"], arg3);
    r3 = hook_or_fn_0x4c31b0(r2, @"相机入口", @[@"显示", @"隐藏", @"移除"], arg3);
    return r1;
}

// [0x00cfb8..0x00d008] // GlobalBlock struct @ 0x739548 | Keys: DYInsSearchRemoveVoice
DYVal __global_block_invoke_0x00cfb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsSearchRemoveVoice", @"移除语音输入", @"移除搜索页右下角的语音入口，以及展开键盘后居中放大的语音入口。重启抖音后生效。", arg3);
    r2 = hook_or_fn_0x4c31b0(r1, @"移除语音输入", @"移除搜索页右下角的语音入口，以及展开键盘后居中放大的语音入口。重启抖音后生效。", arg3);
    return r1;
}

// [0x00d008..0x00d058] // GlobalBlock struct @ 0x739528 | Keys: DYInsSearchRemoveRankFooter
DYVal __global_block_invoke_0x00d008(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsSearchRemoveRankFooter", @"移除查看完整榜单按钮", @"统一移除搜索页各榜单底部的「查看完整…」按钮并阻止点击。重启抖音后生效。", arg3);
    r2 = hook_or_fn_0x4c31b0(r1, @"移除查看完整榜单按钮", @"统一移除搜索页各榜单底部的「查看完整…」按钮并阻止点击。重启抖音后生效。", arg3);
    return r1;
}

// [0x00d058..0x00d0bc] // GlobalBlock struct @ 0x7394e8 | Keys: DYInsSearchRemoveAllRanks
DYVal __global_block_invoke_0x00d058(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKMakeSwitchSettingItem(@"DYInsSearchRemoveAllRanks", @"移除全部榜单", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x00d0bc, 0, arg3);
    r3 = hook_or_fn_0x4c31b0(r2, __global_block_0x00d0bc, 0, arg3);
    return r1;
}

// [0x00d0bc..0x00d0c0] // GlobalBlock struct @ 0x739508
DYVal __global_block_invoke_0x00d0bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4b5278(arg0, arg1, arg2, arg3);
}

// [0x00d0c0..0x00d110] // GlobalBlock struct @ 0x7394c8 | Keys: DYInsSearchRemoveGuess
DYVal __global_block_invoke_0x00d0c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsSearchRemoveGuess", @"移除猜你想搜区域", @"移除搜索页的「猜你想搜」区域及其占位。重启抖音后生效。", arg3);
    r2 = hook_or_fn_0x4c31b0(r1, @"移除猜你想搜区域", @"移除搜索页的「猜你想搜」区域及其占位。重启抖音后生效。", arg3);
    return r1;
}

// [0x00d110..0x00d160] // GlobalBlock struct @ 0x7394a8 | Keys: DYInsSearchRemoveHistory
DYVal __global_block_invoke_0x00d110(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsSearchRemoveHistory", @"移除历史搜索区域", @"移除搜索页的历史记录区域，保留已存储的搜索历史。重启抖音后生效。", arg3);
    r2 = hook_or_fn_0x4c31b0(r1, @"移除历史搜索区域", @"移除搜索页的历史记录区域，保留已存储的搜索历史。重启抖音后生效。", arg3);
    return r1;
}

// [0x00d1f0..0x00d364] // Refs: NSString
DYVal hook_or_fn_0x00d1f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal cond;
    return (g_data_0x88c2c8)(arg0, arg1, arg2, arg3);
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg2, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x00d318;
    r3 = DYMsg(arg2, @selector(hasPrefix:), @"查看完整");
    if (!r3) goto label_0x00d318;
    r4 = DYMsg(arg0, @selector(context));
    r5 = DYMsg(r4, @selector(rootView));
    r6 = DYMsg(r5, @selector(url));
    r7 = hook_or_fn_0x00a7f8(r6, @"search_transfer_rank", @"查看完整", arg3);
    if (!(r7 & 1)) goto label_0x00d2a4;
    r8 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd7d, kCFBooleanTrue, 1);
    goto label_0x00d350;

label_0x00d2a4: ;
    r9 = DYCallSDK(objc_opt_respondsToSelector, r5, @selector(bdx_params));
    if (!(r9 & 1)) goto label_0x00d30c;
    r10 = DYMsg(r5, @selector(bdx_params));
    r11 = DYMsg(r10, @selector(globalProps));
    r12 = hook_or_fn_0x00a9e0(r11, @selector(bdx_params));
    r13 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd7d, ((cond != 0) ? DYVal(kCFBooleanTrue ) : DYVal(0)), 1);
    if (!r4) goto label_0x00d320;
    goto label_0x00d350;
    r14 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd7d, 0, 1);

label_0x00d320: ;
    r15 = DYMsg(arg0, @selector(view));
    r16 = DYCallSDK(objc_getAssociatedObject, r15, 0x88bd7e);
    if (!r16) goto label_0x00d358;

label_0x00d350: ;
    r17 = hook_or_fn_0x00d458(arg0);

label_0x00d358: ;
    return arg2;

label_0x00d30c: ;
label_0x00d318: ;
    return (DYVal)DYVal();
}

// [0x00d364..0x00d3b8]
DYVal hook_or_fn_0x00d364(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88c2d0)(arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd7d, arg2, arg3);
    if (!r2) goto label_0x00d3b0;
    return hook_or_fn_0x00d458(arg0, 0x88bd7d, arg2, arg3);

label_0x00d3b0: ;
    return v0;
}

// [0x00d3b8..0x00d424]
DYVal hook_or_fn_0x00d3b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v30;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd7d, arg2, v30);
    if (!r1) goto label_0x00d400;
    r2 = hook_or_fn_0x00d424(r1, 0x88bd7d, arg2, v30);
    if (!(r2 & 1)) goto label_0x00d400;
    goto label_0x00d414;

label_0x00d400: ;
    r3 = (g_data_0x88c2d8)(arg0, 0, arg2);
    return r3;

label_0x00d414: ;
    return (DYVal)DYVal();
}

// [0x00d424..0x00d458] // Keys: DYInsSearchRemoveAllRanks, DYInsSearchRemoveRankFooter
DYVal hook_or_fn_0x00d424(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DKPrefBool(@"DYInsSearchRemoveAllRanks", arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x00d448;
    return 1;

label_0x00d448: ;
    return DKPrefBool(@"DYInsSearchRemoveRankFooter");
}

// [0x00d458..0x00d534] // Refs: NSNumber
DYVal hook_or_fn_0x00d458(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(arg0, @selector(view));
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd7d, arg2, arg3);
    r3 = DYMsg(r2, @selector(boolValue));
    if (!r3) goto label_0x00d4ac;
    r4 = hook_or_fn_0x00d424(r3, 0x88bd7d, arg2, arg3);
    goto label_0x00d4b0;

label_0x00d4ac: ;
    r5 = DYCallSDK(objc_getAssociatedObject, r1, 0x88bd7e);
    if (!0) goto label_0x00d508;
    if (r5) goto label_0x00d500;
    r6 = DYMsg(r1, @selector(isHidden));
    r7 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r6);
    r8 = DYCallSDK(objc_setAssociatedObject, r1, 0x88bd7e, r7, 1);
    r9 = DYMsg(r1, @selector(setHidden:), 1);
    goto label_0x00d524;

label_0x00d508: ;
    if (!r5) goto label_0x00d524;
    r10 = DYMsg(r1, @selector(isHidden));
    if (!r10) goto label_0x00d51c;
    r11 = DYMsg(r5, @selector(boolValue));
    r12 = DYMsg(r1, @selector(setHidden:), r11);
    r13 = DYCallSDK(objc_setAssociatedObject, r1, 0x88bd7e, 0, 1);
    return r1;

label_0x00d4b0: ;
label_0x00d500: ;
label_0x00d51c: ;
label_0x00d524: ;
    return (DYVal)DYVal();
}

// [0x00d564..0x00d580] // GlobalBlock struct @ 0x739588
DYVal __global_block_invoke_0x00d564(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x00d580(arg0, arg1, arg2, arg3);
    return __dyld_register_func_for_add_image(&hook_or_fn_0x00d814, arg1, arg2, arg3);
}

// [0x00d580..0x00d814] // Refs: AWESearchMiddleNATabViewComponent, AWESearchRootStateContext, AWESearchTopBarScanElement, AWESearchViewController
DYVal hook_or_fn_0x00d580(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v0;
    if ((g_data_0x88bd7b & 1)) goto label_0x00d600;
    r1 = DYCallSDK(class_getClassMethod, DYCallSDK(NSClassFromString, @"AWESearchMiddleNATabViewComponent"), @selector(filerTabDataModel:), arg2, arg3);
    if (!r1) goto label_0x00d600;
    r2 = DYCallSDK(object_getClass, DYCallSDK(objc_getClass, "AWESearchMiddleNATabViewComponent"), @selector(filerTabDataModel:), arg2, arg3);
    r3 = DYCallSDK(class_getSuperclass, r2, @selector(filerTabDataModel:), arg2, arg3);
    g_data_0x88c270 = r3;
    DYins_GatedHookMethod("DKSearchCleanHooks", r2, @selector(filerTabDataModel:), &hook_or_fn_0x00ce04, 0x88c278);
    g_data_0x88bd7b = 1;

label_0x00d600: ;
    if ((g_data_0x88bd7c & 1)) goto label_0x00d688;
    r4 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEVoiceSearchManager"), @selector(shouldHiddenWithPagePositionType:));
    if (!r4) goto label_0x00d688;
    r5 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEVoiceSearchManager"), @selector(isVoiceSearchMiddlePagePosition:));
    if (!r5) goto label_0x00d688;
    r6 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEVoiceSearchManager"), @selector(isVoiceSearchSugPagePosition:));
    if (!r6) goto label_0x00d688;
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEVoiceSearchManager"), @selector(isVoiceSearchSugPagePosition:));
    g_data_0x88c280 = r7;
    DYins_GatedHookMethod("DKSearchCleanHooks", DYCallSDK(objc_getClass, "AWEVoiceSearchManager"), @selector(shouldHiddenWithPagePositionType:), &hook_or_fn_0x00ce68, 0x88c288);
    g_data_0x88bd7c = 1;

label_0x00d688: ;
    if ((g_data_0x88bd73 & 1)) goto label_0x00d6ec;
    r8 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWESearchRootStateContext"), @selector(allowShowScanButton));
    if (!r8) goto label_0x00d6ec;
    r9 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWESearchRootStateContext"), @selector(allowShowScanButton));
    g_data_0x88c1c0 = r9;
    DYins_GatedHookMethod("DKSearchCameraHooks", DYCallSDK(objc_getClass, "AWESearchRootStateContext"), @selector(allowShowScanButton), &hook_or_fn_0x00a640, 0x88c1c8);
    g_data_0x88bd73 = 1;

label_0x00d6ec: ;
    if ((g_data_0x88bd74 & 1)) goto label_0x00d77c;
    r10 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWESearchViewController"), @selector(scanButton));
    if (!r10) goto label_0x00d77c;
    r11 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWESearchViewController"), @selector(viewDidLayoutSubviews));
    if (!r11) goto label_0x00d77c;
    r12 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWESearchViewController"), @selector(viewDidLayoutSubviews));
    g_data_0x88c1d0 = r12;
    DYins_GatedHookMethod("DKSearchCameraHooks", DYCallSDK(objc_getClass, "AWESearchViewController"), @selector(scanButton), &hook_or_fn_0x00a67c, 0x88c1d8);
    DYins_GatedHookMethod("DKSearchCameraHooks", DYCallSDK(objc_getClass, "AWESearchViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x00a6ac, 0x88c1e0);
    g_data_0x88bd74 = 1;

label_0x00d77c: ;
    if ((g_data_0x88bd75 & 1)) goto label_0x00d80c;
    r13 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWESearchTopBarScanElement"), @selector(scanButton));
    if (!r13) goto label_0x00d80c;
    r14 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWESearchTopBarScanElement"), @selector(hostViewDidLayoutSubviews));
    if (!r14) goto label_0x00d80c;
    r15 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWESearchTopBarScanElement"), @selector(hostViewDidLayoutSubviews));
    g_data_0x88c1e8 = r15;
    DYins_GatedHookMethod("DKSearchCameraHooks", DYCallSDK(objc_getClass, "AWESearchTopBarScanElement"), @selector(scanButton), &hook_or_fn_0x00a6e8, 0x88c1f0);
    DYins_GatedHookMethod("DKSearchCameraHooks", DYCallSDK(objc_getClass, "AWESearchTopBarScanElement"), @selector(hostViewDidLayoutSubviews), &hook_or_fn_0x00a718, 0x88c1f8);
    g_data_0x88bd75 = 1;

label_0x00d80c: ;
    return v0;
}

// [0x00d814..0x00d864]
DYVal hook_or_fn_0x00d814(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal v0, v19;
    r1 = DYCallSDK(dladdr, arg0, &local_0x0, arg2, arg3);
    if (!r1) goto label_0x00d85c;
    if (!v19) goto label_0x00d85c;
    r2 = DYCallSDK(strrchr, v19, 47, arg2, arg3);
    r3 = DYCallSDK(strcmp, ((r2 == 0) ? v19 : (r2 + 1)), "AWESearchFramework", arg2, arg3);
    if (r3) goto label_0x00d85c;
    r4 = DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x00d864, arg2, arg3);

label_0x00d85c: ;
    return v0;
}

// [0x00d864..0x00d868] // GlobalBlock struct @ 0x7395a8
DYVal __global_block_invoke_0x00d864(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x00d580(arg0, arg1, arg2, arg3);
}

// [0x00d868..0x00d8cc]
DYVal hook_or_fn_0x00d868(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, v1, v10, w11, w8;
    if (arg0[0x3] >= 5) goto label_0x00d878;
    return 1;

label_0x00d878: ;
    if ((v1[0x3] + 1) < w8) goto label_0x00d8c8;

label_0x00d894: ;
    if (v10 == 3) goto label_0x00d874;
    if ((v1[v10] - ((v0[v10] <= 0) ? v0[v10] : (v0[v10] + 1))) <= w11) goto label_0x00d894;
    return 0;

label_0x00d874: ;
label_0x00d8c8: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKShareCircleImageState

@implementation DKShareCircleImageState

// [0x00d8cc..0x00d8d0]
- (id)nativeImage {
    return self->_nativeImage;
}

// [0x00d8d0..0x00d8ec]
- (void)setNativeImage:(id)nativeImage {
    self->_nativeImage = nativeImage;
    return;
}

// [0x00d8ec..0x00d8f0]
- (id)installedImage {
    return self->_installedImage;
}

// [0x00d8f0..0x00d90c]
- (void)setInstalledImage:(id)installedImage {
    self->_installedImage = installedImage;
    return;
}

// [0x00d90c..0x00d910]
- (id)nativeColor {
    return self->_nativeColor;
}

// [0x00d910..0x00d92c]
- (void)setNativeColor:(id)nativeColor {
    self->_nativeColor = nativeColor;
    return;
}

// [0x00d92c..0x00d930]
- (id)installedColor {
    return self->_installedColor;
}

// [0x00d930..0x00d94c]
- (void)setInstalledColor:(id)installedColor {
    self->_installedColor = installedColor;
    return;
}


@end
