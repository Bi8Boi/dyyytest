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
    r1 = DY_SDK_CALL(CGRectIsNull, arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x084298;
    r2 = DY_SDK_CALL(CGRectIsEmpty, r1, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x084298;
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, arg1, arg2, arg3);
    r4 = DY_SDK_CALL(CGRectGetHeight, r3, arg1, arg2, arg3);
    r5 = DY_SDK_CALL(CGRectGetMidX, r4, arg1, arg2, arg3);
    r6 = DY_SDK_CALL(CGRectGetMidY, r5, arg1, arg2, arg3);
    return r6;

label_0x084298: ;
    return (DYVal)DYVal();
}

// [0x08ade0..0x08aeac] // Refs: NSTimer, TKKSConfig
DYVal hook_or_fn_0x08ade0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v4;
    double d0 = 0.0, d1 = 0.0;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 homeRailAutoCollapse];
    if (!r2) goto label_0x08ae1c;
    if ((g_data_0x88bddb & 1)) goto label_0x08ae1c;
    r3 = hook_or_fn_0x45e720(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x08ae2c;

label_0x08ae1c: ;
    r4 = hook_or_fn_0x08aeac();

label_0x08ae20: ;
    return r1;

label_0x08ae2c: ;
    r5 = DY_SDK_CALL(CFAbsoluteTimeGetCurrent);
    if ((arg0 & 1)) goto label_0x08ae5c;
    if (!g_data_0x88cfe8) goto label_0x08ae5c;
    if ((d0 - d1) > 0.15) goto label_0x08ae20;

label_0x08ae5c: ;
    g_data_0x88d000 = d0;
    r6 = hook_or_fn_0x08aeac();
    r7 = [(id)r1 homeRailAutoCollapseSeconds];
    r8 = [NSTimer scheduledTimerWithTimeInterval:0 repeats:__global_block_0x08aee0 block:v4];
    g_data_0x88cfe8 = r8;
    goto label_0x08ae20;
    return (DYVal)DYVal();
}

// [0x08aeac..0x08aee0]
DYVal hook_or_fn_0x08aeac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!g_data_0x88cfe8) goto label_0x08aed8;
    r1 = [(id)g_data_0x88cfe8 invalidate];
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 homeRailAutoCollapse];
    if (!(r2 & 1)) goto label_0x08af50;
    if ((g_data_0x88bddb & 1)) goto label_0x08af54;
    r3 = hook_or_fn_0x45e720(r2, arg1, arg2, arg3);
    if ((r3 & 1)) goto label_0x08af48;
    r4 = DY_SDK_CALL(UIAccessibilityIsVoiceOverRunning, r3, arg1, arg2, arg3);
    if (!r4) goto label_0x08af70;
    r5 = hook_or_fn_0x08ade0(1, arg1, arg2, arg3);
    goto label_0x08af54;

label_0x08af50: ;
    *(v8 + 0xddb) = 0;
    if ((*stack_chk_guard) != v8) goto label_0x08b274;
    return arg1;

label_0x08af70: ;
    r6 = [(id)g_data_0x88cff0 allObjects];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x60 objects:&local_0x120 count:16];
    if (!r7) goto label_0x08b1d8;

label_0x08afa8: ;
    if ((*v8) == g_data_0x88c000) goto label_0x08afb8;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x08afb8: ;
    if (!v8[0]) goto label_0x08b048;
    r9 = [v8[0] leaving];
    if ((r9 & 1)) goto label_0x08b048;
    r10 = [v8[0] presentation];
    r11 = [(id)r10 view];
    r12 = [v8[0] controller];
    if (!r11) goto label_0x08b034;
    r13 = [(id)r11 window];
    if (!r13) goto label_0x08b02c;
    r14 = [(id)r11 isHidden];
    if (!r14) goto label_0x08b054;

label_0x08b02c: ;

label_0x08b030: ;

label_0x08b034: ;

label_0x08b038: ;
    if (!1) goto label_0x08b1cc;
    if ((0 + 1) < r7) goto label_0x08afac;
    goto label_0x08b1b8;
    r15 = [(id)r11 alpha];
    if (d8 == d12) goto label_0x08b034;
    r16 = [(id)r12 isViewLoaded];
    if (!r16) goto label_0x08b034;
    r17 = [(id)r12 view];
    r18 = [(id)r17 window];
    if (!r18) goto label_0x08b0c8;
    r19 = [(id)r12 view];
    r20 = [(id)r19 isHidden];
    if (!(r20 & 1)) goto label_0x08b0d0;
    goto label_0x08b030;
    goto label_0x08b038;

label_0x08b0d0: ;
    r21 = [(id)r12 view];
    r22 = [(id)r21 alpha];
    if (d8 > d12) goto label_0x08b034;
    r23 = [(id)r11 bounds];
    r24 = [(id)r11 window];
    r25 = [(id)r11 convertRect:r24 toView:v3];
    r26 = DY_SDK_CALL(CGRectIsEmpty, r24, r24);
    if ((r26 & 1)) goto label_0x08b034;
    r27 = [(id)r11 window];
    r28 = [(id)r27 bounds];
    r29 = DY_SDK_CALL(CGRectIntersectsRect, r28, r24);
    if (!r29) goto label_0x08b038;
    r30 = [TKKSRuntime safeBoolFrom:r12 selectors:@[@"isCommentVCShowing"] defaultValue:0];
    if ((r30 & 1)) goto label_0x08b190;
    r31 = [TKKSRuntime safeBoolFrom:r12 selectors:@[@"isCommentListShowing"] defaultValue:0];
    if (!r31) goto label_0x08b1a0;
    r32 = hook_or_fn_0x08ade0(1, r12, @[@"isCommentListShowing"]);
    goto label_0x08b03c;
    goto label_0x08b03c;
    r33 = [(id)r6 countByEnumeratingWithState:&local_0x60 objects:&local_0x120 count:16];
    if (r33) goto label_0x08afa8;
    goto label_0x08b1dc;
    if (1) goto label_0x08b1e0;
    goto label_0x08b268;

label_0x08b1d8: ;

label_0x08b1e0: ;
    if (!0) goto label_0x08b268;
    g_data_0x88bddb = 1;
    r34 = [0 collapseRail];
    r35 = [(id)g_data_0x88cff0 allObjects];
    r36 = [(id)r35 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (!r36) goto label_0x08b264;

label_0x08b224: ;
    if ((*v8) == g_data_0x88c000) goto label_0x08b234;
    r37 = DY_SDK_CALL(objc_enumerationMutation, r35);
    if ((*v8)[0] == 0) goto label_0x08b24c;
    r38 = [(*v8)[0] setExpanded:0];
    if ((0 + 1) < r36) goto label_0x08b228;
    r39 = [(id)r35 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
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
    r1 = [arg0[0x20] handle];
    r2 = [(id)r1 setTransform:&local_0x0];
    r3 = [arg0[0x20] handle];
    r4 = [(id)r3 setAlpha:1];
    return r3;
}

// [0x08b2c4..0x08b30c]
DYVal hook_or_fn_0x08b2c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x30;
    r1 = DY_SDK_CALL(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(CGAffineTransformConcat, &local_0x30, &local_0x0, arg2, arg3);
    r4 = [arg0[0x20] setTransform:&local_0x30];
    r5 = [arg0[0x20] setAlpha:0.0];
    return r5;
}

// [0x08b30c..0x08b368]
DYVal hook_or_fn_0x08b30c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x30;
    r1 = DY_SDK_CALL(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(CGAffineTransformConcat, &local_0x30, &local_0x0, arg2, arg3);
    r4 = [arg0[0x20] setTransform:&local_0x30];
    r5 = [arg0[0x20] setAlpha:0.0];
    return r5;
}

// [0x08b368..0x08b4c4]
DYVal hook_or_fn_0x08b368(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x40, local_0x78;
    DYVal stack_chk_guard, v8;
    r1 = [arg0[0x20] count];
    if (0 >= r1) goto label_0x08b40c;
    r2 = [arg0[0x20] objectAtIndexedSubscript:0];
    r3 = [(id)r2 setTransform:&local_0x40];
    r4 = [arg0[0x28] objectAtIndexedSubscript:0];
    r5 = [(id)r4 doubleValue];
    r6 = [arg0[0x20] objectAtIndexedSubscript:0];
    r7 = [(id)r6 setAlpha:CGAffineTransformIdentity[0x20]];
    goto label_0x08b390;
    r8 = [arg0[0x30] countByEnumeratingWithState:&local_0x0 objects:&local_0x78 count:16];
    if (!r8) goto label_0x08b468;

label_0x08b424: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x08b434;
    r9 = DY_SDK_CALL(objc_enumerationMutation, arg0[0x30]);
    r10 = [(*v8)[0] setTransform:&local_0x40];
    r11 = [(*v8)[0] setAlpha:1];
    if ((0 + 1) < r8) goto label_0x08b428;
    r12 = [arg0[0x30] countByEnumeratingWithState:&local_0x0 objects:&local_0x78 count:16];
    if (r12) goto label_0x08b424;
    if (!*(arg0 + 0x38)) goto label_0x08b4ac;
    r13 = [(id)*(arg0 + 0x38) collapseGeneration];
    if (r13 != arg0[0x40]) goto label_0x08b4ac;
    r14 = [(id)*(arg0 + 0x38) collapsingRail];
    if (!r14) goto label_0x08b4ac;
    g_data_0x88bddb = 1;
    r15 = [(id)*(arg0 + 0x38) setExpanded:0];
    r16 = [(id)*(arg0 + 0x38) cancelRailCollapse];
    r17 = [(id)*(arg0 + 0x38) syncRail];
    if ((*stack_chk_guard) != 0x88b000) goto label_0x08b4c0;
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
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x38), (arg1 + 0x38), arg2, arg3);
}

// [0x08b4e8..0x08b514]
DYVal hook_or_fn_0x08b4e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20] setTransform:&local_0x0];
    r2 = [arg0[0x20] setAlpha:arg0[0x28]];
    return r2;
}

// [0x08b514..0x08b53c]
DYVal hook_or_fn_0x08b514(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20] setTransform:&local_0x0];
    r2 = [arg0[0x20] setAlpha:1];
    return r2;
}

// [0x08b53c..0x08b5d0] // Keys: DYInsDYskinHomeRailEnabled | Refs: NSUserDefaults, TKKSConfig
DYVal hook_or_fn_0x08b53c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 boolForKey:@"DYInsDYskinHomeRailEnabled"];
    if (!r2) goto label_0x08b5b4;
    r3 = [TKKSConfig shared];
    r4 = [(id)r3 homeRailAutoCollapse];
    if ((r4 & 1)) goto label_0x08b5ac;
    r5 = [(id)r3 homeRailGlassEnabled];
    if ((r5 & 1)) goto label_0x08b5ac;
    r6 = [(id)r3 homeRailVerticalOffset];
    if (r6) goto label_0x08b5ac;
    r7 = [(id)r3 homeRailIconStyle];
    if (!r7) goto label_0x08b5c0;

label_0x08b5ac: ;

label_0x08b5b4: ;
    return 1;

label_0x08b5c0: ;
    r8 = [(id)r3 homeRailHasIconChoices];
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
    r1 = [TKKSRuntime safeObjectFrom:arg0 selectors:@[@"context"]];
    r2 = [TKKSRuntime safeStringFrom:r1 selectors:@[@"enterFrom"]];
    r3 = [TKKSRuntime safeObjectFrom:arg0 selectors:@[@"outerPageContext"]];
    r4 = [TKKSRuntime safeObjectFrom:r3 selectors:@[@"feedTableViewController"]];
    r5 = [TKKSRuntime safeStringFrom:r4 selectors:@[@"awesst_enterFrom", @"enterFrom"]];
    r6 = [TKKSRuntime safeStringFrom:arg0 selectors:@[@"enterFrom"]];
    r7 = [(id)r2 isEqualToString:@"others_homepage"];
    if ((r7 & 1)) goto label_0x08b6d8;
    r8 = [(id)r5 isEqualToString:@"others_homepage"];
    if ((r8 & 1)) goto label_0x08b6d8;
    r9 = [(id)r6 isEqualToString:@"others_homepage"];
    if (!(r9 & 1)) goto label_0x08b710;

label_0x08b6d8: ;
    goto label_0x08b6fc;

label_0x08b6f8: ;
    return 0;
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, DY_SDK_CALL(NSClassFromString, @"AWESearchVideoFeedTableViewController"));
    if (!(r10 & 1)) goto label_0x08b74c;
    goto label_0x08b6dc;

label_0x08b74c: ;
    r11 = [(id)r2 isEqualToString:@"personal_homepage"];
    if ((r11 & 1)) goto label_0x08b780;
    r12 = [(id)r5 isEqualToString:@"personal_homepage"];
    if (!(r12 & 1)) goto label_0x08b78c;

label_0x08b780: ;
    goto label_0x08b79c;

label_0x08b78c: ;
    r13 = [(id)r6 isEqualToString:@"personal_homepage"];

label_0x08b79c: ;
    r14 = [(id)arg0 viewIfLoaded];
    r15 = [(id)arg1 viewIfLoaded];
    if (!r15) goto label_0x08b804;
    if (arg1 == arg0) goto label_0x08b814;
    r16 = [(id)arg1 viewIfLoaded];
    r17 = [(id)r14 isDescendantOfView:r16];
    if (!(r17 & 1)) goto label_0x08b80c;
    goto label_0x08b818;
    goto label_0x08b814;

label_0x08b818: ;
    r18 = DY_SDK_CALL(objc_opt_isKindOfClass, r4);
    if (0) goto label_0x08b84c;
    if ((r18 & 1)) goto label_0x08b84c;
    r19 = [TKKSRuntime safeBoolFrom:arg0 selectors:@[@"isInDetailFeed"] defaultValue:0];

label_0x08b84c: ;
    if (!((0 != 0) ? 0 : arg0)) goto label_0x08ba38;

label_0x08b870: ;
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, ((0 != 0) ? 0 : arg0));
    if ((r20 & 1)) goto label_0x08ba6c;
    r21 = DY_SDK_CALL(objc_opt_isKindOfClass, ((0 != 0) ? 0 : arg0), DY_SDK_CALL(NSClassFromString, @"AWEProfilePostDetailContainerViewController"));
    if (!(v8 & 1)) goto label_0x08bb2c;
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, ((0 != 0) ? 0 : arg0), DY_SDK_CALL(NSClassFromString, @"AWEProfilePostDetailContainerViewController"));
    if (!(r22 & 1)) goto label_0x08b96c;
    r23 = [TKKSRuntime safeStringFrom:((0 != 0) ? 0 : arg0) selectors:@[@"awesst_enterFrom", @"enterFrom"]];
    r24 = [(id)r23 isEqualToString:@"others_homepage"];
    if (r24) goto label_0x08ba74;
    r25 = [TKKSRuntime safeStringFrom:((0 != 0) ? 0 : arg0) selectors:@[@"enterFrom"]];
    r26 = [TKKSRuntime safeStringFrom:((0 != 0) ? 0 : arg0) selectors:@[@"referString"]];
    r27 = hook_or_fn_0x08bd38(r23, DY_SDK_CALL(NSClassFromString, @"AWEProfilePostDetailContainerViewController"), ((0 != 0) ? 0 : arg0), @[@"referString"]);
    if ((r27 & 1)) goto label_0x08b940;
    r28 = hook_or_fn_0x08bd38(r25, DY_SDK_CALL(NSClassFromString, @"AWEProfilePostDetailContainerViewController"), ((0 != 0) ? 0 : arg0), @[@"referString"]);
    if ((r28 & 1)) goto label_0x08b940;
    r29 = hook_or_fn_0x08bd38(r26, DY_SDK_CALL(NSClassFromString, @"AWEProfilePostDetailContainerViewController"), ((0 != 0) ? 0 : arg0), @[@"referString"]);
    if (!(r29 & 1)) goto label_0x08b990;

label_0x08b940: ;
    if (!(0 & 1)) goto label_0x08ba88;

label_0x08b96c: ;
    r30 = [((0 != 0) ? 0 : arg0) parentViewController];
    if (r30) goto label_0x08b870;
    goto label_0x08ba38;

label_0x08b990: ;
    r31 = [(id)r30 navigationController];
    r32 = [(id)r31 viewControllers];
    r33 = [(id)r32 indexOfObjectIdenticalTo:r30];
    if ((r32 != 0) == 1) goto label_0x08ba2c;
    if (!r33) goto label_0x08ba2c;
    r34 = [(id)r32 objectAtIndexedSubscript:(r33 - 1)];
    r35 = DY_SDK_CALL(objc_opt_isKindOfClass, r34, DY_SDK_CALL(NSClassFromString, @"AWEUserDetailViewControllerV2"), (r33 - 1));

label_0x08ba2c: ;
    goto label_0x08b948;

label_0x08ba38: ;
    if (!(1 & 1)) goto label_0x08bb08;
    if (!(r18 & 1)) goto label_0x08baa0;
    r36 = [TKKSRuntime safeStringFrom:r4 selectors:@[@"referString"]];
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
    r37 = [TKKSRuntime safeStringFrom:arg0 selectors:@[@"referString"]];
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
    r42 = [(id)r35 length];
    if (r42) goto label_0x08bb20;
    r43 = [(id)r25 length];
    if (!(1 & 1)) goto label_0x08bb34;

label_0x08bb2c: ;
    goto label_0x08bb98;

label_0x08bb34: ;
    r44 = [((r43 == 0) ? r6 : r25) isEqualToString:@"homepage_hot"];
    if ((r44 & 1)) goto label_0x08bb94;
    r45 = [((r43 == 0) ? r6 : r25) isEqualToString:@"homepage_familiar"];
    if ((r45 & 1)) goto label_0x08bb94;
    r46 = [((r43 == 0) ? r6 : r25) isEqualToString:@"homepage_follow"];
    if ((r46 & 1)) goto label_0x08bb94;
    r47 = [((r43 == 0) ? r6 : r25) isEqualToString:@"homepage_fresh"];
    if ((r47 & 1)) goto label_0x08bb94;
    r48 = [((r43 == 0) ? r6 : r25) isEqualToString:@"homepage_hangout"];
    if ((r48 & 1)) goto label_0x08bb94;
    r49 = [((r43 == 0) ? r6 : r25) isEqualToString:@"homepage_mediumvideo"];
    if (!(r49 & 1)) goto label_0x08bbc0;

label_0x08bb94: ;
    goto label_0x08b6dc;

label_0x08bba8: ;
    r50 = hook_or_fn_0x08bd38(r1);
    goto label_0x08baf8;

label_0x08bbc0: ;
    r51 = [(id)r1 hasPrefix:@"homepage_"];
    if ((r51 & 1)) goto label_0x08bc74;
    if (!arg0) goto label_0x08bc54;

label_0x08bc08: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AFDFamiliarViewController")) goto label_0x08bc18;
    r52 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(NSClassFromString, @"AFDFamiliarViewController"));
    if ((r52 & 1)) goto label_0x08bc70;

label_0x08bc18: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEFamiliarTabSlidingViewController")) goto label_0x08bc28;
    r53 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(NSClassFromString, @"AWEFamiliarTabSlidingViewController"));
    if ((r53 & 1)) goto label_0x08bc70;

label_0x08bc28: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEFeedContainerViewController")) goto label_0x08bc38;
    r54 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(NSClassFromString, @"AWEFeedContainerViewController"));
    if ((r54 & 1)) goto label_0x08bc70;

label_0x08bc38: ;
    r55 = [(id)arg0 parentViewController];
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
    if (d0 ls 0.05) goto label_0x08bd20;

label_0x08bcb4: ;
    r2 = hook_or_fn_0x44d0c8();
    if (!r2) goto label_0x08bd04;
    if (!arg1) goto label_0x08bcd8;
    r3 = [(id)arg1 class];
    r4 = DY_SDK_CALL(NSStringFromClass, r3);
    goto label_0x08bce0;

label_0x08bcd8: ;

label_0x08bce0: ;
    r5 = [@"" containsString:@"AFDStory"];
    if ((r5 & 1)) goto label_0x08bd00;
    r6 = [@"" containsString:@"Story25Feed"];
    if (!(r6 & 1)) goto label_0x08bd0c;

label_0x08bd04: ;
    goto label_0x08bd24;

label_0x08bd0c: ;
    r7 = [0 containsString:@"Moment"];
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
    r1 = [(id)arg0 isEqualToString:@"general_search"];
    if ((r1 & 1)) goto label_0x08bda8;
    r2 = [(id)arg0 isEqualToString:@"video_search"];
    if ((r2 & 1)) goto label_0x08bda8;
    r3 = [(id)arg0 isEqualToString:@"general_search_inner"];
    if ((r3 & 1)) goto label_0x08bda8;
    r4 = [(id)arg0 isEqualToString:@"search_result"];
    if ((r4 & 1)) goto label_0x08bda8;
    r5 = [(id)arg0 isEqualToString:@"search_result_all_video"];
    if ((r5 & 1)) goto label_0x08bda8;
    r6 = [(id)arg0 isEqualToString:@"search_result_video_video"];
    if (!(r6 & 1)) goto label_0x08bdbc;

label_0x08bda8: ;
    return 1;

label_0x08bdbc: ;
    r7 = [(id)arg0 isEqualToString:@"search_middle_page"];
    goto label_0x08bdac;

label_0x08bdac: ;
    return (DYVal)DYVal();
}

// [0x08bdd0..0x08bea4] // Refs: TKKSConfig
DYVal hook_or_fn_0x08bdd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    if (!*(arg0 + 0x20)) goto label_0x08be98;
    r1 = [(id)*(arg0 + 0x20) setBootstrapPending:0];
    r2 = DY_SDK_CALL(CFAbsoluteTimeGetCurrent, r1, arg1, 0, arg3);
    r3 = [(id)*(arg0 + 0x20) setBootstrapDeadline:0];
    r4 = [(id)*(arg0 + 0x20) syncRailForReveal:0];
    r5 = [TKKSConfig shared];
    r6 = [(id)r5 homeRailGlassPerItem];
    if (!(r6 & 1)) goto label_0x08be50;
    r7 = [(id)*(arg0 + 0x20) elementPlates];
    r8 = [(id)r7 count];
    if (!r8) goto label_0x08be90;
    goto label_0x08be98;

label_0x08be50: ;
    r9 = [(id)*(arg0 + 0x20) actionPlate];
    if (!r9) goto label_0x08be8c;
    r10 = [(id)*(arg0 + 0x20) actionPlate];
    r11 = [(id)r10 isHidden];
    if ((r11 & 1)) goto label_0x08be90;
    goto label_0x08be98;

label_0x08be90: ;
    r12 = [(id)*(arg0 + 0x20) scheduleBootstrapRetry];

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
    r1 = [super init];
    if (!r1) goto label_0x08444c;
    r2 = [[TKKSHomeNativePresentation alloc] init];
    *(r1 + 0x28) = r2;
    r3 = [NSMutableDictionary dictionary];
    *(r1 + 0x60) = r3;
    r4 = [NSMutableDictionary dictionary];
    *(r1 + 0x68) = r4;
    r5 = [NSMutableDictionary dictionary];
    *(r1 + 0x70) = r5;
    r6 = [TKKSConfig shared];
    r7 = [(id)r6 homeRailAutoCollapse];
    *(r1 + 0xe) = g_data_0x88bddb;
    if (g_data_0x88cff0) goto label_0x08438c;
    r8 = [NSHashTable weakObjectsHashTable];
    g_data_0x88cff0 = r8;
    r9 = [(id)g_data_0x88cff0 addObject:r1];
    r10 = NSNotificationCenter.defaultCenter;
    r11 = [(id)r10 addObserver:r1 selector:@selector(syncRail) name:@"TKKSConfigDidChangeNotification" object:0];
    r12 = NSNotificationCenter.defaultCenter;
    r13 = [(id)r12 addObserver:r1 selector:@selector(syncRailLive) name:@"DIInsRightStackLiveDidChangeNotification" object:0];
    r14 = NSNotificationCenter.defaultCenter;
    r15 = [(id)r14 addObserver:r1 selector:@selector(handleAdjustHUDStateChanged) name:@"DIInsRightStackHUDStateDidChangeNotification" object:0];
    r16 = NSNotificationCenter.defaultCenter;
    r17 = [(id)r16 addObserver:r1 selector:@selector(syncRail) name:(*UIAccessibilityVoiceOverStatusDidChangeNotification) object:0];
    return r1;

label_0x08438c: ;
label_0x08444c: ;
    return (id)DYVal();
}

// [0x08445c..0x08453c]
- (void)handleAdjustHUDStateChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = [self controller];
    if (!r1) goto label_0x084530;
    r2 = [(id)r1 isViewLoaded];
    if (!r2) goto label_0x084530;
    r3 = [(id)r1 view];
    r4 = [(id)r3 window];
    if (!r4) goto label_0x084530;
    r5 = hook_or_fn_0x45e720(r3);
    if (!r5) goto label_0x084500;
    r6 = hook_or_fn_0x08aeac(r5);
    g_data_0x88bddb = 0;
    r7 = [self collapseGeneration];
    r8 = [self setCollapseGeneration:(r7 + 1)];
    r9 = [self cancelRailCollapse];
    r10 = [self expanded];
    if ((r10 & 1)) goto label_0x084530;
    r11 = [self setExpanded:1];
    r12 = [self syncRailForReveal:0];
    goto label_0x084530;
    r13 = [TKKSConfig shared];
    r14 = [(id)r13 homeRailAutoCollapse];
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
    r1 = [self controller];
    if (!r1) goto label_0x084698;
    r2 = [(id)r1 isViewLoaded];
    if (!r2) goto label_0x084698;
    r3 = [(id)r1 view];
    r4 = [(id)r3 window];
    if (!r4) goto label_0x084698;
    r5 = [TKKSConfig shared];
    r6 = [(id)r5 homeRailGlassEnabled];
    if (!r6) goto label_0x084618;
    r7 = hook_or_fn_0x4509b4(r6, v30);
    if ((r7 & 1)) goto label_0x084618;
    r8 = hook_or_fn_0x44d0c8(r7, v30);
    if ((r8 & 1)) goto label_0x084618;
    r9 = DY_SDK_CALL(objc_getAssociatedObject, r1, g_data_0x88a2b8);
    if (r9) goto label_0x084608;
    r10 = hook_or_fn_0x08cbcc(r1, g_data_0x88a2b8);
    r11 = DY_SDK_CALL(objc_getAssociatedObject, r1, g_data_0x88a2b8);

label_0x084608: ;
    r12 = [(id)r11 applyLiveRightStack];
    r13 = hook_or_fn_0x08380c(r1, @"rightContainerView");
    if (!r13) goto label_0x084690;
    r14 = [(id)r13 window];
    if (!r14) goto label_0x084690;
    r15 = [(id)r13 isHidden];
    if ((r15 & 1)) goto label_0x084690;
    r16 = [(id)r5 homeRailGlassEnabled];
    if (!r16) goto label_0x084690;
    r17 = [self layoutRailPlatesBehind:r13];
    *&local_0x28 = /* weak */ self;
    r18 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, r13);
    return;

label_0x084618: ;
label_0x084690: ;
label_0x084698: ;
    return;
}

// [0x0846a4..0x084700]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self visibilityLink];
    r2 = [(id)r1 invalidate];
    r3 = [self setVisibilityLink:0];
    r4 = NSNotificationCenter.defaultCenter;
    r5 = [(id)r4 removeObserver:self];
    r6 = [super dealloc];
    return;
}

// [0x084700..0x0847f4] // Keys: tkks.rail.collapse
- (void)cancelRailCollapse {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = [self collapsingRail];
    if (!r1) goto label_0x0847ec;
    r2 = [self setCollapsingRail:0];
    r3 = [self collapseGeneration];
    r4 = [self setCollapseGeneration:(r3 + 1)];
    r5 = [self presentation];
    r6 = [(id)r5 view];
    r7 = [(id)r6 layer];
    r8 = [(id)r7 removeAnimationForKey:@"tkks.rail.collapse"];
    r9 = [self actionPlate];
    r10 = [(id)r9 layer];
    r11 = [(id)r10 removeAnimationForKey:@"tkks.rail.collapse"];
    r12 = [self handle];
    r13 = [(id)r12 layer];
    r14 = [(id)r13 removeAnimationForKey:@"tkks.rail.collapse"];
    return;

label_0x0847ec: ;
    return;
}

// [0x0847f4..0x084830]
- (void)suspendRailDecorations {
    DYVal r1, r2, r3;
    r1 = [self cancelRailCollapse];
    r2 = [self handle];
    r3 = [(id)r2 setHidden:1];
    [self hideRailPlates];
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
    r1 = [self railActiveStates];
    r2 = [(id)r1 removeAllObjects];
    r3 = [self railInactiveStreak];
    r4 = [(id)r3 removeAllObjects];
    r5 = [self setFavoriteManualActive:0];
    r6 = [self setBootstrapRetryCount:0];
    r7 = [self setBootstrapDeadline:0];
    r8 = [self setRailShowStreak:0];
    r9 = [self cancelRailCollapse];
    r10 = [TKKSConfig shared];
    r11 = [(id)r10 homeRailAutoCollapse];
    r12 = [self setExpanded:0];
    r13 = [self collapseGeneration];
    r14 = [self setCollapseGeneration:(r13 + 1)];
    r15 = [self presentation];
    r16 = [(id)r15 restore];
    r17 = [self interactionTap];
    r18 = [(id)r17 view];
    r19 = [self interactionTap];
    r20 = [(id)r18 removeGestureRecognizer:r19];
    r21 = [self handle];
    r22 = [(id)r21 setHidden:1];
    r23 = [self controller];
    r24 = hook_or_fn_0x08380c(r23, @"rightContainerView", 1);
    if (!r24) goto label_0x084998;
    r25 = [(id)r24 window];
    if (!r25) goto label_0x084994;
    r26 = [(id)r24 isHidden];
    if (!r26) goto label_0x084a1c;

label_0x084998: ;
    r27 = [self hideRailPlates];

label_0x0849a0: ;
    r28 = [self stopVisibilityTracking];
    r29 = [self railIcons];
    r30 = [(id)r29 allValues];
    r31 = [(id)r30 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r31) goto label_0x084a04;

label_0x0849d8: ;
    if ((*v8) == (*v8)) goto label_0x0849e8;
    r32 = DY_SDK_CALL(objc_enumerationMutation, r30);
    r33 = [(*v8)[0] clearIcon];
    if ((0 + 1) < r31) goto label_0x0849dc;
    r34 = [(id)r30 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r34) goto label_0x0849d8;
    if ((*stack_chk_guard) != (*v8)) goto label_0x084a38;
    return;
    r35 = [(id)r24 alpha];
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
    r1 = [self controller];
    if (!r1) goto label_0x084c28;
    r2 = [self controller];
    r3 = hook_or_fn_0x08380c(r2, @"rightContainerView");
    if (!r3) goto label_0x084c24;
    r4 = [(id)r3 isHidden];
    if ((r4 & 1)) goto label_0x084c24;
    r5 = DY_SDK_CALL(CFAbsoluteTimeGetCurrent, r4, @"rightContainerView");
    r6 = [self setBootstrapDeadline:v2];
    r7 = [TKKSConfig shared];
    r8 = [(id)r7 homeRailGlassPerItem];
    r9 = [self presentation];
    r10 = [(id)r9 view];
    if (r10 == r3) goto label_0x084b50;
    r11 = [self syncRailForReveal:0];

label_0x084b00: ;
    if (!(r8 & 1)) goto label_0x084b20;
    r12 = [self elementPlates];
    r13 = [(id)r12 count];
    goto label_0x084c08;

label_0x084b20: ;
    r14 = [(id)v0 actionPlate];
    if (!r14) goto label_0x084c04;
    r15 = [self actionPlate];
    r16 = [(id)r15 isHidden];
    goto label_0x084c08;

label_0x084b50: ;
    if (!(r14 & 1)) goto label_0x084c38;
    r17 = [self elementPlates];
    r18 = [(id)r17 count];
    if (!r18) goto label_0x084af4;
    r19 = [self elementPlates];
    r20 = [(id)r19 allKeys];
    r21 = [(id)r20 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r21) goto label_0x084bfc;

label_0x084ba0: ;
    if ((*v8) == (*v8)) goto label_0x084bb0;
    r22 = DY_SDK_CALL(objc_enumerationMutation, r20);
    r23 = [self elementPlates];
    r24 = [(id)r23 objectForKeyedSubscript:(*v8)[0]];
    if (!r24) goto label_0x084c64;
    r25 = [(id)r24 isHidden];
    if ((r25 & 1)) goto label_0x084c64;
    if ((0 + 1) < r21) goto label_0x084ba4;
    r26 = [(id)r20 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r26) goto label_0x084ba0;
    goto label_0x084cb8;

label_0x084c04: ;
    if (w8 != 1) goto label_0x084c20;
    r27 = [self scheduleBootstrapRetry];
    if ((*stack_chk_guard) != v8) goto label_0x084cf0;
    return;

label_0x084c38: ;
    r28 = [(id)v0 actionPlate];
    if (!r28) goto label_0x084af4;
    r29 = [self actionPlate];
    r30 = [(id)r29 isHidden];
    if (!(r30 & 1)) goto label_0x084c6c;
    goto label_0x084af4;

label_0x084c6c: ;
    r31 = [self actionPlate];
    r32 = [(id)r31 superview];
    r33 = [(id)r3 superview];
    if (r32 != r33) goto label_0x084af4;
    r34 = [(id)r7 homeRailGlassEnabled];
    if (!r34) goto label_0x084ce8;
    r35 = [self platesSuppressed];
    if ((r35 & 1)) goto label_0x084ce8;
    r36 = [self expanded];
    if (!r36) goto label_0x084ce8;
    r37 = [self collapsingRail];
    if ((r37 & 1)) goto label_0x084ce8;
    r38 = [self layoutRailPlatesBehind:r3];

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
    r1 = [self handle];
    if (r1) goto label_0x084efc;
    r2 = [UIButton buttonWithType:0];
    r3 = [(id)r2 setAccessibilityLabel:@"展开视频互动"];
    r4 = [(id)r2 addTarget:self action:@selector(expandRail) forControlEvents:64];
    r5 = hook_or_fn_0x083734(r4, v30, self, @selector(expandRail));
    r6 = [(id)r5 setFrame:CGRectMake(25, 9, 36, 34)];
    r7 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:@selector(expandRail)];
    r8 = [UIImage systemImageNamed:@"chevron.left" withConfiguration:r7];
    r9 = [[UIImageView alloc] initWithImage:r8];
    r10 = [(id)r9 setFrame:CGRectMake(4, 10, 11, 14)];
    r11 = [UIColor colorWithWhite:r8 alpha:r7];
    r12 = [(id)r9 setTintColor:r11];
    r13 = [(id)r9 setContentMode:4];
    r14 = [(id)r5 contentView];
    r15 = [(id)r14 addSubview:r9];
    r16 = [(id)r2 addSubview:r5];
    r17 = [(id)r9 image];
    r18 = [[UIImageView alloc] initWithImage:r17];
    r19 = [UIColor whiteColor];
    r20 = [(id)r18 setTintColor:r19];
    r21 = [UIColor colorWithWhite:r19 alpha:r7];
    r22 = [(id)r18 setBackgroundColor:r21];
    r23 = [(id)r18 setContentMode:4];
    r24 = [(id)r18 layer];
    r25 = [(id)r24 setCornerRadius:9];
    r26 = [(id)r5 frame];
    r27 = [(id)r18 setFrame:CGRectMake(9, 0.45, 11, 14)];
    r28 = [(id)r2 addSubview:r18];
    r29 = [self setHandle:r2];

label_0x084efc: ;
    r30 = [self handle];
    r31 = [(id)r30 superview];
    if (r31 == installHandleInView) goto label_0x084f44;
    r32 = [self handle];
    r33 = [installHandleInView addSubview:r32];

label_0x084f44: ;
    return;
}

// [0x084f50..0x0850dc]
- (id)railPlates {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 homeRailGlassPerItem];
    r3 = [NSMutableArray arrayWithCapacity:8];
    if (!(r2 & 1)) goto label_0x08501c;
    r4 = [self elementPlates];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r5) goto label_0x0850bc;

label_0x084fc0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x084fd0;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = [self elementPlates];
    r8 = [(id)r7 objectForKeyedSubscript:(*v8)[0]];
    if (!r8) goto label_0x085000;
    r9 = [(id)r3 addObject:r8];
    if ((0 + 1) < r5) goto label_0x084fc4;
    r10 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r10) goto label_0x084fc0;
    goto label_0x0850bc;

label_0x08501c: ;
    r11 = [self actionPlate];
    if (!r11) goto label_0x085050;
    r12 = [self actionPlate];
    r13 = [(id)r3 addObject:r12];

label_0x085050: ;
    r14 = [self elementPlates];
    r15 = [(id)r14 objectForKeyedSubscript:@"__tkks_avatar__"];
    if (!r15) goto label_0x085084;
    r16 = [(id)r3 addObject:r15];

label_0x085084: ;
    r17 = [self elementPlates];
    r18 = [(id)r17 objectForKeyedSubscript:@"__tkks_music__"];
    if (!r18) goto label_0x0850b8;
    r19 = [(id)r3 addObject:r18];
    if ((*stack_chk_guard) != v8) goto label_0x0850d8;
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
    r1 = [self actionPlate];
    r2 = [(id)r1 setHidden:1];
    r3 = [self elementPlates];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x085178;

label_0x085124: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x085134;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = [self elementPlates];
    r7 = [(id)r6 objectForKeyedSubscript:(*v8)[0]];
    r8 = [(id)r7 setHidden:1];
    if ((0 + 1) < r4) goto label_0x085128;
    r9 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r9) goto label_0x085124;
    r10 = [self setRailPlatesHidden:1];
    if ((*stack_chk_guard) != (*v8)) goto label_0x085194;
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
    r1 = [self visibilityLink];
    r2 = [(id)r1 invalidate];
    r3 = [self setVisibilityLink:0];
    [self setVisibilityView:0];
    return;
}

// [0x0851d4..0x0852a0]
- (void)startVisibilityTracking:(id)startVisibilityTracking {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!startVisibilityTracking) goto label_0x085290;
    r1 = [self visibilityLink];
    if (!r1) goto label_0x085220;
    r2 = [self visibilityView];
    if (r2 == startVisibilityTracking) goto label_0x085294;
    r3 = [self stopVisibilityTracking];
    r4 = [self setVisibilityView:startVisibilityTracking];
    r5 = [CADisplayLink displayLinkWithTarget:self selector:@selector(tickRailVisibility)];
    r6 = [(id)r5 setPreferredFramesPerSecond:15];
    r7 = [NSRunLoop mainRunLoop];
    r8 = [(id)r5 addToRunLoop:r7 forMode:(*NSRunLoopCommonModes)];
    r9 = [self setVisibilityLink:r5];
    goto label_0x085294;
    r10 = [self stopVisibilityTracking];

label_0x085294: ;
    return;

label_0x085220: ;
label_0x085290: ;
    return;
}

// [0x0852a0..0x085384]
- (void)refreshRailIcons {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [self visibilityView];
    if (!r1) goto label_0x085378;
    r2 = [self controller];
    r3 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"context"]];
    r4 = [TKKSRuntime safeObjectFrom:r3 selectors:@[@"model"]];
    if (!r4) goto label_0x08532c;
    goto label_0x085364;

label_0x08532c: ;
    r5 = [self controller];
    r6 = [TKKSRuntime safeObjectFrom:r5 selectors:@[@"model"]];
    if (!r6) goto label_0x085374;
    r7 = [self styleRailIcons:r1 model:r6];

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
    r1 = [self visibilityView];
    if (!r1) goto label_0x08541c;
    r2 = [(id)r1 window];
    if (!r2) goto label_0x085424;
    r3 = [self collapsingRail];
    if ((r3 & 1)) goto label_0x085428;
    r4 = [self controller];
    r5 = hook_or_fn_0x08bc84(r1, r4);
    if (!r5) goto label_0x08544c;
    r6 = [self hideRailPlates];
    r7 = [self handle];
    r8 = [(id)r7 setHidden:1];
    goto label_0x085428;

label_0x08541c: ;
    r9 = [(id)r7 hideRailPlates];
    r10 = [(id)r7 stopVisibilityTracking];
    if ((*stack_chk_guard) != v8) goto label_0x085844;
    return;

label_0x08544c: ;
    r11 = [(id)v0 platesSuppressed];
    if (!r11) goto label_0x085460;
    r12 = [(id)r7 hideRailPlates];
    goto label_0x085428;
    r13 = hook_or_fn_0x08c67c(r1);
    r14 = [(id)r1 isHidden];
    if (!r14) goto label_0x0854ac;
    r15 = [(id)r7 hiddenSince];
    r16 = DY_SDK_CALL(CFAbsoluteTimeGetCurrent, r15);
    if (d10 ls 0.0) goto label_0x0854b4;
    r17 = [(id)r7 hiddenSince];
    if ((d9 - d0) <= 0.35) goto label_0x0854bc;
    goto label_0x0854bc;
    goto label_0x0854b8;

label_0x0854b4: ;

label_0x0854b8: ;
    r18 = [(id)v0 setHiddenSince:v2];
    r19 = [(id)r1 isHidden];
    if (!(r19 & 1)) goto label_0x0854d0;
    goto label_0x0854e8;
    r20 = [(id)r1 alpha];

label_0x0854e8: ;
    if (((d0 > 0.02) & 1)) goto label_0x085508;
    if (d8 > 0.02) goto label_0x085508;
    r21 = [(id)r7 setRailShowStreak:0];
    goto label_0x085548;

label_0x085508: ;
    r22 = [(id)r7 railShowStreak];
    r23 = [(id)r7 setRailShowStreak:(r22 + 1)];
    r24 = [(id)r7 railPlatesHidden];
    if (!r24) goto label_0x085544;
    r25 = [(id)r7 plateHiddenSince];
    if (d0 <= 0.0) goto label_0x085544;
    r26 = [(id)r7 railShowStreak];
    goto label_0x085548;

label_0x085544: ;

label_0x085548: ;
    r27 = hook_or_fn_0x44d098();
    r28 = hook_or_fn_0x4509b4(r27);
    r29 = [(id)r1 transform];
    r30 = [(id)r7 lastRightTransform];
    r31 = DY_SDK_CALL(CGAffineTransformEqualToTransform, &local_0x80, &local_0x50);
    if (!r31) goto label_0x0855e8;
    r32 = [(id)r1 frame];
    r33 = DY_SDK_CALL(CGRectGetMidX, r32, &local_0x50);
    r34 = [(id)r7 lastRightFrame];
    r35 = DY_SDK_CALL(CGRectGetMidX, r34, &local_0x50);
    if ((d8 * d9) > 0.5) goto label_0x0855e8;
    r36 = [(id)r1 frame];
    r37 = DY_SDK_CALL(CGRectGetMidY, r36, &local_0x50);
    r38 = [(id)r7 lastRightFrame];
    r39 = DY_SDK_CALL(CGRectGetMidY, r38, &local_0x50);
    if ((d8 * d9) > 0.5) goto label_0x0855e8;
    r40 = [(id)r1 frame];
    r41 = DY_SDK_CALL(CGRectGetWidth, r40, &local_0x50);
    r42 = [(id)r7 lastRightFrame];
    r43 = DY_SDK_CALL(CGRectGetWidth, r42, &local_0x50);
    if ((d8 * d9) <= 0.5) goto label_0x085824;

label_0x0855e8: ;
    r44 = [(id)r7 plateHiddenSince];
    if (!1) goto label_0x085640;
    if (!((d0 > 0.0) & 1)) goto label_0x085650;
    r45 = [(id)r7 setPlateHiddenSince:v2];
    r46 = [(id)r7 bootstrapDeadline];
    r47 = DY_SDK_CALL(CFAbsoluteTimeGetCurrent, r46);
    r48 = [(id)r7 setBootstrapDeadline:v2];
    r49 = [(id)r7 layoutRailPlatesBehind:r1];
    goto label_0x085650;

label_0x085640: ;
    if (d9 hi (0.0 + 0.6)) goto label_0x085650;
    r50 = DY_SDK_CALL(CFAbsoluteTimeGetCurrent);
    r51 = [(id)r7 setPlateHiddenSince:v2];
    r52 = [(id)r7 railPlates];
    r53 = [(id)r52 countByEnumeratingWithState:&local_0x10 objects:&local_0xb0 count:16];
    if (!r53) goto label_0x0856e8;

label_0x085684: ;
    if ((*v8) == (*v8)) goto label_0x085694;
    r54 = DY_SDK_CALL(objc_enumerationMutation, r52);

label_0x085694: ;
    r55 = [v8[0] isHidden];
    if (1 != r55) goto label_0x0856b0;
    r56 = [v8[0] setHidden:r5];
    r57 = [v8[0] alpha];
    if (d0 <= d9) goto label_0x0856c8;
    r58 = [v8[0] setAlpha:d0];
    if ((0 + 1) < r53) goto label_0x085688;
    r59 = [(id)r52 countByEnumeratingWithState:&local_0x10 objects:&local_0xb0 count:16];
    if (r59) goto label_0x085684;
    goto label_0x0856ec;

label_0x0856e8: ;
    r60 = [(id)r7 setRailPlatesHidden:r5];
    if (!(d0 > 0.02)) goto label_0x08571c;
    r61 = [(id)r7 styleTickCounter];
    r62 = [(id)r7 setStyleTickCounter:(r61 + 1)];
    if (!(r61 & 1)) goto label_0x08571c;
    r63 = [(id)r7 refreshRailIcons];

label_0x08571c: ;
    r64 = [(id)r7 bootstrapDeadline];
    if (d0 <= 0.0) goto label_0x085744;
    r65 = DY_SDK_CALL(CFAbsoluteTimeGetCurrent, r64);
    r66 = [(id)r7 bootstrapDeadline];
    goto label_0x085748;

label_0x085744: ;

label_0x085748: ;
    if ((v8 & 1)) goto label_0x085784;
    r67 = [(id)r7 healTickCounter];
    r68 = [(id)r7 setHealTickCounter:(r67 + 1)];
    if (15) goto label_0x085784;
    r69 = [(id)r7 layoutRailPlatesBehind:r1];
    r70 = [(id)r7 plateHiddenSince];
    if (d0 <= 0.0) goto label_0x0857b4;
    r71 = DY_SDK_CALL(CFAbsoluteTimeGetCurrent, r70, r1);
    r72 = [(id)r7 plateHiddenSince];
    goto label_0x0857b8;

label_0x0857b4: ;

label_0x0857b8: ;
    r73 = [(id)r7 visibilityLink];
    r74 = [(id)r73 preferredFramesPerSecond];
    if (r74 == ((d8 != 0.98) ? 30 : ((1 != 0) ? 15 : v8))) goto label_0x085428;
    r75 = [(id)r7 visibilityLink];
    r76 = [(id)r75 setPreferredFramesPerSecond:((d8 != 0.98) ? 30 : ((1 != 0) ? 15 : v8))];
    goto label_0x085414;
    r77 = [(id)r1 frame];
    r78 = DY_SDK_CALL(CGRectGetHeight, r77, ((d8 != 0.98) ? 30 : ((1 != 0) ? 15 : v8)));
    r79 = [(id)r75 lastRightFrame];
    r80 = DY_SDK_CALL(CGRectGetHeight, r79, ((d8 != 0.98) ? 30 : ((1 != 0) ? 15 : v8)));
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
    r1 = [self bootstrapDeadline];
    if (layoutPerItemPlatesBehind != 0.0) goto label_0x08588c;
    r2 = DY_SDK_CALL(CFAbsoluteTimeGetCurrent, r1, v30, layoutPerItemPlatesBehind, host);
    r3 = [self setBootstrapDeadline:layoutPerItemPlatesBehind];

label_0x08588c: ;
    r4 = [self elementPlates];
    if (r4) goto label_0x0858c4;
    r5 = [NSMutableDictionary dictionary];
    r6 = [self setElementPlates:r5];

label_0x0858c4: ;
    r7 = [NSMutableSet set];
    r8 = [NSMutableArray array];
    r9 = host.window;
    if (!r9) goto label_0x08591c;
    r10 = [(id)r9 bounds];
    r11 = [host convertRect:r9 fromView:v3];
    goto label_0x085920;
    r12 = host.bounds;

label_0x085920: ;
    r13 = hook_or_fn_0x44d068();
    r14 = hook_or_fn_0x44d098(r13);
    if (!r9) goto label_0x08595c;
    r15 = [(id)r9 bounds];
    r16 = DY_SDK_CALL(CGRectGetHeight, r15);
    goto label_0x085964;

label_0x08595c: ;

label_0x085964: ;
    r17 = [@[@"AWEPlayInteractionAvatarElement", @"AWEPlayInteractionUserAvatarElement", @"AWEPlayInteractionHeaderElement", @"AWEPlayInteractionLikeElement", @"AWEPlayInteractionFavoriteElement", @"AWEPlayInteractionCommentElement", @"AWEPlayInteractionStandardCommentElement", @"AWEPlayInteractionShareElement", @"AWEPlayInteractionNewShareAndMsgNoticeElement"] countByEnumeratingWithState:&local_0x2a0 objects:&local_0x568 count:16];
    if (!r17) goto label_0x08600c;

label_0x0859f0: ;

label_0x0859f4: ;
    if ((*v8) == (*0x4044000000000000)) goto label_0x085a0c;
    r18 = DY_SDK_CALL(objc_enumerationMutation, @[@"AWEPlayInteractionAvatarElement", @"AWEPlayInteractionUserAvatarElement", @"AWEPlayInteractionHeaderElement", @"AWEPlayInteractionLikeElement", @"AWEPlayInteractionFavoriteElement", @"AWEPlayInteractionCommentElement", @"AWEPlayInteractionStandardCommentElement", @"AWEPlayInteractionShareElement", @"AWEPlayInteractionNewShareAndMsgNoticeElement"]);

label_0x085a0c: ;
    r19 = [v8[0] containsString:@"Avatar"];
    if ((r19 & 1)) goto label_0x085fe4;
    r20 = [v8[0] containsString:@"Header"];
    if ((r20 & 1)) goto label_0x085fe4;
    r21 = hook_or_fn_0x08c350(container, v8[0], layoutPerItemPlatesBehind);
    r22 = DY_SDK_CALL(CGRectIsNull, r21, v8[0], layoutPerItemPlatesBehind);
    if ((r22 & 1)) goto label_0x085a88;
    r23 = DY_SDK_CALL(CGRectIsEmpty, r22, v8[0], layoutPerItemPlatesBehind);
    if ((r23 & 1)) goto label_0x085a88;
    r24 = DY_SDK_CALL(CGRectGetWidth, r23, v8[0], layoutPerItemPlatesBehind);
    if (d0 ls 0.5) goto label_0x085a88;
    r25 = DY_SDK_CALL(CGRectGetHeight, r24, v8[0], layoutPerItemPlatesBehind);
    if (d0 hi 0.5) goto label_0x085b20;
    r26 = hook_or_fn_0x08c908(layoutPerItemPlatesBehind, v8[0], 6);
    if (!r26) goto label_0x085af8;
    r27 = [(id)r26 bounds];
    r28 = DY_SDK_CALL(CGRectIsEmpty, r27, v8[0], 6);
    if ((r28 & 1)) goto label_0x085af8;
    r29 = layoutPerItemPlatesBehind.superview;
    r30 = [(id)r26 bounds];
    r31 = [(id)r26 convertRect:((r29 == 0) ? layoutPerItemPlatesBehind : r29) toView:v3];
    r32 = DY_SDK_CALL(CGRectIsNull, layoutPerItemPlatesBehind, v8[0], ((r29 == 0) ? layoutPerItemPlatesBehind : r29));
    if ((r32 & 1)) goto label_0x085fe4;
    r33 = DY_SDK_CALL(CGRectIsEmpty, r32, v8[0], ((r29 == 0) ? layoutPerItemPlatesBehind : r29));
    if ((r33 & 1)) goto label_0x085fe4;
    r34 = DY_SDK_CALL(CGRectGetMidY, r33, v8[0], ((r29 == 0) ? layoutPerItemPlatesBehind : r29));
    r35 = [(id)r7 countByEnumeratingWithState:&local_0x260 objects:&local_0x4e8 count:16];
    if (!r35) goto label_0x085be0;

label_0x085b60: ;

label_0x085b64: ;
    if ((*v8) == (*&local_0x130)) goto label_0x085b74;
    r36 = DY_SDK_CALL(objc_enumerationMutation, r7);

label_0x085b74: ;
    r37 = hook_or_fn_0x08c350(container, v8[0], layoutPerItemPlatesBehind);
    r38 = DY_SDK_CALL(CGRectIsNull, r37, v8[0], layoutPerItemPlatesBehind);
    if ((r38 & 1)) goto label_0x085bc4;
    r39 = DY_SDK_CALL(CGRectGetMidY, r38, v8[0], layoutPerItemPlatesBehind);
    if (d0 <= 4) goto label_0x085bc4;
    r40 = DY_SDK_CALL(CGRectGetMidX, r39, v8[0], layoutPerItemPlatesBehind);
    r41 = DY_SDK_CALL(CGRectGetMidX, r40, v8[0], layoutPerItemPlatesBehind);
    if (d0 > 4) goto label_0x085c8c;
    if ((0 + 1) < r35) goto label_0x085b64;
    r42 = [(id)r7 countByEnumeratingWithState:&local_0x260 objects:&local_0x4e8 count:16];
    if (r42) goto label_0x085b60;
    r43 = hook_or_fn_0x08c3c8(container, v8[0], layoutPerItemPlatesBehind, &local_0x4e8);
    r44 = DY_SDK_CALL(CGRectIsNull, r43, v8[0], layoutPerItemPlatesBehind, &local_0x4e8);
    if ((r44 & 1)) goto label_0x085c08;
    r45 = DY_SDK_CALL(CGRectGetWidth, r44, v8[0], layoutPerItemPlatesBehind, &local_0x4e8);
    if (d0 > 4) goto label_0x085cb0;
    r46 = hook_or_fn_0x08beac(container, v8[0], layoutPerItemPlatesBehind, &local_0x4e8);
    r47 = hook_or_fn_0x08bf08(r46, layoutPerItemPlatesBehind, layoutPerItemPlatesBehind, &local_0x4e8);
    r48 = hook_or_fn_0x08c480(r47, @"AWEFeedVideoButtonContainerView", 2, &local_0x4e8);
    if (!r48) goto label_0x085c60;
    r49 = [(id)r48 bounds];
    r50 = DY_SDK_CALL(CGRectIsEmpty, r49, @"AWEFeedVideoButtonContainerView", 2, &local_0x4e8);
    if (!(r50 & 1)) goto label_0x085c94;
    r51 = DY_SDK_CALL(CGRectGetMidX, r50, @"AWEFeedVideoButtonContainerView", 2, &local_0x4e8);
    r52 = DY_SDK_CALL(CGRectGetMinY, r51, @"AWEFeedVideoButtonContainerView", 2, &local_0x4e8);
    goto label_0x085ca8;

label_0x085c8c: ;
    goto label_0x085fe0;
    r53 = [(id)r48 bounds];
    r54 = [(id)r48 convertRect:host toView:v3];

label_0x085cb0: ;
    r55 = DY_SDK_CALL(CGRectGetMidX);
    r56 = DY_SDK_CALL(CGRectGetMidY, r55);
    if (((r9 == 0) & 1)) goto label_0x085cf8;
    r57 = [host convertPoint:r9 toView:v3];
    if (d1 > -30) goto label_0x085fe4;
    r58 = DY_SDK_CALL(CGRectGetMinX, r57, r9);
    r59 = DY_SDK_CALL(CGRectGetMaxX, r58, r9);
    r60 = DY_SDK_CALL(CGRectGetMinY, r59, r9);
    r61 = DY_SDK_CALL(CGRectGetMaxY, r60, r9);
    r62 = [(id)r8 countByEnumeratingWithState:&local_0x220 objects:&local_0x468 count:16];
    if (!r62) goto label_0x085df0;

label_0x085d9c: ;

label_0x085da0: ;
    if ((*v8) == (*&local_0x130)) goto label_0x085db0;
    r63 = DY_SDK_CALL(objc_enumerationMutation, r8);

label_0x085db0: ;
    r64 = [v8[0] CGPointValue];
    if (d0 > 12) goto label_0x085fdc;
    if ((0 + 1) < r62) goto label_0x085da0;
    r65 = [(id)r8 countByEnumeratingWithState:&local_0x220 objects:&local_0x468 count:16];
    if (r65) goto label_0x085d9c;
    r66 = [(id)r7 addObject:v8[0]];
    r67 = [NSValue valueWithCGPoint:v8[0]];
    r68 = [(id)r8 addObject:r67];
    r69 = [self elementPlates];
    r70 = [(id)r69 objectForKeyedSubscript:v8[0]];
    if (r70) goto label_0x085e7c;
    r71 = hook_or_fn_0x083734(r69, v8[0], &local_0x468);
    r72 = [(id)r71 setUserInteractionEnabled:0];
    r73 = [self elementPlates];
    r74 = [(id)r73 setObject:r71 forKeyedSubscript:v8[0]];

label_0x085e7c: ;
    r75 = [(id)r71 layer];
    r76 = [(id)r75 cornerRadius];
    if (!(d0 > 0.5)) goto label_0x085ec8;
    r77 = [(id)r71 layer];
    r78 = [(id)r77 setCornerRadius:d0];

label_0x085ec8: ;
    r79 = [(id)r71 superview];
    if (((r79 == host) & 1)) goto label_0x085ef4;
    r80 = [host insertSubview:r71 belowSubview:layoutPerItemPlatesBehind];
    r81 = [(id)r71 frame];
    r82 = DY_SDK_CALL(CGRectEqualToRect, r81, r71, layoutPerItemPlatesBehind);
    if ((r82 & 1)) goto label_0x085f24;
    r83 = [(id)r71 setFrame:CGRectMake(d0, d1, d2, d3)];
    r84 = [(id)r71 setHidden:0];
    r85 = hook_or_fn_0x4509b4(r84, 0, layoutPerItemPlatesBehind);
    r86 = hook_or_fn_0x08c67c(layoutPerItemPlatesBehind, 0, layoutPerItemPlatesBehind);
    r87 = [(id)r71 setAlpha:d0];
    r88 = [TKKSGlassCardView class];
    r89 = DY_SDK_CALL(objc_opt_isKindOfClass, r71, r88, 0, layoutPerItemPlatesBehind);
    if (!(r89 & 1)) goto label_0x085fe0;
    r90 = [(id)r71 readabilityFillColor];
    if (!(r90 == 0)) goto label_0x085fd0;
    r91 = [UIColor colorWithWhite:0 alpha:layoutPerItemPlatesBehind];
    r92 = [(id)r71 setReadabilityFillColor:r91];
    r93 = [UIColor colorWithWhite:r91 alpha:layoutPerItemPlatesBehind];
    r94 = [(id)r71 setReadabilityBorderColor:r93];
    r95 = [(id)r71 refreshGlassAppearance];
    goto label_0x085fe0;

label_0x085fdc: ;
    if ((0 + 1) < r17) goto label_0x0859f4;
    r96 = [@[@"AWEPlayInteractionAvatarElement", @"AWEPlayInteractionUserAvatarElement", @"AWEPlayInteractionHeaderElement", @"AWEPlayInteractionLikeElement", @"AWEPlayInteractionFavoriteElement", @"AWEPlayInteractionCommentElement", @"AWEPlayInteractionStandardCommentElement", @"AWEPlayInteractionShareElement", @"AWEPlayInteractionNewShareAndMsgNoticeElement"] countByEnumeratingWithState:&local_0x2a0 objects:&local_0x568 count:16];
    if (r96) goto label_0x0859f0;
    goto label_0x086010;

label_0x08600c: ;

label_0x086010: ;
    r97 = [@[@{@"cls": @"AWEPlayInteractionUserProfilePictureView", @"key": @"__tkks_avatar__", @"kind": @"avatar"}, @{@"cls": @"AWEMusicCoverButton", @"key": @"__tkks_music__", @"kind": @"music"}, @{@"cls": @"DIInsRepostRowView", @"key": @"__tkks_ins_repost__", @"kind": @"row"}, @{@"cls": @"DIInsMoreRowView", @"key": @"__tkks_ins_more__", @"kind": @"row"}] countByEnumeratingWithState:&local_0x1e0 objects:&local_0x3e8 count:16];
    if (!r97) goto label_0x086688;

label_0x086088: ;

label_0x08608c: ;
    if ((*v8) == (*r97)) goto label_0x0860a4;
    r98 = DY_SDK_CALL(objc_enumerationMutation, @[@{@"cls": @"AWEPlayInteractionUserProfilePictureView", @"key": @"__tkks_avatar__", @"kind": @"avatar"}, @{@"cls": @"AWEMusicCoverButton", @"key": @"__tkks_music__", @"kind": @"music"}, @{@"cls": @"DIInsRepostRowView", @"key": @"__tkks_ins_repost__", @"kind": @"row"}, @{@"cls": @"DIInsMoreRowView", @"key": @"__tkks_ins_more__", @"kind": @"row"}]);

label_0x0860a4: ;
    r99 = [v8[0] objectForKeyedSubscript:@"key"];
    r100 = [v8[0] objectForKeyedSubscript:@"cls"];
    r101 = [v8[0] objectForKeyedSubscript:@"kind"];
    r102 = hook_or_fn_0x08c480(layoutPerItemPlatesBehind, r100, 4);
    if (!r102) goto label_0x086648;
    r103 = hook_or_fn_0x083ee8(r102, layoutPerItemPlatesBehind, 4);
    if (!r103) goto label_0x086648;
    r104 = hook_or_fn_0x02d268(r102, layoutPerItemPlatesBehind, 4);
    if (d0 ls d11) goto label_0x086648;
    r105 = [(id)r102 superview];
    if (!r105) goto label_0x08618c;

label_0x086148: ;
    if (r105 == layoutPerItemPlatesBehind) goto label_0x08618c;
    r106 = [(id)r105 isHidden];
    if ((r106 & 1)) goto label_0x086644;
    r107 = [(id)r105 alpha];
    if (d0 ls d11) goto label_0x086644;
    r108 = hook_or_fn_0x02d268(r105);
    if (d0 ls d11) goto label_0x086644;
    r109 = [(id)r105 superview];
    if (r109) goto label_0x086148;
    r110 = [(id)r101 isEqualToString:@"avatar"];
    if (!r110) goto label_0x086224;
    r111 = hook_or_fn_0x08c480(r102, @"AWEButton", 2);
    r112 = [((r111 == 0) ? r102 : r111) bounds];
    r113 = DY_SDK_CALL(CGRectIsEmpty, r112, @"AWEButton", 2);
    if ((r113 & 1)) goto label_0x0861ec;
    r114 = [((r111 == 0) ? r102 : r111) bounds];
    r115 = [((r111 == 0) ? r102 : r111) convertRect:host toView:v3];
    r116 = DY_SDK_CALL(CGRectGetWidth, r115, @"AWEButton", host);
    r117 = DY_SDK_CALL(CGRectGetHeight, r116, @"AWEButton", host);
    goto label_0x0862e4;

label_0x086224: ;
    r118 = [(id)r101 isEqualToString:@"music"];
    if (!r118) goto label_0x08628c;
    r119 = [(id)r102 bounds];
    r120 = DY_SDK_CALL(CGRectIsEmpty, r119, @"music");
    if ((r120 & 1)) goto label_0x08625c;
    r121 = [(id)r102 bounds];
    r122 = [(id)r102 convertRect:host toView:v3];
    r123 = DY_SDK_CALL(CGRectGetWidth, r122, host);
    r124 = DY_SDK_CALL(CGRectGetHeight, r123, host);
    goto label_0x0862e4;
    r125 = hook_or_fn_0x08c0e4(r102, 3, host);
    if (!r125) goto label_0x0862b4;
    r126 = [(id)r125 bounds];
    r127 = DY_SDK_CALL(CGRectIsEmpty, r126, 3, host);
    if (!r127) goto label_0x0862c8;
    r128 = [(id)r102 bounds];
    r129 = DY_SDK_CALL(CGRectIsEmpty, r128, 3, host);
    if ((r129 & 1)) goto label_0x0862dc;
    r130 = [(id)r102 bounds];
    r131 = [(id)r102 convertRect:host toView:v3];
    r132 = DY_SDK_CALL(CGRectIsNull, r125, 3, host);
    if ((r132 & 1)) goto label_0x086648;
    r133 = DY_SDK_CALL(CGRectIsEmpty, r132, 3, host);
    if ((r133 & 1)) goto label_0x086648;
    r134 = DY_SDK_CALL(CGRectGetWidth, r133, 3, host);
    if ((d0 + 3) > 8) goto label_0x086648;
    r135 = DY_SDK_CALL(CGRectGetMidX, r134, 3, host);
    r136 = DY_SDK_CALL(CGRectGetMidY, r135, 3, host);
    if (((r9 == 0) & 1)) goto label_0x086354;
    r137 = [host convertPoint:r9 toView:v3];
    if (8 > -30) goto label_0x086648;
    r138 = DY_SDK_CALL(CGRectGetMinX, r137, 3, r9);
    r139 = DY_SDK_CALL(CGRectGetMaxX, r138, 3, r9);
    r140 = DY_SDK_CALL(CGRectGetMinY, r139, 3, r9);
    r141 = DY_SDK_CALL(CGRectGetMaxY, r140, 3, r9);
    r142 = [(id)r8 countByEnumeratingWithState:&local_0x1a0 objects:&local_0x368 count:16];
    if (!r142) goto label_0x086448;

label_0x0863f8: ;

label_0x0863fc: ;
    if ((*v8) == (*&local_0x130)) goto label_0x08640c;
    r143 = DY_SDK_CALL(objc_enumerationMutation, r8);

label_0x08640c: ;
    r144 = [v8[0] CGPointValue];
    if (d0 > d10) goto label_0x086640;
    if ((0 + 1) < r142) goto label_0x0863fc;
    r145 = [(id)r8 countByEnumeratingWithState:&local_0x1a0 objects:&local_0x368 count:16];
    if (r145) goto label_0x0863f8;
    r146 = [(id)r7 addObject:r99];
    r147 = [NSValue valueWithCGPoint:r99];
    r148 = [(id)r8 addObject:r147];
    r149 = [self elementPlates];
    r150 = [(id)r149 objectForKeyedSubscript:r99];
    if (r150) goto label_0x0864e0;
    r151 = hook_or_fn_0x083734(r149, r99, &local_0x368);
    r152 = [(id)r151 setUserInteractionEnabled:0];
    r153 = [self elementPlates];
    r154 = [(id)r153 setObject:r151 forKeyedSubscript:r99];

label_0x0864e0: ;
    r155 = [(id)r151 layer];
    r156 = [(id)r155 cornerRadius];
    if (!(d0 > 0.5)) goto label_0x08652c;
    r157 = [(id)r151 layer];
    r158 = [(id)r157 setCornerRadius:d0];

label_0x08652c: ;
    r159 = [(id)r151 superview];
    if (((r159 == host) & 1)) goto label_0x086558;
    r160 = [host insertSubview:r151 belowSubview:layoutPerItemPlatesBehind];
    r161 = [(id)r151 frame];
    r162 = DY_SDK_CALL(CGRectEqualToRect, r161, r151, layoutPerItemPlatesBehind);
    if ((r162 & 1)) goto label_0x086584;
    r163 = [(id)r151 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x086584: ;
    r164 = [(id)r151 setHidden:0];
    r165 = hook_or_fn_0x4509b4(r164, 0);
    r166 = hook_or_fn_0x08c67c(layoutPerItemPlatesBehind, 0);
    r167 = [(id)r151 setAlpha:d0];
    r168 = [TKKSGlassCardView class];
    r169 = DY_SDK_CALL(objc_opt_isKindOfClass, r151, r168, 0);
    if (!(r169 & 1)) goto label_0x086644;
    r170 = [(id)r151 readabilityFillColor];
    if (!(r170 == 0)) goto label_0x086634;
    r171 = [UIColor colorWithWhite:0 alpha:v3];
    r172 = [(id)r151 setReadabilityFillColor:r171];
    r173 = [UIColor colorWithWhite:r171 alpha:v3];
    r174 = [(id)r151 setReadabilityBorderColor:r173];
    r175 = [(id)r151 refreshGlassAppearance];
    goto label_0x086644;

label_0x086640: ;
    if ((0 + 1) < r97) goto label_0x08608c;
    r176 = [@[@{@"cls": @"AWEPlayInteractionUserProfilePictureView", @"key": @"__tkks_avatar__", @"kind": @"avatar"}, @{@"cls": @"AWEMusicCoverButton", @"key": @"__tkks_music__", @"kind": @"music"}, @{@"cls": @"DIInsRepostRowView", @"key": @"__tkks_ins_repost__", @"kind": @"row"}, @{@"cls": @"DIInsMoreRowView", @"key": @"__tkks_ins_more__", @"kind": @"row"}] countByEnumeratingWithState:&local_0x1e0 objects:&local_0x3e8 count:16];
    if (r176) goto label_0x086088;

label_0x086688: ;
    r177 = [self elementPlates];
    r178 = [(id)r177 allKeys];
    r179 = [(id)r178 copy];
    r180 = [(id)r179 countByEnumeratingWithState:&local_0x160 objects:&local_0x2e8 count:16];
    if (!r180) goto label_0x08676c;

label_0x0866e0: ;

label_0x0866e4: ;
    if ((*v8) == (*&local_0x130)) goto label_0x0866f4;
    r181 = DY_SDK_CALL(objc_enumerationMutation, r179);

label_0x0866f4: ;
    r182 = [(id)r7 containsObject:v8[0]];
    if ((r182 & 1)) goto label_0x086750;
    r183 = [self elementPlates];
    r184 = [(id)r183 objectForKeyedSubscript:v8[0]];
    r185 = [(id)r184 removeFromSuperview];
    r186 = [self elementPlates];
    r187 = [(id)r186 removeObjectForKey:v8[0]];
    if ((0 + 1) < r180) goto label_0x0866e4;
    r188 = [(id)r179 countByEnumeratingWithState:&local_0x160 objects:&local_0x2e8 count:16];
    if (r188) goto label_0x0866e0;
    r189 = [(id)r7 count];
    if (!r189) goto label_0x0867e8;
    r190 = [self setRailPlatesHidden:0];
    r191 = [self setPlateHiddenSince:0];
    r192 = [self setRailShowStreak:2];
    if (!layoutPerItemPlatesBehind) goto label_0x0867b0;
    r193 = [layoutPerItemPlatesBehind transform];
    goto label_0x0867c0;

label_0x0867b0: ;

label_0x0867c0: ;
    r194 = [self setLastRightTransform:&local_0x100];
    r195 = layoutPerItemPlatesBehind.frame;
    r196 = [self setLastRightFrame:&local_0x100];
    r197 = [(id)r7 count];
    if (((r197 == 0) & 1)) goto label_0x086818;
    r198 = [self setPerItemRetryCount:0];
    r199 = [self setBootstrapRetryCount:0];
    r200 = [(id)r7 count];
    if (!((r200 == 0) & 1)) goto label_0x08693c;
    r201 = [self perItemRelayoutPending];
    if ((r201 & 1)) goto label_0x08693c;
    r202 = [self perItemRetryCount];
    if (r202 > 15) goto label_0x08693c;
    r203 = [self setPerItemRelayoutPending:1];
    r204 = [self perItemRetryCount];
    r205 = [self setPerItemRetryCount:(r204 + 1)];
    *&local_0x100 = /* weak */ self;
    *&local_0xf8 = /* weak */ layoutPerItemPlatesBehind;
    *&local_0xf0 = /* weak */ host;
    r206 = [self perItemRetryCount];
    r207 = DY_SDK_CALL(dispatch_time, 0, host, (r204 + 1));
    r208 = DY_SDK_CALL(dispatch_after, r207, dispatch_main_q, &local_0xb8);
    if ((*stack_chk_guard) != &hook_or_fn_0x08cac4) goto label_0x086968;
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
    r1 = [self elementPlates];
    if (r1) goto label_0x0869f0;
    r2 = [NSMutableDictionary dictionary];
    r3 = [self setElementPlates:r2];

label_0x0869f0: ;
    r4 = host.window;
    if (!r4) goto label_0x086a18;
    r5 = [(id)r4 bounds];
    r6 = [host convertRect:r4 fromView:v3];
    goto label_0x086a1c;
    r7 = host.bounds;

label_0x086a1c: ;
    r8 = hook_or_fn_0x44d068();
    r9 = hook_or_fn_0x44d098(r8);
    if (!r4) goto label_0x086a50;
    r10 = [(id)r4 bounds];
    r11 = DY_SDK_CALL(CGRectGetHeight, r10);
    goto label_0x086a58;

label_0x086a50: ;

label_0x086a58: ;
    r12 = [NSMutableSet set];
    r13 = [@[@{@"cls": @"AWEPlayInteractionUserProfilePictureView", @"key": @"__tkks_avatar__", @"kind": @"avatar"}, @{@"cls": @"AWEMusicCoverButton", @"key": @"__tkks_music__", @"kind": @"music"}] countByEnumeratingWithState:&local_0xc0 objects:&local_0x180 count:16];
    if (!r13) goto label_0x086f98;

label_0x086acc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x086ae4;
    r14 = DY_SDK_CALL(objc_enumerationMutation, @[@{@"cls": @"AWEPlayInteractionUserProfilePictureView", @"key": @"__tkks_avatar__", @"kind": @"avatar"}, @{@"cls": @"AWEMusicCoverButton", @"key": @"__tkks_music__", @"kind": @"music"}]);

label_0x086ae4: ;
    r15 = [v8[0] objectForKeyedSubscript:@"key"];
    r16 = [v8[0] objectForKeyedSubscript:@"cls"];
    r17 = [v8[0] objectForKeyedSubscript:@"kind"];
    r18 = hook_or_fn_0x08c480(layoutAvatarAndMusicPlatesBehind, r16, 4);
    if (!r18) goto label_0x086f64;
    r19 = hook_or_fn_0x083ee8(r18, layoutAvatarAndMusicPlatesBehind, 4);
    if (!r19) goto label_0x086f64;
    r20 = hook_or_fn_0x02d268(r18, layoutAvatarAndMusicPlatesBehind, 4);
    if (d0 ls d10) goto label_0x086f64;
    r21 = [(id)r18 superview];
    if (!r21) goto label_0x086bbc;

label_0x086b78: ;
    if (r21 == layoutAvatarAndMusicPlatesBehind) goto label_0x086bbc;
    r22 = [(id)r21 isHidden];
    if ((r22 & 1)) goto label_0x086f5c;
    r23 = [(id)r21 alpha];
    if (d0 ls d10) goto label_0x086f5c;
    r24 = hook_or_fn_0x02d268(r21);
    if (d0 ls d10) goto label_0x086f5c;
    r25 = [(id)r21 superview];
    if (r25) goto label_0x086b78;
    r26 = [(id)r17 isEqualToString:@"avatar"];
    if (!r26) goto label_0x086c58;
    r27 = hook_or_fn_0x08c480(r18, @"AWEButton", 2);
    r28 = [((r27 == 0) ? r18 : r27) bounds];
    r29 = DY_SDK_CALL(CGRectIsEmpty, r28, @"AWEButton", 2);
    if ((r29 & 1)) goto label_0x086c24;
    r30 = [((r27 == 0) ? r18 : r27) bounds];
    r31 = [((r27 == 0) ? r18 : r27) convertRect:host toView:v3];
    r32 = DY_SDK_CALL(CGRectGetWidth, r31, @"AWEButton", host);
    r33 = DY_SDK_CALL(CGRectGetHeight, r32, @"AWEButton", host);
    goto label_0x086cb4;
    r34 = [(id)r18 bounds];
    r35 = DY_SDK_CALL(CGRectIsEmpty, r34, @"AWEButton", host);
    if ((r35 & 1)) goto label_0x086c8c;
    r36 = [(id)r18 bounds];
    r37 = [(id)r18 convertRect:host toView:v3];
    r38 = DY_SDK_CALL(CGRectGetWidth, r37, @"AWEButton", host);
    r39 = DY_SDK_CALL(CGRectGetHeight, r38, @"AWEButton", host);
    r40 = DY_SDK_CALL(CGRectIsNull, r39, @"AWEButton", host);
    if ((r40 & 1)) goto label_0x086f64;
    r41 = DY_SDK_CALL(CGRectIsEmpty, r40, @"AWEButton", host);
    if ((r41 & 1)) goto label_0x086f64;
    r42 = DY_SDK_CALL(CGRectGetWidth, r41, @"AWEButton", host);
    if (((d0 + 3) + 3) > 8) goto label_0x086f64;
    r43 = DY_SDK_CALL(CGRectGetMidX, r42, @"AWEButton", host);
    r44 = DY_SDK_CALL(CGRectGetMidY, r43, @"AWEButton", host);
    if (!v8) goto label_0x086d20;
    r45 = [host convertPoint:host toView:v3];
    if (8 > -30) goto label_0x086f64;

label_0x086d20: ;
    r46 = DY_SDK_CALL(CGRectGetMinX);
    r47 = DY_SDK_CALL(CGRectGetMaxX, r46);
    r48 = DY_SDK_CALL(CGRectGetMinY, r47);
    r49 = DY_SDK_CALL(CGRectGetMaxY, r48);
    r50 = [(id)r12 addObject:r15];
    r51 = [(id)r50 elementPlates];
    r52 = [(id)r51 objectForKeyedSubscript:r15];
    if (r52) goto label_0x086e10;
    r53 = hook_or_fn_0x083734(r51, r15);
    r54 = [(id)r53 setUserInteractionEnabled:0];
    r55 = [(id)r54 elementPlates];
    r56 = [(id)r55 setObject:r53 forKeyedSubscript:r15];

label_0x086e10: ;
    r57 = [(id)r53 layer];
    r58 = [(id)r57 cornerRadius];
    if (d14 <= d15) goto label_0x086e54;
    r59 = [(id)r53 layer];
    r60 = [(id)r59 setCornerRadius:d0];

label_0x086e54: ;
    r61 = [(id)r53 superview];
    if (r61 == host) goto label_0x086e80;
    r62 = [host insertSubview:r53 belowSubview:layoutAvatarAndMusicPlatesBehind];

label_0x086e80: ;
    r63 = [(id)r53 frame];
    r64 = DY_SDK_CALL(CGRectEqualToRect, r63);
    if ((r64 & 1)) goto label_0x086eb0;
    r65 = [(id)r53 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x086eb0: ;
    r66 = [(id)r53 setHidden:0];
    r67 = hook_or_fn_0x4509b4(r66, 0);
    r68 = hook_or_fn_0x08c67c(layoutAvatarAndMusicPlatesBehind, 0);
    r69 = [(id)r53 setAlpha:d0];
    r70 = [TKKSGlassCardView class];
    r71 = DY_SDK_CALL(objc_opt_isKindOfClass, r53, r70, 0);
    if (!(r71 & 1)) goto label_0x086f5c;
    r72 = [(id)r53 readabilityFillColor];
    if (r72) goto label_0x086f54;
    r73 = [UIColor colorWithWhite:0 alpha:v3];
    r74 = [(id)r53 setReadabilityFillColor:r73];
    r75 = [UIColor colorWithWhite:r73 alpha:v3];
    r76 = [(id)r53 setReadabilityBorderColor:r75];
    r77 = [(id)r53 refreshGlassAppearance];
    if ((0 + 1) < r13) goto label_0x086ad0;
    r78 = [@[@{@"cls": @"AWEPlayInteractionUserProfilePictureView", @"key": @"__tkks_avatar__", @"kind": @"avatar"}, @{@"cls": @"AWEMusicCoverButton", @"key": @"__tkks_music__", @"kind": @"music"}] countByEnumeratingWithState:&local_0xc0 objects:&local_0x180 count:16];
    if (r78) goto label_0x086acc;
    r79 = [@"cls" elementPlates];
    r80 = [(id)r79 allKeys];
    r81 = [(id)r80 copy];
    r82 = [(id)r81 countByEnumeratingWithState:&local_0x80 objects:&local_0x100 count:16];
    if (!r82) goto label_0x087070;

label_0x086fe8: ;
    if ((*v8) == g_data_0x5c0000) goto label_0x086ff8;
    r83 = DY_SDK_CALL(objc_enumerationMutation, r81);

label_0x086ff8: ;
    r84 = [(id)r12 containsObject:v8[0]];
    if ((r84 & 1)) goto label_0x087054;
    r85 = [@"cls" elementPlates];
    r86 = [(id)r85 objectForKeyedSubscript:v8[0]];
    r87 = [(id)r86 removeFromSuperview];
    r88 = [@"cls" elementPlates];
    r89 = [(id)r88 removeObjectForKey:v8[0]];
    if ((0 + 1) < r82) goto label_0x086fec;
    r90 = [(id)r81 countByEnumeratingWithState:&local_0x80 objects:&local_0x100 count:16];
    if (r90) goto label_0x086fe8;
    if ((*stack_chk_guard) != v8) goto label_0x08709c;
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
    r1 = layoutRailPlatesBehind.superview;
    r2 = [TKKSConfig shared];
    r3 = [self controller];
    r4 = [TKKSRuntime safeObjectFrom:r3 selectors:@[@"rightContainer"]];
    r5 = [(id)r2 homeRailGlassEnabled];
    if (!r5) goto label_0x087150;
    r6 = [self controller];
    r7 = hook_or_fn_0x08bc84(layoutRailPlatesBehind, r6, r3, @[@"rightContainer"]);
    if (!r7) goto label_0x087188;
    r8 = [self setPlatesSuppressed:1];
    r9 = [self hideRailPlates];
    r10 = [self stopVisibilityTracking];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x087eb0;
    return;
    r11 = [self setPlatesSuppressed:0];
    r12 = [(id)r2 homeRailGlassPerItem];
    if (!r12) goto label_0x0871f4;
    r13 = [self actionPlate];
    if (!r13) goto label_0x0871dc;
    r14 = [self actionPlate];
    r15 = [(id)r14 removeFromSuperview];
    r16 = [self setActionPlate:0];
    r17 = [self setLastRailMeasure:0];
    r18 = [self layoutPerItemPlatesBehind:layoutRailPlatesBehind host:r1 container:r4];
    r19 = [self startVisibilityTracking:layoutRailPlatesBehind];
    goto label_0x087164;

label_0x0871f4: ;
    r20 = [self elementPlates];
    r21 = [(id)r20 allKeys];
    r22 = [(id)r21 copy];
    r23 = [(id)r22 countByEnumeratingWithState:&local_0x1b0 objects:&local_0x3b0 count:16];
    if (!r23) goto label_0x0872fc;

label_0x087258: ;

label_0x08725c: ;
    if ((*v8) == (*v8)) goto label_0x08726c;
    r24 = DY_SDK_CALL(objc_enumerationMutation, r22);

label_0x08726c: ;
    r25 = [v8[0] isEqualToString:@"__tkks_avatar__"];
    if ((r25 & 1)) goto label_0x0872e0;
    r26 = [v8[0] isEqualToString:@"__tkks_music__"];
    if ((r26 & 1)) goto label_0x0872e0;
    r27 = [self elementPlates];
    r28 = [(id)r27 objectForKeyedSubscript:v8[0]];
    r29 = [(id)r28 removeFromSuperview];
    r30 = [self elementPlates];
    r31 = [(id)r30 removeObjectForKey:v8[0]];
    if ((0 + 1) < r23) goto label_0x08725c;
    r32 = [(id)r22 countByEnumeratingWithState:&local_0x1b0 objects:&local_0x3b0 count:16];
    if (r32) goto label_0x087258;
    r33 = [self bootstrapDeadline];
    if (d0 != 0.0) goto label_0x087318;
    r34 = DY_SDK_CALL(CFAbsoluteTimeGetCurrent, r33, &local_0x1b0, &local_0x3b0);
    r35 = [self setBootstrapDeadline:&local_0x1b0];
    r36 = [@[@"AWEPlayInteractionLikeElement", @"AWEPlayInteractionFavoriteElement", @"AWEPlayInteractionCommentElement", @"AWEPlayInteractionStandardCommentElement", @"AWEPlayInteractionShareElement", @"AWEPlayInteractionNewShareAndMsgNoticeElement"] countByEnumeratingWithState:&local_0x170 objects:&local_0x330 count:16];
    if (!r36) goto label_0x0874ac;

label_0x087364: ;

label_0x087368: ;
    if ((*v8) == (*CGRectNull)) goto label_0x087380;
    r37 = DY_SDK_CALL(objc_enumerationMutation, @[@"AWEPlayInteractionLikeElement", @"AWEPlayInteractionFavoriteElement", @"AWEPlayInteractionCommentElement", @"AWEPlayInteractionStandardCommentElement", @"AWEPlayInteractionShareElement", @"AWEPlayInteractionNewShareAndMsgNoticeElement"]);

label_0x087380: ;
    r38 = hook_or_fn_0x08c350(r30, v8[0], r28);
    r39 = DY_SDK_CALL(CGRectIsNull, r38, v8[0], r28);
    if (!(r39 & 1)) goto label_0x0873b4;
    goto label_0x087440;

label_0x0873b4: ;
    r40 = DY_SDK_CALL(CGRectIsNull);
    if ((r40 & 1)) goto label_0x0873dc;
    r41 = DY_SDK_CALL(CGRectUnion, r40);

label_0x0873dc: ;
    r42 = DY_SDK_CALL(CGRectIsNull);
    if (!(r42 & 1)) goto label_0x08741c;
    goto label_0x087440;
    r43 = DY_SDK_CALL(CGRectUnion, r42);
    r44 = hook_or_fn_0x08c3c8(r30, v8[0], r28);
    r45 = DY_SDK_CALL(CGRectIsNull, r44, v8[0], r28);
    if ((r45 & 1)) goto label_0x087488;
    r46 = DY_SDK_CALL(CGRectIsEmpty, r45, v8[0], r28);
    if ((r46 & 1)) goto label_0x087488;
    r47 = DY_SDK_CALL(CGRectGetWidth, r46, v8[0], r28);
    if (d0 < 8) goto label_0x087488;
    r48 = DY_SDK_CALL(CGRectGetMidX, r47, v8[0], r28);
    if ((0 + 1) < r36) goto label_0x087368;
    r49 = [@[@"AWEPlayInteractionLikeElement", @"AWEPlayInteractionFavoriteElement", @"AWEPlayInteractionCommentElement", @"AWEPlayInteractionStandardCommentElement", @"AWEPlayInteractionShareElement", @"AWEPlayInteractionNewShareAndMsgNoticeElement"] countByEnumeratingWithState:&local_0x170 objects:&local_0x330 count:16];
    if (r49) goto label_0x087364;
    goto label_0x0874b4;

label_0x0874ac: ;

label_0x0874b4: ;
    r50 = [@[@"DIInsRepostRowView", @"DIInsMoreRowView"] countByEnumeratingWithState:&local_0x130 objects:&local_0x2b0 count:16];
    if (!r50) goto label_0x08788c;

label_0x087504: ;

label_0x08750c: ;
    if ((*v8) == (*v8)) goto label_0x08752c;
    r51 = DY_SDK_CALL(objc_enumerationMutation, @[@"DIInsRepostRowView", @"DIInsMoreRowView"]);

label_0x08752c: ;
    r52 = hook_or_fn_0x08c480(r28, v8[0], 2);
    if (!r52) goto label_0x087858;
    r53 = hook_or_fn_0x083ee8(r52, r28, 2);
    if (!r53) goto label_0x087858;
    r54 = hook_or_fn_0x02d268(r52, r28, 2);
    if (d0 ls d10) goto label_0x087858;
    if (!r1) goto label_0x0877f0;
    r55 = [(id)r52 bounds];
    r56 = DY_SDK_CALL(CGRectIsEmpty, r55, r28, 2);
    if ((r56 & 1)) goto label_0x0877f0;
    r57 = hook_or_fn_0x08c0e4(r52, 3, 2);
    if (!r57) goto label_0x0875ac;
    r58 = [(id)r57 bounds];
    r59 = DY_SDK_CALL(CGRectIsEmpty, r58, 3, 2);
    if (!(r59 & 1)) goto label_0x0877d8;

label_0x0875ac: ;
    r60 = [(id)r52 subviews];
    r61 = [(id)r60 countByEnumeratingWithState:&local_0x1f0 objects:&local_0x430 count:16];
    if (!r61) goto label_0x087758;

label_0x0875f0: ;

label_0x0875f4: ;
    if ((*v8) == (*v8)) goto label_0x087604;
    r62 = DY_SDK_CALL(objc_enumerationMutation, r60);

label_0x087604: ;
    r63 = [v8[0] isHidden];
    if ((r63 & 1)) goto label_0x087740;
    r64 = [v8[0] alpha];
    if (d0 > d10) goto label_0x087740;
    r65 = [v8[0] bounds];
    r66 = DY_SDK_CALL(CGRectIsEmpty, r65);
    if ((r66 & 1)) goto label_0x087740;
    r67 = [UIImageView class];
    r68 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r67);
    if ((r68 & 1)) goto label_0x087678;
    r69 = [UIButton class];
    r70 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r69);
    if ((r70 & 1)) goto label_0x087678;
    r71 = [v8[0] class];
    r72 = DY_SDK_CALL(NSStringFromClass, r71, r69);
    r73 = [(id)r72 containsString:@"HitView"];
    if (!r73) goto label_0x087740;
    r74 = [v8[0] bounds];
    r75 = [v8[0] convertRect:r1 toView:v3];
    r76 = DY_SDK_CALL(CGRectIsEmpty, r75, r69, r1);
    if ((r76 & 1)) goto label_0x087734;
    r77 = DY_SDK_CALL(CGRectGetWidth, r76, r69, r1);
    r78 = [(id)r52 bounds];
    r79 = DY_SDK_CALL(CGRectGetWidth, r78, r69, r1);
    if (d8 <= (d0 + -4)) goto label_0x087704;
    r80 = DY_SDK_CALL(CGRectIsNull, r79, r69, r1);
    if (!(r80 & 1)) goto label_0x087718;
    goto label_0x087734;

label_0x087704: ;
    goto label_0x087734;
    r81 = DY_SDK_CALL(CGRectUnion);

label_0x087734: ;
    if ((0 + 1) < r61) goto label_0x0875f4;
    r82 = [(id)r60 countByEnumeratingWithState:&local_0x1f0 objects:&local_0x430 count:16];
    if (r82) goto label_0x0875f0;
    r83 = DY_SDK_CALL(CGRectIsNull, r60, &local_0x1f0, &local_0x430);
    if (!r83) goto label_0x0877ec;
    r84 = [(id)r52 bounds];
    r85 = DY_SDK_CALL(CGRectGetWidth, r84, &local_0x1f0, &local_0x430);
    r86 = [(id)r52 bounds];
    r87 = DY_SDK_CALL(CGRectGetHeight, r86, &local_0x1f0, &local_0x430);
    goto label_0x0877e0;
    r88 = [(id)r57 bounds];

label_0x0877e0: ;
    r89 = [(id)v0 convertRect:r1 toView:v3];
    r90 = DY_SDK_CALL(CGRectIsNull, r52, r1);
    if ((r90 & 1)) goto label_0x087858;
    r91 = DY_SDK_CALL(CGRectIsEmpty, r90, r1);
    if ((r91 & 1)) goto label_0x087858;
    r92 = DY_SDK_CALL(CGRectGetHeight, r91, r1);
    if (d0 <= 8) goto label_0x087858;
    r93 = DY_SDK_CALL(CGRectIsNull, r92, r1);
    if ((r93 & 1)) goto label_0x087868;
    r94 = DY_SDK_CALL(CGRectUnion, r93, r1);
    goto label_0x087868;

label_0x087858: ;
    if ((0 + 1) < v8[0]) goto label_0x08750c;
    r95 = [@[@"DIInsRepostRowView", @"DIInsMoreRowView"] countByEnumeratingWithState:&local_0x130 objects:&local_0x2b0 count:16];
    if (r95) goto label_0x087504;
    goto label_0x087894;

label_0x08788c: ;
    r96 = DY_SDK_CALL(CGRectIsNull);
    if (!r96) goto label_0x0878d0;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEFeedVideoButton")) goto label_0x0878d8;
    r97 = hook_or_fn_0x08c568(r72, r1, DY_SDK_CALL(NSClassFromString, @"AWEFeedVideoButton"), 5);
    goto label_0x0878d8;

label_0x0878d0: ;

label_0x0878d8: ;
    r98 = [(id)r1 window];
    r99 = [(id)r98 bounds];
    r100 = [(id)r1 convertRect:r98 fromView:v3];
    r101 = hook_or_fn_0x44d068(r100, r98);
    r102 = hook_or_fn_0x44d098(r101, r98);
    r103 = DY_SDK_CALL(CGRectIsNull, r102, r98);
    if (!(r103 & 1)) goto label_0x087940;
    goto label_0x087a20;
    if (0 < 1) goto label_0x08795c;
    goto label_0x0879a0;

label_0x08795c: ;
    r104 = DY_SDK_CALL(CGRectIsNull);
    if (!(r104 & 1)) goto label_0x087988;
    goto label_0x087994;

label_0x087994: ;
    r105 = DY_SDK_CALL(CGRectGetMidX);
    r106 = DY_SDK_CALL(CGRectGetMinX, r105);
    r107 = DY_SDK_CALL(CGRectGetMaxX, r106);
    r108 = DY_SDK_CALL(CGRectGetMinY, r107);
    r109 = DY_SDK_CALL(CGRectGetHeight, r108);
    r110 = DY_SDK_CALL(CGRectIsEmpty, r109);
    if (!(r110 & 1)) goto label_0x087a60;
    if (!r72) goto label_0x087ac4;
    r111 = [(id)r72 window];
    if (!r111) goto label_0x087a58;
    r112 = [(id)r72 isHidden];
    if (!(r112 & 1)) goto label_0x087d3c;

label_0x087a58: ;
    goto label_0x087d50;
    r113 = DY_SDK_CALL(CGRectGetWidth);
    r114 = hook_or_fn_0x4509b4(r113);
    r115 = hook_or_fn_0x08c67c(r72);
    r116 = [self actionPlate];
    if (!r116) goto label_0x087acc;
    r117 = [self actionPlate];
    r118 = [(id)r117 isHidden];
    if (!(r118 & 1)) goto label_0x087ad4;
    goto label_0x087b10;

label_0x087ac4: ;
    goto label_0x087d54;

label_0x087acc: ;
    goto label_0x087b14;

label_0x087ad4: ;
    r119 = [self actionPlate];
    r120 = [(id)r119 superview];

label_0x087b14: ;
    r121 = [self actionPlate];
    if (r121) goto label_0x087b74;
    r122 = hook_or_fn_0x083734(r121);
    r123 = [self setActionPlate:r122];
    r124 = [self actionPlate];
    r125 = [(id)r124 setAlpha:(d13 * 0.5)];

label_0x087b74: ;
    r126 = [self actionPlate];
    r127 = [(id)r126 cornerRadius];
    if (d9 <= 0.5) goto label_0x087bbc;
    r128 = [self actionPlate];
    r129 = [(id)r128 setCornerRadius:d0];

label_0x087bbc: ;
    r130 = [self actionPlate];
    r131 = [(id)r130 superview];
    if (r131 == r1) goto label_0x087c10;
    r132 = [self actionPlate];
    r133 = [(id)r1 insertSubview:r132 belowSubview:r72];

label_0x087c10: ;
    r134 = [self actionPlate];
    r135 = [(id)r134 frame];
    r136 = DY_SDK_CALL(CGRectEqualToRect, r135);
    if ((r136 & 1)) goto label_0x087c60;
    r137 = [self actionPlate];
    r138 = [(id)r137 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x087c60: ;
    r139 = [self actionPlate];
    r140 = [(id)r139 setHidden:0];
    r141 = [self actionPlate];
    r142 = [(id)r141 setAlpha:d0];
    if (!(r120 != r1)) goto label_0x087cb4;
    r143 = [self actionPlate];
    r144 = [(id)r143 refreshGlassAppearance];
    r145 = [self setRailPlatesHidden:0];
    r146 = [self setPlateHiddenSince:0];
    r147 = [self setRailShowStreak:2];
    if (!r72) goto label_0x087cdc;
    r148 = [(id)r72 transform];
    goto label_0x087ce8;

label_0x087cdc: ;

label_0x087ce8: ;
    r149 = [self setLastRightTransform:&local_0x430];
    r150 = [(id)r72 frame];
    r151 = [self setLastRightFrame:&local_0x430];
    r152 = DY_SDK_CALL(CFAbsoluteTimeGetCurrent, r151, &local_0x430);
    r153 = [self setLastRailMeasure:&local_0x430];
    r154 = [self layoutAvatarAndMusicPlatesBehind:r72 host:r1];
    r155 = [self startVisibilityTracking:r72];
    goto label_0x087ea8;
    r156 = [(id)r72 alpha];

label_0x087d54: ;
    r157 = [self actionPlate];
    if (!r157) goto label_0x087d9c;
    r158 = [self lastRailMeasure];
    if (d0 <= 0.0) goto label_0x087d9c;
    r159 = DY_SDK_CALL(CFAbsoluteTimeGetCurrent, r158);
    r160 = [self lastRailMeasure];
    goto label_0x087da0;

label_0x087d9c: ;
    if ((v8 & 1)) goto label_0x087ddc;
    r161 = [self actionPlate];
    if (!r161) goto label_0x087ddc;
    r162 = [self layoutAvatarAndMusicPlatesBehind:r72 host:r1];
    r163 = [self startVisibilityTracking:r72];
    goto label_0x087ea4;

label_0x087ddc: ;
    r164 = [self actionPlate];
    r165 = [(id)r164 setHidden:1];
    r166 = [self elementPlates];
    r167 = [(id)r166 countByEnumeratingWithState:&local_0xc0 objects:&local_0x230 count:16];
    if (!r167) goto label_0x087e8c;

label_0x087e24: ;

label_0x087e28: ;
    if ((*v8) == (*v8)) goto label_0x087e38;
    r168 = DY_SDK_CALL(objc_enumerationMutation, r166);

label_0x087e38: ;
    r169 = [self elementPlates];
    r170 = [(id)r169 objectForKeyedSubscript:v8[0]];
    r171 = [(id)r170 setHidden:1];
    if ((0 + 1) < r167) goto label_0x087e28;
    r172 = [(id)r166 countByEnumeratingWithState:&local_0xc0 objects:&local_0x230 count:16];
    if (r172) goto label_0x087e24;
    r173 = [self setRailPlatesHidden:1];
    r174 = [self stopVisibilityTracking];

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
    r1 = [railIconActiveForKey isEqualToString:@"home_rail_like"];
    if ((r1 & 1)) goto label_0x087f08;
    r2 = [railIconActiveForKey isEqualToString:@"home_rail_favorite"];
    if (!r2) goto label_0x08808c;

label_0x087f08: ;
    r3 = [railIconActiveForKey isEqualToString:@"home_rail_like"];
    tmp4 = ((r3 != 0) ? @[@"userDigged", @"digged", @"isDigged", @"liked"] : @[@"isCollected", @"collected", @"favored", @"isFavorite", @"favorite", @"hasCollected"]);
    tmp5 = ((r3 != 0) ? @[@"diggStatus", @"userDiggStatus"] : @[@"collectStatus", @"collect", @"favoriteStatus", @"favorited", @"isFavorite", @"isCollected", @"collected", @"hasCollected"]);
    if (!view) goto label_0x088084;
    r6 = [TKKSRuntime safeObjectFrom:view selectors:@[@"imageNameString"]];
    r7 = [NSString class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r7, view, @[@"imageNameString"]);
    if (!(r8 & 1)) goto label_0x087fb0;
    r9 = [(id)r6 length];
    if (!r9) goto label_0x087fb0;
    goto label_0x0880a8;

label_0x087fb0: ;
    r10 = [NSMutableArray array];
    r11 = view.subviews;
    r12 = [(id)r10 addObjectsFromArray:r11];
    r13 = [(id)r10 count];
    if (!r13) goto label_0x088094;
    if (r3 == 0) goto label_0x088094;
    r14 = [(id)r10 firstObject];
    r15 = [(id)r10 removeObjectAtIndex:0];
    r16 = [TKKSRuntime safeObjectFrom:r14 selectors:@[@"imageNameString"]];
    r17 = [NSString class];
    r18 = DY_SDK_CALL(objc_opt_isKindOfClass, r16, r17, r14, @[@"imageNameString"]);
    if (!(r18 & 1)) goto label_0x088054;
    r19 = [(id)r16 length];
    if (!r19) goto label_0x088054;
    goto label_0x088074;

label_0x088054: ;
    r20 = [(id)r14 subviews];
    r21 = [(id)r10 addObjectsFromArray:r20];
    if ((1 & 1)) goto label_0x087fe8;
    goto label_0x088098;

label_0x088084: ;
    goto label_0x0880ac;

label_0x08808c: ;
    goto label_0x088564;

label_0x088094: ;
    r22 = [0 length];
    if (!r22) goto label_0x088150;
    if (!r3) goto label_0x0880f8;
    r23 = [0 containsString:@"like_after"];
    if ((r23 & 1)) goto label_0x0880e4;
    r24 = [0 containsString:@"like_before"];
    if (!r24) goto label_0x088150;

label_0x0880e4: ;
    r25 = [0 containsString:@"like_after"];
    goto label_0x08811c;

label_0x0880f8: ;
    r26 = [0 containsString:@"favorite"];
    if (!r26) goto label_0x088150;
    r27 = [0 containsString:@"unfavorite"];
    if (!(r27 & 1)) goto label_0x088128;

label_0x08811c: ;

label_0x088120: ;
    goto label_0x088158;

label_0x088128: ;
    r28 = [0 containsString:@"favorite_active"];
    if ((r28 & 1)) goto label_0x088148;
    r29 = [0 containsString:@"favorite_v2"];
    if (!r29) goto label_0x088150;
    goto label_0x088120;

label_0x088150: ;

label_0x088158: ;
    r30 = [NSMutableArray array];
    return (&local_0x158[0x10])(&local_0x158, r10);
    r31 = [TKKSRuntime safeObjectFrom:r14 selectors:@[@"viewModel", @"elementModel", @"model"]];
    return (&local_0x158[0x10])(&local_0x158, r31, r14, @[@"viewModel", @"elementModel", @"model"]);
    r32 = [(id)r16 controller];
    r33 = [TKKSRuntime safeObjectFrom:r32 selectors:@[@"rightContainer"]];
    r34 = [TKKSRuntime safeObjectFrom:r33 selectors:@[@"model"]];
    return (&local_0x158[0x10])(&local_0x158, r34, r33, @[@"model"]);
    r35 = [(id)r30 copy];
    r36 = [(id)r35 countByEnumeratingWithState:&local_0x110 objects:&local_0x2c8 count:16];
    if (!r36) goto label_0x088350;

label_0x08826c: ;
    if ((*v8) == (*&local_0x158[0x10])) goto label_0x088280;
    r37 = DY_SDK_CALL(objc_enumerationMutation, r35);

label_0x088280: ;
    r38 = [@[@"awemeModel", @"videoModel", @"itemModel", @"contentModel", @"aweme"] countByEnumeratingWithState:&local_0xd0 objects:&local_0x248 count:16];
    if (!r38) goto label_0x088330;

label_0x0882ac: ;

label_0x0882b0: ;
    if ((*v8) == (*v8)) goto label_0x0882c0;
    r39 = DY_SDK_CALL(objc_enumerationMutation, @[@"awemeModel", @"videoModel", @"itemModel", @"contentModel", @"aweme"]);

label_0x0882c0: ;
    r40 = [NSArray arrayWithObjects:&local_0x240 count:1];
    r41 = [TKKSRuntime safeObjectFrom:v8[0] selectors:r40];
    return (&local_0x158[0x10])(&local_0x158, r41, v8[0], r40);
    if ((0 + 1) < r38) goto label_0x0882b0;
    r42 = [@[@"awemeModel", @"videoModel", @"itemModel", @"contentModel", @"aweme"] countByEnumeratingWithState:&local_0xd0 objects:&local_0x248 count:16];
    if (r42) goto label_0x0882ac;

label_0x088330: ;
    if ((r41 + 1) < v8) goto label_0x088270;
    r43 = [(id)r35 countByEnumeratingWithState:&local_0x110 objects:&local_0x2c8 count:16];
    if (r43) goto label_0x08826c;
    r44 = [(id)r30 countByEnumeratingWithState:&local_0x90 objects:&local_0x1c0 count:16];
    if (!r44) goto label_0x08849c;

label_0x08837c: ;
    if ((*v8) == (*v8)) goto label_0x088390;
    r45 = DY_SDK_CALL(objc_enumerationMutation, r30);

label_0x088390: ;
    if (!v8[0]) goto label_0x088468;
    r46 = [(id)tmp5 countByEnumeratingWithState:&local_0x180 objects:(v29 - 0xe0) count:16];
    if (!r46) goto label_0x088440;

label_0x0883c4: ;

label_0x0883c8: ;
    if ((*v8) == (*v8)) goto label_0x0883d8;
    r47 = DY_SDK_CALL(objc_enumerationMutation, tmp5);

label_0x0883d8: ;
    r48 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r49 = DY_SDK_CALL(objc_opt_respondsToSelector, v8[0], r48);
    if (!(r49 & 1)) goto label_0x088428;
    r50 = [NSArray arrayWithObjects:(v29 - 0xe8) count:1];
    r51 = [TKKSRuntime safeIntegerFrom:v8[0] selectors:r50 defaultValue:0];
    if (r51 == 1) goto label_0x088490;
    if ((0 + 1) < r46) goto label_0x0883c8;
    r52 = [(id)tmp5 countByEnumeratingWithState:&local_0x180 objects:(v29 - 0xe0) count:16];
    if (r52) goto label_0x0883c4;

label_0x088440: ;
    r53 = [TKKSRuntime strictBoolFrom:v8[0] selectors:tmp4 defaultValue:0];
    if ((r53 & 1)) goto label_0x088624;
    goto label_0x08846c;

label_0x08846c: ;
    if ((0 + 1) < (0 + 1)) goto label_0x088384;
    r54 = [(id)r30 countByEnumeratingWithState:&local_0x90 objects:&local_0x1c0 count:16];
    if (r54) goto label_0x08837c;
    goto label_0x0884a4;
    goto label_0x0884a0;

label_0x08849c: ;

label_0x0884a0: ;
    r55 = hook_or_fn_0x08c298(r52);
    if ((0 & 1)) goto label_0x0884dc;
    if ((r3 & 1)) goto label_0x0884dc;
    r56 = [v8[0] favoriteManualActive];

label_0x0884dc: ;
    if (!w9) goto label_0x08858c;
    r57 = [v8[0] railInactiveStreak];
    r58 = [(id)r57 setObject:0x8008b0 forKeyedSubscript:@selector(iconOnlyMode)];

label_0x088508: ;
    r59 = [NSNumber numberWithBool:v9];
    r60 = [v8[0] railActiveStates];
    r61 = [(id)r60 setObject:r59 forKeyedSubscript:@selector(iconOnlyMode)];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x08862c;
    return v9;

label_0x08858c: ;
    r62 = [(id)v0 railActiveStates];
    r63 = [(id)r62 objectForKeyedSubscript:@selector(iconOnlyMode)];
    r64 = [(id)r63 boolValue];
    r65 = [v8[0] railInactiveStreak];
    r66 = [(id)r65 objectForKeyedSubscript:@selector(iconOnlyMode)];
    r67 = [(id)r66 integerValue];
    if (!r64) goto label_0x088508;
    if (r67 > 2) goto label_0x088508;
    r68 = [NSNumber numberWithInteger:(r67 + 1)];
    r69 = [v8[0] railInactiveStreak];
    r70 = [(id)r69 setObject:r68 forKeyedSubscript:@selector(iconOnlyMode)];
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
    r2 = [self controller];
    r3 = hook_or_fn_0x08bc84(styleRailIcons, r2, styleRailIcons, model);
    if (!r3) goto label_0x088700;
    r4 = [self railIcons];
    r5 = [(id)r4 allValues];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x160 objects:&local_0x350 count:16];
    if (!r6) goto label_0x089334;

label_0x0886c4: ;

label_0x0886c8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0886d8;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);

label_0x0886d8: ;
    r8 = [v8[0] clearIcon];
    if ((0 + 1) < r6) goto label_0x0886c8;
    r9 = [(id)r5 countByEnumeratingWithState:&local_0x160 objects:&local_0x350 count:16];
    if (r9) goto label_0x0886c4;
    goto label_0x089334;
    r10 = [TKKSConfig shared];
    r11 = [(id)r10 homeRailIconStyle];
    if (r11 <= 0) goto label_0x0892c0;
    r12 = [(0 + 1) controller];
    r13 = [TKKSRuntime safeObjectFrom:r12 selectors:@[@"rightContainer"]];
    r14 = [@[@{@"elements": @[@"AWEPlayInteractionLikeElement"], @"key": @"home_rail_like"}, @{@"elements": @[@"AWEPlayInteractionCommentElement", @"AWEPlayInteractionStandardCommentElement"], @"key": @"home_rail_comment"}, @{@"elements": @[@"AWEPlayInteractionFavoriteElement"], @"key": @"home_rail_favorite"}, @{@"elements": @[@"AWEPlayInteractionShareElement", @"AWEPlayInteractionNewShareAndMsgNoticeElement", @"AWEPlayInteractionLiteShareFissionInnerFeedShareElement"], @"key": @"home_rail_share"}] countByEnumeratingWithState:&local_0xe0 objects:&local_0x250 count:16];
    if (!r14) goto label_0x089330;

label_0x0887b0: ;

label_0x0887b4: ;
    if ((*v8) == (*r14)) goto label_0x0887cc;
    r15 = DY_SDK_CALL(objc_enumerationMutation, @[@{@"elements": @[@"AWEPlayInteractionLikeElement"], @"key": @"home_rail_like"}, @{@"elements": @[@"AWEPlayInteractionCommentElement", @"AWEPlayInteractionStandardCommentElement"], @"key": @"home_rail_comment"}, @{@"elements": @[@"AWEPlayInteractionFavoriteElement"], @"key": @"home_rail_favorite"}, @{@"elements": @[@"AWEPlayInteractionShareElement", @"AWEPlayInteractionNewShareAndMsgNoticeElement", @"AWEPlayInteractionLiteShareFissionInnerFeedShareElement"], @"key": @"home_rail_share"}]);

label_0x0887cc: ;
    r16 = [v8[0] objectForKeyedSubscript:@"key"];
    r17 = [v8[0] objectForKeyedSubscript:@"elements"];
    r18 = [(id)r17 countByEnumeratingWithState:&local_0xa0 objects:&local_0x1d0 count:16];
    if (!r18) goto label_0x088890;

label_0x088824: ;
    if ((*v8) == (*v8)) goto label_0x088834;
    r19 = DY_SDK_CALL(objc_enumerationMutation, r17);

label_0x088834: ;
    r20 = hook_or_fn_0x08beac(r13, v8[0]);
    r21 = hook_or_fn_0x08bf08(r20, styleRailIcons);
    r22 = hook_or_fn_0x083ee8(r21, styleRailIcons);
    if (r22) goto label_0x088898;
    if ((0 + 1) < r18) goto label_0x088828;
    r23 = [(id)r17 countByEnumeratingWithState:&local_0xa0 objects:&local_0x1d0 count:16];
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
    r27 = [UIImageView class];
    r28 = DY_SDK_CALL(objc_opt_isKindOfClass, r26, r27);
    if (!(r28 & 1)) goto label_0x08893c;
    r29 = hook_or_fn_0x083ee8(r26, styleRailIcons);
    if ((r29 & 1)) goto label_0x088958;

label_0x08893c: ;
    r30 = hook_or_fn_0x08c0e4(0, 6);
    r31 = [(id)r16 isEqualToString:@"home_rail_favorite"];
    if ((((0 != 0) ? w8 : (0 + 1)) & 1)) goto label_0x088978;
    r32 = [(0 + 1) attachFavoriteTapOnView:0];

label_0x088978: ;
    r33 = [(0 + 1) railIcons];
    r34 = [(id)r33 objectForKeyedSubscript:r16];
    r35 = [(0 + 1) railIconActiveForKey:r16 model:model view:0 glyph:r30];
    if (!r35) goto label_0x0889cc;
    r36 = [(id)r16 isEqualToString:@"home_rail_like"];
    r37 = [(id)r16 isEqualToString:@"home_rail_favorite"];
    goto label_0x0889d4;

label_0x0889cc: ;

label_0x0889d4: ;
    if (r11 != 5) goto label_0x088a08;
    r38 = [(id)r16 isEqualToString:@"home_rail_like"];
    if (!r38) goto label_0x088c6c;

label_0x0889fc: ;
    goto label_0x088c88;
    r39 = [NSString class];
    r40 = DY_SDK_CALL(objc_opt_isKindOfClass, r16, r39);
    if (!(r40 & 1)) goto label_0x088c30;
    r41 = [(id)r16 length];
    if (!r41) goto label_0x088c30;
    if (r11 != 1) goto label_0x088d94;
    if (!(r20 & 1)) goto label_0x088e24;
    r42 = [NSString class];
    r43 = DY_SDK_CALL(objc_opt_isKindOfClass, r16, r42);
    if (!(r43 & 1)) goto label_0x088f88;
    r44 = [(id)r16 length];
    if (!r44) goto label_0x088f88;
    if (g_data_0x88d2d0 != -1) goto label_0x089284;

label_0x088a7c: ;
    r45 = DY_SDK_CALL(objc_sync_enter, g_data_0x88d2c8);
    r46 = [(id)g_data_0x88d2c8 objectForKeyedSubscript:r16];
    r47 = DY_SDK_CALL(objc_sync_exit, g_data_0x88d2c8, r16);
    if (!((r46 == 0) & 1)) goto label_0x088f8c;
    r48 = hook_or_fn_0x13f874(r16, r16);
    r49 = [(id)r48 CGImage];
    if (!r49) goto label_0x088fa8;
    r50 = DY_SDK_CALL(CGImageGetWidth, r49, r16);
    r51 = DY_SDK_CALL(CGImageGetHeight, r49, r16);
    if ((r50 - 0x201) < -0x1f9) goto label_0x088fac;
    if ((r51 - 0x201) < -0x1f9) goto label_0x088fac;
    r52 = DY_SDK_CALL(calloc, r51, 1, r16);
    if (!r52) goto label_0x088fa8;
    r53 = DY_SDK_CALL(CGColorSpaceCreateDeviceGray, r52, 1, r16);
    r54 = DY_SDK_CALL(CGBitmapContextCreate, r53, r50, r16, 8);
    r55 = DY_SDK_CALL(CGColorSpaceRelease, r53, r50, r16, 8);
    if (!r54) goto label_0x088fa4;
    r56 = DY_SDK_CALL(CGContextDrawImage, r54, r49, r16, 8);
    r57 = DY_SDK_CALL(CGContextRelease, r54, r49, r16, 8);
    r58 = DY_SDK_CALL(calloc, r51, 1, r16, 8);
    if (!r58) goto label_0x088fa4;
    r59 = [NSMutableArray arrayWithCapacity:@selector(setPoiAnchorBtn:)];

label_0x088bd8: ;
    if (r50 == 0) goto label_0x088fec;
    r60 = [NSNumber numberWithUnsignedLong:0];
    r61 = [(id)r59 addObject:r60];
    r62 = [NSNumber numberWithUnsignedLong:v8];
    r63 = [(id)r59 addObject:r62];
    goto label_0x088bd8;

label_0x088c30: ;
    r64 = [UIColor whiteColor];
    if (!0) goto label_0x088cbc;
    r65 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    goto label_0x088cdc;

label_0x088c6c: ;
    r66 = [(id)r16 isEqualToString:@"home_rail_comment"];
    if (!(r66 & 1)) goto label_0x088d38;

label_0x088c88: ;
    r67 = hook_or_fn_0x492c50(@"rail_comment");
    if (!r67) goto label_0x088ce4;
    r68 = [(id)r67 imageWithRenderingMode:1];

label_0x088cb4: ;
    goto label_0x088ce8;

label_0x088cbc: ;
    if (!0) goto label_0x088d58;
    r69 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x088cdc: ;
    goto label_0x088ce8;

label_0x088ce4: ;
    if (!r30) goto label_0x088d60;

label_0x088cf0: ;
    if (!0) goto label_0x088d60;
    if (r34) goto label_0x088d20;
    r70 = [[TKKSHomeRailIcon alloc] init];
    r71 = [(0 + 1) railIcons];
    r72 = [(id)r71 setObject:r70 forKeyedSubscript:r16];
    r73 = [(id)r70 replaceGlyph:r30 inRail:styleRailIcons withImage:0 tint:v0];
    goto label_0x088d68;
    r74 = [(id)r16 isEqualToString:@"home_rail_favorite"];
    if (!r74) goto label_0x088dfc;
    goto label_0x0889fc;

label_0x088d58: ;
    if (r30) goto label_0x088cf0;

label_0x088d60: ;
    r75 = [(id)r70 clearIcon];
    if ((0 + 1) < r14) goto label_0x0887b4;
    goto label_0x08929c;

label_0x088d94: ;
    if (g_data_0x88d2e0 != -1) goto label_0x08926c;

label_0x088da4: ;
    r76 = [NSString stringWithFormat:@"%ld:%d:%@"];
    r77 = [(id)g_data_0x88d2d8 objectForKey:r76];
    if (!r77) goto label_0x088e3c;
    goto label_0x088f98;

label_0x088dfc: ;
    r78 = [(id)r16 isEqualToString:@"home_rail_share"];
    if ((r78 & 1)) goto label_0x088c88;
    goto label_0x088cb4;

label_0x088e24: ;
    r79 = hook_or_fn_0x13f874(r16);
    goto label_0x088c34;

label_0x088e3c: ;
    r80 = [(id)r16 isEqualToString:@"home_rail_like"];
    r81 = [(id)r16 isEqualToString:@"home_rail_comment"];
    r82 = [(id)r16 isEqualToString:@"home_rail_favorite"];
    r83 = [(id)r16 isEqualToString:@"home_rail_share"];
    if (!(r80 & 1)) goto label_0x088f94;
    r84 = [UIGraphicsImageRendererFormat defaultFormat];
    r85 = [(id)r84 setOpaque:0];
    r86 = [(id)r84 setScale:0];
    r87 = [[UIGraphicsImageRenderer alloc] initWithSize:r84 format:v3];
    r88 = [(id)r87 imageWithActions:&local_0x1a0];
    r89 = [(id)r88 imageWithRenderingMode:2];
    if (!r89) goto label_0x088f7c;
    r90 = [(id)g_data_0x88d2d8 setObject:r89 forKey:r76];
    goto label_0x088f98;

label_0x088f88: ;
    goto label_0x088c34;

label_0x088f94: ;
    goto label_0x088c34;
    r91 = DY_SDK_CALL(free, r87);

label_0x088fa8: ;
    if (!0) goto label_0x088fe4;
    r92 = DY_SDK_CALL(objc_sync_enter, g_data_0x88d2c8);
    r93 = [(id)g_data_0x88d2c8 setObject:0 forKeyedSubscript:r16];
    r94 = DY_SDK_CALL(objc_sync_exit, g_data_0x88d2c8, 0, r16);
    goto label_0x088f8c;

label_0x088fec: ;
    if (!r51) goto label_0x089160;

label_0x088ff8: ;
    r95 = [NSNumber numberWithUnsignedLong:v2];
    r96 = [(id)r76 addObject:r95];
    r97 = [NSNumber numberWithUnsignedLong:((r88 + v2) - 1)];
    r98 = [(id)r76 addObject:r97];
    if (!(r51 - 1)) goto label_0x089160;
    goto label_0x088ff8;

label_0x089054: ;
    r99 = [(id)r76 lastObject];
    r100 = [(id)r99 unsignedIntegerValue];
    r101 = [(id)r76 removeLastObject];
    if (r84[r100]) goto label_0x089160;
    if (r87[r100] hi 40) goto label_0x089160;
    r84[r100] = 1;
    if (r87[r100] == 40) goto label_0x0890d8;
    r102 = [NSNumber numberWithUnsignedInteger:(r100 - 1)];
    r103 = [(id)r76 addObject:r102];

label_0x0890d8: ;
    if ((v8 + 1) >= r88) goto label_0x089104;
    r104 = [NSNumber numberWithUnsignedInteger:(r100 + 1)];
    r105 = [(id)r76 addObject:r104];

label_0x089104: ;
    if ((v8 + 1) < r88) goto label_0x089128;
    r106 = [NSNumber numberWithUnsignedLong:(r100 - r88)];
    r107 = [(id)r76 addObject:r106];

label_0x089128: ;
    if ((r84 + 1) >= r51) goto label_0x089160;
    r108 = [NSNumber numberWithUnsignedLong:(r100 + r88)];
    r109 = [(id)r76 addObject:r108];
    r110 = [(id)r76 count];
    if (r110) goto label_0x089054;
    r111 = DY_SDK_CALL(calloc, r51, 4, r108);
    if (!r111) goto label_0x08924c;

label_0x089180: ;
    if (r51 == v8) goto label_0x0891b8;
    if (r87[v8] hi 40) goto label_0x0891a8;
    if (r84[v8]) goto label_0x0891b0;

label_0x0891a8: ;
    r111[v8] = -1;

label_0x0891b0: ;
    goto label_0x089180;
    r112 = DY_SDK_CALL(free, r87);
    r113 = DY_SDK_CALL(free, r84);
    r114 = DY_SDK_CALL(CGColorSpaceCreateDeviceRGB, r113);
    r115 = DY_SDK_CALL(CGBitmapContextCreate, r111, r88, r51, 8);
    r116 = DY_SDK_CALL(CGColorSpaceRelease, r114, r88, r51, 8);
    if (!r115) goto label_0x089258;
    r117 = DY_SDK_CALL(CGBitmapContextCreateImage, r115, r88, r51, 8);
    r118 = DY_SDK_CALL(CGContextRelease, r115, r88, r51, 8);
    r119 = DY_SDK_CALL(free, r111, r88, r51, 8);
    if (!r117) goto label_0x089264;
    r120 = [(id)r82 scale];
    r121 = [UIImage imageWithCGImage:r117 scale:0 orientation:v4];
    r122 = DY_SDK_CALL(CGImageRelease, r117, r88, r117, 0);
    r123 = [(id)r121 imageWithRenderingMode:2];
    goto label_0x089264;
    r124 = DY_SDK_CALL(free, r87, r88, 2, 0);
    goto label_0x08925c;

label_0x089258: ;

label_0x08925c: ;
    r125 = DY_SDK_CALL(free);
    goto label_0x088fac;

label_0x08926c: ;
    r126 = DY_SDK_CALL(dispatch_once, 0x88d2e0, __global_block_0x140410);
    goto label_0x088da4;

label_0x089284: ;
    r127 = DY_SDK_CALL(dispatch_once, 0x88d2d0, __global_block_0x13f9e4);
    goto label_0x088a7c;

label_0x08929c: ;
    r128 = [@[@{@"elements": @[@"AWEPlayInteractionLikeElement"], @"key": @"home_rail_like"}, @{@"elements": @[@"AWEPlayInteractionCommentElement", @"AWEPlayInteractionStandardCommentElement"], @"key": @"home_rail_comment"}, @{@"elements": @[@"AWEPlayInteractionFavoriteElement"], @"key": @"home_rail_favorite"}, @{@"elements": @[@"AWEPlayInteractionShareElement", @"AWEPlayInteractionNewShareAndMsgNoticeElement", @"AWEPlayInteractionLiteShareFissionInnerFeedShareElement"], @"key": @"home_rail_share"}] countByEnumeratingWithState:&local_0xe0 objects:&local_0x250 count:16];
    if (r128) goto label_0x0887b0;
    goto label_0x089330;
    r129 = [(id)r13 railIcons];
    r130 = [(id)r129 allValues];
    r131 = [(id)r130 countByEnumeratingWithState:&local_0x120 objects:&local_0x2d0 count:16];
    if (!r131) goto label_0x089330;

label_0x0892fc: ;

label_0x089300: ;
    if ((*v8) == (*r128)) goto label_0x089310;
    r132 = DY_SDK_CALL(objc_enumerationMutation, r130);
    r133 = [(*v8)[0] clearIcon];
    if ((0 + 1) < r131) goto label_0x089300;
    r134 = [(id)r130 countByEnumeratingWithState:&local_0x120 objects:&local_0x2d0 count:16];
    if (r134) goto label_0x0892fc;
    if ((*stack_chk_guard) != (*v8)) goto label_0x089354;
    return;

label_0x089354: ;
    goto label_0x08935c;
    r135 = DY_SDK_CALL(objc_sync_exit, (*r128));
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, attachFavoriteTapOnView, g_data_0x88a2b0, attachFavoriteTapOnView);
    if (r1) goto label_0x0893e8;
    r2 = DY_SDK_CALL(objc_setAssociatedObject, attachFavoriteTapOnView, g_data_0x88a2b0, kCFBooleanTrue, 1);
    r3 = [attachFavoriteTapOnView isUserInteractionEnabled];
    if ((r3 & 1)) goto label_0x0893b8;
    r4 = [attachFavoriteTapOnView setUserInteractionEnabled:1];

label_0x0893b8: ;
    r5 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(favoriteButtonTapped:)];
    r6 = [(id)r5 setCancelsTouchesInView:0];
    r7 = [(id)r5 setDelaysTouchesEnded:0];
    r8 = [attachFavoriteTapOnView addGestureRecognizer:r5];

label_0x0893e8: ;
    return;
}

// [0x0893f4..0x089444]
- (void)favoriteButtonTapped:(id)favoriteButtonTapped {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    r1 = [self favoriteManualActive];
    r2 = [self setFavoriteManualActive:favoriteButtonTapped];
    r3 = [self refreshRailIcons];
    r4 = DY_SDK_CALL(dispatch_time, 0, 0xee6b280, favoriteButtonTapped);
    r5 = DY_SDK_CALL(dispatch_after, r4, dispatch_main_q, &local_0x8);
    return;
}

// [0x089444..0x0894e0]
- (void)scheduleBootstrapRetry {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x28;
    r1 = [self bootstrapPending];
    if ((r1 & 1)) goto label_0x0894d8;
    r2 = [self bootstrapRetryCount];
    if (r2 > 23) goto label_0x0894d8;
    r3 = [self setBootstrapPending:1];
    r4 = [self bootstrapRetryCount];
    r5 = [self setBootstrapRetryCount:(r4 + 1)];
    r6 = [self bootstrapRetryCount];
    *&local_0x28 = /* weak */ self;
    r7 = DY_SDK_CALL(dispatch_time, 0, self, (r4 + 1));
    r8 = DY_SDK_CALL(dispatch_after, r7, dispatch_main_q, &local_0x0);

label_0x0894d8: ;
    return;
}

// [0x0894e0..0x0894e8]
- (void)syncRail {
    [self syncRailForReveal:0];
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
    r1 = [self controller];
    r2 = [(id)r1 viewIfLoaded];
    r3 = [(id)r2 window];
    r4 = [TKKSConfig shared];
    r5 = hook_or_fn_0x08b53c(r4, v30, syncRailForReveal);
    if (!(r5 & 1)) goto label_0x089650;
    if (!syncRailForReveal) goto label_0x089590;
    r6 = [self setLeaving:0];
    r7 = [self setPlateHiddenSince:0];
    r8 = [self setRailShowStreak:2];
    r9 = [self bootstrapDeadline];
    r10 = DY_SDK_CALL(CFAbsoluteTimeGetCurrent, r9, v30, 2);
    r11 = [self setBootstrapDeadline:2];

label_0x089590: ;
    r12 = [self leaving];
    if ((r12 & 1)) goto label_0x089654;
    if (!r3) goto label_0x089654;
    r13 = [(id)r2 isHidden];
    if ((r13 & 1)) goto label_0x089654;
    r14 = [(id)r2 alpha];
    if (d0 > 0.05) goto label_0x089654;
    r15 = [self detailHost];
    r16 = hook_or_fn_0x08b5d0(r1, r15);
    r17 = [self surface];
    if (r17 == r16) goto label_0x0895f4;
    r18 = [self resetRail];
    r19 = [self setSurface:r16];
    r20 = [(id)r2 bounds];
    r21 = [(id)r2 convertRect:r3 toView:v3];
    if (!r16) goto label_0x089650;
    r22 = [(id)r3 bounds];
    r23 = DY_SDK_CALL(CGRectGetHeight, r22, r15, r3);
    r24 = [(id)r3 bounds];
    r25 = DY_SDK_CALL(CGRectGetWidth, r24, r15, r3);
    if (d12 ls d0) goto label_0x089650;
    r26 = DY_SDK_CALL(CGRectGetWidth, r25, r15, r3);
    r27 = [(id)r3 bounds];
    r28 = DY_SDK_CALL(CGRectGetWidth, r27, r15, r3);
    if (d12 >= (d0 * 0.85)) goto label_0x08966c;
    goto label_0x089678;
    r29 = [self resetRail];
    return;
    r30 = [(id)r3 bounds];
    r31 = DY_SDK_CALL(CGRectIntersectsRect, r30, r15, r3);

label_0x089678: ;
    if ((syncRailForReveal & 1)) goto label_0x08968c;
    if ((v0 & 1)) goto label_0x08968c;
    r32 = [self scheduleBootstrapRetry];
    goto label_0x089654;
    r33 = hook_or_fn_0x08380c(r1, @"rightContainerView");
    if (!r33) goto label_0x0896c8;
    if (r33 == r2) goto label_0x0896c8;
    r34 = [(id)r33 isDescendantOfView:r2];
    if (!r34) goto label_0x0896c8;
    r35 = [(id)r33 bounds];
    r36 = DY_SDK_CALL(CGRectIsEmpty, r35, @"rightContainerView", r2);
    if (!r36) goto label_0x0896d8;

label_0x0896c8: ;
    r37 = [self scheduleBootstrapRetry];
    goto label_0x089654;

label_0x0896d8: ;
    if (!(syncRailForReveal & 1)) goto label_0x089730;

label_0x0896dc: ;
    r38 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"context"]];
    r39 = [TKKSRuntime safeObjectFrom:r38 selectors:@[@"model"]];
    if (!r39) goto label_0x08975c;
    goto label_0x08977c;
    r40 = [(id)r33 isHidden];
    if ((r40 & 1)) goto label_0x089750;
    r41 = [(id)r33 alpha];
    if (d0 > d13) goto label_0x089750;
    r42 = hook_or_fn_0x08bc84(r33, r1, r38, @[@"model"]);
    if (!r42) goto label_0x0896dc;

label_0x089750: ;
    r43 = [self suspendRailDecorations];
    goto label_0x0896d0;

label_0x08975c: ;
    r44 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"model"]];
    r45 = [TKKSRuntime safeStringFrom:r44 selectors:@[@"itemID"]];
    r46 = [self videoID];
    if (r46 == r45) goto label_0x0897e0;
    r47 = [self videoID];
    r48 = [(id)r47 isEqualToString:r45];
    goto label_0x0897e4;

label_0x0897e0: ;
    r49 = [self presentation];
    r50 = [(id)r49 view];
    if (r50 != r33) goto label_0x08981c;
    if (!0) goto label_0x089844;
    r51 = [self resetRail];
    r52 = [self presentation];
    r53 = [(id)r52 setView:r33];
    r54 = [self setVideoID:r45];

label_0x089844: ;
    r55 = [(id)r4 homeRailAutoCollapse];
    if ((r55 & 1)) goto label_0x08985c;
    r56 = hook_or_fn_0x08aeac(r55);
    g_data_0x88bddb = 0;

label_0x08985c: ;
    r57 = [(id)r4 homeRailAutoCollapse];
    if (!(r57 & 1)) goto label_0x089a60;
    r58 = [self installHandleInView:r2];
    r59 = [(id)r4 homeRailGlassEnabled];
    r60 = [self handle];
    r61 = [(id)r60 subviews];
    r62 = [(id)r61 firstObject];
    r63 = [(id)r62 setHidden:r2];
    r64 = [(id)r4 homeRailGlassEnabled];
    r65 = [self handle];
    r66 = [(id)r65 subviews];
    r67 = [(id)r66 lastObject];
    r68 = [(id)r67 setHidden:r64];
    r69 = [(id)r2 bounds];
    r70 = DY_SDK_CALL(CGRectGetMinY, r69, r64);
    r71 = DY_SDK_CALL(CGRectGetHeight, r70, r64);
    r72 = [(id)r4 homeRailVerticalOffset];
    r73 = DY_SDK_CALL(CGRectGetMaxX, r72, r64);
    r74 = [self handle];
    r75 = [(id)r74 frame];
    r76 = DY_SDK_CALL(CGRectEqualToRect, r75, r64);
    if ((r76 & 1)) goto label_0x0899a8;
    r77 = [self handle];
    r78 = [(id)r77 setFrame:CGRectMake(d0, -44, d2, d3)];

label_0x0899a8: ;
    r79 = DY_SDK_CALL(UIAccessibilityIsVoiceOverRunning);
    r80 = hook_or_fn_0x45e720(r79);
    if (!(r66 & 1)) goto label_0x0899d4;
    r81 = [self cancelRailCollapse];
    r82 = hook_or_fn_0x08aeac(r81);
    g_data_0x88bddb = 0;

label_0x0899d4: ;
    r83 = [self collapsingRail];
    if ((r83 & 1)) goto label_0x089b1c;
    r84 = [self setExpanded:v2];
    r85 = [self expanded];
    r86 = [self handle];
    r87 = [(id)r86 setHidden:r85];
    r88 = [self expanded];
    if (!r88) goto label_0x089b2c;
    r89 = [self setPlatesSuppressed:0];
    r90 = [self presentation];
    r91 = [(id)r90 restore];
    r92 = [(id)r4 homeRailGlassEnabled];
    if (!r92) goto label_0x089c58;
    r93 = [self layoutRailPlatesBehind:r33];
    goto label_0x089c5c;

label_0x089a60: ;
    r94 = [self cancelRailCollapse];
    r95 = [self setExpanded:1];
    r96 = [self setPlatesSuppressed:0];
    r97 = [self handle];
    r98 = [(id)r97 setHidden:1];
    r99 = [self interactionTap];
    r100 = [(id)r99 view];
    r101 = [self interactionTap];
    r102 = [(id)r100 removeGestureRecognizer:r101];
    r103 = [self presentation];
    r104 = [(id)r103 restore];
    r105 = [(id)r4 homeRailGlassEnabled];
    if (!r105) goto label_0x089b08;
    r106 = [self layoutRailPlatesBehind:r33];
    goto label_0x089b0c;
    r107 = [self hideRailPlates];

label_0x089b0c: ;
    r108 = [self styleRailIcons:r33 model:r44];
    goto label_0x0896d0;

label_0x089b2c: ;
    r109 = [self interactionTap];
    r110 = [(id)r109 view];
    r111 = [self interactionTap];
    r112 = [(id)r110 removeGestureRecognizer:r111];
    r113 = [self setPlatesSuppressed:1];
    r114 = [self hideRailPlates];
    r115 = [self presentation];
    r116 = [(id)r115 hideContents];
    r117 = [self handle];
    r118 = [(id)r117 setHidden:0];
    r119 = [self handle];
    r120 = [(id)r119 setAlpha:1];
    r121 = [self handle];
    r122 = [(id)r121 setTransform:&local_0x20];
    r123 = [(id)r2 subviews];
    r124 = [(id)r123 lastObject];
    r125 = [self handle];
    if (r124 == r125) goto label_0x089b1c;
    r126 = [self handle];
    r127 = [(id)r2 bringSubviewToFront:r126];
    goto label_0x089b1c;
    r128 = [(id)r126 hideRailPlates];
    r129 = [(id)r126 styleRailIcons:r33 model:r44];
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
    r1 = [NSMutableArray array];
    r2 = animatedRailItemsInContainer.subviews;
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0x100) count:16];
    if (!r3) goto label_0x089e00;

label_0x089cf8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x089d08;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = [(*v8)[0] isHidden];
    if ((r5 & 1)) goto label_0x089de8;
    r6 = [(*v8)[0] alpha];
    if (d0 > d9) goto label_0x089de8;
    r7 = [(*v8)[0] bounds];
    r8 = DY_SDK_CALL(CGRectIsEmpty, r7);
    if ((r8 & 1)) goto label_0x089de8;
    r9 = [(*v8)[0] subviews];
    r10 = [(id)r9 count];
    if (r10 < 3) goto label_0x089de0;
    r11 = [(*v8)[0] bounds];
    r12 = DY_SDK_CALL(CGRectGetHeight, r11);
    r13 = [(*v8)[0] bounds];
    r14 = DY_SDK_CALL(CGRectGetWidth, r13);
    if (d8 <= (d0 + d0)) goto label_0x089de4;
    r15 = [(*v8)[0] subviews];
    r16 = [(id)r15 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r16) goto label_0x089dd8;

label_0x089d8c: ;
    if ((*v8) == (*(*v8))) goto label_0x089d9c;
    r17 = DY_SDK_CALL(objc_enumerationMutation, r15);
    r18 = [(*v8)[0] isHidden];
    if ((r18 & 1)) goto label_0x089dc4;
    r19 = [(*v8)[0] alpha];
    if (d0 < d9) goto label_0x089dc4;
    r20 = [(*v8)[0] bounds];
    r21 = DY_SDK_CALL(CGRectIsEmpty, r20);
    if ((r21 & 1)) goto label_0x089dc4;
    r22 = [(id)r1 addObject:(*v8)[0]];
    if ((0 + 1) < r16) goto label_0x089d90;
    r23 = [(id)r15 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r23) goto label_0x089d8c;
    goto label_0x089de8;
    r24 = [(id)r1 addObject:r15];
    if ((0 + 1) < r3) goto label_0x089cfc;
    r25 = [(id)r2 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0x100) count:16];
    if (r25) goto label_0x089cf8;
    r26 = [(id)r1 count];
    if (!r26) goto label_0x089e1c;
    goto label_0x089e28;
    goto label_0x089e28;

label_0x089e1c: ;
    r27 = [NSArray0__struct addObject:animatedRailItemsInContainer];
    if ((*stack_chk_guard) != v8) goto label_0x089e40;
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
    r1 = [self presentation];
    r2 = [(id)r1 view];
    r3 = [self handle];
    if (!r2) goto label_0x08a384;
    r4 = [(id)r2 window];
    if (!r4) goto label_0x08a384;
    r5 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, r4, v30);
    if ((r5 & 1)) goto label_0x08a384;
    r6 = [(id)r3 superview];
    if (!r6) goto label_0x089f18;
    r7 = [(id)r3 superview];
    r8 = [(id)r3 center];
    r9 = [(id)r2 window];
    r10 = [(id)r7 convertPoint:r9 toView:v3];
    goto label_0x089f48;
    r11 = [(id)r2 bounds];
    r12 = DY_SDK_CALL(CGRectGetMaxX, r11, v30, r9);
    r13 = [(id)r2 bounds];
    r14 = DY_SDK_CALL(CGRectGetMidY, r13, v30, r9);
    r15 = [(id)r2 window];
    r16 = [(id)r2 convertPoint:r15 toView:v3];
    r17 = [self animatedRailItemsInContainer:r2];
    r18 = [self railPlates];
    r19 = [(id)r18 countByEnumeratingWithState:&local_0x170 objects:&local_0x238 count:16];
    if (!r19) goto label_0x08a088;

label_0x089fb4: ;

label_0x089fb8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x089fc8;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r18);

label_0x089fc8: ;
    r21 = [v8[0] isHidden];
    if ((r21 & 1)) goto label_0x08a06c;
    r22 = [v8[0] alpha];
    if (d0 > d13) goto label_0x08a06c;
    r23 = [v8[0] superview];
    r24 = [v8[0] center];
    r25 = [(id)r2 window];
    r26 = [(id)r23 convertPoint:r25 toView:v3];
    r27 = DY_SDK_CALL(CGAffineTransformMakeScale, r23, r25);
    r28 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r27, r25);
    r29 = DY_SDK_CALL(CGAffineTransformConcat, &local_0x110, &local_0xe0, r25);
    r30 = [v8[0] setTransform:&local_0x110];
    r31 = [v8[0] setAlpha:0.0];
    if ((0 + 1) < r19) goto label_0x089fb8;
    r32 = [(id)r18 countByEnumeratingWithState:&local_0x170 objects:&local_0x238 count:16];
    if (r32) goto label_0x089fb4;

label_0x08a088: ;
    r33 = [(id)r17 count];
    r34 = [NSMutableArray arrayWithCapacity:r33];
    r35 = [(id)r17 countByEnumeratingWithState:&local_0xa0 objects:&local_0x1b8 count:16];
    if (!r35) goto label_0x08a1e0;

label_0x08a0f0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x08a100;
    r36 = DY_SDK_CALL(objc_enumerationMutation, r17);

label_0x08a100: ;
    r37 = [v8[0] alpha];
    r38 = [NSNumber numberWithDouble:d0];
    r39 = [(id)r34 addObject:r38];
    r40 = [v8[0] superview];
    r41 = [v8[0] center];
    r42 = [(id)r2 window];
    r43 = [(id)r40 convertPoint:r42 toView:v3];
    r44 = DY_SDK_CALL(CGAffineTransformMakeScale, r40, r42);
    r45 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r44, r42);
    r46 = DY_SDK_CALL(CGAffineTransformConcat, &local_0x110, &local_0xe0, r42);
    r47 = [v8[0] setTransform:&local_0x110];
    r48 = [v8[0] setAlpha:0.0];
    if ((0 + 1) < r35) goto label_0x08a0f4;
    r49 = [(id)r17 countByEnumeratingWithState:&local_0xa0 objects:&local_0x1b8 count:16];
    if (r49) goto label_0x08a0f0;
    r50 = [(id)r17 count];
    r51 = [(id)r17 count];
    if (0 >= r51) goto label_0x08a2d0;
    r52 = [(id)r17 objectAtIndexedSubscript:0];
    r53 = [(id)r34 objectAtIndexedSubscript:0];
    r54 = [(id)r53 doubleValue];
    r55 = [UIView animateWithDuration:6 delay:&local_0x40 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:&hook_or_fn_0x08b4e8];
    goto label_0x08a22c;

label_0x08a2d0: ;
    r56 = [(id)r18 count];
    if (0 >= r56) goto label_0x08a374;
    r57 = [(id)r18 objectAtIndexedSubscript:0];
    r58 = [(id)r57 isHidden];
    if ((r58 & 1)) goto label_0x08a368;
    r59 = [UIView animateWithDuration:6 delay:&local_0x18 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:NSConcreteStackBlock];
    goto label_0x08a308;
    if ((*stack_chk_guard) != NSConcreteStackBlock) goto label_0x08a3a0;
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
    r1 = [self cancelRailCollapse];
    g_data_0x88bddb = 0;
    r2 = [self setExpanded:1];
    r3 = [(id)g_data_0x88cff0 allObjects];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x08a430;

label_0x08a3f4: ;
    if ((*v8) == g_data_0x88c000) goto label_0x08a404;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    if ((*v8)[0] == 0) goto label_0x08a41c;
    r6 = [(*v8)[0] setExpanded:1];
    if ((0 + 1) < r4) goto label_0x08a3f8;
    r7 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x08a3f4;
    r8 = [self syncRail];
    r9 = [self animateRailBurstExpand];
    r10 = hook_or_fn_0x08ade0(1, &local_0x0, &local_0x48);
    if ((*stack_chk_guard) != (*v8)) goto label_0x08a458;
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
    r2 = [self presentation];
    r3 = [(id)r2 view];
    r4 = [self collapsingRail];
    if ((r4 & 1)) goto label_0x08a518;
    r5 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, r4, v30);
    if ((r5 & 1)) goto label_0x08a4fc;
    r6 = DY_SDK_CALL(UIAccessibilityIsVoiceOverRunning, r5, v30);
    if ((r6 & 1)) goto label_0x08a4fc;
    r7 = [(id)r3 window];
    if (!r7) goto label_0x08a4f8;
    r8 = [(id)r3 isHidden];
    if ((r8 & 1)) goto label_0x08a4f8;
    r9 = [(id)r3 alpha];
    if (d0 <= 0.05) goto label_0x08a530;

label_0x08a4fc: ;
    g_data_0x88bddb = 1;
    r10 = [self setExpanded:0];
    r11 = [self syncRail];
    if ((*stack_chk_guard) != 0x88b000) goto label_0x08ab38;
    return;

label_0x08a530: ;
    r12 = [self handle];
    r13 = [(id)r12 window];
    r14 = [(id)r3 window];
    if (r13 != r14) goto label_0x08a4fc;
    r15 = [self setCollapsingRail:1];
    r16 = [self collapseGeneration];
    r17 = [self setCollapseGeneration:(r16 + 1)];
    r18 = [self handle];
    r19 = [(id)r18 setHidden:0];
    r20 = [self handle];
    r21 = [(id)r20 superview];
    r22 = [(id)r21 subviews];
    r23 = [(id)r22 lastObject];
    r24 = [self handle];
    if (r23 == r24) goto label_0x08a65c;
    r25 = [self handle];
    r26 = [(id)r25 superview];
    r27 = [self handle];
    r28 = [(id)r26 bringSubviewToFront:r27];

label_0x08a65c: ;
    r29 = [self interactionTap];
    r30 = [(id)r29 view];
    r31 = [self interactionTap];
    r32 = [(id)r30 removeGestureRecognizer:r31];
    r33 = [self handle];
    r34 = [(id)r33 superview];
    r35 = [self handle];
    r36 = [(id)r35 center];
    r37 = [(id)r3 window];
    r38 = [(id)r34 convertPoint:r37 toView:v3];
    r39 = [self animatedRailItemsInContainer:r3];
    r40 = [self railPlates];
    r41 = [(id)r39 count];
    r42 = [NSMutableArray arrayWithCapacity:r41];
    r43 = [(id)r39 countByEnumeratingWithState:&local_0x1e0 objects:&local_0x2a0 count:16];
    if (!r43) goto label_0x08a7d4;

label_0x08a778: ;

label_0x08a77c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x08a78c;
    r44 = DY_SDK_CALL(objc_enumerationMutation, r39);

label_0x08a78c: ;
    r45 = [v8[0] alpha];
    r46 = [NSNumber numberWithDouble:d0];
    r47 = [(id)r42 addObject:r46];
    if ((0 + 1) < r43) goto label_0x08a77c;
    r48 = [(id)r39 countByEnumeratingWithState:&local_0x1e0 objects:&local_0x2a0 count:16];
    if (r48) goto label_0x08a778;
    r49 = DY_SDK_CALL(CGAffineTransformMakeScale, r39, &local_0x1e0, &local_0x2a0);
    r50 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r49, &local_0x1e0, &local_0x2a0);
    r51 = DY_SDK_CALL(CGAffineTransformConcat, &local_0x180, &local_0x150, &local_0x1e0, &local_0x2a0);
    r52 = [self handle];
    r53 = [(id)r52 setTransform:&local_0x180];
    r54 = [self handle];
    r55 = [(id)r54 setAlpha:0.0];
    r56 = [UIView animateWithDuration:2 delay:&local_0x128 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    r57 = [(id)r39 count];
    if (0 >= r57) goto label_0x08a9b4;
    r58 = [(id)r39 objectAtIndexedSubscript:0];
    r59 = [(id)r58 superview];
    r60 = [(id)r58 center];
    r61 = [(id)r3 window];
    r62 = [(id)r59 convertPoint:r61 toView:&local_0x128];
    r63 = [UIView animateWithDuration:0x10004 delay:&local_0xf0 options:0 animations:v5 completion:v6];
    goto label_0x08a8e0;
    r64 = [(id)r40 countByEnumeratingWithState:&local_0xb0 objects:&local_0x220 count:16];
    if (!r64) goto label_0x08aaa0;

label_0x08a9d4: ;
    if ((*v8) == (*NSConcreteStackBlock)) goto label_0x08a9e4;
    r65 = DY_SDK_CALL(objc_enumerationMutation, r40);

label_0x08a9e4: ;
    r66 = [v8[0] isHidden];
    if ((r66 & 1)) goto label_0x08aa88;
    r67 = [v8[0] alpha];
    if (d0 > d10) goto label_0x08aa88;
    r68 = [v8[0] superview];
    r69 = [v8[0] center];
    r70 = [(id)r3 window];
    r71 = [(id)r68 convertPoint:r70 toView:v3];
    r72 = [UIView animateWithDuration:0x10004 delay:&local_0x68 options:0 animations:v5 completion:v6];
    if ((0 + 1) < r64) goto label_0x08a9d8;
    r73 = [(id)r40 countByEnumeratingWithState:&local_0xb0 objects:&local_0x220 count:16];
    if (r73) goto label_0x08a9d4;
    *&local_0x180 = /* weak */ self;
    r74 = DY_SDK_CALL(dispatch_time, 0, self, &local_0xb0, &local_0x220);
    r75 = DY_SDK_CALL(dispatch_after, r74, dispatch_main_q, &local_0x20, &local_0x220);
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

// [0x08ad90..0x08ade0]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
