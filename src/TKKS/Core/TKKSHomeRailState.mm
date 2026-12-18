// ============================================================================
//  TKKSHomeRailState.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSHomeRailState : NSObject <UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x880de0 | Instance Size: 288 bytes
//  Members   : 34 ivars, 38 properties, 100 methods, 16 helper/hook funcs
//  Pref Keys : DYInsDYskinHomeRailEnabled, tkks.rail.collapse
//  Class Refs: AFDFamiliarViewController, AWEAwemeDetailTableViewController, AWEFamiliarTabSlidingViewController, AWEFeedContainerViewController, AWEFeedVideoButton, AWEProfilePostDetailContainerViewController, AWESearchVideoFeedTableViewController, AWEUserDetailViewControllerV2 (+27 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x084218..0x0842a4]
DYVal hook_or_fn_0x084218(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYCallSDK(CGRectIsNull, arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x084298;
    r2 = DYCallSDK(CGRectIsEmpty, r1, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x084298;
    r3 = DYCallSDK(CGRectGetWidth, r2, arg1, arg2, arg3);
    r4 = DYCallSDK(CGRectGetHeight, r3, arg1, arg2, arg3);
    r5 = DYCallSDK(CGRectGetMidX, r4, arg1, arg2, arg3);
    r6 = DYCallSDK(CGRectGetMidY, r5, arg1, arg2, arg3);
    return r6;

label_0x084298: ;
    return (DYVal)DYVal();
}

// [0x08ade0..0x08aeac] // Refs: NSTimer, TKKSConfig
DYVal hook_or_fn_0x08ade0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v4;
    double d0 = 0.0, d1 = 0.0;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(homeRailAutoCollapse));
    if (!r2) goto label_0x08ae1c;
    if ((g_data_0x88bddb & 1)) goto label_0x08ae1c;
    r3 = hook_or_fn_0x45e720(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x08ae2c;

label_0x08ae1c: ;
    r4 = hook_or_fn_0x08aeac();

label_0x08ae20: ;
    return r1;

label_0x08ae2c: ;
    r5 = DYCallSDK(CFAbsoluteTimeGetCurrent);
    if ((arg0 & 1)) goto label_0x08ae5c;
    if (!g_data_0x88cfe8) goto label_0x08ae5c;
    if ((d0 - d1) > 0.15) goto label_0x08ae20;

label_0x08ae5c: ;
    g_data_0x88d000 = d0;
    r6 = hook_or_fn_0x08aeac();
    r7 = DYMsg(r1, @selector(homeRailAutoCollapseSeconds));
    r8 = DYMsg(objc_getClass("NSTimer"), @selector(scheduledTimerWithTimeInterval:repeats:block:), 0, __global_block_0x08aee0, v4);
    g_data_0x88cfe8 = r8;
    goto label_0x08ae20;
    return (DYVal)DYVal();
}

// [0x08aeac..0x08aee0]
DYVal hook_or_fn_0x08aeac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!g_data_0x88cfe8) goto label_0x08aed8;
    r1 = DYMsg(g_data_0x88cfe8, @selector(invalidate));
    g_data_0x88cfe8 = 0;
    return g_data_0x88cfe8;

label_0x08aed8: ;
    return v0;
}

// [0x08aee0..0x08b278] // GlobalBlock struct @ 0x73c4b8 | Refs: TKKSConfig, TKKSRuntime
DYVal __global_block_invoke_0x08aee0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal local_0x120, local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v3, v8;
    double d12 = 0.0, d8 = 0.0;
    g_data_0x88cfe8 = 0;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(homeRailAutoCollapse));
    if (!(r2 & 1)) goto label_0x08af50;
    if ((g_data_0x88bddb & 1)) goto label_0x08af54;
    r3 = hook_or_fn_0x45e720(r2, arg1, arg2, arg3);
    if ((r3 & 1)) goto label_0x08af48;
    r4 = DYCallSDK(UIAccessibilityIsVoiceOverRunning, r3, arg1, arg2, arg3);
    if (!r4) goto label_0x08af70;
    r5 = hook_or_fn_0x08ade0(1, arg1, arg2, arg3);
    goto label_0x08af54;

label_0x08af50: ;
    *(v8 + 0xddb) = 0;
    if (stack_chk_guard != v8) goto label_0x08b274;
    return arg1;

label_0x08af70: ;
    r6 = DYMsg(g_data_0x88cff0, @selector(allObjects));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x120, 16);
    if (!r7) goto label_0x08b1d8;

label_0x08afa8: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x08afb8;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x08afb8: ;
    if (!v8[0]) goto label_0x08b048;
    r9 = DYMsg(v8[0], @selector(leaving));
    if ((r9 & 1)) goto label_0x08b048;
    r10 = DYMsg(v8[0], @selector(presentation));
    r11 = DYMsg(r10, @selector(view));
    r12 = DYMsg(v8[0], @selector(controller));
    if (!r11) goto label_0x08b034;
    r13 = DYMsg(r11, @selector(window));
    if (!r13) goto label_0x08b02c;
    r14 = DYMsg(r11, @selector(isHidden));
    if (!r14) goto label_0x08b054;

label_0x08b02c: ;

label_0x08b030: ;

label_0x08b034: ;

label_0x08b038: ;
    if (!1) goto label_0x08b1cc;
    if ((0 + 1) < r7) goto label_0x08afac;
    goto label_0x08b1b8;
    r15 = DYMsg(r11, @selector(alpha));
    if (d8 == d12) goto label_0x08b034;
    r16 = DYMsg(r12, @selector(isViewLoaded));
    if (!r16) goto label_0x08b034;
    r17 = DYMsg(r12, @selector(view));
    r18 = DYMsg(r17, @selector(window));
    if (!r18) goto label_0x08b0c8;
    r19 = DYMsg(r12, @selector(view));
    r20 = DYMsg(r19, @selector(isHidden));
    if (!(r20 & 1)) goto label_0x08b0d0;
    goto label_0x08b030;
    goto label_0x08b038;

label_0x08b0d0: ;
    r21 = DYMsg(r12, @selector(view));
    r22 = DYMsg(r21, @selector(alpha));
    if (d8 > d12) goto label_0x08b034;
    r23 = DYMsg(r11, @selector(bounds));
    r24 = DYMsg(r11, @selector(window));
    r25 = DYMsg(r11, @selector(convertRect:toView:), r24, v3);
    r26 = DYCallSDK(CGRectIsEmpty, r24, r24);
    if ((r26 & 1)) goto label_0x08b034;
    r27 = DYMsg(r11, @selector(window));
    r28 = DYMsg(r27, @selector(bounds));
    r29 = DYCallSDK(CGRectIntersectsRect, r28, r24);
    if (!r29) goto label_0x08b038;
    r30 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r12, @[@"isCommentVCShowing"], 0);
    if ((r30 & 1)) goto label_0x08b190;
    r31 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r12, @[@"isCommentListShowing"], 0);
    if (!r31) goto label_0x08b1a0;
    r32 = hook_or_fn_0x08ade0(1, r12, @[@"isCommentListShowing"]);
    goto label_0x08b03c;
    goto label_0x08b03c;
    r33 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x120, 16);
    if (r33) goto label_0x08afa8;
    goto label_0x08b1dc;
    if (1) goto label_0x08b1e0;
    goto label_0x08b268;

label_0x08b1d8: ;

label_0x08b1e0: ;
    if (!0) goto label_0x08b268;
    g_data_0x88bddb = 1;
    r34 = DYMsg(0, @selector(collapseRail));
    r35 = DYMsg(g_data_0x88cff0, @selector(allObjects));
    r36 = DYMsg(r35, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r36) goto label_0x08b264;

label_0x08b224: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x08b234;
    r37 = DYCallSDK(objc_enumerationMutation, r35);
    if ((*DYVal(v8))[0] == 0) goto label_0x08b24c;
    r38 = DYMsg((*DYVal(v8))[0], @selector(setExpanded:), 0);
    if ((0 + 1) < r36) goto label_0x08b228;
    r39 = DYMsg(r35, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r39) goto label_0x08b224;
    goto label_0x08af54;

label_0x08b274: ;

label_0x08af48: ;
label_0x08af54: ;
label_0x08afac: ;
label_0x08b03c: ;
label_0x08b048: ;
label_0x08b054: ;
label_0x08b0c8: ;
label_0x08b190: ;
label_0x08b1a0: ;
label_0x08b1b8: ;
label_0x08b1cc: ;
label_0x08b1dc: ;
label_0x08b228: ;
label_0x08b234: ;
label_0x08b24c: ;
label_0x08b264: ;
label_0x08b268: ;
    return (DYVal)DYVal();
}

// [0x08b278..0x08b2c4]
DYVal hook_or_fn_0x08b278(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(handle));
    r2 = DYMsg(r1, @selector(setTransform:), &local_0x0);
    r3 = DYMsg(arg0[0x20], @selector(handle));
    r4 = DYMsg(r3, @selector(setAlpha:), 1);
    return r3;
}

// [0x08b2c4..0x08b30c]
DYVal hook_or_fn_0x08b2c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x30;
    r1 = DYCallSDK(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(CGAffineTransformMakeTranslation, r1, arg1, arg2, arg3);
    r3 = DYCallSDK(CGAffineTransformConcat, &local_0x30, &local_0x0, arg2, arg3);
    r4 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x30);
    r5 = DYMsg(arg0[0x20], @selector(setAlpha:), 0.0);
    return r5;
}

// [0x08b30c..0x08b368]
DYVal hook_or_fn_0x08b30c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x30;
    r1 = DYCallSDK(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(CGAffineTransformMakeTranslation, r1, arg1, arg2, arg3);
    r3 = DYCallSDK(CGAffineTransformConcat, &local_0x30, &local_0x0, arg2, arg3);
    r4 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x30);
    r5 = DYMsg(arg0[0x20], @selector(setAlpha:), 0.0);
    return r5;
}

// [0x08b368..0x08b4c4]
DYVal hook_or_fn_0x08b368(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x40, local_0x78;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0[0x20], @selector(count));
    if (0 >= r1) goto label_0x08b40c;
    r2 = DYMsg(arg0[0x20], @selector(objectAtIndexedSubscript:), 0);
    r3 = DYMsg(r2, @selector(setTransform:), &local_0x40);
    r4 = DYMsg(arg0[0x28], @selector(objectAtIndexedSubscript:), 0);
    r5 = DYMsg(r4, @selector(doubleValue));
    r6 = DYMsg(arg0[0x20], @selector(objectAtIndexedSubscript:), 0);
    r7 = DYMsg(r6, @selector(setAlpha:), CGAffineTransformIdentity[0x20]);
    goto label_0x08b390;
    r8 = DYMsg(arg0[0x30], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x78, 16);
    if (!r8) goto label_0x08b468;

label_0x08b424: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x08b434;
    r9 = DYCallSDK(objc_enumerationMutation, arg0[0x30]);
    r10 = DYMsg((*DYVal(v8))[0], @selector(setTransform:), &local_0x40);
    r11 = DYMsg((*DYVal(v8))[0], @selector(setAlpha:), 1);
    if ((0 + 1) < r8) goto label_0x08b428;
    r12 = DYMsg(arg0[0x30], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x78, 16);
    if (r12) goto label_0x08b424;
    if (!*(arg0 + 0x38)) goto label_0x08b4ac;
    r13 = DYMsg(*(arg0 + 0x38), @selector(collapseGeneration));
    if (r13 != arg0[0x40]) goto label_0x08b4ac;
    r14 = DYMsg(*(arg0 + 0x38), @selector(collapsingRail));
    if (!r14) goto label_0x08b4ac;
    g_data_0x88bddb = 1;
    r15 = DYMsg(*(arg0 + 0x38), @selector(setExpanded:), 0);
    r16 = DYMsg(*(arg0 + 0x38), @selector(cancelRailCollapse));
    r17 = DYMsg(*(arg0 + 0x38), @selector(syncRail));
    if (stack_chk_guard != 0x88b000) goto label_0x08b4c0;
    return *(arg0 + 0x38);

label_0x08b4c0: ;

label_0x08b390: ;
label_0x08b40c: ;
label_0x08b428: ;
label_0x08b434: ;
label_0x08b468: ;
label_0x08b4ac: ;
    return (DYVal)DYVal();
}

// [0x08b4c4..0x08b4e8]
DYVal hook_or_fn_0x08b4c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(objc_copyWeak, (arg0 + 0x38), (arg1 + 0x38), arg2, arg3);
}

// [0x08b4e8..0x08b514]
DYVal hook_or_fn_0x08b4e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    r2 = DYMsg(arg0[0x20], @selector(setAlpha:), arg0[0x28]);
    return r2;
}

// [0x08b514..0x08b53c]
DYVal hook_or_fn_0x08b514(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    r2 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    return r2;
}

// [0x08b53c..0x08b5d0] // Keys: DYInsDYskinHomeRailEnabled | Refs: NSUserDefaults, TKKSConfig
DYVal hook_or_fn_0x08b53c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"DYInsDYskinHomeRailEnabled");
    if (!r2) goto label_0x08b5b4;
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(homeRailAutoCollapse));
    if ((r4 & 1)) goto label_0x08b5ac;
    r5 = DYMsg(r3, @selector(homeRailGlassEnabled));
    if ((r5 & 1)) goto label_0x08b5ac;
    r6 = DYMsg(r3, @selector(homeRailVerticalOffset));
    if (r6) goto label_0x08b5ac;
    r7 = DYMsg(r3, @selector(homeRailIconStyle));
    if (!r7) goto label_0x08b5c0;

label_0x08b5ac: ;

label_0x08b5b4: ;
    return 1;

label_0x08b5c0: ;
    r8 = DYMsg(r3, @selector(homeRailHasIconChoices));
    goto label_0x08b5b0;

label_0x08b5b0: ;
    return (DYVal)DYVal();
}

// [0x08b5d0..0x08bc84] // Refs: AFDFamiliarViewController, AWEAwemeDetailTableViewController, AWEFamiliarTabSlidingViewController, AWEFeedContainerViewController
DYVal hook_or_fn_0x08b5d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55;
    DYVal v8;
    if (!arg0) goto label_0x08b6f8;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0, @[@"context"]);
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r1, @[@"enterFrom"]);
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0, @[@"outerPageContext"]);
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r3, @[@"feedTableViewController"]);
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r4, @[@"awesst_enterFrom", @"enterFrom"]);
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), arg0, @[@"enterFrom"]);
    r7 = DYMsg(r2, @selector(isEqualToString:), @"others_homepage");
    if ((r7 & 1)) goto label_0x08b6d8;
    r8 = DYMsg(r5, @selector(isEqualToString:), @"others_homepage");
    if ((r8 & 1)) goto label_0x08b6d8;
    r9 = DYMsg(r6, @selector(isEqualToString:), @"others_homepage");
    if (!(r9 & 1)) goto label_0x08b710;

label_0x08b6d8: ;
    goto label_0x08b6fc;

label_0x08b6f8: ;
    return 0;
    r10 = DYCallSDK(objc_opt_isKindOfClass, r4, DYCallSDK(NSClassFromString, @"AWESearchVideoFeedTableViewController"));
    if (!(r10 & 1)) goto label_0x08b74c;
    goto label_0x08b6dc;

label_0x08b74c: ;
    r11 = DYMsg(r2, @selector(isEqualToString:), @"personal_homepage");
    if ((r11 & 1)) goto label_0x08b780;
    r12 = DYMsg(r5, @selector(isEqualToString:), @"personal_homepage");
    if (!(r12 & 1)) goto label_0x08b78c;

label_0x08b780: ;
    goto label_0x08b79c;

label_0x08b78c: ;
    r13 = DYMsg(r6, @selector(isEqualToString:), @"personal_homepage");

label_0x08b79c: ;
    r14 = DYMsg(arg0, @selector(viewIfLoaded));
    r15 = DYMsg(arg1, @selector(viewIfLoaded));
    if (!r15) goto label_0x08b804;
    if (arg1 == arg0) goto label_0x08b814;
    r16 = DYMsg(arg1, @selector(viewIfLoaded));
    r17 = DYMsg(r14, @selector(isDescendantOfView:), r16);
    if (!(r17 & 1)) goto label_0x08b80c;
    goto label_0x08b818;
    goto label_0x08b814;

label_0x08b818: ;
    r18 = DYCallSDK(objc_opt_isKindOfClass, r4);
    if (0) goto label_0x08b84c;
    if ((r18 & 1)) goto label_0x08b84c;
    r19 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), arg0, @[@"isInDetailFeed"], 0);

label_0x08b84c: ;
    if (!((0 != 0) ? DYVal(0 ) : DYVal(arg0))) goto label_0x08ba38;

label_0x08b870: ;
    r20 = DYCallSDK(objc_opt_isKindOfClass, ((0 != 0) ? DYVal(0 ) : DYVal(arg0)));
    if ((r20 & 1)) goto label_0x08ba6c;
    r21 = DYCallSDK(objc_opt_isKindOfClass, ((0 != 0) ? DYVal(0 ) : DYVal(arg0)), DYCallSDK(NSClassFromString, @"AWEProfilePostDetailContainerViewController"));
    if (!(v8 & 1)) goto label_0x08bb2c;
    r22 = DYCallSDK(objc_opt_isKindOfClass, ((0 != 0) ? DYVal(0 ) : DYVal(arg0)), DYCallSDK(NSClassFromString, @"AWEProfilePostDetailContainerViewController"));
    if (!(r22 & 1)) goto label_0x08b96c;
    r23 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), ((0 != 0) ? DYVal(0 ) : DYVal(arg0)), @[@"awesst_enterFrom", @"enterFrom"]);
    r24 = DYMsg(r23, @selector(isEqualToString:), @"others_homepage");
    if (r24) goto label_0x08ba74;
    r25 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), ((0 != 0) ? DYVal(0 ) : DYVal(arg0)), @[@"enterFrom"]);
    r26 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), ((0 != 0) ? DYVal(0 ) : DYVal(arg0)), @[@"referString"]);
    r27 = hook_or_fn_0x08bd38(r23, DYCallSDK(NSClassFromString, @"AWEProfilePostDetailContainerViewController"), ((0 != 0) ? DYVal(0 ) : DYVal(arg0)), @[@"referString"]);
    if ((r27 & 1)) goto label_0x08b940;
    r28 = hook_or_fn_0x08bd38(r25, DYCallSDK(NSClassFromString, @"AWEProfilePostDetailContainerViewController"), ((0 != 0) ? DYVal(0 ) : DYVal(arg0)), @[@"referString"]);
    if ((r28 & 1)) goto label_0x08b940;
    r29 = hook_or_fn_0x08bd38(r26, DYCallSDK(NSClassFromString, @"AWEProfilePostDetailContainerViewController"), ((0 != 0) ? DYVal(0 ) : DYVal(arg0)), @[@"referString"]);
    if (!(r29 & 1)) goto label_0x08b990;

label_0x08b940: ;
    if (!(0 & 1)) goto label_0x08ba88;

label_0x08b96c: ;
    r30 = DYMsg(((0 != 0) ? DYVal(0 ) : DYVal(arg0)), @selector(parentViewController));
    if (r30) goto label_0x08b870;
    goto label_0x08ba38;

label_0x08b990: ;
    r31 = DYMsg(r30, @selector(navigationController));
    r32 = DYMsg(r31, @selector(viewControllers));
    r33 = DYMsg(r32, @selector(indexOfObjectIdenticalTo:), r30);
    if ((r32 != 0) == 1) goto label_0x08ba2c;
    if (!r33) goto label_0x08ba2c;
    r34 = DYMsg(r32, @selector(objectAtIndexedSubscript:), (r33 - 1));
    r35 = DYCallSDK(objc_opt_isKindOfClass, r34, DYCallSDK(NSClassFromString, @"AWEUserDetailViewControllerV2"), (r33 - 1));

label_0x08ba2c: ;
    goto label_0x08b948;

label_0x08ba38: ;
    if (!(1 & 1)) goto label_0x08bb08;
    if (!(r18 & 1)) goto label_0x08baa0;
    r36 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r4, @[@"referString"]);
    goto label_0x08baa4;

label_0x08ba6c: ;
    goto label_0x08bb98;
    goto label_0x08ba98;

label_0x08ba88: ;

label_0x08ba94: ;

label_0x08ba98: ;
    goto label_0x08bb98;

label_0x08baa0: ;

label_0x08baa4: ;
    r37 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), arg0, @[@"referString"]);
    r38 = hook_or_fn_0x08bd38(r35, arg0, @[@"referString"]);
    if ((r38 & 1)) goto label_0x08baf0;
    r39 = hook_or_fn_0x08bd38(r25, arg0, @[@"referString"]);
    if ((r39 & 1)) goto label_0x08baf0;
    r40 = hook_or_fn_0x08bd38(r6, arg0, @[@"referString"]);
    if ((r40 & 1)) goto label_0x08baf0;
    r41 = hook_or_fn_0x08bd38(0, arg0, @[@"referString"]);
    if (!(r41 & 1)) goto label_0x08bba8;

label_0x08baf0: ;
    if (!0) goto label_0x08bb9c;
    r42 = DYMsg(r35, @selector(length));
    if (r42) goto label_0x08bb20;
    r43 = DYMsg(r25, @selector(length));
    if (!(1 & 1)) goto label_0x08bb34;

label_0x08bb2c: ;
    goto label_0x08bb98;

label_0x08bb34: ;
    r44 = DYMsg(((r43 == 0) ? DYVal(r6 ) : DYVal(r25)), @selector(isEqualToString:), @"homepage_hot");
    if ((r44 & 1)) goto label_0x08bb94;
    r45 = DYMsg(((r43 == 0) ? DYVal(r6 ) : DYVal(r25)), @selector(isEqualToString:), @"homepage_familiar");
    if ((r45 & 1)) goto label_0x08bb94;
    r46 = DYMsg(((r43 == 0) ? DYVal(r6 ) : DYVal(r25)), @selector(isEqualToString:), @"homepage_follow");
    if ((r46 & 1)) goto label_0x08bb94;
    r47 = DYMsg(((r43 == 0) ? DYVal(r6 ) : DYVal(r25)), @selector(isEqualToString:), @"homepage_fresh");
    if ((r47 & 1)) goto label_0x08bb94;
    r48 = DYMsg(((r43 == 0) ? DYVal(r6 ) : DYVal(r25)), @selector(isEqualToString:), @"homepage_hangout");
    if ((r48 & 1)) goto label_0x08bb94;
    r49 = DYMsg(((r43 == 0) ? DYVal(r6 ) : DYVal(r25)), @selector(isEqualToString:), @"homepage_mediumvideo");
    if (!(r49 & 1)) goto label_0x08bbc0;

label_0x08bb94: ;
    goto label_0x08b6dc;

label_0x08bba8: ;
    r50 = hook_or_fn_0x08bd38(r1);
    goto label_0x08baf8;

label_0x08bbc0: ;
    r51 = DYMsg(r1, @selector(hasPrefix:), @"homepage_");
    if ((r51 & 1)) goto label_0x08bc74;
    if (!arg0) goto label_0x08bc54;

label_0x08bc08: ;
    if (!DYCallSDK(NSClassFromString, @"AFDFamiliarViewController")) goto label_0x08bc18;
    r52 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"AFDFamiliarViewController"));
    if ((r52 & 1)) goto label_0x08bc70;

label_0x08bc18: ;
    if (!DYCallSDK(NSClassFromString, @"AWEFamiliarTabSlidingViewController")) goto label_0x08bc28;
    r53 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"AWEFamiliarTabSlidingViewController"));
    if ((r53 & 1)) goto label_0x08bc70;

label_0x08bc28: ;
    if (!DYCallSDK(NSClassFromString, @"AWEFeedContainerViewController")) goto label_0x08bc38;
    r54 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"AWEFeedContainerViewController"));
    if ((r54 & 1)) goto label_0x08bc70;

label_0x08bc38: ;
    r55 = DYMsg(arg0, @selector(parentViewController));
    if (r55) goto label_0x08bc08;

label_0x08bc54: ;
    if ((v8 & 1)) goto label_0x08bb2c;
    goto label_0x08bb98;

label_0x08bc74: ;
    goto label_0x08ba94;

label_0x08b6dc: ;
label_0x08b6fc: ;
label_0x08b710: ;
label_0x08b804: ;
label_0x08b80c: ;
label_0x08b814: ;
label_0x08b948: ;
label_0x08ba74: ;
label_0x08baf8: ;
label_0x08bb08: ;
label_0x08bb20: ;
label_0x08bb98: ;
label_0x08bb9c: ;
label_0x08bc70: ;
    return (DYVal)DYVal();
}

// [0x08bc84..0x08bd38]
DYVal hook_or_fn_0x08bc84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    double d0 = 0.0;
    if (!arg0) goto label_0x08bcb4;
    r1 = hook_or_fn_0x02d268(arg0, arg1, arg2, arg3);
    if (d0 <= 0.05) goto label_0x08bd20;

label_0x08bcb4: ;
    r2 = hook_or_fn_0x44d0c8();
    if (!r2) goto label_0x08bd04;
    if (!arg1) goto label_0x08bcd8;
    r3 = DYMsg(arg1, @selector(class));
    r4 = DYCallSDK(NSStringFromClass, r3);
    goto label_0x08bce0;

label_0x08bcd8: ;

label_0x08bce0: ;
    r5 = DYMsg(@"", @selector(containsString:), @"AFDStory");
    if ((r5 & 1)) goto label_0x08bd00;
    r6 = DYMsg(@"", @selector(containsString:), @"Story25Feed");
    if (!(r6 & 1)) goto label_0x08bd0c;

label_0x08bd04: ;
    goto label_0x08bd24;

label_0x08bd0c: ;
    r7 = DYMsg(0, @selector(containsString:), @"Moment");
    if ((r7 & 1)) goto label_0x08bd04;

label_0x08bd20: ;
    return 1;

label_0x08bd00: ;
label_0x08bd24: ;
    return (DYVal)DYVal();
}

// [0x08bd38..0x08bdd0]
DYVal hook_or_fn_0x08bd38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(arg0, @selector(isEqualToString:), @"general_search");
    if ((r1 & 1)) goto label_0x08bda8;
    r2 = DYMsg(arg0, @selector(isEqualToString:), @"video_search");
    if ((r2 & 1)) goto label_0x08bda8;
    r3 = DYMsg(arg0, @selector(isEqualToString:), @"general_search_inner");
    if ((r3 & 1)) goto label_0x08bda8;
    r4 = DYMsg(arg0, @selector(isEqualToString:), @"search_result");
    if ((r4 & 1)) goto label_0x08bda8;
    r5 = DYMsg(arg0, @selector(isEqualToString:), @"search_result_all_video");
    if ((r5 & 1)) goto label_0x08bda8;
    r6 = DYMsg(arg0, @selector(isEqualToString:), @"search_result_video_video");
    if (!(r6 & 1)) goto label_0x08bdbc;

label_0x08bda8: ;
    return 1;

label_0x08bdbc: ;
    r7 = DYMsg(arg0, @selector(isEqualToString:), @"search_middle_page");
    goto label_0x08bdac;

label_0x08bdac: ;
    return (DYVal)DYVal();
}

// [0x08bdd0..0x08bea4] // Refs: TKKSConfig
DYVal hook_or_fn_0x08bdd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    if (!*(arg0 + 0x20)) goto label_0x08be98;
    r1 = DYMsg(*(arg0 + 0x20), @selector(setBootstrapPending:), 0);
    r2 = DYCallSDK(CFAbsoluteTimeGetCurrent, r1, arg1, 0, arg3);
    r3 = DYMsg(*(arg0 + 0x20), @selector(setBootstrapDeadline:), 0);
    r4 = DYMsg(*(arg0 + 0x20), @selector(syncRailForReveal:), 0);
    r5 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r6 = DYMsg(r5, @selector(homeRailGlassPerItem));
    if (!(r6 & 1)) goto label_0x08be50;
    r7 = DYMsg(*(arg0 + 0x20), @selector(elementPlates));
    r8 = DYMsg(r7, @selector(count));
    if (!r8) goto label_0x08be90;
    goto label_0x08be98;

label_0x08be50: ;
    r9 = DYMsg(*(arg0 + 0x20), @selector(actionPlate));
    if (!r9) goto label_0x08be8c;
    r10 = DYMsg(*(arg0 + 0x20), @selector(actionPlate));
    r11 = DYMsg(r10, @selector(isHidden));
    if ((r11 & 1)) goto label_0x08be90;
    goto label_0x08be98;

label_0x08be90: ;
    r12 = DYMsg(*(arg0 + 0x20), @selector(scheduleBootstrapRetry));

label_0x08be98: ;
    return *(arg0 + 0x20);

label_0x08be8c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSHomeRailState

@implementation TKKSHomeRailState

// [0x0842a4..0x08445c]
- (id)init {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSHomeRailState")), @selector(init));
    if (!r1) goto label_0x08444c;
    r2 = DYMsg(DYMsg(objc_getClass("TKKSHomeNativePresentation"), @selector(alloc)), @selector(init));
    *(r1 + 0x28) = r2;
    r3 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    *(r1 + 0x60) = r3;
    r4 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    *(r1 + 0x68) = r4;
    r5 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    *(r1 + 0x70) = r5;
    r6 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r7 = DYMsg(r6, @selector(homeRailAutoCollapse));
    *(r1 + 0xe) = g_data_0x88bddb;
    if (g_data_0x88cff0) goto label_0x08438c;
    r8 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88cff0 = r8;
    r9 = DYMsg(g_data_0x88cff0, @selector(addObject:), r1);
    r10 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r11 = DYMsg(r10, @selector(addObserver:selector:name:object:), r1, @selector(syncRail), @"TKKSConfigDidChangeNotification", 0);
    r12 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r13 = DYMsg(r12, @selector(addObserver:selector:name:object:), r1, @selector(syncRailLive), @"DIInsRightStackLiveDidChangeNotification", 0);
    r14 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r15 = DYMsg(r14, @selector(addObserver:selector:name:object:), r1, @selector(handleAdjustHUDStateChanged), @"DIInsRightStackHUDStateDidChangeNotification", 0);
    r16 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r17 = DYMsg(r16, @selector(addObserver:selector:name:object:), r1, @selector(syncRail), DYVal(UIAccessibilityVoiceOverStatusDidChangeNotification), 0);
    return r1;

label_0x08438c: ;
label_0x08444c: ;
    return (id)DYVal();
}

// [0x08445c..0x08453c]
- (void)handleAdjustHUDStateChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(self, @selector(controller));
    if (!r1) goto label_0x084530;
    r2 = DYMsg(r1, @selector(isViewLoaded));
    if (!r2) goto label_0x084530;
    r3 = DYMsg(r1, @selector(view));
    r4 = DYMsg(r3, @selector(window));
    if (!r4) goto label_0x084530;
    r5 = hook_or_fn_0x45e720(r3);
    if (!r5) goto label_0x084500;
    r6 = hook_or_fn_0x08aeac(r5);
    g_data_0x88bddb = 0;
    r7 = DYMsg(self, @selector(collapseGeneration));
    r8 = DYMsg(self, @selector(setCollapseGeneration:), (r7 + 1));
    r9 = DYMsg(self, @selector(cancelRailCollapse));
    r10 = DYMsg(self, @selector(expanded));
    if ((r10 & 1)) goto label_0x084530;
    r11 = DYMsg(self, @selector(setExpanded:), 1);
    r12 = DYMsg(self, @selector(syncRailForReveal:), 0);
    goto label_0x084530;
    r13 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r14 = DYMsg(r13, @selector(homeRailAutoCollapse));
    if (!r14) goto label_0x084530;
    if ((g_data_0x88bddb & 1)) goto label_0x084530;
    r15 = hook_or_fn_0x08ade0(1, 0);

label_0x084530: ;
    return;

label_0x084500: ;
    return;
}

// [0x08453c..0x0846a4]
- (void)syncRailLive {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x28;
    DYVal v30;
    r1 = DYMsg(self, @selector(controller));
    if (!r1) goto label_0x084698;
    r2 = DYMsg(r1, @selector(isViewLoaded));
    if (!r2) goto label_0x084698;
    r3 = DYMsg(r1, @selector(view));
    r4 = DYMsg(r3, @selector(window));
    if (!r4) goto label_0x084698;
    r5 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r6 = DYMsg(r5, @selector(homeRailGlassEnabled));
    if (!r6) goto label_0x084618;
    r7 = hook_or_fn_0x4509b4(r6, v30);
    if ((r7 & 1)) goto label_0x084618;
    r8 = hook_or_fn_0x44d0c8(r7, v30);
    if ((r8 & 1)) goto label_0x084618;
    r9 = DYCallSDK(objc_getAssociatedObject, r1, g_data_0x88a2b8);
    if (r9) goto label_0x084608;
    r10 = hook_or_fn_0x08cbcc(r1, g_data_0x88a2b8);
    r11 = DYCallSDK(objc_getAssociatedObject, r1, g_data_0x88a2b8);

label_0x084608: ;
    r12 = DYMsg(r11, @selector(applyLiveRightStack));
    r13 = hook_or_fn_0x08380c(r1, @"rightContainerView");
    if (!r13) goto label_0x084690;
    r14 = DYMsg(r13, @selector(window));
    if (!r14) goto label_0x084690;
    r15 = DYMsg(r13, @selector(isHidden));
    if ((r15 & 1)) goto label_0x084690;
    r16 = DYMsg(r5, @selector(homeRailGlassEnabled));
    if (!r16) goto label_0x084690;
    r17 = DYMsg(self, @selector(layoutRailPlatesBehind:), r13);
    *&local_0x28 = /* weak */ self;
    r18 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, r13);
    return;

label_0x084618: ;
label_0x084690: ;
label_0x084698: ;
    return;
}

// [0x0846a4..0x084700]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(visibilityLink));
    r2 = DYMsg(r1, @selector(invalidate));
    r3 = DYMsg(self, @selector(setVisibilityLink:), 0);
    r4 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r5 = DYMsg(r4, @selector(removeObserver:), self);
    r6 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSHomeRailState")), @selector(dealloc));
    return;
}

// [0x084700..0x0847f4] // Keys: tkks.rail.collapse
- (void)cancelRailCollapse {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = DYMsg(self, @selector(collapsingRail));
    if (!r1) goto label_0x0847ec;
    r2 = DYMsg(self, @selector(setCollapsingRail:), 0);
    r3 = DYMsg(self, @selector(collapseGeneration));
    r4 = DYMsg(self, @selector(setCollapseGeneration:), (r3 + 1));
    r5 = DYMsg(self, @selector(presentation));
    r6 = DYMsg(r5, @selector(view));
    r7 = DYMsg(r6, @selector(layer));
    r8 = DYMsg(r7, @selector(removeAnimationForKey:), @"tkks.rail.collapse");
    r9 = DYMsg(self, @selector(actionPlate));
    r10 = DYMsg(r9, @selector(layer));
    r11 = DYMsg(r10, @selector(removeAnimationForKey:), @"tkks.rail.collapse");
    r12 = DYMsg(self, @selector(handle));
    r13 = DYMsg(r12, @selector(layer));
    r14 = DYMsg(r13, @selector(removeAnimationForKey:), @"tkks.rail.collapse");
    return;

label_0x0847ec: ;
    return;
}

// [0x0847f4..0x084830]
- (void)suspendRailDecorations {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(cancelRailCollapse));
    r2 = DYMsg(self, @selector(handle));
    r3 = DYMsg(r2, @selector(setHidden:), 1);
    DYMsg(self, @selector(hideRailPlates));
    return;
}

// [0x084830..0x084a3c]
- (void)resetRail {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d8 = 0.0;
    r1 = DYMsg(self, @selector(railActiveStates));
    r2 = DYMsg(r1, @selector(removeAllObjects));
    r3 = DYMsg(self, @selector(railInactiveStreak));
    r4 = DYMsg(r3, @selector(removeAllObjects));
    r5 = DYMsg(self, @selector(setFavoriteManualActive:), 0);
    r6 = DYMsg(self, @selector(setBootstrapRetryCount:), 0);
    r7 = DYMsg(self, @selector(setBootstrapDeadline:), 0);
    r8 = DYMsg(self, @selector(setRailShowStreak:), 0);
    r9 = DYMsg(self, @selector(cancelRailCollapse));
    r10 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r11 = DYMsg(r10, @selector(homeRailAutoCollapse));
    r12 = DYMsg(self, @selector(setExpanded:), 0);
    r13 = DYMsg(self, @selector(collapseGeneration));
    r14 = DYMsg(self, @selector(setCollapseGeneration:), (r13 + 1));
    r15 = DYMsg(self, @selector(presentation));
    r16 = DYMsg(r15, @selector(restore));
    r17 = DYMsg(self, @selector(interactionTap));
    r18 = DYMsg(r17, @selector(view));
    r19 = DYMsg(self, @selector(interactionTap));
    r20 = DYMsg(r18, @selector(removeGestureRecognizer:), r19);
    r21 = DYMsg(self, @selector(handle));
    r22 = DYMsg(r21, @selector(setHidden:), 1);
    r23 = DYMsg(self, @selector(controller));
    r24 = hook_or_fn_0x08380c(r23, @"rightContainerView", 1);
    if (!r24) goto label_0x084998;
    r25 = DYMsg(r24, @selector(window));
    if (!r25) goto label_0x084994;
    r26 = DYMsg(r24, @selector(isHidden));
    if (!r26) goto label_0x084a1c;

label_0x084998: ;
    r27 = DYMsg(self, @selector(hideRailPlates));

label_0x0849a0: ;
    r28 = DYMsg(self, @selector(stopVisibilityTracking));
    r29 = DYMsg(self, @selector(railIcons));
    r30 = DYMsg(r29, @selector(allValues));
    r31 = DYMsg(r30, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r31) goto label_0x084a04;

label_0x0849d8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0849e8;
    r32 = DYCallSDK(objc_enumerationMutation, r30);
    r33 = DYMsg((*DYVal(v8))[0], @selector(clearIcon));
    if ((0 + 1) < r31) goto label_0x0849dc;
    r34 = DYMsg(r30, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r34) goto label_0x0849d8;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x084a38;
    return;
    r35 = DYMsg(r24, @selector(alpha));
    if (d8 > 0.05) goto label_0x084998;
    goto label_0x0849a0;

label_0x084a38: ;

label_0x084994: ;
label_0x0849dc: ;
label_0x0849e8: ;
label_0x084a04: ;
label_0x084a1c: ;
    return;
}

// [0x084a3c..0x084cf4]
- (void)railStackDidLayout {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v0, v2, v8, w8;
    r1 = DYMsg(self, @selector(controller));
    if (!r1) goto label_0x084c28;
    r2 = DYMsg(self, @selector(controller));
    r3 = hook_or_fn_0x08380c(r2, @"rightContainerView");
    if (!r3) goto label_0x084c24;
    r4 = DYMsg(r3, @selector(isHidden));
    if ((r4 & 1)) goto label_0x084c24;
    r5 = DYCallSDK(CFAbsoluteTimeGetCurrent, r4, @"rightContainerView");
    r6 = DYMsg(self, @selector(setBootstrapDeadline:), v2);
    r7 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r8 = DYMsg(r7, @selector(homeRailGlassPerItem));
    r9 = DYMsg(self, @selector(presentation));
    r10 = DYMsg(r9, @selector(view));
    if (r10 == r3) goto label_0x084b50;
    r11 = DYMsg(self, @selector(syncRailForReveal:), 0);

label_0x084b00: ;
    if (!(r8 & 1)) goto label_0x084b20;
    r12 = DYMsg(self, @selector(elementPlates));
    r13 = DYMsg(r12, @selector(count));
    goto label_0x084c08;

label_0x084b20: ;
    r14 = DYMsg(v0, @selector(actionPlate));
    if (!r14) goto label_0x084c04;
    r15 = DYMsg(self, @selector(actionPlate));
    r16 = DYMsg(r15, @selector(isHidden));
    goto label_0x084c08;

label_0x084b50: ;
    if (!(r14 & 1)) goto label_0x084c38;
    r17 = DYMsg(self, @selector(elementPlates));
    r18 = DYMsg(r17, @selector(count));
    if (!r18) goto label_0x084af4;
    r19 = DYMsg(self, @selector(elementPlates));
    r20 = DYMsg(r19, @selector(allKeys));
    r21 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r21) goto label_0x084bfc;

label_0x084ba0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x084bb0;
    r22 = DYCallSDK(objc_enumerationMutation, r20);
    r23 = DYMsg(self, @selector(elementPlates));
    r24 = DYMsg(r23, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    if (!r24) goto label_0x084c64;
    r25 = DYMsg(r24, @selector(isHidden));
    if ((r25 & 1)) goto label_0x084c64;
    if ((0 + 1) < r21) goto label_0x084ba4;
    r26 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r26) goto label_0x084ba0;
    goto label_0x084cb8;

label_0x084c04: ;
    if (w8 != 1) goto label_0x084c20;
    r27 = DYMsg(self, @selector(scheduleBootstrapRetry));
    if (stack_chk_guard != v8) goto label_0x084cf0;
    return;

label_0x084c38: ;
    r28 = DYMsg(v0, @selector(actionPlate));
    if (!r28) goto label_0x084af4;
    r29 = DYMsg(self, @selector(actionPlate));
    r30 = DYMsg(r29, @selector(isHidden));
    if (!(r30 & 1)) goto label_0x084c6c;
    goto label_0x084af4;

label_0x084c6c: ;
    r31 = DYMsg(self, @selector(actionPlate));
    r32 = DYMsg(r31, @selector(superview));
    r33 = DYMsg(r3, @selector(superview));
    if (r32 != r33) goto label_0x084af4;
    r34 = DYMsg(r7, @selector(homeRailGlassEnabled));
    if (!r34) goto label_0x084ce8;
    r35 = DYMsg(self, @selector(platesSuppressed));
    if ((r35 & 1)) goto label_0x084ce8;
    r36 = DYMsg(self, @selector(expanded));
    if (!r36) goto label_0x084ce8;
    r37 = DYMsg(self, @selector(collapsingRail));
    if ((r37 & 1)) goto label_0x084ce8;
    r38 = DYMsg(self, @selector(layoutRailPlatesBehind:), r3);

label_0x084ce8: ;
    goto label_0x084b00;

label_0x084cf0: ;

label_0x084af4: ;
label_0x084ba4: ;
label_0x084bb0: ;
label_0x084bfc: ;
label_0x084c08: ;
label_0x084c20: ;
label_0x084c24: ;
label_0x084c28: ;
label_0x084c64: ;
label_0x084cb8: ;
    return;
}

// [0x084cf4..0x084f50]
- (void)installHandleInView:(id)installHandleInView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal v30;
    r1 = DYMsg(self, @selector(handle));
    if (r1) goto label_0x084efc;
    r2 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r3 = DYMsg(r2, @selector(setAccessibilityLabel:), @"展开视频互动");
    r4 = DYMsg(r2, @selector(addTarget:action:forControlEvents:), self, @selector(expandRail), 64);
    r5 = hook_or_fn_0x083734(r4, v30, self, @selector(expandRail));
    r6 = DYMsg(r5, @selector(setFrame:), CGRectMake(25, 9, 36, 34));
    r7 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, @selector(expandRail));
    r8 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"chevron.left", r7);
    r9 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r8);
    r10 = DYMsg(r9, @selector(setFrame:), CGRectMake(4, 10, 11, 14));
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r8, r7);
    r12 = DYMsg(r9, @selector(setTintColor:), r11);
    r13 = DYMsg(r9, @selector(setContentMode:), 4);
    r14 = DYMsg(r5, @selector(contentView));
    r15 = DYMsg(r14, @selector(addSubview:), r9);
    r16 = DYMsg(r2, @selector(addSubview:), r5);
    r17 = DYMsg(r9, @selector(image));
    r18 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r17);
    r19 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r20 = DYMsg(r18, @selector(setTintColor:), r19);
    r21 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r19, r7);
    r22 = DYMsg(r18, @selector(setBackgroundColor:), r21);
    r23 = DYMsg(r18, @selector(setContentMode:), 4);
    r24 = DYMsg(r18, @selector(layer));
    r25 = DYMsg(r24, @selector(setCornerRadius:), 9);
    r26 = DYMsg(r5, @selector(frame));
    r27 = DYMsg(r18, @selector(setFrame:), CGRectMake(9, 0.45, 11, 14));
    r28 = DYMsg(r2, @selector(addSubview:), r18);
    r29 = DYMsg(self, @selector(setHandle:), r2);

label_0x084efc: ;
    r30 = DYMsg(self, @selector(handle));
    r31 = DYMsg(r30, @selector(superview));
    if (r31 == installHandleInView) goto label_0x084f44;
    r32 = DYMsg(self, @selector(handle));
    r33 = DYMsg(installHandleInView, @selector(addSubview:), r32);

label_0x084f44: ;
    return;
}

// [0x084f50..0x0850dc]
- (id)railPlates {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(homeRailGlassPerItem));
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), 8);
    if (!(r2 & 1)) goto label_0x08501c;
    r4 = DYMsg(self, @selector(elementPlates));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x0850bc;

label_0x084fc0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x084fd0;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = DYMsg(self, @selector(elementPlates));
    r8 = DYMsg(r7, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    if (!r8) goto label_0x085000;
    r9 = DYMsg(r3, @selector(addObject:), r8);
    if ((0 + 1) < r5) goto label_0x084fc4;
    r10 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x084fc0;
    goto label_0x0850bc;

label_0x08501c: ;
    r11 = DYMsg(self, @selector(actionPlate));
    if (!r11) goto label_0x085050;
    r12 = DYMsg(self, @selector(actionPlate));
    r13 = DYMsg(r3, @selector(addObject:), r12);

label_0x085050: ;
    r14 = DYMsg(self, @selector(elementPlates));
    r15 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"__tkks_avatar__");
    if (!r15) goto label_0x085084;
    r16 = DYMsg(r3, @selector(addObject:), r15);

label_0x085084: ;
    r17 = DYMsg(self, @selector(elementPlates));
    r18 = DYMsg(r17, @selector(objectForKeyedSubscript:), @"__tkks_music__");
    if (!r18) goto label_0x0850b8;
    r19 = DYMsg(r3, @selector(addObject:), r18);
    if (stack_chk_guard != v8) goto label_0x0850d8;
    return r3;

label_0x0850d8: ;

label_0x084fc4: ;
label_0x084fd0: ;
label_0x085000: ;
label_0x0850b8: ;
label_0x0850bc: ;
    return (id)DYVal();
}

// [0x0850dc..0x085198]
- (void)hideRailPlates {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(actionPlate));
    r2 = DYMsg(r1, @selector(setHidden:), 1);
    r3 = DYMsg(self, @selector(elementPlates));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x085178;

label_0x085124: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x085134;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg(self, @selector(elementPlates));
    r7 = DYMsg(r6, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r8 = DYMsg(r7, @selector(setHidden:), 1);
    if ((0 + 1) < r4) goto label_0x085128;
    r9 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x085124;
    r10 = DYMsg(self, @selector(setRailPlatesHidden:), 1);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x085194;
    return;

label_0x085194: ;

label_0x085128: ;
label_0x085134: ;
label_0x085178: ;
    return;
}

// [0x085198..0x0851d4]
- (void)stopVisibilityTracking {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(visibilityLink));
    r2 = DYMsg(r1, @selector(invalidate));
    r3 = DYMsg(self, @selector(setVisibilityLink:), 0);
    DYMsg(self, @selector(setVisibilityView:), 0);
    return;
}

// [0x0851d4..0x0852a0]
- (void)startVisibilityTracking:(id)startVisibilityTracking {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!startVisibilityTracking) goto label_0x085290;
    r1 = DYMsg(self, @selector(visibilityLink));
    if (!r1) goto label_0x085220;
    r2 = DYMsg(self, @selector(visibilityView));
    if (r2 == startVisibilityTracking) goto label_0x085294;
    r3 = DYMsg(self, @selector(stopVisibilityTracking));
    r4 = DYMsg(self, @selector(setVisibilityView:), startVisibilityTracking);
    r5 = DYMsg(objc_getClass("CADisplayLink"), @selector(displayLinkWithTarget:selector:), self, @selector(tickRailVisibility));
    r6 = DYMsg(r5, @selector(setPreferredFramesPerSecond:), 15);
    r7 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r8 = DYMsg(r5, @selector(addToRunLoop:forMode:), r7, DYVal(NSRunLoopCommonModes));
    r9 = DYMsg(self, @selector(setVisibilityLink:), r5);
    goto label_0x085294;
    r10 = DYMsg(self, @selector(stopVisibilityTracking));

label_0x085294: ;
    return;

label_0x085220: ;
label_0x085290: ;
    return;
}

// [0x0852a0..0x085384]
- (void)refreshRailIcons {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(visibilityView));
    if (!r1) goto label_0x085378;
    r2 = DYMsg(self, @selector(controller));
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"context"]);
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r3, @[@"model"]);
    if (!r4) goto label_0x08532c;
    goto label_0x085364;

label_0x08532c: ;
    r5 = DYMsg(self, @selector(controller));
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r5, @[@"model"]);
    if (!r6) goto label_0x085374;
    r7 = DYMsg(self, @selector(styleRailIcons:model:), r1, r6);

label_0x085378: ;
    return;

label_0x085364: ;
label_0x085374: ;
    return;
}

// [0x085384..0x085848]
- (void)tickRailVisibility {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal local_0x10, local_0x50, local_0x80, local_0xb0;
    DYVal stack_chk_guard, v0, v2, v8;
    double d0 = 0.0, d10 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(visibilityView));
    if (!r1) goto label_0x08541c;
    r2 = DYMsg(r1, @selector(window));
    if (!r2) goto label_0x085424;
    r3 = DYMsg(self, @selector(collapsingRail));
    if ((r3 & 1)) goto label_0x085428;
    r4 = DYMsg(self, @selector(controller));
    r5 = hook_or_fn_0x08bc84(r1, r4);
    if (!r5) goto label_0x08544c;
    r6 = DYMsg(self, @selector(hideRailPlates));
    r7 = DYMsg(self, @selector(handle));
    r8 = DYMsg(r7, @selector(setHidden:), 1);
    goto label_0x085428;

label_0x08541c: ;
    r9 = DYMsg(r7, @selector(hideRailPlates));
    r10 = DYMsg(r7, @selector(stopVisibilityTracking));
    if (stack_chk_guard != v8) goto label_0x085844;
    return;

label_0x08544c: ;
    r11 = DYMsg(v0, @selector(platesSuppressed));
    if (!r11) goto label_0x085460;
    r12 = DYMsg(r7, @selector(hideRailPlates));
    goto label_0x085428;
    r13 = hook_or_fn_0x08c67c(r1);
    r14 = DYMsg(r1, @selector(isHidden));
    if (!r14) goto label_0x0854ac;
    r15 = DYMsg(r7, @selector(hiddenSince));
    r16 = DYCallSDK(CFAbsoluteTimeGetCurrent, r15);
    if (d10 <= 0.0) goto label_0x0854b4;
    r17 = DYMsg(r7, @selector(hiddenSince));
    if ((d9 - d0) <= 0.35) goto label_0x0854bc;
    goto label_0x0854bc;
    goto label_0x0854b8;

label_0x0854b4: ;

label_0x0854b8: ;
    r18 = DYMsg(v0, @selector(setHiddenSince:), v2);
    r19 = DYMsg(r1, @selector(isHidden));
    if (!(r19 & 1)) goto label_0x0854d0;
    goto label_0x0854e8;
    r20 = DYMsg(r1, @selector(alpha));

label_0x0854e8: ;
    if (((d0 > 0.02) & 1)) goto label_0x085508;
    if (d8 > 0.02) goto label_0x085508;
    r21 = DYMsg(r7, @selector(setRailShowStreak:), 0);
    goto label_0x085548;

label_0x085508: ;
    r22 = DYMsg(r7, @selector(railShowStreak));
    r23 = DYMsg(r7, @selector(setRailShowStreak:), (r22 + 1));
    r24 = DYMsg(r7, @selector(railPlatesHidden));
    if (!r24) goto label_0x085544;
    r25 = DYMsg(r7, @selector(plateHiddenSince));
    if (d0 <= 0.0) goto label_0x085544;
    r26 = DYMsg(r7, @selector(railShowStreak));
    goto label_0x085548;

label_0x085544: ;

label_0x085548: ;
    r27 = hook_or_fn_0x44d098();
    r28 = hook_or_fn_0x4509b4(r27);
    r29 = DYMsg(r1, @selector(transform));
    r30 = DYMsg(r7, @selector(lastRightTransform));
    r31 = DYCallSDK(CGAffineTransformEqualToTransform, &local_0x80, &local_0x50);
    if (!r31) goto label_0x0855e8;
    r32 = DYMsg(r1, @selector(frame));
    r33 = DYCallSDK(CGRectGetMidX, r32, &local_0x50);
    r34 = DYMsg(r7, @selector(lastRightFrame));
    r35 = DYCallSDK(CGRectGetMidX, r34, &local_0x50);
    if ((d8 * d9) > 0.5) goto label_0x0855e8;
    r36 = DYMsg(r1, @selector(frame));
    r37 = DYCallSDK(CGRectGetMidY, r36, &local_0x50);
    r38 = DYMsg(r7, @selector(lastRightFrame));
    r39 = DYCallSDK(CGRectGetMidY, r38, &local_0x50);
    if ((d8 * d9) > 0.5) goto label_0x0855e8;
    r40 = DYMsg(r1, @selector(frame));
    r41 = DYCallSDK(CGRectGetWidth, r40, &local_0x50);
    r42 = DYMsg(r7, @selector(lastRightFrame));
    r43 = DYCallSDK(CGRectGetWidth, r42, &local_0x50);
    if ((d8 * d9) <= 0.5) goto label_0x085824;

label_0x0855e8: ;
    r44 = DYMsg(r7, @selector(plateHiddenSince));
    if (!1) goto label_0x085640;
    if (!((d0 > 0.0) & 1)) goto label_0x085650;
    r45 = DYMsg(r7, @selector(setPlateHiddenSince:), v2);
    r46 = DYMsg(r7, @selector(bootstrapDeadline));
    r47 = DYCallSDK(CFAbsoluteTimeGetCurrent, r46);
    r48 = DYMsg(r7, @selector(setBootstrapDeadline:), v2);
    r49 = DYMsg(r7, @selector(layoutRailPlatesBehind:), r1);
    goto label_0x085650;

label_0x085640: ;
    if (d9 hi (0.0 + 0.6)) goto label_0x085650;
    r50 = DYCallSDK(CFAbsoluteTimeGetCurrent);
    r51 = DYMsg(r7, @selector(setPlateHiddenSince:), v2);
    r52 = DYMsg(r7, @selector(railPlates));
    r53 = DYMsg(r52, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xb0, 16);
    if (!r53) goto label_0x0856e8;

label_0x085684: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x085694;
    r54 = DYCallSDK(objc_enumerationMutation, r52);

label_0x085694: ;
    r55 = DYMsg(v8[0], @selector(isHidden));
    if (1 != r55) goto label_0x0856b0;
    r56 = DYMsg(v8[0], @selector(setHidden:), r5);
    r57 = DYMsg(v8[0], @selector(alpha));
    if (d0 <= d9) goto label_0x0856c8;
    r58 = DYMsg(v8[0], @selector(setAlpha:), d0);
    if ((0 + 1) < r53) goto label_0x085688;
    r59 = DYMsg(r52, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xb0, 16);
    if (r59) goto label_0x085684;
    goto label_0x0856ec;

label_0x0856e8: ;
    r60 = DYMsg(r7, @selector(setRailPlatesHidden:), r5);
    if (!(d0 > 0.02)) goto label_0x08571c;
    r61 = DYMsg(r7, @selector(styleTickCounter));
    r62 = DYMsg(r7, @selector(setStyleTickCounter:), (r61 + 1));
    if (!(r61 & 1)) goto label_0x08571c;
    r63 = DYMsg(r7, @selector(refreshRailIcons));

label_0x08571c: ;
    r64 = DYMsg(r7, @selector(bootstrapDeadline));
    if (d0 <= 0.0) goto label_0x085744;
    r65 = DYCallSDK(CFAbsoluteTimeGetCurrent, r64);
    r66 = DYMsg(r7, @selector(bootstrapDeadline));
    goto label_0x085748;

label_0x085744: ;

label_0x085748: ;
    if ((v8 & 1)) goto label_0x085784;
    r67 = DYMsg(r7, @selector(healTickCounter));
    r68 = DYMsg(r7, @selector(setHealTickCounter:), (r67 + 1));
    if (15) goto label_0x085784;
    r69 = DYMsg(r7, @selector(layoutRailPlatesBehind:), r1);
    r70 = DYMsg(r7, @selector(plateHiddenSince));
    if (d0 <= 0.0) goto label_0x0857b4;
    r71 = DYCallSDK(CFAbsoluteTimeGetCurrent, r70, r1);
    r72 = DYMsg(r7, @selector(plateHiddenSince));
    goto label_0x0857b8;

label_0x0857b4: ;

label_0x0857b8: ;
    r73 = DYMsg(r7, @selector(visibilityLink));
    r74 = DYMsg(r73, @selector(preferredFramesPerSecond));
    if (r74 == ((d8 != 0.98) ? 30 : ((1 != 0) ? DYVal(15 ) : DYVal(v8)))) goto label_0x085428;
    r75 = DYMsg(r7, @selector(visibilityLink));
    r76 = DYMsg(r75, @selector(setPreferredFramesPerSecond:), ((d8 != 0.98) ? 30 : ((1 != 0) ? DYVal(15 ) : DYVal(v8))));
    goto label_0x085414;
    r77 = DYMsg(r1, @selector(frame));
    r78 = DYCallSDK(CGRectGetHeight, r77, ((d8 != 0.98) ? 30 : ((1 != 0) ? DYVal(15 ) : DYVal(v8))));
    r79 = DYMsg(r75, @selector(lastRightFrame));
    r80 = DYCallSDK(CGRectGetHeight, r79, ((d8 != 0.98) ? 30 : ((1 != 0) ? DYVal(15 ) : DYVal(v8))));
    goto label_0x0855ec;

label_0x085844: ;

label_0x085414: ;
label_0x085424: ;
label_0x085428: ;
label_0x085460: ;
label_0x0854ac: ;
label_0x0854bc: ;
label_0x0854d0: ;
label_0x0855ec: ;
label_0x085650: ;
label_0x085688: ;
label_0x0856b0: ;
label_0x0856c8: ;
label_0x0856ec: ;
label_0x085784: ;
label_0x085824: ;
    return;
}

// [0x085848..0x086988]
- (void)layoutPerItemPlatesBehind:(id)layoutPerItemPlatesBehind host:(id)host container:(id)container {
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
    DYVal r209;
    DYVal local_0x100, local_0x130, local_0x160, local_0x1a0, local_0x1e0, local_0x220, local_0x260, local_0x2a0, local_0x2e8, local_0x368, local_0x3e8, local_0x468;
    DYVal local_0x4e8, local_0x568, local_0xb8, local_0xf0, local_0xf8;
    DYVal stack_chk_guard, v3, v30, v8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(self, @selector(bootstrapDeadline));
    if (layoutPerItemPlatesBehind != 0.0) goto label_0x08588c;
    r2 = DYCallSDK(CFAbsoluteTimeGetCurrent, r1, v30, layoutPerItemPlatesBehind, host);
    r3 = DYMsg(self, @selector(setBootstrapDeadline:), layoutPerItemPlatesBehind);

label_0x08588c: ;
    r4 = DYMsg(self, @selector(elementPlates));
    if (r4) goto label_0x0858c4;
    r5 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r6 = DYMsg(self, @selector(setElementPlates:), r5);

label_0x0858c4: ;
    r7 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r8 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r9 = DYMsg(host, @selector(window));
    if (!r9) goto label_0x08591c;
    r10 = DYMsg(r9, @selector(bounds));
    r11 = DYMsg(host, @selector(convertRect:fromView:), r9, v3);
    goto label_0x085920;
    r12 = DYMsg(host, @selector(bounds));

label_0x085920: ;
    r13 = hook_or_fn_0x44d068();
    r14 = hook_or_fn_0x44d098(r13);
    if (!r9) goto label_0x08595c;
    r15 = DYMsg(r9, @selector(bounds));
    r16 = DYCallSDK(CGRectGetHeight, r15);
    goto label_0x085964;

label_0x08595c: ;

label_0x085964: ;
    r17 = DYMsg(@[@"AWEPlayInteractionAvatarElement", @"AWEPlayInteractionUserAvatarElement", @"AWEPlayInteractionHeaderElement", @"AWEPlayInteractionLikeElement", @"AWEPlayInteractionFavoriteElement", @"AWEPlayInteractionCommentElement", @"AWEPlayInteractionStandardCommentElement", @"AWEPlayInteractionShareElement", @"AWEPlayInteractionNewShareAndMsgNoticeElement"], @selector(countByEnumeratingWithState:objects:count:), &local_0x2a0, &local_0x568, 16);
    if (!r17) goto label_0x08600c;

label_0x0859f0: ;

label_0x0859f4: ;
    if ((*DYVal(v8)) == ((*DYVal(0x4044000000000000)))) goto label_0x085a0c;
    r18 = DYCallSDK(objc_enumerationMutation, @[@"AWEPlayInteractionAvatarElement", @"AWEPlayInteractionUserAvatarElement", @"AWEPlayInteractionHeaderElement", @"AWEPlayInteractionLikeElement", @"AWEPlayInteractionFavoriteElement", @"AWEPlayInteractionCommentElement", @"AWEPlayInteractionStandardCommentElement", @"AWEPlayInteractionShareElement", @"AWEPlayInteractionNewShareAndMsgNoticeElement"]);

label_0x085a0c: ;
    r19 = DYMsg(v8[0], @selector(containsString:), @"Avatar");
    if ((r19 & 1)) goto label_0x085fe4;
    r20 = DYMsg(v8[0], @selector(containsString:), @"Header");
    if ((r20 & 1)) goto label_0x085fe4;
    r21 = hook_or_fn_0x08c350(container, v8[0], layoutPerItemPlatesBehind);
    r22 = DYCallSDK(CGRectIsNull, r21, v8[0], layoutPerItemPlatesBehind);
    if ((r22 & 1)) goto label_0x085a88;
    r23 = DYCallSDK(CGRectIsEmpty, r22, v8[0], layoutPerItemPlatesBehind);
    if ((r23 & 1)) goto label_0x085a88;
    r24 = DYCallSDK(CGRectGetWidth, r23, v8[0], layoutPerItemPlatesBehind);
    if (d0 <= 0.5) goto label_0x085a88;
    r25 = DYCallSDK(CGRectGetHeight, r24, v8[0], layoutPerItemPlatesBehind);
    if (d0 > 0.5) goto label_0x085b20;
    r26 = hook_or_fn_0x08c908(layoutPerItemPlatesBehind, v8[0], 6);
    if (!r26) goto label_0x085af8;
    r27 = DYMsg(r26, @selector(bounds));
    r28 = DYCallSDK(CGRectIsEmpty, r27, v8[0], 6);
    if ((r28 & 1)) goto label_0x085af8;
    r29 = DYMsg(layoutPerItemPlatesBehind, @selector(superview));
    r30 = DYMsg(r26, @selector(bounds));
    r31 = DYMsg(r26, @selector(convertRect:toView:), ((r29 == 0) ? DYVal(layoutPerItemPlatesBehind ) : DYVal(r29)), v3);
    r32 = DYCallSDK(CGRectIsNull, layoutPerItemPlatesBehind, v8[0], ((r29 == 0) ? DYVal(layoutPerItemPlatesBehind ) : DYVal(r29)));
    if ((r32 & 1)) goto label_0x085fe4;
    r33 = DYCallSDK(CGRectIsEmpty, r32, v8[0], ((r29 == 0) ? DYVal(layoutPerItemPlatesBehind ) : DYVal(r29)));
    if ((r33 & 1)) goto label_0x085fe4;
    r34 = DYCallSDK(CGRectGetMidY, r33, v8[0], ((r29 == 0) ? DYVal(layoutPerItemPlatesBehind ) : DYVal(r29)));
    r35 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x260, &local_0x4e8, 16);
    if (!r35) goto label_0x085be0;

label_0x085b60: ;

label_0x085b64: ;
    if ((*DYVal(v8)) == (*&local_0x130)) goto label_0x085b74;
    r36 = DYCallSDK(objc_enumerationMutation, r7);

label_0x085b74: ;
    r37 = hook_or_fn_0x08c350(container, v8[0], layoutPerItemPlatesBehind);
    r38 = DYCallSDK(CGRectIsNull, r37, v8[0], layoutPerItemPlatesBehind);
    if ((r38 & 1)) goto label_0x085bc4;
    r39 = DYCallSDK(CGRectGetMidY, r38, v8[0], layoutPerItemPlatesBehind);
    if (d0 <= 4) goto label_0x085bc4;
    r40 = DYCallSDK(CGRectGetMidX, r39, v8[0], layoutPerItemPlatesBehind);
    r41 = DYCallSDK(CGRectGetMidX, r40, v8[0], layoutPerItemPlatesBehind);
    if (d0 > 4) goto label_0x085c8c;
    if ((0 + 1) < r35) goto label_0x085b64;
    r42 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x260, &local_0x4e8, 16);
    if (r42) goto label_0x085b60;
    r43 = hook_or_fn_0x08c3c8(container, v8[0], layoutPerItemPlatesBehind, &local_0x4e8);
    r44 = DYCallSDK(CGRectIsNull, r43, v8[0], layoutPerItemPlatesBehind, &local_0x4e8);
    if ((r44 & 1)) goto label_0x085c08;
    r45 = DYCallSDK(CGRectGetWidth, r44, v8[0], layoutPerItemPlatesBehind, &local_0x4e8);
    if (d0 > 4) goto label_0x085cb0;
    r46 = hook_or_fn_0x08beac(container, v8[0], layoutPerItemPlatesBehind, &local_0x4e8);
    r47 = hook_or_fn_0x08bf08(r46, layoutPerItemPlatesBehind, layoutPerItemPlatesBehind, &local_0x4e8);
    r48 = hook_or_fn_0x08c480(r47, @"AWEFeedVideoButtonContainerView", 2, &local_0x4e8);
    if (!r48) goto label_0x085c60;
    r49 = DYMsg(r48, @selector(bounds));
    r50 = DYCallSDK(CGRectIsEmpty, r49, @"AWEFeedVideoButtonContainerView", 2, &local_0x4e8);
    if (!(r50 & 1)) goto label_0x085c94;
    r51 = DYCallSDK(CGRectGetMidX, r50, @"AWEFeedVideoButtonContainerView", 2, &local_0x4e8);
    r52 = DYCallSDK(CGRectGetMinY, r51, @"AWEFeedVideoButtonContainerView", 2, &local_0x4e8);
    goto label_0x085ca8;

label_0x085c8c: ;
    goto label_0x085fe0;
    r53 = DYMsg(r48, @selector(bounds));
    r54 = DYMsg(r48, @selector(convertRect:toView:), host, v3);

label_0x085cb0: ;
    r55 = DYCallSDK(CGRectGetMidX);
    r56 = DYCallSDK(CGRectGetMidY, r55);
    if (((r9 == 0) & 1)) goto label_0x085cf8;
    r57 = DYMsg(host, @selector(convertPoint:toView:), r9, v3);
    if (d1 > -30) goto label_0x085fe4;
    r58 = DYCallSDK(CGRectGetMinX, r57, r9);
    r59 = DYCallSDK(CGRectGetMaxX, r58, r9);
    r60 = DYCallSDK(CGRectGetMinY, r59, r9);
    r61 = DYCallSDK(CGRectGetMaxY, r60, r9);
    r62 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x220, &local_0x468, 16);
    if (!r62) goto label_0x085df0;

label_0x085d9c: ;

label_0x085da0: ;
    if ((*DYVal(v8)) == (*&local_0x130)) goto label_0x085db0;
    r63 = DYCallSDK(objc_enumerationMutation, r8);

label_0x085db0: ;
    r64 = DYMsg(v8[0], @selector(CGPointValue));
    if (d0 > 12) goto label_0x085fdc;
    if ((0 + 1) < r62) goto label_0x085da0;
    r65 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x220, &local_0x468, 16);
    if (r65) goto label_0x085d9c;
    r66 = DYMsg(r7, @selector(addObject:), v8[0]);
    r67 = DYMsg(objc_getClass("NSValue"), @selector(valueWithCGPoint:), v8[0]);
    r68 = DYMsg(r8, @selector(addObject:), r67);
    r69 = DYMsg(self, @selector(elementPlates));
    r70 = DYMsg(r69, @selector(objectForKeyedSubscript:), v8[0]);
    if (r70) goto label_0x085e7c;
    r71 = hook_or_fn_0x083734(r69, v8[0], &local_0x468);
    r72 = DYMsg(r71, @selector(setUserInteractionEnabled:), 0);
    r73 = DYMsg(self, @selector(elementPlates));
    r74 = DYMsg(r73, @selector(setObject:forKeyedSubscript:), r71, v8[0]);

label_0x085e7c: ;
    r75 = DYMsg(r71, @selector(layer));
    r76 = DYMsg(r75, @selector(cornerRadius));
    if (!(d0 > 0.5)) goto label_0x085ec8;
    r77 = DYMsg(r71, @selector(layer));
    r78 = DYMsg(r77, @selector(setCornerRadius:), d0);

label_0x085ec8: ;
    r79 = DYMsg(r71, @selector(superview));
    if (((r79 == host) & 1)) goto label_0x085ef4;
    r80 = DYMsg(host, @selector(insertSubview:belowSubview:), r71, layoutPerItemPlatesBehind);
    r81 = DYMsg(r71, @selector(frame));
    r82 = DYCallSDK(CGRectEqualToRect, r81, r71, layoutPerItemPlatesBehind);
    if ((r82 & 1)) goto label_0x085f24;
    r83 = DYMsg(r71, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r84 = DYMsg(r71, @selector(setHidden:), 0);
    r85 = hook_or_fn_0x4509b4(r84, 0, layoutPerItemPlatesBehind);
    r86 = hook_or_fn_0x08c67c(layoutPerItemPlatesBehind, 0, layoutPerItemPlatesBehind);
    r87 = DYMsg(r71, @selector(setAlpha:), d0);
    r88 = DYMsg(objc_getClass("TKKSGlassCardView"), @selector(class));
    r89 = DYCallSDK(objc_opt_isKindOfClass, r71, r88, 0, layoutPerItemPlatesBehind);
    if (!(r89 & 1)) goto label_0x085fe0;
    r90 = DYMsg(r71, @selector(readabilityFillColor));
    if (!(r90 == 0)) goto label_0x085fd0;
    r91 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, layoutPerItemPlatesBehind);
    r92 = DYMsg(r71, @selector(setReadabilityFillColor:), r91);
    r93 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r91, layoutPerItemPlatesBehind);
    r94 = DYMsg(r71, @selector(setReadabilityBorderColor:), r93);
    r95 = DYMsg(r71, @selector(refreshGlassAppearance));
    goto label_0x085fe0;

label_0x085fdc: ;
    if ((0 + 1) < r17) goto label_0x0859f4;
    r96 = DYMsg(@[@"AWEPlayInteractionAvatarElement", @"AWEPlayInteractionUserAvatarElement", @"AWEPlayInteractionHeaderElement", @"AWEPlayInteractionLikeElement", @"AWEPlayInteractionFavoriteElement", @"AWEPlayInteractionCommentElement", @"AWEPlayInteractionStandardCommentElement", @"AWEPlayInteractionShareElement", @"AWEPlayInteractionNewShareAndMsgNoticeElement"], @selector(countByEnumeratingWithState:objects:count:), &local_0x2a0, &local_0x568, 16);
    if (r96) goto label_0x0859f0;
    goto label_0x086010;

label_0x08600c: ;

label_0x086010: ;
    r97 = DYMsg(@[@{@"cls": @"AWEPlayInteractionUserProfilePictureView", @"key": @"__tkks_avatar__", @"kind": @"avatar"}, @{@"cls": @"AWEMusicCoverButton", @"key": @"__tkks_music__", @"kind": @"music"}, @{@"cls": @"DIInsRepostRowView", @"key": @"__tkks_ins_repost__", @"kind": @"row"}, @{@"cls": @"DIInsMoreRowView", @"key": @"__tkks_ins_more__", @"kind": @"row"}], @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, &local_0x3e8, 16);
    if (!r97) goto label_0x086688;

label_0x086088: ;

label_0x08608c: ;
    if ((*DYVal(v8)) == (*DYVal(r97))) goto label_0x0860a4;
    r98 = DYCallSDK(objc_enumerationMutation, @[@{@"cls": @"AWEPlayInteractionUserProfilePictureView", @"key": @"__tkks_avatar__", @"kind": @"avatar"}, @{@"cls": @"AWEMusicCoverButton", @"key": @"__tkks_music__", @"kind": @"music"}, @{@"cls": @"DIInsRepostRowView", @"key": @"__tkks_ins_repost__", @"kind": @"row"}, @{@"cls": @"DIInsMoreRowView", @"key": @"__tkks_ins_more__", @"kind": @"row"}]);

label_0x0860a4: ;
    r99 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"key");
    r100 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"cls");
    r101 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"kind");
    r102 = hook_or_fn_0x08c480(layoutPerItemPlatesBehind, r100, 4);
    if (!r102) goto label_0x086648;
    r103 = hook_or_fn_0x083ee8(r102, layoutPerItemPlatesBehind, 4);
    if (!r103) goto label_0x086648;
    r104 = hook_or_fn_0x02d268(r102, layoutPerItemPlatesBehind, 4);
    if (d0 <= d11) goto label_0x086648;
    r105 = DYMsg(r102, @selector(superview));
    if (!r105) goto label_0x08618c;

label_0x086148: ;
    if (r105 == layoutPerItemPlatesBehind) goto label_0x08618c;
    r106 = DYMsg(r105, @selector(isHidden));
    if ((r106 & 1)) goto label_0x086644;
    r107 = DYMsg(r105, @selector(alpha));
    if (d0 <= d11) goto label_0x086644;
    r108 = hook_or_fn_0x02d268(r105);
    if (d0 <= d11) goto label_0x086644;
    r109 = DYMsg(r105, @selector(superview));
    if (r109) goto label_0x086148;
    r110 = DYMsg(r101, @selector(isEqualToString:), @"avatar");
    if (!r110) goto label_0x086224;
    r111 = hook_or_fn_0x08c480(r102, @"AWEButton", 2);
    r112 = DYMsg(((r111 == 0) ? DYVal(r102 ) : DYVal(r111)), @selector(bounds));
    r113 = DYCallSDK(CGRectIsEmpty, r112, @"AWEButton", 2);
    if ((r113 & 1)) goto label_0x0861ec;
    r114 = DYMsg(((r111 == 0) ? DYVal(r102 ) : DYVal(r111)), @selector(bounds));
    r115 = DYMsg(((r111 == 0) ? DYVal(r102 ) : DYVal(r111)), @selector(convertRect:toView:), host, v3);
    r116 = DYCallSDK(CGRectGetWidth, r115, @"AWEButton", host);
    r117 = DYCallSDK(CGRectGetHeight, r116, @"AWEButton", host);
    goto label_0x0862e4;

label_0x086224: ;
    r118 = DYMsg(r101, @selector(isEqualToString:), @"music");
    if (!r118) goto label_0x08628c;
    r119 = DYMsg(r102, @selector(bounds));
    r120 = DYCallSDK(CGRectIsEmpty, r119, @"music");
    if ((r120 & 1)) goto label_0x08625c;
    r121 = DYMsg(r102, @selector(bounds));
    r122 = DYMsg(r102, @selector(convertRect:toView:), host, v3);
    r123 = DYCallSDK(CGRectGetWidth, r122, host);
    r124 = DYCallSDK(CGRectGetHeight, r123, host);
    goto label_0x0862e4;
    r125 = hook_or_fn_0x08c0e4(r102, 3, host);
    if (!r125) goto label_0x0862b4;
    r126 = DYMsg(r125, @selector(bounds));
    r127 = DYCallSDK(CGRectIsEmpty, r126, 3, host);
    if (!r127) goto label_0x0862c8;
    r128 = DYMsg(r102, @selector(bounds));
    r129 = DYCallSDK(CGRectIsEmpty, r128, 3, host);
    if ((r129 & 1)) goto label_0x0862dc;
    r130 = DYMsg(r102, @selector(bounds));
    r131 = DYMsg(r102, @selector(convertRect:toView:), host, v3);
    r132 = DYCallSDK(CGRectIsNull, r125, 3, host);
    if ((r132 & 1)) goto label_0x086648;
    r133 = DYCallSDK(CGRectIsEmpty, r132, 3, host);
    if ((r133 & 1)) goto label_0x086648;
    r134 = DYCallSDK(CGRectGetWidth, r133, 3, host);
    if ((d0 + 3) > 8) goto label_0x086648;
    r135 = DYCallSDK(CGRectGetMidX, r134, 3, host);
    r136 = DYCallSDK(CGRectGetMidY, r135, 3, host);
    if (((r9 == 0) & 1)) goto label_0x086354;
    r137 = DYMsg(host, @selector(convertPoint:toView:), r9, v3);
    if (8 > -30) goto label_0x086648;
    r138 = DYCallSDK(CGRectGetMinX, r137, 3, r9);
    r139 = DYCallSDK(CGRectGetMaxX, r138, 3, r9);
    r140 = DYCallSDK(CGRectGetMinY, r139, 3, r9);
    r141 = DYCallSDK(CGRectGetMaxY, r140, 3, r9);
    r142 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x368, 16);
    if (!r142) goto label_0x086448;

label_0x0863f8: ;

label_0x0863fc: ;
    if ((*DYVal(v8)) == (*&local_0x130)) goto label_0x08640c;
    r143 = DYCallSDK(objc_enumerationMutation, r8);

label_0x08640c: ;
    r144 = DYMsg(v8[0], @selector(CGPointValue));
    if (d0 > d10) goto label_0x086640;
    if ((0 + 1) < r142) goto label_0x0863fc;
    r145 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x368, 16);
    if (r145) goto label_0x0863f8;
    r146 = DYMsg(r7, @selector(addObject:), r99);
    r147 = DYMsg(objc_getClass("NSValue"), @selector(valueWithCGPoint:), r99);
    r148 = DYMsg(r8, @selector(addObject:), r147);
    r149 = DYMsg(self, @selector(elementPlates));
    r150 = DYMsg(r149, @selector(objectForKeyedSubscript:), r99);
    if (r150) goto label_0x0864e0;
    r151 = hook_or_fn_0x083734(r149, r99, &local_0x368);
    r152 = DYMsg(r151, @selector(setUserInteractionEnabled:), 0);
    r153 = DYMsg(self, @selector(elementPlates));
    r154 = DYMsg(r153, @selector(setObject:forKeyedSubscript:), r151, r99);

label_0x0864e0: ;
    r155 = DYMsg(r151, @selector(layer));
    r156 = DYMsg(r155, @selector(cornerRadius));
    if (!(d0 > 0.5)) goto label_0x08652c;
    r157 = DYMsg(r151, @selector(layer));
    r158 = DYMsg(r157, @selector(setCornerRadius:), d0);

label_0x08652c: ;
    r159 = DYMsg(r151, @selector(superview));
    if (((r159 == host) & 1)) goto label_0x086558;
    r160 = DYMsg(host, @selector(insertSubview:belowSubview:), r151, layoutPerItemPlatesBehind);
    r161 = DYMsg(r151, @selector(frame));
    r162 = DYCallSDK(CGRectEqualToRect, r161, r151, layoutPerItemPlatesBehind);
    if ((r162 & 1)) goto label_0x086584;
    r163 = DYMsg(r151, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x086584: ;
    r164 = DYMsg(r151, @selector(setHidden:), 0);
    r165 = hook_or_fn_0x4509b4(r164, 0);
    r166 = hook_or_fn_0x08c67c(layoutPerItemPlatesBehind, 0);
    r167 = DYMsg(r151, @selector(setAlpha:), d0);
    r168 = DYMsg(objc_getClass("TKKSGlassCardView"), @selector(class));
    r169 = DYCallSDK(objc_opt_isKindOfClass, r151, r168, 0);
    if (!(r169 & 1)) goto label_0x086644;
    r170 = DYMsg(r151, @selector(readabilityFillColor));
    if (!(r170 == 0)) goto label_0x086634;
    r171 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, v3);
    r172 = DYMsg(r151, @selector(setReadabilityFillColor:), r171);
    r173 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r171, v3);
    r174 = DYMsg(r151, @selector(setReadabilityBorderColor:), r173);
    r175 = DYMsg(r151, @selector(refreshGlassAppearance));
    goto label_0x086644;

label_0x086640: ;
    if ((0 + 1) < r97) goto label_0x08608c;
    r176 = DYMsg(@[@{@"cls": @"AWEPlayInteractionUserProfilePictureView", @"key": @"__tkks_avatar__", @"kind": @"avatar"}, @{@"cls": @"AWEMusicCoverButton", @"key": @"__tkks_music__", @"kind": @"music"}, @{@"cls": @"DIInsRepostRowView", @"key": @"__tkks_ins_repost__", @"kind": @"row"}, @{@"cls": @"DIInsMoreRowView", @"key": @"__tkks_ins_more__", @"kind": @"row"}], @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, &local_0x3e8, 16);
    if (r176) goto label_0x086088;

label_0x086688: ;
    r177 = DYMsg(self, @selector(elementPlates));
    r178 = DYMsg(r177, @selector(allKeys));
    r179 = DYMsg(r178, @selector(copy));
    r180 = DYMsg(r179, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x2e8, 16);
    if (!r180) goto label_0x08676c;

label_0x0866e0: ;

label_0x0866e4: ;
    if ((*DYVal(v8)) == (*&local_0x130)) goto label_0x0866f4;
    r181 = DYCallSDK(objc_enumerationMutation, r179);

label_0x0866f4: ;
    r182 = DYMsg(r7, @selector(containsObject:), v8[0]);
    if ((r182 & 1)) goto label_0x086750;
    r183 = DYMsg(self, @selector(elementPlates));
    r184 = DYMsg(r183, @selector(objectForKeyedSubscript:), v8[0]);
    r185 = DYMsg(r184, @selector(removeFromSuperview));
    r186 = DYMsg(self, @selector(elementPlates));
    r187 = DYMsg(r186, @selector(removeObjectForKey:), v8[0]);
    if ((0 + 1) < r180) goto label_0x0866e4;
    r188 = DYMsg(r179, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x2e8, 16);
    if (r188) goto label_0x0866e0;
    r189 = DYMsg(r7, @selector(count));
    if (!r189) goto label_0x0867e8;
    r190 = DYMsg(self, @selector(setRailPlatesHidden:), 0);
    r191 = DYMsg(self, @selector(setPlateHiddenSince:), 0);
    r192 = DYMsg(self, @selector(setRailShowStreak:), 2);
    if (!layoutPerItemPlatesBehind) goto label_0x0867b0;
    r193 = DYMsg(layoutPerItemPlatesBehind, @selector(transform));
    goto label_0x0867c0;

label_0x0867b0: ;

label_0x0867c0: ;
    r194 = DYMsg(self, @selector(setLastRightTransform:), &local_0x100);
    r195 = DYMsg(layoutPerItemPlatesBehind, @selector(frame));
    r196 = DYMsg(self, @selector(setLastRightFrame:), &local_0x100);
    r197 = DYMsg(r7, @selector(count));
    if (((r197 == 0) & 1)) goto label_0x086818;
    r198 = DYMsg(self, @selector(setPerItemRetryCount:), 0);
    r199 = DYMsg(self, @selector(setBootstrapRetryCount:), 0);
    r200 = DYMsg(r7, @selector(count));
    if (!((r200 == 0) & 1)) goto label_0x08693c;
    r201 = DYMsg(self, @selector(perItemRelayoutPending));
    if ((r201 & 1)) goto label_0x08693c;
    r202 = DYMsg(self, @selector(perItemRetryCount));
    if (r202 > 15) goto label_0x08693c;
    r203 = DYMsg(self, @selector(setPerItemRelayoutPending:), 1);
    r204 = DYMsg(self, @selector(perItemRetryCount));
    r205 = DYMsg(self, @selector(setPerItemRetryCount:), (r204 + 1));
    *&local_0x100 = /* weak */ self;
    *&local_0xf8 = /* weak */ layoutPerItemPlatesBehind;
    *&local_0xf0 = /* weak */ host;
    r206 = DYMsg(self, @selector(perItemRetryCount));
    r207 = DYCallSDK(dispatch_time, 0, host, (r204 + 1));
    r208 = DYCallSDK(dispatch_after, r207, dispatch_main_q, &local_0xb8);
    if (stack_chk_guard != &hook_or_fn_0x08cac4) goto label_0x086968;
    return;

label_0x086968: ;
    goto label_0x086984;
    r209 = __Unwind_Resume(&local_0x100);

label_0x08591c: ;
label_0x085a88: ;
label_0x085af8: ;
label_0x085b20: ;
label_0x085bc4: ;
label_0x085be0: ;
label_0x085c08: ;
label_0x085c60: ;
label_0x085c94: ;
label_0x085ca8: ;
label_0x085cf8: ;
label_0x085df0: ;
label_0x085ef4: ;
label_0x085f24: ;
label_0x085fd0: ;
label_0x085fe0: ;
label_0x085fe4: ;
label_0x08618c: ;
label_0x0861ec: ;
label_0x08625c: ;
label_0x08628c: ;
label_0x0862b4: ;
label_0x0862c8: ;
label_0x0862dc: ;
label_0x0862e4: ;
label_0x086354: ;
label_0x086448: ;
label_0x086558: ;
label_0x086634: ;
label_0x086644: ;
label_0x086648: ;
label_0x086750: ;
label_0x08676c: ;
label_0x0867e8: ;
label_0x086818: ;
label_0x08693c: ;
label_0x086984: ;
    return;
}

// [0x086988..0x0870a0]
- (void)layoutAvatarAndMusicPlatesBehind:(id)layoutAvatarAndMusicPlatesBehind host:(id)host {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90;
    DYVal local_0x100, local_0x180, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v3, v8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d14 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!layoutAvatarAndMusicPlatesBehind) goto label_0x087080;
    if (!host) goto label_0x087080;
    r1 = DYMsg(self, @selector(elementPlates));
    if (r1) goto label_0x0869f0;
    r2 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r3 = DYMsg(self, @selector(setElementPlates:), r2);

label_0x0869f0: ;
    r4 = DYMsg(host, @selector(window));
    if (!r4) goto label_0x086a18;
    r5 = DYMsg(r4, @selector(bounds));
    r6 = DYMsg(host, @selector(convertRect:fromView:), r4, v3);
    goto label_0x086a1c;
    r7 = DYMsg(host, @selector(bounds));

label_0x086a1c: ;
    r8 = hook_or_fn_0x44d068();
    r9 = hook_or_fn_0x44d098(r8);
    if (!r4) goto label_0x086a50;
    r10 = DYMsg(r4, @selector(bounds));
    r11 = DYCallSDK(CGRectGetHeight, r10);
    goto label_0x086a58;

label_0x086a50: ;

label_0x086a58: ;
    r12 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r13 = DYMsg(@[@{@"cls": @"AWEPlayInteractionUserProfilePictureView", @"key": @"__tkks_avatar__", @"kind": @"avatar"}, @{@"cls": @"AWEMusicCoverButton", @"key": @"__tkks_music__", @"kind": @"music"}], @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x180, 16);
    if (!r13) goto label_0x086f98;

label_0x086acc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x086ae4;
    r14 = DYCallSDK(objc_enumerationMutation, @[@{@"cls": @"AWEPlayInteractionUserProfilePictureView", @"key": @"__tkks_avatar__", @"kind": @"avatar"}, @{@"cls": @"AWEMusicCoverButton", @"key": @"__tkks_music__", @"kind": @"music"}]);

label_0x086ae4: ;
    r15 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"key");
    r16 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"cls");
    r17 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"kind");
    r18 = hook_or_fn_0x08c480(layoutAvatarAndMusicPlatesBehind, r16, 4);
    if (!r18) goto label_0x086f64;
    r19 = hook_or_fn_0x083ee8(r18, layoutAvatarAndMusicPlatesBehind, 4);
    if (!r19) goto label_0x086f64;
    r20 = hook_or_fn_0x02d268(r18, layoutAvatarAndMusicPlatesBehind, 4);
    if (d0 <= d10) goto label_0x086f64;
    r21 = DYMsg(r18, @selector(superview));
    if (!r21) goto label_0x086bbc;

label_0x086b78: ;
    if (r21 == layoutAvatarAndMusicPlatesBehind) goto label_0x086bbc;
    r22 = DYMsg(r21, @selector(isHidden));
    if ((r22 & 1)) goto label_0x086f5c;
    r23 = DYMsg(r21, @selector(alpha));
    if (d0 <= d10) goto label_0x086f5c;
    r24 = hook_or_fn_0x02d268(r21);
    if (d0 <= d10) goto label_0x086f5c;
    r25 = DYMsg(r21, @selector(superview));
    if (r25) goto label_0x086b78;
    r26 = DYMsg(r17, @selector(isEqualToString:), @"avatar");
    if (!r26) goto label_0x086c58;
    r27 = hook_or_fn_0x08c480(r18, @"AWEButton", 2);
    r28 = DYMsg(((r27 == 0) ? DYVal(r18 ) : DYVal(r27)), @selector(bounds));
    r29 = DYCallSDK(CGRectIsEmpty, r28, @"AWEButton", 2);
    if ((r29 & 1)) goto label_0x086c24;
    r30 = DYMsg(((r27 == 0) ? DYVal(r18 ) : DYVal(r27)), @selector(bounds));
    r31 = DYMsg(((r27 == 0) ? DYVal(r18 ) : DYVal(r27)), @selector(convertRect:toView:), host, v3);
    r32 = DYCallSDK(CGRectGetWidth, r31, @"AWEButton", host);
    r33 = DYCallSDK(CGRectGetHeight, r32, @"AWEButton", host);
    goto label_0x086cb4;
    r34 = DYMsg(r18, @selector(bounds));
    r35 = DYCallSDK(CGRectIsEmpty, r34, @"AWEButton", host);
    if ((r35 & 1)) goto label_0x086c8c;
    r36 = DYMsg(r18, @selector(bounds));
    r37 = DYMsg(r18, @selector(convertRect:toView:), host, v3);
    r38 = DYCallSDK(CGRectGetWidth, r37, @"AWEButton", host);
    r39 = DYCallSDK(CGRectGetHeight, r38, @"AWEButton", host);
    r40 = DYCallSDK(CGRectIsNull, r39, @"AWEButton", host);
    if ((r40 & 1)) goto label_0x086f64;
    r41 = DYCallSDK(CGRectIsEmpty, r40, @"AWEButton", host);
    if ((r41 & 1)) goto label_0x086f64;
    r42 = DYCallSDK(CGRectGetWidth, r41, @"AWEButton", host);
    if (((d0 + 3) + 3) > 8) goto label_0x086f64;
    r43 = DYCallSDK(CGRectGetMidX, r42, @"AWEButton", host);
    r44 = DYCallSDK(CGRectGetMidY, r43, @"AWEButton", host);
    if (!v8) goto label_0x086d20;
    r45 = DYMsg(host, @selector(convertPoint:toView:), host, v3);
    if (8 > -30) goto label_0x086f64;

label_0x086d20: ;
    r46 = DYCallSDK(CGRectGetMinX);
    r47 = DYCallSDK(CGRectGetMaxX, r46);
    r48 = DYCallSDK(CGRectGetMinY, r47);
    r49 = DYCallSDK(CGRectGetMaxY, r48);
    r50 = DYMsg(r12, @selector(addObject:), r15);
    r51 = DYMsg(r50, @selector(elementPlates));
    r52 = DYMsg(r51, @selector(objectForKeyedSubscript:), r15);
    if (r52) goto label_0x086e10;
    r53 = hook_or_fn_0x083734(r51, r15);
    r54 = DYMsg(r53, @selector(setUserInteractionEnabled:), 0);
    r55 = DYMsg(r54, @selector(elementPlates));
    r56 = DYMsg(r55, @selector(setObject:forKeyedSubscript:), r53, r15);

label_0x086e10: ;
    r57 = DYMsg(r53, @selector(layer));
    r58 = DYMsg(r57, @selector(cornerRadius));
    if (d14 <= d15) goto label_0x086e54;
    r59 = DYMsg(r53, @selector(layer));
    r60 = DYMsg(r59, @selector(setCornerRadius:), d0);

label_0x086e54: ;
    r61 = DYMsg(r53, @selector(superview));
    if (r61 == host) goto label_0x086e80;
    r62 = DYMsg(host, @selector(insertSubview:belowSubview:), r53, layoutAvatarAndMusicPlatesBehind);

label_0x086e80: ;
    r63 = DYMsg(r53, @selector(frame));
    r64 = DYCallSDK(CGRectEqualToRect, r63);
    if ((r64 & 1)) goto label_0x086eb0;
    r65 = DYMsg(r53, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x086eb0: ;
    r66 = DYMsg(r53, @selector(setHidden:), 0);
    r67 = hook_or_fn_0x4509b4(r66, 0);
    r68 = hook_or_fn_0x08c67c(layoutAvatarAndMusicPlatesBehind, 0);
    r69 = DYMsg(r53, @selector(setAlpha:), d0);
    r70 = DYMsg(objc_getClass("TKKSGlassCardView"), @selector(class));
    r71 = DYCallSDK(objc_opt_isKindOfClass, r53, r70, 0);
    if (!(r71 & 1)) goto label_0x086f5c;
    r72 = DYMsg(r53, @selector(readabilityFillColor));
    if (r72) goto label_0x086f54;
    r73 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, v3);
    r74 = DYMsg(r53, @selector(setReadabilityFillColor:), r73);
    r75 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r73, v3);
    r76 = DYMsg(r53, @selector(setReadabilityBorderColor:), r75);
    r77 = DYMsg(r53, @selector(refreshGlassAppearance));
    if ((0 + 1) < r13) goto label_0x086ad0;
    r78 = DYMsg(@[@{@"cls": @"AWEPlayInteractionUserProfilePictureView", @"key": @"__tkks_avatar__", @"kind": @"avatar"}, @{@"cls": @"AWEMusicCoverButton", @"key": @"__tkks_music__", @"kind": @"music"}], @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x180, 16);
    if (r78) goto label_0x086acc;
    r79 = DYMsg(@"cls", @selector(elementPlates));
    r80 = DYMsg(r79, @selector(allKeys));
    r81 = DYMsg(r80, @selector(copy));
    r82 = DYMsg(r81, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x100, 16);
    if (!r82) goto label_0x087070;

label_0x086fe8: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x086ff8;
    r83 = DYCallSDK(objc_enumerationMutation, r81);

label_0x086ff8: ;
    r84 = DYMsg(r12, @selector(containsObject:), v8[0]);
    if ((r84 & 1)) goto label_0x087054;
    r85 = DYMsg(@"cls", @selector(elementPlates));
    r86 = DYMsg(r85, @selector(objectForKeyedSubscript:), v8[0]);
    r87 = DYMsg(r86, @selector(removeFromSuperview));
    r88 = DYMsg(@"cls", @selector(elementPlates));
    r89 = DYMsg(r88, @selector(removeObjectForKey:), v8[0]);
    if ((0 + 1) < r82) goto label_0x086fec;
    r90 = DYMsg(r81, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x100, 16);
    if (r90) goto label_0x086fe8;
    if (stack_chk_guard != v8) goto label_0x08709c;
    return;

label_0x08709c: ;

label_0x086a18: ;
label_0x086ad0: ;
label_0x086bbc: ;
label_0x086c24: ;
label_0x086c58: ;
label_0x086c8c: ;
label_0x086cb4: ;
label_0x086f54: ;
label_0x086f5c: ;
label_0x086f64: ;
label_0x086f98: ;
label_0x086fec: ;
label_0x087054: ;
label_0x087070: ;
label_0x087080: ;
    return;
}

// [0x0870a0..0x087eb4]
- (void)layoutRailPlatesBehind:(id)layoutRailPlatesBehind {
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
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174;
    DYVal local_0x130, local_0x170, local_0x1b0, local_0x1f0, local_0x230, local_0x2b0, local_0x330, local_0x3b0, local_0x430, local_0xc0;
    DYVal stack_chk_guard, v0, v3, v8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d13 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(layoutRailPlatesBehind, @selector(superview));
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(self, @selector(controller));
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r3, @[@"rightContainer"]);
    r5 = DYMsg(r2, @selector(homeRailGlassEnabled));
    if (!r5) goto label_0x087150;
    r6 = DYMsg(self, @selector(controller));
    r7 = hook_or_fn_0x08bc84(layoutRailPlatesBehind, r6, r3, @[@"rightContainer"]);
    if (!r7) goto label_0x087188;
    r8 = DYMsg(self, @selector(setPlatesSuppressed:), 1);
    r9 = DYMsg(self, @selector(hideRailPlates));
    r10 = DYMsg(self, @selector(stopVisibilityTracking));
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x087eb0;
    return;
    r11 = DYMsg(self, @selector(setPlatesSuppressed:), 0);
    r12 = DYMsg(r2, @selector(homeRailGlassPerItem));
    if (!r12) goto label_0x0871f4;
    r13 = DYMsg(self, @selector(actionPlate));
    if (!r13) goto label_0x0871dc;
    r14 = DYMsg(self, @selector(actionPlate));
    r15 = DYMsg(r14, @selector(removeFromSuperview));
    r16 = DYMsg(self, @selector(setActionPlate:), 0);
    r17 = DYMsg(self, @selector(setLastRailMeasure:), 0);
    r18 = DYMsg(self, @selector(layoutPerItemPlatesBehind:host:container:), layoutRailPlatesBehind, r1, r4);
    r19 = DYMsg(self, @selector(startVisibilityTracking:), layoutRailPlatesBehind);
    goto label_0x087164;

label_0x0871f4: ;
    r20 = DYMsg(self, @selector(elementPlates));
    r21 = DYMsg(r20, @selector(allKeys));
    r22 = DYMsg(r21, @selector(copy));
    r23 = DYMsg(r22, @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, &local_0x3b0, 16);
    if (!r23) goto label_0x0872fc;

label_0x087258: ;

label_0x08725c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x08726c;
    r24 = DYCallSDK(objc_enumerationMutation, r22);

label_0x08726c: ;
    r25 = DYMsg(v8[0], @selector(isEqualToString:), @"__tkks_avatar__");
    if ((r25 & 1)) goto label_0x0872e0;
    r26 = DYMsg(v8[0], @selector(isEqualToString:), @"__tkks_music__");
    if ((r26 & 1)) goto label_0x0872e0;
    r27 = DYMsg(self, @selector(elementPlates));
    r28 = DYMsg(r27, @selector(objectForKeyedSubscript:), v8[0]);
    r29 = DYMsg(r28, @selector(removeFromSuperview));
    r30 = DYMsg(self, @selector(elementPlates));
    r31 = DYMsg(r30, @selector(removeObjectForKey:), v8[0]);
    if ((0 + 1) < r23) goto label_0x08725c;
    r32 = DYMsg(r22, @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, &local_0x3b0, 16);
    if (r32) goto label_0x087258;
    r33 = DYMsg(self, @selector(bootstrapDeadline));
    if (d0 != 0.0) goto label_0x087318;
    r34 = DYCallSDK(CFAbsoluteTimeGetCurrent, r33, &local_0x1b0, &local_0x3b0);
    r35 = DYMsg(self, @selector(setBootstrapDeadline:), &local_0x1b0);
    r36 = DYMsg(@[@"AWEPlayInteractionLikeElement", @"AWEPlayInteractionFavoriteElement", @"AWEPlayInteractionCommentElement", @"AWEPlayInteractionStandardCommentElement", @"AWEPlayInteractionShareElement", @"AWEPlayInteractionNewShareAndMsgNoticeElement"], @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x330, 16);
    if (!r36) goto label_0x0874ac;

label_0x087364: ;

label_0x087368: ;
    if ((*DYVal(v8)) == DYVal(CGRectNull)) goto label_0x087380;
    r37 = DYCallSDK(objc_enumerationMutation, @[@"AWEPlayInteractionLikeElement", @"AWEPlayInteractionFavoriteElement", @"AWEPlayInteractionCommentElement", @"AWEPlayInteractionStandardCommentElement", @"AWEPlayInteractionShareElement", @"AWEPlayInteractionNewShareAndMsgNoticeElement"]);

label_0x087380: ;
    r38 = hook_or_fn_0x08c350(r30, v8[0], r28);
    r39 = DYCallSDK(CGRectIsNull, r38, v8[0], r28);
    if (!(r39 & 1)) goto label_0x0873b4;
    goto label_0x087440;

label_0x0873b4: ;
    r40 = DYCallSDK(CGRectIsNull);
    if ((r40 & 1)) goto label_0x0873dc;
    r41 = DYCallSDK(CGRectUnion, r40);

label_0x0873dc: ;
    r42 = DYCallSDK(CGRectIsNull);
    if (!(r42 & 1)) goto label_0x08741c;
    goto label_0x087440;
    r43 = DYCallSDK(CGRectUnion, r42);
    r44 = hook_or_fn_0x08c3c8(r30, v8[0], r28);
    r45 = DYCallSDK(CGRectIsNull, r44, v8[0], r28);
    if ((r45 & 1)) goto label_0x087488;
    r46 = DYCallSDK(CGRectIsEmpty, r45, v8[0], r28);
    if ((r46 & 1)) goto label_0x087488;
    r47 = DYCallSDK(CGRectGetWidth, r46, v8[0], r28);
    if (d0 < 8) goto label_0x087488;
    r48 = DYCallSDK(CGRectGetMidX, r47, v8[0], r28);
    if ((0 + 1) < r36) goto label_0x087368;
    r49 = DYMsg(@[@"AWEPlayInteractionLikeElement", @"AWEPlayInteractionFavoriteElement", @"AWEPlayInteractionCommentElement", @"AWEPlayInteractionStandardCommentElement", @"AWEPlayInteractionShareElement", @"AWEPlayInteractionNewShareAndMsgNoticeElement"], @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x330, 16);
    if (r49) goto label_0x087364;
    goto label_0x0874b4;

label_0x0874ac: ;

label_0x0874b4: ;
    r50 = DYMsg(@[@"DIInsRepostRowView", @"DIInsMoreRowView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x2b0, 16);
    if (!r50) goto label_0x08788c;

label_0x087504: ;

label_0x08750c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x08752c;
    r51 = DYCallSDK(objc_enumerationMutation, @[@"DIInsRepostRowView", @"DIInsMoreRowView"]);

label_0x08752c: ;
    r52 = hook_or_fn_0x08c480(r28, v8[0], 2);
    if (!r52) goto label_0x087858;
    r53 = hook_or_fn_0x083ee8(r52, r28, 2);
    if (!r53) goto label_0x087858;
    r54 = hook_or_fn_0x02d268(r52, r28, 2);
    if (d0 <= d10) goto label_0x087858;
    if (!r1) goto label_0x0877f0;
    r55 = DYMsg(r52, @selector(bounds));
    r56 = DYCallSDK(CGRectIsEmpty, r55, r28, 2);
    if ((r56 & 1)) goto label_0x0877f0;
    r57 = hook_or_fn_0x08c0e4(r52, 3, 2);
    if (!r57) goto label_0x0875ac;
    r58 = DYMsg(r57, @selector(bounds));
    r59 = DYCallSDK(CGRectIsEmpty, r58, 3, 2);
    if (!(r59 & 1)) goto label_0x0877d8;

label_0x0875ac: ;
    r60 = DYMsg(r52, @selector(subviews));
    r61 = DYMsg(r60, @selector(countByEnumeratingWithState:objects:count:), &local_0x1f0, &local_0x430, 16);
    if (!r61) goto label_0x087758;

label_0x0875f0: ;

label_0x0875f4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x087604;
    r62 = DYCallSDK(objc_enumerationMutation, r60);

label_0x087604: ;
    r63 = DYMsg(v8[0], @selector(isHidden));
    if ((r63 & 1)) goto label_0x087740;
    r64 = DYMsg(v8[0], @selector(alpha));
    if (d0 > d10) goto label_0x087740;
    r65 = DYMsg(v8[0], @selector(bounds));
    r66 = DYCallSDK(CGRectIsEmpty, r65);
    if ((r66 & 1)) goto label_0x087740;
    r67 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r68 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r67);
    if ((r68 & 1)) goto label_0x087678;
    r69 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r70 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r69);
    if ((r70 & 1)) goto label_0x087678;
    r71 = DYMsg(v8[0], @selector(class));
    r72 = DYCallSDK(NSStringFromClass, r71, r69);
    r73 = DYMsg(r72, @selector(containsString:), @"HitView");
    if (!r73) goto label_0x087740;
    r74 = DYMsg(v8[0], @selector(bounds));
    r75 = DYMsg(v8[0], @selector(convertRect:toView:), r1, v3);
    r76 = DYCallSDK(CGRectIsEmpty, r75, r69, r1);
    if ((r76 & 1)) goto label_0x087734;
    r77 = DYCallSDK(CGRectGetWidth, r76, r69, r1);
    r78 = DYMsg(r52, @selector(bounds));
    r79 = DYCallSDK(CGRectGetWidth, r78, r69, r1);
    if (d8 <= (d0 + -4)) goto label_0x087704;
    r80 = DYCallSDK(CGRectIsNull, r79, r69, r1);
    if (!(r80 & 1)) goto label_0x087718;
    goto label_0x087734;

label_0x087704: ;
    goto label_0x087734;
    r81 = DYCallSDK(CGRectUnion);

label_0x087734: ;
    if ((0 + 1) < r61) goto label_0x0875f4;
    r82 = DYMsg(r60, @selector(countByEnumeratingWithState:objects:count:), &local_0x1f0, &local_0x430, 16);
    if (r82) goto label_0x0875f0;
    r83 = DYCallSDK(CGRectIsNull, r60, &local_0x1f0, &local_0x430);
    if (!r83) goto label_0x0877ec;
    r84 = DYMsg(r52, @selector(bounds));
    r85 = DYCallSDK(CGRectGetWidth, r84, &local_0x1f0, &local_0x430);
    r86 = DYMsg(r52, @selector(bounds));
    r87 = DYCallSDK(CGRectGetHeight, r86, &local_0x1f0, &local_0x430);
    goto label_0x0877e0;
    r88 = DYMsg(r57, @selector(bounds));

label_0x0877e0: ;
    r89 = DYMsg(v0, @selector(convertRect:toView:), r1, v3);
    r90 = DYCallSDK(CGRectIsNull, r52, r1);
    if ((r90 & 1)) goto label_0x087858;
    r91 = DYCallSDK(CGRectIsEmpty, r90, r1);
    if ((r91 & 1)) goto label_0x087858;
    r92 = DYCallSDK(CGRectGetHeight, r91, r1);
    if (d0 <= 8) goto label_0x087858;
    r93 = DYCallSDK(CGRectIsNull, r92, r1);
    if ((r93 & 1)) goto label_0x087868;
    r94 = DYCallSDK(CGRectUnion, r93, r1);
    goto label_0x087868;

label_0x087858: ;
    if ((0 + 1) < v8[0]) goto label_0x08750c;
    r95 = DYMsg(@[@"DIInsRepostRowView", @"DIInsMoreRowView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x2b0, 16);
    if (r95) goto label_0x087504;
    goto label_0x087894;

label_0x08788c: ;
    r96 = DYCallSDK(CGRectIsNull);
    if (!r96) goto label_0x0878d0;
    if (!DYCallSDK(NSClassFromString, @"AWEFeedVideoButton")) goto label_0x0878d8;
    r97 = hook_or_fn_0x08c568(r72, r1, DYCallSDK(NSClassFromString, @"AWEFeedVideoButton"), 5);
    goto label_0x0878d8;

label_0x0878d0: ;

label_0x0878d8: ;
    r98 = DYMsg(r1, @selector(window));
    r99 = DYMsg(r98, @selector(bounds));
    r100 = DYMsg(r1, @selector(convertRect:fromView:), r98, v3);
    r101 = hook_or_fn_0x44d068(r100, r98);
    r102 = hook_or_fn_0x44d098(r101, r98);
    r103 = DYCallSDK(CGRectIsNull, r102, r98);
    if (!(r103 & 1)) goto label_0x087940;
    goto label_0x087a20;
    if (0 < 1) goto label_0x08795c;
    goto label_0x0879a0;

label_0x08795c: ;
    r104 = DYCallSDK(CGRectIsNull);
    if (!(r104 & 1)) goto label_0x087988;
    goto label_0x087994;

label_0x087994: ;
    r105 = DYCallSDK(CGRectGetMidX);
    r106 = DYCallSDK(CGRectGetMinX, r105);
    r107 = DYCallSDK(CGRectGetMaxX, r106);
    r108 = DYCallSDK(CGRectGetMinY, r107);
    r109 = DYCallSDK(CGRectGetHeight, r108);
    r110 = DYCallSDK(CGRectIsEmpty, r109);
    if (!(r110 & 1)) goto label_0x087a60;
    if (!r72) goto label_0x087ac4;
    r111 = DYMsg(r72, @selector(window));
    if (!r111) goto label_0x087a58;
    r112 = DYMsg(r72, @selector(isHidden));
    if (!(r112 & 1)) goto label_0x087d3c;

label_0x087a58: ;
    goto label_0x087d50;
    r113 = DYCallSDK(CGRectGetWidth);
    r114 = hook_or_fn_0x4509b4(r113);
    r115 = hook_or_fn_0x08c67c(r72);
    r116 = DYMsg(self, @selector(actionPlate));
    if (!r116) goto label_0x087acc;
    r117 = DYMsg(self, @selector(actionPlate));
    r118 = DYMsg(r117, @selector(isHidden));
    if (!(r118 & 1)) goto label_0x087ad4;
    goto label_0x087b10;

label_0x087ac4: ;
    goto label_0x087d54;

label_0x087acc: ;
    goto label_0x087b14;

label_0x087ad4: ;
    r119 = DYMsg(self, @selector(actionPlate));
    r120 = DYMsg(r119, @selector(superview));

label_0x087b14: ;
    r121 = DYMsg(self, @selector(actionPlate));
    if (r121) goto label_0x087b74;
    r122 = hook_or_fn_0x083734(r121);
    r123 = DYMsg(self, @selector(setActionPlate:), r122);
    r124 = DYMsg(self, @selector(actionPlate));
    r125 = DYMsg(r124, @selector(setAlpha:), (d13 * 0.5));

label_0x087b74: ;
    r126 = DYMsg(self, @selector(actionPlate));
    r127 = DYMsg(r126, @selector(cornerRadius));
    if (d9 <= 0.5) goto label_0x087bbc;
    r128 = DYMsg(self, @selector(actionPlate));
    r129 = DYMsg(r128, @selector(setCornerRadius:), d0);

label_0x087bbc: ;
    r130 = DYMsg(self, @selector(actionPlate));
    r131 = DYMsg(r130, @selector(superview));
    if (r131 == r1) goto label_0x087c10;
    r132 = DYMsg(self, @selector(actionPlate));
    r133 = DYMsg(r1, @selector(insertSubview:belowSubview:), r132, r72);

label_0x087c10: ;
    r134 = DYMsg(self, @selector(actionPlate));
    r135 = DYMsg(r134, @selector(frame));
    r136 = DYCallSDK(CGRectEqualToRect, r135);
    if ((r136 & 1)) goto label_0x087c60;
    r137 = DYMsg(self, @selector(actionPlate));
    r138 = DYMsg(r137, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x087c60: ;
    r139 = DYMsg(self, @selector(actionPlate));
    r140 = DYMsg(r139, @selector(setHidden:), 0);
    r141 = DYMsg(self, @selector(actionPlate));
    r142 = DYMsg(r141, @selector(setAlpha:), d0);
    if (!(r120 != r1)) goto label_0x087cb4;
    r143 = DYMsg(self, @selector(actionPlate));
    r144 = DYMsg(r143, @selector(refreshGlassAppearance));
    r145 = DYMsg(self, @selector(setRailPlatesHidden:), 0);
    r146 = DYMsg(self, @selector(setPlateHiddenSince:), 0);
    r147 = DYMsg(self, @selector(setRailShowStreak:), 2);
    if (!r72) goto label_0x087cdc;
    r148 = DYMsg(r72, @selector(transform));
    goto label_0x087ce8;

label_0x087cdc: ;

label_0x087ce8: ;
    r149 = DYMsg(self, @selector(setLastRightTransform:), &local_0x430);
    r150 = DYMsg(r72, @selector(frame));
    r151 = DYMsg(self, @selector(setLastRightFrame:), &local_0x430);
    r152 = DYCallSDK(CFAbsoluteTimeGetCurrent, r151, &local_0x430);
    r153 = DYMsg(self, @selector(setLastRailMeasure:), &local_0x430);
    r154 = DYMsg(self, @selector(layoutAvatarAndMusicPlatesBehind:host:), r72, r1);
    r155 = DYMsg(self, @selector(startVisibilityTracking:), r72);
    goto label_0x087ea8;
    r156 = DYMsg(r72, @selector(alpha));

label_0x087d54: ;
    r157 = DYMsg(self, @selector(actionPlate));
    if (!r157) goto label_0x087d9c;
    r158 = DYMsg(self, @selector(lastRailMeasure));
    if (d0 <= 0.0) goto label_0x087d9c;
    r159 = DYCallSDK(CFAbsoluteTimeGetCurrent, r158);
    r160 = DYMsg(self, @selector(lastRailMeasure));
    goto label_0x087da0;

label_0x087d9c: ;
    if ((v8 & 1)) goto label_0x087ddc;
    r161 = DYMsg(self, @selector(actionPlate));
    if (!r161) goto label_0x087ddc;
    r162 = DYMsg(self, @selector(layoutAvatarAndMusicPlatesBehind:host:), r72, r1);
    r163 = DYMsg(self, @selector(startVisibilityTracking:), r72);
    goto label_0x087ea4;

label_0x087ddc: ;
    r164 = DYMsg(self, @selector(actionPlate));
    r165 = DYMsg(r164, @selector(setHidden:), 1);
    r166 = DYMsg(self, @selector(elementPlates));
    r167 = DYMsg(r166, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x230, 16);
    if (!r167) goto label_0x087e8c;

label_0x087e24: ;

label_0x087e28: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x087e38;
    r168 = DYCallSDK(objc_enumerationMutation, r166);

label_0x087e38: ;
    r169 = DYMsg(self, @selector(elementPlates));
    r170 = DYMsg(r169, @selector(objectForKeyedSubscript:), v8[0]);
    r171 = DYMsg(r170, @selector(setHidden:), 1);
    if ((0 + 1) < r167) goto label_0x087e28;
    r172 = DYMsg(r166, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x230, 16);
    if (r172) goto label_0x087e24;
    r173 = DYMsg(self, @selector(setRailPlatesHidden:), 1);
    r174 = DYMsg(self, @selector(stopVisibilityTracking));

label_0x087ea4: ;
    goto label_0x087164;

label_0x087eb0: ;

label_0x087150: ;
label_0x087164: ;
label_0x087188: ;
label_0x0871dc: ;
label_0x0872e0: ;
label_0x0872fc: ;
label_0x087318: ;
label_0x08741c: ;
label_0x087440: ;
label_0x087488: ;
label_0x087678: ;
label_0x087718: ;
label_0x087740: ;
label_0x087758: ;
label_0x0877d8: ;
label_0x0877ec: ;
label_0x0877f0: ;
label_0x087868: ;
label_0x087894: ;
label_0x087940: ;
label_0x087988: ;
label_0x0879a0: ;
label_0x087a20: ;
label_0x087a60: ;
label_0x087b10: ;
label_0x087cb4: ;
label_0x087d3c: ;
label_0x087d50: ;
label_0x087da0: ;
label_0x087e8c: ;
label_0x087ea8: ;
    return;
}

// [0x087eb4..0x088630]
- (BOOL)railIconActiveForKey:(id)railIconActiveForKey model:(id)model view:(id)view glyph:(id)glyph {
    DYVal r1, r2, r3, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18;
    DYVal r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r34;
    DYVal r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49, r50;
    DYVal r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65, r66;
    DYVal r67, r68, r69, r70, tmp4, tmp5;
    DYVal local_0x110, local_0x158, local_0x180, local_0x1c0, local_0x240, local_0x248, local_0x2c8, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v0, v29, v8, v9, w9;
    r1 = DYMsg(railIconActiveForKey, @selector(isEqualToString:), @"home_rail_like");
    if ((r1 & 1)) goto label_0x087f08;
    r2 = DYMsg(railIconActiveForKey, @selector(isEqualToString:), @"home_rail_favorite");
    if (!r2) goto label_0x08808c;

label_0x087f08: ;
    r3 = DYMsg(railIconActiveForKey, @selector(isEqualToString:), @"home_rail_like");
    tmp4 = ((r3 != 0) ? DYVal(@[@"userDigged", @"digged", @"isDigged", @"liked"] ) : DYVal(@[@"isCollected", @"collected", @"favored", @"isFavorite", @"favorite", @"hasCollected"]));
    tmp5 = ((r3 != 0) ? DYVal(@[@"diggStatus", @"userDiggStatus"] ) : DYVal(@[@"collectStatus", @"collect", @"favoriteStatus", @"favorited", @"isFavorite", @"isCollected", @"collected", @"hasCollected"]));
    if (!view) goto label_0x088084;
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), view, @[@"imageNameString"]);
    r7 = DYMsg(objc_getClass("NSString"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7, view, @[@"imageNameString"]);
    if (!(r8 & 1)) goto label_0x087fb0;
    r9 = DYMsg(r6, @selector(length));
    if (!r9) goto label_0x087fb0;
    goto label_0x0880a8;

label_0x087fb0: ;
    r10 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r11 = DYMsg(view, @selector(subviews));
    r12 = DYMsg(r10, @selector(addObjectsFromArray:), r11);
    r13 = DYMsg(r10, @selector(count));
    if (!r13) goto label_0x088094;
    if (r3 == 0) goto label_0x088094;
    r14 = DYMsg(r10, @selector(firstObject));
    r15 = DYMsg(r10, @selector(removeObjectAtIndex:), 0);
    r16 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r14, @[@"imageNameString"]);
    r17 = DYMsg(objc_getClass("NSString"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, r16, r17, r14, @[@"imageNameString"]);
    if (!(r18 & 1)) goto label_0x088054;
    r19 = DYMsg(r16, @selector(length));
    if (!r19) goto label_0x088054;
    goto label_0x088074;

label_0x088054: ;
    r20 = DYMsg(r14, @selector(subviews));
    r21 = DYMsg(r10, @selector(addObjectsFromArray:), r20);
    if ((1 & 1)) goto label_0x087fe8;
    goto label_0x088098;

label_0x088084: ;
    goto label_0x0880ac;

label_0x08808c: ;
    goto label_0x088564;

label_0x088094: ;
    r22 = DYMsg(0, @selector(length));
    if (!r22) goto label_0x088150;
    if (!r3) goto label_0x0880f8;
    r23 = DYMsg(0, @selector(containsString:), @"like_after");
    if ((r23 & 1)) goto label_0x0880e4;
    r24 = DYMsg(0, @selector(containsString:), @"like_before");
    if (!r24) goto label_0x088150;

label_0x0880e4: ;
    r25 = DYMsg(0, @selector(containsString:), @"like_after");
    goto label_0x08811c;

label_0x0880f8: ;
    r26 = DYMsg(0, @selector(containsString:), @"favorite");
    if (!r26) goto label_0x088150;
    r27 = DYMsg(0, @selector(containsString:), @"unfavorite");
    if (!(r27 & 1)) goto label_0x088128;

label_0x08811c: ;

label_0x088120: ;
    goto label_0x088158;

label_0x088128: ;
    r28 = DYMsg(0, @selector(containsString:), @"favorite_active");
    if ((r28 & 1)) goto label_0x088148;
    r29 = DYMsg(0, @selector(containsString:), @"favorite_v2");
    if (!r29) goto label_0x088150;
    goto label_0x088120;

label_0x088150: ;

label_0x088158: ;
    r30 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    return (DYVal(&local_0x158[0x10]))(&local_0x158, r10);
    r31 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r14, @[@"viewModel", @"elementModel", @"model"]);
    return (DYVal(&local_0x158[0x10]))(&local_0x158, r31, r14, @[@"viewModel", @"elementModel", @"model"]);
    r32 = DYMsg(r16, @selector(controller));
    r33 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r32, @[@"rightContainer"]);
    r34 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r33, @[@"model"]);
    return (DYVal(&local_0x158[0x10]))(&local_0x158, r34, r33, @[@"model"]);
    r35 = DYMsg(r30, @selector(copy));
    r36 = DYMsg(r35, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x2c8, 16);
    if (!r36) goto label_0x088350;

label_0x08826c: ;
    if ((*DYVal(v8)) == (*&local_0x158[0x10])) goto label_0x088280;
    r37 = DYCallSDK(objc_enumerationMutation, r35);

label_0x088280: ;
    r38 = DYMsg(@[@"awemeModel", @"videoModel", @"itemModel", @"contentModel", @"aweme"], @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x248, 16);
    if (!r38) goto label_0x088330;

label_0x0882ac: ;

label_0x0882b0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0882c0;
    r39 = DYCallSDK(objc_enumerationMutation, @[@"awemeModel", @"videoModel", @"itemModel", @"contentModel", @"aweme"]);

label_0x0882c0: ;
    r40 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x240, 1);
    r41 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), v8[0], r40);
    return (DYVal(&local_0x158[0x10]))(&local_0x158, r41, v8[0], r40);
    if ((0 + 1) < r38) goto label_0x0882b0;
    r42 = DYMsg(@[@"awemeModel", @"videoModel", @"itemModel", @"contentModel", @"aweme"], @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x248, 16);
    if (r42) goto label_0x0882ac;

label_0x088330: ;
    if ((r41 + 1) < v8) goto label_0x088270;
    r43 = DYMsg(r35, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x2c8, 16);
    if (r43) goto label_0x08826c;
    r44 = DYMsg(r30, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x1c0, 16);
    if (!r44) goto label_0x08849c;

label_0x08837c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x088390;
    r45 = DYCallSDK(objc_enumerationMutation, r30);

label_0x088390: ;
    if (!v8[0]) goto label_0x088468;
    r46 = DYMsg(tmp5, @selector(countByEnumeratingWithState:objects:count:), &local_0x180, (v29 - 0xe0), 16);
    if (!r46) goto label_0x088440;

label_0x0883c4: ;

label_0x0883c8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0883d8;
    r47 = DYCallSDK(objc_enumerationMutation, tmp5);

label_0x0883d8: ;
    r48 = DYCallSDK(NSSelectorFromString, v8[0]);
    r49 = DYCallSDK(objc_opt_respondsToSelector, v8[0], r48);
    if (!(r49 & 1)) goto label_0x088428;
    r50 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xe8), 1);
    r51 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), v8[0], r50, 0);
    if (r51 == 1) goto label_0x088490;
    if ((0 + 1) < r46) goto label_0x0883c8;
    r52 = DYMsg(tmp5, @selector(countByEnumeratingWithState:objects:count:), &local_0x180, (v29 - 0xe0), 16);
    if (r52) goto label_0x0883c4;

label_0x088440: ;
    r53 = DYMsg(objc_getClass("TKKSRuntime"), @selector(strictBoolFrom:selectors:defaultValue:), v8[0], tmp4, 0);
    if ((r53 & 1)) goto label_0x088624;
    goto label_0x08846c;

label_0x08846c: ;
    if ((0 + 1) < (0 + 1)) goto label_0x088384;
    r54 = DYMsg(r30, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x1c0, 16);
    if (r54) goto label_0x08837c;
    goto label_0x0884a4;
    goto label_0x0884a0;

label_0x08849c: ;

label_0x0884a0: ;
    r55 = hook_or_fn_0x08c298(r52);
    if ((0 & 1)) goto label_0x0884dc;
    if ((r3 & 1)) goto label_0x0884dc;
    r56 = DYMsg(v8[0], @selector(favoriteManualActive));

label_0x0884dc: ;
    if (!w9) goto label_0x08858c;
    r57 = DYMsg(v8[0], @selector(railInactiveStreak));
    r58 = DYMsg(r57, @selector(setObject:forKeyedSubscript:), 0x8008b0, @selector(iconOnlyMode));

label_0x088508: ;
    r59 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), v9);
    r60 = DYMsg(v8[0], @selector(railActiveStates));
    r61 = DYMsg(r60, @selector(setObject:forKeyedSubscript:), r59, @selector(iconOnlyMode));
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x08862c;
    return v9;

label_0x08858c: ;
    r62 = DYMsg(v0, @selector(railActiveStates));
    r63 = DYMsg(r62, @selector(objectForKeyedSubscript:), @selector(iconOnlyMode));
    r64 = DYMsg(r63, @selector(boolValue));
    r65 = DYMsg(v8[0], @selector(railInactiveStreak));
    r66 = DYMsg(r65, @selector(objectForKeyedSubscript:), @selector(iconOnlyMode));
    r67 = DYMsg(r66, @selector(integerValue));
    if (!r64) goto label_0x088508;
    if (r67 > 2) goto label_0x088508;
    r68 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), (r67 + 1));
    r69 = DYMsg(v8[0], @selector(railInactiveStreak));
    r70 = DYMsg(r69, @selector(setObject:forKeyedSubscript:), r68, @selector(iconOnlyMode));
    goto label_0x08853c;

label_0x088624: ;
    goto label_0x0884a4;

label_0x08862c: ;

label_0x087fe8: ;
label_0x088074: ;
label_0x088098: ;
label_0x0880a8: ;
label_0x0880ac: ;
label_0x088148: ;
label_0x088270: ;
label_0x088350: ;
label_0x088384: ;
label_0x088428: ;
label_0x088468: ;
label_0x088490: ;
label_0x0884a4: ;
label_0x08853c: ;
label_0x088564: ;
    return (BOOL)DYVal();
}

// [0x088630..0x08936c]
- (void)styleRailIcons:(id)styleRailIcons model:(id)model {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136;
    DYVal local_0x120, local_0x160, local_0x1a0, local_0x1d0, local_0x250, local_0x2d0, local_0x350, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v0, v2, v3, v30, v4, v5, v8, w8;
    r1 = hook_or_fn_0x4509b4(model, v30, styleRailIcons, model);
    if ((r1 & 1)) goto label_0x088680;
    r2 = DYMsg(self, @selector(controller));
    r3 = hook_or_fn_0x08bc84(styleRailIcons, r2, styleRailIcons, model);
    if (!r3) goto label_0x088700;
    r4 = DYMsg(self, @selector(railIcons));
    r5 = DYMsg(r4, @selector(allValues));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x350, 16);
    if (!r6) goto label_0x089334;

label_0x0886c4: ;

label_0x0886c8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0886d8;
    r7 = DYCallSDK(objc_enumerationMutation, r5);

label_0x0886d8: ;
    r8 = DYMsg(v8[0], @selector(clearIcon));
    if ((0 + 1) < r6) goto label_0x0886c8;
    r9 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x350, 16);
    if (r9) goto label_0x0886c4;
    goto label_0x089334;
    r10 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r11 = DYMsg(r10, @selector(homeRailIconStyle));
    if (r11 <= 0) goto label_0x0892c0;
    r12 = DYMsg((0 + 1), @selector(controller));
    r13 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r12, @[@"rightContainer"]);
    r14 = DYMsg(@[@{@"elements": @[@"AWEPlayInteractionLikeElement"], @"key": @"home_rail_like"}, @{@"elements": @[@"AWEPlayInteractionCommentElement", @"AWEPlayInteractionStandardCommentElement"], @"key": @"home_rail_comment"}, @{@"elements": @[@"AWEPlayInteractionFavoriteElement"], @"key": @"home_rail_favorite"}, @{@"elements": @[@"AWEPlayInteractionShareElement", @"AWEPlayInteractionNewShareAndMsgNoticeElement", @"AWEPlayInteractionLiteShareFissionInnerFeedShareElement"], @"key": @"home_rail_share"}], @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x250, 16);
    if (!r14) goto label_0x089330;

label_0x0887b0: ;

label_0x0887b4: ;
    if ((*DYVal(v8)) == (*DYVal(r14))) goto label_0x0887cc;
    r15 = DYCallSDK(objc_enumerationMutation, @[@{@"elements": @[@"AWEPlayInteractionLikeElement"], @"key": @"home_rail_like"}, @{@"elements": @[@"AWEPlayInteractionCommentElement", @"AWEPlayInteractionStandardCommentElement"], @"key": @"home_rail_comment"}, @{@"elements": @[@"AWEPlayInteractionFavoriteElement"], @"key": @"home_rail_favorite"}, @{@"elements": @[@"AWEPlayInteractionShareElement", @"AWEPlayInteractionNewShareAndMsgNoticeElement", @"AWEPlayInteractionLiteShareFissionInnerFeedShareElement"], @"key": @"home_rail_share"}]);

label_0x0887cc: ;
    r16 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"key");
    r17 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"elements");
    r18 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x1d0, 16);
    if (!r18) goto label_0x088890;

label_0x088824: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x088834;
    r19 = DYCallSDK(objc_enumerationMutation, r17);

label_0x088834: ;
    r20 = hook_or_fn_0x08beac(r13, v8[0]);
    r21 = hook_or_fn_0x08bf08(r20, styleRailIcons);
    r22 = hook_or_fn_0x083ee8(r21, styleRailIcons);
    if (r22) goto label_0x088898;
    if ((0 + 1) < r18) goto label_0x088828;
    r23 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x1d0, 16);
    if (r23) goto label_0x088824;

label_0x088890: ;
    goto label_0x08889c;
    r24 = hook_or_fn_0x08380c(0, @"buttonImageView");
    if (!r24) goto label_0x0888cc;
    goto label_0x088914;

label_0x0888cc: ;
    r25 = hook_or_fn_0x08380c(0, @"aweImageView");
    if (!r25) goto label_0x0888f8;
    goto label_0x088910;

label_0x0888f8: ;
    r26 = hook_or_fn_0x08c0e4(0, 6);
    r27 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r28 = DYCallSDK(objc_opt_isKindOfClass, r26, r27);
    if (!(r28 & 1)) goto label_0x08893c;
    r29 = hook_or_fn_0x083ee8(r26, styleRailIcons);
    if ((r29 & 1)) goto label_0x088958;

label_0x08893c: ;
    r30 = hook_or_fn_0x08c0e4(0, 6);
    r31 = DYMsg(r16, @selector(isEqualToString:), @"home_rail_favorite");
    if ((((0 != 0) ? w8 : (0 + 1)) & 1)) goto label_0x088978;
    r32 = DYMsg((0 + 1), @selector(attachFavoriteTapOnView:), 0);

label_0x088978: ;
    r33 = DYMsg((0 + 1), @selector(railIcons));
    r34 = DYMsg(r33, @selector(objectForKeyedSubscript:), r16);
    r35 = DYMsg((0 + 1), @selector(railIconActiveForKey:model:view:glyph:), r16, model, 0, r30);
    if (!r35) goto label_0x0889cc;
    r36 = DYMsg(r16, @selector(isEqualToString:), @"home_rail_like");
    r37 = DYMsg(r16, @selector(isEqualToString:), @"home_rail_favorite");
    goto label_0x0889d4;

label_0x0889cc: ;

label_0x0889d4: ;
    if (r11 != 5) goto label_0x088a08;
    r38 = DYMsg(r16, @selector(isEqualToString:), @"home_rail_like");
    if (!r38) goto label_0x088c6c;

label_0x0889fc: ;
    goto label_0x088c88;
    r39 = DYMsg(objc_getClass("NSString"), @selector(class));
    r40 = DYCallSDK(objc_opt_isKindOfClass, r16, r39);
    if (!(r40 & 1)) goto label_0x088c30;
    r41 = DYMsg(r16, @selector(length));
    if (!r41) goto label_0x088c30;
    if (r11 != 1) goto label_0x088d94;
    if (!(r20 & 1)) goto label_0x088e24;
    r42 = DYMsg(objc_getClass("NSString"), @selector(class));
    r43 = DYCallSDK(objc_opt_isKindOfClass, r16, r42);
    if (!(r43 & 1)) goto label_0x088f88;
    r44 = DYMsg(r16, @selector(length));
    if (!r44) goto label_0x088f88;
    if (g_data_0x88d2d0 != -1) goto label_0x089284;

label_0x088a7c: ;
    r45 = DYCallSDK(objc_sync_enter, g_data_0x88d2c8);
    r46 = DYMsg(g_data_0x88d2c8, @selector(objectForKeyedSubscript:), r16);
    r47 = DYCallSDK(objc_sync_exit, g_data_0x88d2c8, r16);
    if (!((r46 == 0) & 1)) goto label_0x088f8c;
    r48 = hook_or_fn_0x13f874(r16, r16);
    r49 = DYMsg(r48, @selector(CGImage));
    if (!r49) goto label_0x088fa8;
    r50 = DYCallSDK(CGImageGetWidth, r49, r16);
    r51 = DYCallSDK(CGImageGetHeight, r49, r16);
    if ((r50 - 0x201) < -0x1f9) goto label_0x088fac;
    if ((r51 - 0x201) < -0x1f9) goto label_0x088fac;
    r52 = DYCallSDK(calloc, r51, 1, r16);
    if (!r52) goto label_0x088fa8;
    r53 = DYCallSDK(CGColorSpaceCreateDeviceGray, r52, 1, r16);
    r54 = DYCallSDK(CGBitmapContextCreate, r53, r50, r16, 8);
    r55 = DYCallSDK(CGColorSpaceRelease, r53, r50, r16, 8);
    if (!r54) goto label_0x088fa4;
    r56 = DYCallSDK(CGContextDrawImage, r54, r49, r16, 8);
    r57 = DYCallSDK(CGContextRelease, r54, r49, r16, 8);
    r58 = DYCallSDK(calloc, r51, 1, r16, 8);
    if (!r58) goto label_0x088fa4;
    r59 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), @selector(setPoiAnchorBtn:));

label_0x088bd8: ;
    if (r50 == 0) goto label_0x088fec;
    r60 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLong:), 0);
    r61 = DYMsg(r59, @selector(addObject:), r60);
    r62 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLong:), v8);
    r63 = DYMsg(r59, @selector(addObject:), r62);
    goto label_0x088bd8;

label_0x088c30: ;
    r64 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    if (!0) goto label_0x088cbc;
    r65 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x088cdc;

label_0x088c6c: ;
    r66 = DYMsg(r16, @selector(isEqualToString:), @"home_rail_comment");
    if (!(r66 & 1)) goto label_0x088d38;

label_0x088c88: ;
    r67 = hook_or_fn_0x492c50(@"rail_comment");
    if (!r67) goto label_0x088ce4;
    r68 = DYMsg(r67, @selector(imageWithRenderingMode:), 1);

label_0x088cb4: ;
    goto label_0x088ce8;

label_0x088cbc: ;
    if (!0) goto label_0x088d58;
    r69 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x088cdc: ;
    goto label_0x088ce8;

label_0x088ce4: ;
    if (!r30) goto label_0x088d60;

label_0x088cf0: ;
    if (!0) goto label_0x088d60;
    if (r34) goto label_0x088d20;
    r70 = DYMsg(DYMsg(objc_getClass("TKKSHomeRailIcon"), @selector(alloc)), @selector(init));
    r71 = DYMsg((0 + 1), @selector(railIcons));
    r72 = DYMsg(r71, @selector(setObject:forKeyedSubscript:), r70, r16);
    r73 = DYMsg(r70, @selector(replaceGlyph:inRail:withImage:tint:), r30, styleRailIcons, 0, v0);
    goto label_0x088d68;
    r74 = DYMsg(r16, @selector(isEqualToString:), @"home_rail_favorite");
    if (!r74) goto label_0x088dfc;
    goto label_0x0889fc;

label_0x088d58: ;
    if (r30) goto label_0x088cf0;

label_0x088d60: ;
    r75 = DYMsg(r70, @selector(clearIcon));
    if ((0 + 1) < r14) goto label_0x0887b4;
    goto label_0x08929c;

label_0x088d94: ;
    if (g_data_0x88d2e0 != -1) goto label_0x08926c;

label_0x088da4: ;
    r76 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld:%d:%@");
    r77 = DYMsg(g_data_0x88d2d8, @selector(objectForKey:), r76);
    if (!r77) goto label_0x088e3c;
    goto label_0x088f98;

label_0x088dfc: ;
    r78 = DYMsg(r16, @selector(isEqualToString:), @"home_rail_share");
    if ((r78 & 1)) goto label_0x088c88;
    goto label_0x088cb4;

label_0x088e24: ;
    r79 = hook_or_fn_0x13f874(r16);
    goto label_0x088c34;

label_0x088e3c: ;
    r80 = DYMsg(r16, @selector(isEqualToString:), @"home_rail_like");
    r81 = DYMsg(r16, @selector(isEqualToString:), @"home_rail_comment");
    r82 = DYMsg(r16, @selector(isEqualToString:), @"home_rail_favorite");
    r83 = DYMsg(r16, @selector(isEqualToString:), @"home_rail_share");
    if (!(r80 & 1)) goto label_0x088f94;
    r84 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(defaultFormat));
    r85 = DYMsg(r84, @selector(setOpaque:), 0);
    r86 = DYMsg(r84, @selector(setScale:), 0);
    r87 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r84, v3);
    r88 = DYMsg(r87, @selector(imageWithActions:), &local_0x1a0);
    r89 = DYMsg(r88, @selector(imageWithRenderingMode:), 2);
    if (!r89) goto label_0x088f7c;
    r90 = DYMsg(g_data_0x88d2d8, @selector(setObject:forKey:), r89, r76);
    goto label_0x088f98;

label_0x088f88: ;
    goto label_0x088c34;

label_0x088f94: ;
    goto label_0x088c34;
    r91 = DYCallSDK(free, r87);

label_0x088fa8: ;
    if (!0) goto label_0x088fe4;
    r92 = DYCallSDK(objc_sync_enter, g_data_0x88d2c8);
    r93 = DYMsg(g_data_0x88d2c8, @selector(setObject:forKeyedSubscript:), 0, r16);
    r94 = DYCallSDK(objc_sync_exit, g_data_0x88d2c8, 0, r16);
    goto label_0x088f8c;

label_0x088fec: ;
    if (!r51) goto label_0x089160;

label_0x088ff8: ;
    r95 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLong:), v2);
    r96 = DYMsg(r76, @selector(addObject:), r95);
    r97 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLong:), ((r88 + v2) - 1));
    r98 = DYMsg(r76, @selector(addObject:), r97);
    if (!(r51 - 1)) goto label_0x089160;
    goto label_0x088ff8;

label_0x089054: ;
    r99 = DYMsg(r76, @selector(lastObject));
    r100 = DYMsg(r99, @selector(unsignedIntegerValue));
    r101 = DYMsg(r76, @selector(removeLastObject));
    if (r84[r100]) goto label_0x089160;
    if (r87[r100] > 40) goto label_0x089160;
    r84[r100] = 1;
    if (r87[r100] == 40) goto label_0x0890d8;
    r102 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), (r100 - 1));
    r103 = DYMsg(r76, @selector(addObject:), r102);

label_0x0890d8: ;
    if ((v8 + 1) >= r88) goto label_0x089104;
    r104 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), (r100 + 1));
    r105 = DYMsg(r76, @selector(addObject:), r104);

label_0x089104: ;
    if ((v8 + 1) < r88) goto label_0x089128;
    r106 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLong:), (r100 - r88));
    r107 = DYMsg(r76, @selector(addObject:), r106);

label_0x089128: ;
    if ((r84 + 1) >= r51) goto label_0x089160;
    r108 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLong:), (r100 + r88));
    r109 = DYMsg(r76, @selector(addObject:), r108);
    r110 = DYMsg(r76, @selector(count));
    if (r110) goto label_0x089054;
    r111 = DYCallSDK(calloc, r51, 4, r108);
    if (!r111) goto label_0x08924c;

label_0x089180: ;
    if (r51 == v8) goto label_0x0891b8;
    if (r87[v8] > 40) goto label_0x0891a8;
    if (r84[v8]) goto label_0x0891b0;

label_0x0891a8: ;
    r111[v8] = -1;

label_0x0891b0: ;
    goto label_0x089180;
    r112 = DYCallSDK(free, r87);
    r113 = DYCallSDK(free, r84);
    r114 = DYCallSDK(CGColorSpaceCreateDeviceRGB, r113);
    r115 = DYCallSDK(CGBitmapContextCreate, r111, r88, r51, 8);
    r116 = DYCallSDK(CGColorSpaceRelease, r114, r88, r51, 8);
    if (!r115) goto label_0x089258;
    r117 = DYCallSDK(CGBitmapContextCreateImage, r115, r88, r51, 8);
    r118 = DYCallSDK(CGContextRelease, r115, r88, r51, 8);
    r119 = DYCallSDK(free, r111, r88, r51, 8);
    if (!r117) goto label_0x089264;
    r120 = DYMsg(r82, @selector(scale));
    r121 = DYMsg(objc_getClass("UIImage"), @selector(imageWithCGImage:scale:orientation:), r117, 0, v4);
    r122 = DYCallSDK(CGImageRelease, r117, r88, r117, 0);
    r123 = DYMsg(r121, @selector(imageWithRenderingMode:), 2);
    goto label_0x089264;
    r124 = DYCallSDK(free, r87, r88, 2, 0);
    goto label_0x08925c;

label_0x089258: ;

label_0x08925c: ;
    r125 = DYCallSDK(free);
    goto label_0x088fac;

label_0x08926c: ;
    r126 = DYCallSDK(dispatch_once, 0x88d2e0, __global_block_0x140410);
    goto label_0x088da4;

label_0x089284: ;
    r127 = DYCallSDK(dispatch_once, 0x88d2d0, __global_block_0x13f9e4);
    goto label_0x088a7c;

label_0x08929c: ;
    r128 = DYMsg(@[@{@"elements": @[@"AWEPlayInteractionLikeElement"], @"key": @"home_rail_like"}, @{@"elements": @[@"AWEPlayInteractionCommentElement", @"AWEPlayInteractionStandardCommentElement"], @"key": @"home_rail_comment"}, @{@"elements": @[@"AWEPlayInteractionFavoriteElement"], @"key": @"home_rail_favorite"}, @{@"elements": @[@"AWEPlayInteractionShareElement", @"AWEPlayInteractionNewShareAndMsgNoticeElement", @"AWEPlayInteractionLiteShareFissionInnerFeedShareElement"], @"key": @"home_rail_share"}], @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x250, 16);
    if (r128) goto label_0x0887b0;
    goto label_0x089330;
    r129 = DYMsg(r13, @selector(railIcons));
    r130 = DYMsg(r129, @selector(allValues));
    r131 = DYMsg(r130, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x2d0, 16);
    if (!r131) goto label_0x089330;

label_0x0892fc: ;

label_0x089300: ;
    if ((*DYVal(v8)) == (*DYVal(r128))) goto label_0x089310;
    r132 = DYCallSDK(objc_enumerationMutation, r130);
    r133 = DYMsg((*DYVal(v8))[0], @selector(clearIcon));
    if ((0 + 1) < r131) goto label_0x089300;
    r134 = DYMsg(r130, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x2d0, 16);
    if (r134) goto label_0x0892fc;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x089354;
    return;

label_0x089354: ;
    goto label_0x08935c;
    r135 = DYCallSDK(objc_sync_exit, (*DYVal(r128)));
    goto label_0x089368;
    r136 = __Unwind_Resume(r135);

label_0x088680: ;
label_0x088700: ;
label_0x088828: ;
label_0x088898: ;
label_0x08889c: ;
label_0x088910: ;
label_0x088914: ;
label_0x088958: ;
label_0x088a08: ;
label_0x088c34: ;
label_0x088ce8: ;
label_0x088d20: ;
label_0x088d38: ;
label_0x088d68: ;
label_0x088f7c: ;
label_0x088f8c: ;
label_0x088f98: ;
label_0x088fa4: ;
label_0x088fac: ;
label_0x088fe4: ;
label_0x089160: ;
label_0x0891b8: ;
label_0x08924c: ;
label_0x089264: ;
label_0x0892c0: ;
label_0x089310: ;
label_0x089330: ;
label_0x089334: ;
label_0x08935c: ;
label_0x089368: ;
    return;
}

// [0x08936c..0x0893f4]
- (void)attachFavoriteTapOnView:(id)attachFavoriteTapOnView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!attachFavoriteTapOnView) goto label_0x0893e8;
    r1 = DYCallSDK(objc_getAssociatedObject, attachFavoriteTapOnView, g_data_0x88a2b0, attachFavoriteTapOnView);
    if (r1) goto label_0x0893e8;
    r2 = DYCallSDK(objc_setAssociatedObject, attachFavoriteTapOnView, g_data_0x88a2b0, kCFBooleanTrue, 1);
    r3 = DYMsg(attachFavoriteTapOnView, @selector(isUserInteractionEnabled));
    if ((r3 & 1)) goto label_0x0893b8;
    r4 = DYMsg(attachFavoriteTapOnView, @selector(setUserInteractionEnabled:), 1);

label_0x0893b8: ;
    r5 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(favoriteButtonTapped:));
    r6 = DYMsg(r5, @selector(setCancelsTouchesInView:), 0);
    r7 = DYMsg(r5, @selector(setDelaysTouchesEnded:), 0);
    r8 = DYMsg(attachFavoriteTapOnView, @selector(addGestureRecognizer:), r5);

label_0x0893e8: ;
    return;
}

// [0x0893f4..0x089444]
- (void)favoriteButtonTapped:(id)favoriteButtonTapped {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    r1 = DYMsg(self, @selector(favoriteManualActive));
    r2 = DYMsg(self, @selector(setFavoriteManualActive:), favoriteButtonTapped);
    r3 = DYMsg(self, @selector(refreshRailIcons));
    r4 = DYCallSDK(dispatch_time, 0, 0xee6b280, favoriteButtonTapped);
    r5 = DYCallSDK(dispatch_after, r4, dispatch_main_q, &local_0x8);
    return;
}

// [0x089444..0x0894e0]
- (void)scheduleBootstrapRetry {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(self, @selector(bootstrapPending));
    if ((r1 & 1)) goto label_0x0894d8;
    r2 = DYMsg(self, @selector(bootstrapRetryCount));
    if (r2 > 23) goto label_0x0894d8;
    r3 = DYMsg(self, @selector(setBootstrapPending:), 1);
    r4 = DYMsg(self, @selector(bootstrapRetryCount));
    r5 = DYMsg(self, @selector(setBootstrapRetryCount:), (r4 + 1));
    r6 = DYMsg(self, @selector(bootstrapRetryCount));
    *&local_0x28 = /* weak */ self;
    r7 = DYCallSDK(dispatch_time, 0, self, (r4 + 1));
    r8 = DYCallSDK(dispatch_after, r7, dispatch_main_q, &local_0x0);

label_0x0894d8: ;
    return;
}

// [0x0894e0..0x0894e8]
- (void)syncRail {
    DYMsg(self, @selector(syncRailForReveal:), 0);
    return;
}

// [0x0894e8..0x089c88]
- (void)syncRailForReveal:(BOOL)syncRailForReveal {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130;
    DYVal local_0x20;
    DYVal v0, v2, v3, v30;
    double d0 = 0.0, d12 = 0.0, d13 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(self, @selector(controller));
    r2 = DYMsg(r1, @selector(viewIfLoaded));
    r3 = DYMsg(r2, @selector(window));
    r4 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r5 = hook_or_fn_0x08b53c(r4, v30, syncRailForReveal);
    if (!(r5 & 1)) goto label_0x089650;
    if (!syncRailForReveal) goto label_0x089590;
    r6 = DYMsg(self, @selector(setLeaving:), 0);
    r7 = DYMsg(self, @selector(setPlateHiddenSince:), 0);
    r8 = DYMsg(self, @selector(setRailShowStreak:), 2);
    r9 = DYMsg(self, @selector(bootstrapDeadline));
    r10 = DYCallSDK(CFAbsoluteTimeGetCurrent, r9, v30, 2);
    r11 = DYMsg(self, @selector(setBootstrapDeadline:), 2);

label_0x089590: ;
    r12 = DYMsg(self, @selector(leaving));
    if ((r12 & 1)) goto label_0x089654;
    if (!r3) goto label_0x089654;
    r13 = DYMsg(r2, @selector(isHidden));
    if ((r13 & 1)) goto label_0x089654;
    r14 = DYMsg(r2, @selector(alpha));
    if (d0 > 0.05) goto label_0x089654;
    r15 = DYMsg(self, @selector(detailHost));
    r16 = hook_or_fn_0x08b5d0(r1, r15);
    r17 = DYMsg(self, @selector(surface));
    if (r17 == r16) goto label_0x0895f4;
    r18 = DYMsg(self, @selector(resetRail));
    r19 = DYMsg(self, @selector(setSurface:), r16);
    r20 = DYMsg(r2, @selector(bounds));
    r21 = DYMsg(r2, @selector(convertRect:toView:), r3, v3);
    if (!r16) goto label_0x089650;
    r22 = DYMsg(r3, @selector(bounds));
    r23 = DYCallSDK(CGRectGetHeight, r22, r15, r3);
    r24 = DYMsg(r3, @selector(bounds));
    r25 = DYCallSDK(CGRectGetWidth, r24, r15, r3);
    if (d12 <= d0) goto label_0x089650;
    r26 = DYCallSDK(CGRectGetWidth, r25, r15, r3);
    r27 = DYMsg(r3, @selector(bounds));
    r28 = DYCallSDK(CGRectGetWidth, r27, r15, r3);
    if (d12 >= (d0 * 0.85)) goto label_0x08966c;
    goto label_0x089678;
    r29 = DYMsg(self, @selector(resetRail));
    return;
    r30 = DYMsg(r3, @selector(bounds));
    r31 = DYCallSDK(CGRectIntersectsRect, r30, r15, r3);

label_0x089678: ;
    if ((syncRailForReveal & 1)) goto label_0x08968c;
    if ((v0 & 1)) goto label_0x08968c;
    r32 = DYMsg(self, @selector(scheduleBootstrapRetry));
    goto label_0x089654;
    r33 = hook_or_fn_0x08380c(r1, @"rightContainerView");
    if (!r33) goto label_0x0896c8;
    if (r33 == r2) goto label_0x0896c8;
    r34 = DYMsg(r33, @selector(isDescendantOfView:), r2);
    if (!r34) goto label_0x0896c8;
    r35 = DYMsg(r33, @selector(bounds));
    r36 = DYCallSDK(CGRectIsEmpty, r35, @"rightContainerView", r2);
    if (!r36) goto label_0x0896d8;

label_0x0896c8: ;
    r37 = DYMsg(self, @selector(scheduleBootstrapRetry));
    goto label_0x089654;

label_0x0896d8: ;
    if (!(syncRailForReveal & 1)) goto label_0x089730;

label_0x0896dc: ;
    r38 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"context"]);
    r39 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r38, @[@"model"]);
    if (!r39) goto label_0x08975c;
    goto label_0x08977c;
    r40 = DYMsg(r33, @selector(isHidden));
    if ((r40 & 1)) goto label_0x089750;
    r41 = DYMsg(r33, @selector(alpha));
    if (d0 > d13) goto label_0x089750;
    r42 = hook_or_fn_0x08bc84(r33, r1, r38, @[@"model"]);
    if (!r42) goto label_0x0896dc;

label_0x089750: ;
    r43 = DYMsg(self, @selector(suspendRailDecorations));
    goto label_0x0896d0;

label_0x08975c: ;
    r44 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"model"]);
    r45 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r44, @[@"itemID"]);
    r46 = DYMsg(self, @selector(videoID));
    if (r46 == r45) goto label_0x0897e0;
    r47 = DYMsg(self, @selector(videoID));
    r48 = DYMsg(r47, @selector(isEqualToString:), r45);
    goto label_0x0897e4;

label_0x0897e0: ;
    r49 = DYMsg(self, @selector(presentation));
    r50 = DYMsg(r49, @selector(view));
    if (r50 != r33) goto label_0x08981c;
    if (!0) goto label_0x089844;
    r51 = DYMsg(self, @selector(resetRail));
    r52 = DYMsg(self, @selector(presentation));
    r53 = DYMsg(r52, @selector(setView:), r33);
    r54 = DYMsg(self, @selector(setVideoID:), r45);

label_0x089844: ;
    r55 = DYMsg(r4, @selector(homeRailAutoCollapse));
    if ((r55 & 1)) goto label_0x08985c;
    r56 = hook_or_fn_0x08aeac(r55);
    g_data_0x88bddb = 0;

label_0x08985c: ;
    r57 = DYMsg(r4, @selector(homeRailAutoCollapse));
    if (!(r57 & 1)) goto label_0x089a60;
    r58 = DYMsg(self, @selector(installHandleInView:), r2);
    r59 = DYMsg(r4, @selector(homeRailGlassEnabled));
    r60 = DYMsg(self, @selector(handle));
    r61 = DYMsg(r60, @selector(subviews));
    r62 = DYMsg(r61, @selector(firstObject));
    r63 = DYMsg(r62, @selector(setHidden:), r2);
    r64 = DYMsg(r4, @selector(homeRailGlassEnabled));
    r65 = DYMsg(self, @selector(handle));
    r66 = DYMsg(r65, @selector(subviews));
    r67 = DYMsg(r66, @selector(lastObject));
    r68 = DYMsg(r67, @selector(setHidden:), r64);
    r69 = DYMsg(r2, @selector(bounds));
    r70 = DYCallSDK(CGRectGetMinY, r69, r64);
    r71 = DYCallSDK(CGRectGetHeight, r70, r64);
    r72 = DYMsg(r4, @selector(homeRailVerticalOffset));
    r73 = DYCallSDK(CGRectGetMaxX, r72, r64);
    r74 = DYMsg(self, @selector(handle));
    r75 = DYMsg(r74, @selector(frame));
    r76 = DYCallSDK(CGRectEqualToRect, r75, r64);
    if ((r76 & 1)) goto label_0x0899a8;
    r77 = DYMsg(self, @selector(handle));
    r78 = DYMsg(r77, @selector(setFrame:), CGRectMake(d0, -44, d2, d3));

label_0x0899a8: ;
    r79 = DYCallSDK(UIAccessibilityIsVoiceOverRunning);
    r80 = hook_or_fn_0x45e720(r79);
    if (!(r66 & 1)) goto label_0x0899d4;
    r81 = DYMsg(self, @selector(cancelRailCollapse));
    r82 = hook_or_fn_0x08aeac(r81);
    g_data_0x88bddb = 0;

label_0x0899d4: ;
    r83 = DYMsg(self, @selector(collapsingRail));
    if ((r83 & 1)) goto label_0x089b1c;
    r84 = DYMsg(self, @selector(setExpanded:), v2);
    r85 = DYMsg(self, @selector(expanded));
    r86 = DYMsg(self, @selector(handle));
    r87 = DYMsg(r86, @selector(setHidden:), r85);
    r88 = DYMsg(self, @selector(expanded));
    if (!r88) goto label_0x089b2c;
    r89 = DYMsg(self, @selector(setPlatesSuppressed:), 0);
    r90 = DYMsg(self, @selector(presentation));
    r91 = DYMsg(r90, @selector(restore));
    r92 = DYMsg(r4, @selector(homeRailGlassEnabled));
    if (!r92) goto label_0x089c58;
    r93 = DYMsg(self, @selector(layoutRailPlatesBehind:), r33);
    goto label_0x089c5c;

label_0x089a60: ;
    r94 = DYMsg(self, @selector(cancelRailCollapse));
    r95 = DYMsg(self, @selector(setExpanded:), 1);
    r96 = DYMsg(self, @selector(setPlatesSuppressed:), 0);
    r97 = DYMsg(self, @selector(handle));
    r98 = DYMsg(r97, @selector(setHidden:), 1);
    r99 = DYMsg(self, @selector(interactionTap));
    r100 = DYMsg(r99, @selector(view));
    r101 = DYMsg(self, @selector(interactionTap));
    r102 = DYMsg(r100, @selector(removeGestureRecognizer:), r101);
    r103 = DYMsg(self, @selector(presentation));
    r104 = DYMsg(r103, @selector(restore));
    r105 = DYMsg(r4, @selector(homeRailGlassEnabled));
    if (!r105) goto label_0x089b08;
    r106 = DYMsg(self, @selector(layoutRailPlatesBehind:), r33);
    goto label_0x089b0c;
    r107 = DYMsg(self, @selector(hideRailPlates));

label_0x089b0c: ;
    r108 = DYMsg(self, @selector(styleRailIcons:model:), r33, r44);
    goto label_0x0896d0;

label_0x089b2c: ;
    r109 = DYMsg(self, @selector(interactionTap));
    r110 = DYMsg(r109, @selector(view));
    r111 = DYMsg(self, @selector(interactionTap));
    r112 = DYMsg(r110, @selector(removeGestureRecognizer:), r111);
    r113 = DYMsg(self, @selector(setPlatesSuppressed:), 1);
    r114 = DYMsg(self, @selector(hideRailPlates));
    r115 = DYMsg(self, @selector(presentation));
    r116 = DYMsg(r115, @selector(hideContents));
    r117 = DYMsg(self, @selector(handle));
    r118 = DYMsg(r117, @selector(setHidden:), 0);
    r119 = DYMsg(self, @selector(handle));
    r120 = DYMsg(r119, @selector(setAlpha:), 1);
    r121 = DYMsg(self, @selector(handle));
    r122 = DYMsg(r121, @selector(setTransform:), &local_0x20);
    r123 = DYMsg(r2, @selector(subviews));
    r124 = DYMsg(r123, @selector(lastObject));
    r125 = DYMsg(self, @selector(handle));
    if (r124 == r125) goto label_0x089b1c;
    r126 = DYMsg(self, @selector(handle));
    r127 = DYMsg(r2, @selector(bringSubviewToFront:), r126);
    goto label_0x089b1c;
    r128 = DYMsg(r126, @selector(hideRailPlates));
    r129 = DYMsg(r126, @selector(styleRailIcons:model:), r33, r44);
    if (((g_data_0x88cfe8 != 0) & 1)) goto label_0x089b1c;
    r130 = hook_or_fn_0x08ade0(1, r33, r44);
    goto label_0x089b1c;

label_0x0895f4: ;
label_0x089650: ;
label_0x089654: ;
label_0x08966c: ;
label_0x08968c: ;
label_0x0896d0: ;
label_0x089730: ;
label_0x08977c: ;
label_0x0897e4: ;
label_0x08981c: ;
label_0x089b08: ;
label_0x089b1c: ;
label_0x089c58: ;
label_0x089c5c: ;
    return;
}

// [0x089c88..0x089c8c]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)shouldRecognizeSimultaneouslyWithGestureRecognizer {
    return 1;
}

// [0x089c8c..0x089e44]
- (id)animatedRailItemsInContainer:(id)animatedRailItemsInContainer {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!animatedRailItemsInContainer) goto label_0x089e14;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(animatedRailItemsInContainer, @selector(subviews));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0x100), 16);
    if (!r3) goto label_0x089e00;

label_0x089cf8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x089d08;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r5 & 1)) goto label_0x089de8;
    r6 = DYMsg((*DYVal(v8))[0], @selector(alpha));
    if (d0 > d9) goto label_0x089de8;
    r7 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r8 = DYCallSDK(CGRectIsEmpty, r7);
    if ((r8 & 1)) goto label_0x089de8;
    r9 = DYMsg((*DYVal(v8))[0], @selector(subviews));
    r10 = DYMsg(r9, @selector(count));
    if (r10 < 3) goto label_0x089de0;
    r11 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r12 = DYCallSDK(CGRectGetHeight, r11);
    r13 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r14 = DYCallSDK(CGRectGetWidth, r13);
    if (d8 <= (d0 + d0)) goto label_0x089de4;
    r15 = DYMsg((*DYVal(v8))[0], @selector(subviews));
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r16) goto label_0x089dd8;

label_0x089d8c: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x089d9c;
    r17 = DYCallSDK(objc_enumerationMutation, r15);
    r18 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r18 & 1)) goto label_0x089dc4;
    r19 = DYMsg((*DYVal(v8))[0], @selector(alpha));
    if (d0 < d9) goto label_0x089dc4;
    r20 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r21 = DYCallSDK(CGRectIsEmpty, r20);
    if ((r21 & 1)) goto label_0x089dc4;
    r22 = DYMsg(r1, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r16) goto label_0x089d90;
    r23 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r23) goto label_0x089d8c;
    goto label_0x089de8;
    r24 = DYMsg(r1, @selector(addObject:), r15);
    if ((0 + 1) < r3) goto label_0x089cfc;
    r25 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0x100), 16);
    if (r25) goto label_0x089cf8;
    r26 = DYMsg(r1, @selector(count));
    if (!r26) goto label_0x089e1c;
    goto label_0x089e28;
    goto label_0x089e28;

label_0x089e1c: ;
    r27 = DYMsg(NSArray0__struct, @selector(addObject:), animatedRailItemsInContainer);
    if (stack_chk_guard != v8) goto label_0x089e40;
    return NSArray0__struct;

label_0x089e40: ;

label_0x089cfc: ;
label_0x089d08: ;
label_0x089d90: ;
label_0x089d9c: ;
label_0x089dc4: ;
label_0x089dd8: ;
label_0x089de0: ;
label_0x089de4: ;
label_0x089de8: ;
label_0x089e00: ;
label_0x089e14: ;
label_0x089e28: ;
    return (id)DYVal();
}

// [0x089e44..0x08a3a4]
- (void)animateRailBurstExpand {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59;
    DYVal local_0x110, local_0x170, local_0x18, local_0x1b8, local_0x238, local_0x40, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v3, v30, v5, v6, v7, v8;
    double d0 = 0.0, d13 = 0.0;
    r1 = DYMsg(self, @selector(presentation));
    r2 = DYMsg(r1, @selector(view));
    r3 = DYMsg(self, @selector(handle));
    if (!r2) goto label_0x08a384;
    r4 = DYMsg(r2, @selector(window));
    if (!r4) goto label_0x08a384;
    r5 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, r4, v30);
    if ((r5 & 1)) goto label_0x08a384;
    r6 = DYMsg(r3, @selector(superview));
    if (!r6) goto label_0x089f18;
    r7 = DYMsg(r3, @selector(superview));
    r8 = DYMsg(r3, @selector(center));
    r9 = DYMsg(r2, @selector(window));
    r10 = DYMsg(r7, @selector(convertPoint:toView:), r9, v3);
    goto label_0x089f48;
    r11 = DYMsg(r2, @selector(bounds));
    r12 = DYCallSDK(CGRectGetMaxX, r11, v30, r9);
    r13 = DYMsg(r2, @selector(bounds));
    r14 = DYCallSDK(CGRectGetMidY, r13, v30, r9);
    r15 = DYMsg(r2, @selector(window));
    r16 = DYMsg(r2, @selector(convertPoint:toView:), r15, v3);
    r17 = DYMsg(self, @selector(animatedRailItemsInContainer:), r2);
    r18 = DYMsg(self, @selector(railPlates));
    r19 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x238, 16);
    if (!r19) goto label_0x08a088;

label_0x089fb4: ;

label_0x089fb8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x089fc8;
    r20 = DYCallSDK(objc_enumerationMutation, r18);

label_0x089fc8: ;
    r21 = DYMsg(v8[0], @selector(isHidden));
    if ((r21 & 1)) goto label_0x08a06c;
    r22 = DYMsg(v8[0], @selector(alpha));
    if (d0 > d13) goto label_0x08a06c;
    r23 = DYMsg(v8[0], @selector(superview));
    r24 = DYMsg(v8[0], @selector(center));
    r25 = DYMsg(r2, @selector(window));
    r26 = DYMsg(r23, @selector(convertPoint:toView:), r25, v3);
    r27 = DYCallSDK(CGAffineTransformMakeScale, r23, r25);
    r28 = DYCallSDK(CGAffineTransformMakeTranslation, r27, r25);
    r29 = DYCallSDK(CGAffineTransformConcat, &local_0x110, &local_0xe0, r25);
    r30 = DYMsg(v8[0], @selector(setTransform:), &local_0x110);
    r31 = DYMsg(v8[0], @selector(setAlpha:), 0.0);
    if ((0 + 1) < r19) goto label_0x089fb8;
    r32 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x238, 16);
    if (r32) goto label_0x089fb4;

label_0x08a088: ;
    r33 = DYMsg(r17, @selector(count));
    r34 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r33);
    r35 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x1b8, 16);
    if (!r35) goto label_0x08a1e0;

label_0x08a0f0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x08a100;
    r36 = DYCallSDK(objc_enumerationMutation, r17);

label_0x08a100: ;
    r37 = DYMsg(v8[0], @selector(alpha));
    r38 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r39 = DYMsg(r34, @selector(addObject:), r38);
    r40 = DYMsg(v8[0], @selector(superview));
    r41 = DYMsg(v8[0], @selector(center));
    r42 = DYMsg(r2, @selector(window));
    r43 = DYMsg(r40, @selector(convertPoint:toView:), r42, v3);
    r44 = DYCallSDK(CGAffineTransformMakeScale, r40, r42);
    r45 = DYCallSDK(CGAffineTransformMakeTranslation, r44, r42);
    r46 = DYCallSDK(CGAffineTransformConcat, &local_0x110, &local_0xe0, r42);
    r47 = DYMsg(v8[0], @selector(setTransform:), &local_0x110);
    r48 = DYMsg(v8[0], @selector(setAlpha:), 0.0);
    if ((0 + 1) < r35) goto label_0x08a0f4;
    r49 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x1b8, 16);
    if (r49) goto label_0x08a0f0;
    r50 = DYMsg(r17, @selector(count));
    r51 = DYMsg(r17, @selector(count));
    if (0 >= r51) goto label_0x08a2d0;
    r52 = DYMsg(r17, @selector(objectAtIndexedSubscript:), 0);
    r53 = DYMsg(r34, @selector(objectAtIndexedSubscript:), 0);
    r54 = DYMsg(r53, @selector(doubleValue));
    r55 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x40, 0, v5, v6, v7, &hook_or_fn_0x08b4e8);
    goto label_0x08a22c;

label_0x08a2d0: ;
    r56 = DYMsg(r18, @selector(count));
    if (0 >= r56) goto label_0x08a374;
    r57 = DYMsg(r18, @selector(objectAtIndexedSubscript:), 0);
    r58 = DYMsg(r57, @selector(isHidden));
    if ((r58 & 1)) goto label_0x08a368;
    r59 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x18, 0, v5, v6, v7, NSConcreteStackBlock);
    goto label_0x08a308;
    if (stack_chk_guard != NSConcreteStackBlock) goto label_0x08a3a0;
    return;

label_0x08a3a0: ;

label_0x089f18: ;
label_0x089f48: ;
label_0x08a06c: ;
label_0x08a0f4: ;
label_0x08a1e0: ;
label_0x08a22c: ;
label_0x08a308: ;
label_0x08a368: ;
label_0x08a374: ;
label_0x08a384: ;
    return;
}

// [0x08a3a4..0x08a45c]
- (void)expandRail {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(cancelRailCollapse));
    g_data_0x88bddb = 0;
    r2 = DYMsg(self, @selector(setExpanded:), 1);
    r3 = DYMsg(g_data_0x88cff0, @selector(allObjects));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x08a430;

label_0x08a3f4: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x08a404;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    if ((*DYVal(v8))[0] == 0) goto label_0x08a41c;
    r6 = DYMsg((*DYVal(v8))[0], @selector(setExpanded:), 1);
    if ((0 + 1) < r4) goto label_0x08a3f8;
    r7 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x08a3f4;
    r8 = DYMsg(self, @selector(syncRail));
    r9 = DYMsg(self, @selector(animateRailBurstExpand));
    r10 = hook_or_fn_0x08ade0(1, &local_0x0, &local_0x48);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x08a458;
    return;

label_0x08a458: ;

label_0x08a3f8: ;
label_0x08a404: ;
label_0x08a41c: ;
label_0x08a430: ;
    return;
}

// [0x08a45c..0x08ab3c]
- (void)collapseRail {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75;
    DYVal local_0x128, local_0x150, local_0x180, local_0x1e0, local_0x20, local_0x220, local_0x2a0, local_0x68, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v3, v30, v5, v6, v7, v8;
    double d0 = 0.0, d10 = 0.0;
    r1 = hook_or_fn_0x45e720(self, v30);
    if ((r1 & 1)) goto label_0x08a51c;
    r2 = DYMsg(self, @selector(presentation));
    r3 = DYMsg(r2, @selector(view));
    r4 = DYMsg(self, @selector(collapsingRail));
    if ((r4 & 1)) goto label_0x08a518;
    r5 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, r4, v30);
    if ((r5 & 1)) goto label_0x08a4fc;
    r6 = DYCallSDK(UIAccessibilityIsVoiceOverRunning, r5, v30);
    if ((r6 & 1)) goto label_0x08a4fc;
    r7 = DYMsg(r3, @selector(window));
    if (!r7) goto label_0x08a4f8;
    r8 = DYMsg(r3, @selector(isHidden));
    if ((r8 & 1)) goto label_0x08a4f8;
    r9 = DYMsg(r3, @selector(alpha));
    if (d0 <= 0.05) goto label_0x08a530;

label_0x08a4fc: ;
    g_data_0x88bddb = 1;
    r10 = DYMsg(self, @selector(setExpanded:), 0);
    r11 = DYMsg(self, @selector(syncRail));
    if (stack_chk_guard != 0x88b000) goto label_0x08ab38;
    return;

label_0x08a530: ;
    r12 = DYMsg(self, @selector(handle));
    r13 = DYMsg(r12, @selector(window));
    r14 = DYMsg(r3, @selector(window));
    if (r13 != r14) goto label_0x08a4fc;
    r15 = DYMsg(self, @selector(setCollapsingRail:), 1);
    r16 = DYMsg(self, @selector(collapseGeneration));
    r17 = DYMsg(self, @selector(setCollapseGeneration:), (r16 + 1));
    r18 = DYMsg(self, @selector(handle));
    r19 = DYMsg(r18, @selector(setHidden:), 0);
    r20 = DYMsg(self, @selector(handle));
    r21 = DYMsg(r20, @selector(superview));
    r22 = DYMsg(r21, @selector(subviews));
    r23 = DYMsg(r22, @selector(lastObject));
    r24 = DYMsg(self, @selector(handle));
    if (r23 == r24) goto label_0x08a65c;
    r25 = DYMsg(self, @selector(handle));
    r26 = DYMsg(r25, @selector(superview));
    r27 = DYMsg(self, @selector(handle));
    r28 = DYMsg(r26, @selector(bringSubviewToFront:), r27);

label_0x08a65c: ;
    r29 = DYMsg(self, @selector(interactionTap));
    r30 = DYMsg(r29, @selector(view));
    r31 = DYMsg(self, @selector(interactionTap));
    r32 = DYMsg(r30, @selector(removeGestureRecognizer:), r31);
    r33 = DYMsg(self, @selector(handle));
    r34 = DYMsg(r33, @selector(superview));
    r35 = DYMsg(self, @selector(handle));
    r36 = DYMsg(r35, @selector(center));
    r37 = DYMsg(r3, @selector(window));
    r38 = DYMsg(r34, @selector(convertPoint:toView:), r37, v3);
    r39 = DYMsg(self, @selector(animatedRailItemsInContainer:), r3);
    r40 = DYMsg(self, @selector(railPlates));
    r41 = DYMsg(r39, @selector(count));
    r42 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r41);
    r43 = DYMsg(r39, @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, &local_0x2a0, 16);
    if (!r43) goto label_0x08a7d4;

label_0x08a778: ;

label_0x08a77c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x08a78c;
    r44 = DYCallSDK(objc_enumerationMutation, r39);

label_0x08a78c: ;
    r45 = DYMsg(v8[0], @selector(alpha));
    r46 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r47 = DYMsg(r42, @selector(addObject:), r46);
    if ((0 + 1) < r43) goto label_0x08a77c;
    r48 = DYMsg(r39, @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, &local_0x2a0, 16);
    if (r48) goto label_0x08a778;
    r49 = DYCallSDK(CGAffineTransformMakeScale, r39, &local_0x1e0, &local_0x2a0);
    r50 = DYCallSDK(CGAffineTransformMakeTranslation, r49, &local_0x1e0, &local_0x2a0);
    r51 = DYCallSDK(CGAffineTransformConcat, &local_0x180, &local_0x150, &local_0x1e0, &local_0x2a0);
    r52 = DYMsg(self, @selector(handle));
    r53 = DYMsg(r52, @selector(setTransform:), &local_0x180);
    r54 = DYMsg(self, @selector(handle));
    r55 = DYMsg(r54, @selector(setAlpha:), 0.0);
    r56 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 2, &local_0x128, 0, v5, v6, v7, 0x5c0000);
    r57 = DYMsg(r39, @selector(count));
    if (0 >= r57) goto label_0x08a9b4;
    r58 = DYMsg(r39, @selector(objectAtIndexedSubscript:), 0);
    r59 = DYMsg(r58, @selector(superview));
    r60 = DYMsg(r58, @selector(center));
    r61 = DYMsg(r3, @selector(window));
    r62 = DYMsg(r59, @selector(convertPoint:toView:), r61, &local_0x128);
    r63 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0x10004, &local_0xf0, 0, v5, v6);
    goto label_0x08a8e0;
    r64 = DYMsg(r40, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x220, 16);
    if (!r64) goto label_0x08aaa0;

label_0x08a9d4: ;
    if ((*DYVal(v8)) == DYVal(NSConcreteStackBlock)) goto label_0x08a9e4;
    r65 = DYCallSDK(objc_enumerationMutation, r40);

label_0x08a9e4: ;
    r66 = DYMsg(v8[0], @selector(isHidden));
    if ((r66 & 1)) goto label_0x08aa88;
    r67 = DYMsg(v8[0], @selector(alpha));
    if (d0 > d10) goto label_0x08aa88;
    r68 = DYMsg(v8[0], @selector(superview));
    r69 = DYMsg(v8[0], @selector(center));
    r70 = DYMsg(r3, @selector(window));
    r71 = DYMsg(r68, @selector(convertPoint:toView:), r70, v3);
    r72 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0x10004, &local_0x68, 0, v5, v6);
    if ((0 + 1) < r64) goto label_0x08a9d8;
    r73 = DYMsg(r40, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x220, 16);
    if (r73) goto label_0x08a9d4;
    *&local_0x180 = /* weak */ self;
    r74 = DYCallSDK(dispatch_time, 0, self, &local_0xb0, &local_0x220);
    r75 = DYCallSDK(dispatch_after, r74, dispatch_main_q, &local_0x20, &local_0x220);
    goto label_0x08a518;

label_0x08ab38: ;

label_0x08a4f8: ;
label_0x08a518: ;
label_0x08a51c: ;
label_0x08a7d4: ;
label_0x08a8e0: ;
label_0x08a9b4: ;
label_0x08a9d8: ;
label_0x08aa88: ;
label_0x08aaa0: ;
    return;
}

// [0x08ab3c..0x08ab44]
- (void)extendExpansion {
    hook_or_fn_0x08ade0(0);
    return;
}

// [0x08ab44..0x08ab58]
- (id)controller {
    return self->_controller;
}

// [0x08ab58..0x08ab5c]
- (void)setController:(id)controller {
    self->_controller = controller;
    return;
}

// [0x08ab5c..0x08ab70]
- (id)detailHost {
    return self->_detailHost;
}

// [0x08ab70..0x08ab74]
- (void)setDetailHost:(id)detailHost {
    self->_detailHost = detailHost;
    return;
}

// [0x08ab74..0x08ab78]
- (NSInteger)surface {
    return self->_surface;
}

// [0x08ab78..0x08ab7c]
- (void)setSurface:(NSInteger)surface {
    self->_surface = surface;
    return;
}

// [0x08ab7c..0x08ab80]
- (id)presentation {
    return self->_presentation;
}

// [0x08ab80..0x08ab9c]
- (void)setPresentation:(id)presentation {
    self->_presentation = presentation;
    return;
}

// [0x08ab9c..0x08aba0]
- (id)handle {
    return self->_handle;
}

// [0x08aba0..0x08abbc]
- (void)setHandle:(id)handle {
    self->_handle = handle;
    return;
}

// [0x08abbc..0x08abc0]
- (id)actionPlate {
    return self->_actionPlate;
}

// [0x08abc0..0x08abdc]
- (void)setActionPlate:(id)actionPlate {
    self->_actionPlate = actionPlate;
    return;
}

// [0x08abdc..0x08abe0]
- (id)elementPlates {
    return self->_elementPlates;
}

// [0x08abe0..0x08abfc]
- (void)setElementPlates:(id)elementPlates {
    self->_elementPlates = elementPlates;
    return;
}

// [0x08abfc..0x08ac00]
- (BOOL)perItemRelayoutPending {
    return self->_perItemRelayoutPending;
}

// [0x08ac00..0x08ac04]
- (void)setPerItemRelayoutPending:(BOOL)perItemRelayoutPending {
    self->_perItemRelayoutPending = perItemRelayoutPending;
    return;
}

// [0x08ac04..0x08ac08]
- (id)visibilityLink {
    return self->_visibilityLink;
}

// [0x08ac08..0x08ac24]
- (void)setVisibilityLink:(id)visibilityLink {
    self->_visibilityLink = visibilityLink;
    return;
}

// [0x08ac24..0x08ac38]
- (id)visibilityView {
    return self->_visibilityView;
}

// [0x08ac38..0x08ac3c]
- (void)setVisibilityView:(id)visibilityView {
    self->_visibilityView = visibilityView;
    return;
}

// [0x08ac3c..0x08ac40]
- (BOOL)platesSuppressed {
    return self->_platesSuppressed;
}

// [0x08ac40..0x08ac44]
- (void)setPlatesSuppressed:(BOOL)platesSuppressed {
    self->_platesSuppressed = platesSuppressed;
    return;
}

// [0x08ac44..0x08ac48]
- (double)hiddenSince {
    return self->_hiddenSince;
}

// [0x08ac48..0x08ac4c]
- (void)setHiddenSince:(double)hiddenSince {
    self->_hiddenSince = hiddenSince;
    return;
}

// [0x08ac4c..0x08ac50]
- (id)railIcons {
    return self->_railIcons;
}

// [0x08ac50..0x08ac6c]
- (void)setRailIcons:(id)railIcons {
    self->_railIcons = railIcons;
    return;
}

// [0x08ac6c..0x08ac70]
- (id)railActiveStates {
    return self->_railActiveStates;
}

// [0x08ac70..0x08ac8c]
- (void)setRailActiveStates:(id)railActiveStates {
    self->_railActiveStates = railActiveStates;
    return;
}

// [0x08ac8c..0x08ac90]
- (id)railInactiveStreak {
    return self->_railInactiveStreak;
}

// [0x08ac90..0x08acac]
- (void)setRailInactiveStreak:(id)railInactiveStreak {
    self->_railInactiveStreak = railInactiveStreak;
    return;
}

// [0x08acac..0x08acb0]
- (NSInteger)healTickCounter {
    return self->_healTickCounter;
}

// [0x08acb0..0x08acb4]
- (void)setHealTickCounter:(NSInteger)healTickCounter {
    self->_healTickCounter = healTickCounter;
    return;
}

// [0x08acb4..0x08acb8]
- (NSInteger)perItemRetryCount {
    return self->_perItemRetryCount;
}

// [0x08acb8..0x08acbc]
- (void)setPerItemRetryCount:(NSInteger)perItemRetryCount {
    self->_perItemRetryCount = perItemRetryCount;
    return;
}

// [0x08acbc..0x08acc0]
- (NSInteger)bootstrapRetryCount {
    return self->_bootstrapRetryCount;
}

// [0x08acc0..0x08acc4]
- (void)setBootstrapRetryCount:(NSInteger)bootstrapRetryCount {
    self->_bootstrapRetryCount = bootstrapRetryCount;
    return;
}

// [0x08acc4..0x08acc8]
- (BOOL)bootstrapPending {
    return self->_bootstrapPending;
}

// [0x08acc8..0x08accc]
- (void)setBootstrapPending:(BOOL)bootstrapPending {
    self->_bootstrapPending = bootstrapPending;
    return;
}

// [0x08accc..0x08acd0]
- (double)bootstrapDeadline {
    return self->_bootstrapDeadline;
}

// [0x08acd0..0x08acd4]
- (void)setBootstrapDeadline:(double)bootstrapDeadline {
    self->_bootstrapDeadline = bootstrapDeadline;
    return;
}

// [0x08acd4..0x08acdc]
- (double)lastRailMeasure {
    return self->_lastRailMeasure;
}

// [0x08acdc..0x08ace4]
- (void)setLastRailMeasure:(double)lastRailMeasure {
    self->_lastRailMeasure = lastRailMeasure;
    return;
}

// [0x08ace4..0x08ace8]
- (double)plateHiddenSince {
    return self->_plateHiddenSince;
}

// [0x08ace8..0x08acec]
- (void)setPlateHiddenSince:(double)plateHiddenSince {
    self->_plateHiddenSince = plateHiddenSince;
    return;
}

// [0x08acec..0x08acf0]
- (NSInteger)railShowStreak {
    return self->_railShowStreak;
}

// [0x08acf0..0x08acf4]
- (void)setRailShowStreak:(NSInteger)railShowStreak {
    self->_railShowStreak = railShowStreak;
    return;
}

// [0x08acf4..0x08acf8]
- (BOOL)railPlatesHidden {
    return self->_railPlatesHidden;
}

// [0x08acf8..0x08acfc]
- (void)setRailPlatesHidden:(BOOL)railPlatesHidden {
    self->_railPlatesHidden = railPlatesHidden;
    return;
}

// [0x08acfc..0x08ad00]
- (BOOL)favoriteManualActive {
    return self->_favoriteManualActive;
}

// [0x08ad00..0x08ad04]
- (void)setFavoriteManualActive:(BOOL)favoriteManualActive {
    self->_favoriteManualActive = favoriteManualActive;
    return;
}

// [0x08ad04..0x08ad08]
- (NSInteger)styleTickCounter {
    return self->_styleTickCounter;
}

// [0x08ad08..0x08ad0c]
- (void)setStyleTickCounter:(NSInteger)styleTickCounter {
    self->_styleTickCounter = styleTickCounter;
    return;
}

// [0x08ad0c..0x08ad10]
- (BOOL)collapsingRail {
    return self->_collapsingRail;
}

// [0x08ad10..0x08ad14]
- (void)setCollapsingRail:(BOOL)collapsingRail {
    self->_collapsingRail = collapsingRail;
    return;
}

// [0x08ad14..0x08ad18]
- (id)interactionTap {
    return self->_interactionTap;
}

// [0x08ad18..0x08ad34]
- (void)setInteractionTap:(id)interactionTap {
    self->_interactionTap = interactionTap;
    return;
}

// [0x08ad34..0x08ad38]
- (BOOL)expanded {
    return self->_expanded;
}

// [0x08ad38..0x08ad3c]
- (void)setExpanded:(BOOL)expanded {
    self->_expanded = expanded;
    return;
}

// [0x08ad3c..0x08ad40]
- (BOOL)leaving {
    return self->_leaving;
}

// [0x08ad40..0x08ad44]
- (void)setLeaving:(BOOL)leaving {
    self->_leaving = leaving;
    return;
}

// [0x08ad44..0x08ad54]
- (CGAffineTransform)lastRightTransform {
    return self->_lastRightTransform;
}

// [0x08ad54..0x08ad68]
- (void)setLastRightTransform:(CGAffineTransform)lastRightTransform {
    self->_lastRightTransform = lastRightTransform;
    return;
}

// [0x08ad68..0x08ad74]
- (CGRect)lastRightFrame {
    return self->_lastRightFrame;
}

// [0x08ad74..0x08ad80]
- (void)setLastRightFrame:(CGRect)lastRightFrame {
    self->_lastRightFrame = lastRightFrame;
    return;
}

// [0x08ad80..0x08ad84]
- (NSUInteger)collapseGeneration {
    return self->_collapseGeneration;
}

// [0x08ad84..0x08ad88]
- (void)setCollapseGeneration:(NSUInteger)collapseGeneration {
    self->_collapseGeneration = collapseGeneration;
    return;
}

// [0x08ad88..0x08ad8c]
- (id)videoID {
    return self->_videoID;
}

// [0x08ad8c..0x08ad90]
- (void)setVideoID:(id)videoID {
    self->_videoID = videoID;
    return;
}


@end
