// ============================================================================
//  DIInsProfileMoreMenuOverlay.mm
//  Subsystem : DIIns / EnhancedMore
//  Hierarchy : DIInsProfileMoreMenuOverlay : UIView
//  Layout    : Binary Class @ 0x888658 | Instance Size: 80 bytes
//  Members   : 9 ivars, 9 properties, 28 methods, 55 helper/hook funcs
//  Pref Keys : DYInsConfirmFollow, DYInsProfileRemoveRecommendTab, DYInsProfileSearchMode
//  Class Refs: AWEProfileHeaderProvidedServiceSectionViewModel, AWEProfileHeaderTagAreaSectionViewModel, AWEProfileHeaderVirtualPersonalSectionViewModel, AWEUserProfileUGCHeaderContributionGuideBannerSectionViewModel, DIInsMoreMenuEntry, DIInsMoreMenuRowButton, NSArray, NSCharacterSet (+20 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4360ac..0x4360f8]
DYVal hook_or_fn_0x4360ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(shadowContainer));
    r2 = DYMsg(r1, @selector(setAlpha:), 1);
    r3 = DYMsg(arg0[0x20], @selector(shadowContainer));
    r4 = DYMsg(r3, @selector(setTransform:), &local_0x0);
    return r3;
}

// [0x4360f8..0x4361b4] // Refs: UIBlurEffect, UIGlassEffect
DYVal hook_or_fn_0x4360f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal w1;
    r1 = DYCallSDK(NSSelectorFromString, @"effectWithStyle:", arg1, arg2, arg3);
    if (!DYCallSDK(NSClassFromString, @"UIGlassEffect")) goto label_0x436180;
    r2 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"UIGlassEffect"), r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x436180;
    r3 = DYMsg(DYCallSDK(NSClassFromString, @"UIGlassEffect"), r1, 0);
    if (!r3) goto label_0x436180;
    r4 = DYCallSDK(NSSelectorFromString, @"setInteractive:", r1, 0, arg3);
    r5 = DYCallSDK(objc_opt_respondsToSelector, r3, r4, 0, arg3);
    if (!(r5 & 1)) goto label_0x4361a4;
    r6 = DYMsg(r3, r4, 1);
    goto label_0x4361a4;
    goto label_0x436170;

label_0x436170: ;
    if (w1 != 1) goto label_0x4361b0;
    r7 = DYCallSDK(objc_begin_catch);
    r8 = DYCallSDK(objc_end_catch, r7);

label_0x436180: ;
    r9 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), ((arg0 != 0) ? DYVal(16 ) : DYVal(11)));

label_0x4361a4: ;
    return r9;

label_0x4361b0: ;
    r10 = __Unwind_Resume();
    return (DYVal)DYVal();
}

// [0x4361b4..0x4361e0]
DYVal hook_or_fn_0x4361b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(executeEntry:), arg1);
    return *(arg0 + 0x20);
}

// [0x4361e0..0x4362ac] // Refs: UIApplication, UIPasteboard
DYVal hook_or_fn_0x4361e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("UIPasteboard"), @selector(generalPasteboard));
    r2 = DYMsg(r1, @selector(setString:), arg0[0x20]);
    r3 = DYMsg(*(arg0 + 0x28), @selector(window));
    if (!r3) goto label_0x436240;
    goto label_0x436264;
    r4 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r5 = DYMsg(r4, @selector(keyWindow));
    r6 = DYMsg(*(arg0 + 0x28), @selector(dismissNativeMenuVC));
    r7 = DYCallSDK(dispatch_time, 0, 0x7270e00, arg0[0x20], arg3);
    r8 = DYCallSDK(dispatch_after, r7, dispatch_main_q, &local_0x8, arg3);
    return r5;

label_0x436240: ;
label_0x436264: ;
    return (DYVal)DYVal();
}

// [0x4362ac..0x436314] // GlobalBlock struct @ 0x74c368
DYVal __global_block_invoke_0x4362ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg1, @selector(sortBucket));
    r2 = DYMsg(arg2, @selector(sortBucket));
    if (r1 != r2) goto label_0x4362e4;
    goto label_0x436300;

label_0x4362e4: ;
    r3 = DYMsg(arg1, @selector(sortBucket));
    r4 = DYMsg(arg2, @selector(sortBucket));
    return ((r3 < r4) ? -1 : (-1 + 1));

label_0x436300: ;
    return (DYVal)DYVal();
}

// [0x436314..0x436324]
DYVal hook_or_fn_0x436314(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x42711c(arg0[0x20], @"已复制抖音号", arg2, arg3);
}

// [0x436324..0x4363a4]
DYVal hook_or_fn_0x436324(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x30;
    DYVal v29;
    r1 = DYMsg(arg0[0x20], @selector(shadowContainer));
    r2 = DYMsg(r1, @selector(setAlpha:), 0.0);
    r3 = DYCallSDK(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r4 = DYCallSDK(CGAffineTransformMakeTranslation, r3, arg1, arg2, arg3);
    r5 = DYCallSDK(CGAffineTransformConcat, (v29 - 0x40), &local_0x30, arg2, arg3);
    r6 = DYMsg(arg0[0x20], @selector(shadowContainer));
    r7 = DYMsg(r6, @selector(setTransform:), (v29 - 0x40));
    return r6;
}

// [0x4363a4..0x4363ac]
DYVal hook_or_fn_0x4363a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(dismissNativeMenuVC));
}

// [0x436ca4..0x436d4c] // Refs: UIColor
DYVal hook_or_fn_0x436ca4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = (g_data_0x88ff10)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x3813b0(r1, arg1, arg2, arg3);
    r3 = hook_or_fn_0x43a1f4(arg0, 1, arg2, arg3);
    r4 = hook_or_fn_0x45ee74(r3, 1, arg2, arg3);
    if (!r4) goto label_0x436d38;
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x42b190);
    r6 = DYMsg(arg0, @selector(traitCollection));
    r7 = DYMsg(r5, @selector(resolvedColorWithTraitCollection:), r6);
    r8 = DYMsg(arg0, @selector(view));
    r9 = DYMsg(r8, @selector(setBackgroundColor:), r7);
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x43bac8, r7, arg3);

label_0x436d38: ;
    return (DYVal)DYVal();
}

// [0x436d4c..0x436dc4]
DYVal hook_or_fn_0x436d4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    double d0 = 0.0, d8 = 0.0;
    r1 = (g_data_0x88ff18)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45ee74(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x436db8;
    r3 = hook_or_fn_0x43a1f4(arg0, 1, arg2, arg3);
    if (!r3) goto label_0x436db4;
    r4 = DYMsg(r3, @selector(desiredHeaderHeight));
    if (d0 < 240) goto label_0x436db4;
    r5 = DYMsg(r3, @selector(desiredHeaderHeight));
    if (d0 <= d8) goto label_0x436db4;
    r6 = DYMsg(r3, @selector(desiredHeaderHeight));

label_0x436db8: ;
    return v0;

label_0x436db4: ;
    return (DYVal)DYVal();
}

// [0x436dc4..0x436e84] // Refs: UIColor
DYVal hook_or_fn_0x436dc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = (g_data_0x88ff28)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x43a0a4(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x43a1f4(arg0, r2, arg2, arg3);
    if (!r2) goto label_0x436e10;
    r4 = hook_or_fn_0x45ee74(r3, r2, arg2, arg3);
    if ((r4 & 1)) goto label_0x436e18;
    goto label_0x436e70;

label_0x436e10: ;
    r5 = hook_or_fn_0x45ee9c();
    if (!r5) goto label_0x436e70;
    r6 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x42b190);
    r7 = DYMsg(arg0, @selector(traitCollection));
    r8 = DYMsg(r6, @selector(resolvedColorWithTraitCollection:), r7);
    r9 = DYMsg(arg0, @selector(view));
    r10 = DYMsg(r9, @selector(setBackgroundColor:), r8);
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x43bac4, r8);

label_0x436e18: ;
label_0x436e70: ;
    return (DYVal)DYVal();
}

// [0x436e84..0x436f94] // Refs: NSString
DYVal hook_or_fn_0x436e84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    return (g_data_0x88ff30)(arg0, arg1, arg2, arg3);
    if (!arg2) goto label_0x436ebc;
    r1 = hook_or_fn_0x47cb18(arg2, arg1, arg2, arg3);

label_0x436ebc: ;
    r2 = hook_or_fn_0x43a0a4(arg0);
    r3 = hook_or_fn_0x43a1f4(arg0, r2);
    if (!arg2) goto label_0x436f84;
    if (!r3) goto label_0x436f84;
    r4 = hook_or_fn_0x42c810(arg2, @"uniqueID");
    r5 = hook_or_fn_0x42c810(arg2, @"shortID");
    r6 = DYMsg(objc_getClass("NSString"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r4, r6);
    if (!(r7 & 1)) goto label_0x436f34;
    r8 = DYMsg(r4, @selector(length));
    if (r8) goto label_0x436f54;
    r9 = DYMsg(objc_getClass("NSString"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r5, r9);
    if (!(r10 & 1)) goto label_0x436f50;
    r11 = DYMsg(r5, @selector(length));
    goto label_0x436f54;

label_0x436f50: ;
    r12 = DYMsg(0, @selector(length));
    if (!r12) goto label_0x436f68;
    r13 = DYMsg(r3, @selector(setCapturedDouyinID:), 0);
    r14 = DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x43bac0, 0);
    return arg2;

label_0x436f34: ;
label_0x436f54: ;
label_0x436f68: ;
label_0x436f84: ;
    return (DYVal)DYVal();
}

// [0x436f94..0x436fa0]
DYVal hook_or_fn_0x436f94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (g_data_0x88ff38)(arg0, arg1, arg2, g_data_0x88ff38);
}

// [0x436fa0..0x437030]
DYVal hook_or_fn_0x436fa0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0;
    double d0 = 0.0, d8 = 0.0;
    r1 = (g_data_0x88ff40)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x43a0a4(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x436fdc;
    r3 = hook_or_fn_0x45ee74(r2, arg1, arg2, arg3);
    if ((r3 & 1)) goto label_0x436fe4;
    goto label_0x437024;

label_0x436fdc: ;
    r4 = hook_or_fn_0x45ee9c();
    if (!r4) goto label_0x437024;
    r5 = hook_or_fn_0x43a1f4(arg0, r2);
    if (!r5) goto label_0x437020;
    r6 = DYMsg(r5, @selector(desiredHeaderHeight));
    if (d0 < 240) goto label_0x437020;
    r7 = DYMsg(r5, @selector(desiredHeaderHeight));
    if (d0 <= d8) goto label_0x437020;
    r8 = DYMsg(r5, @selector(desiredHeaderHeight));

label_0x437024: ;
    return v0;

label_0x436fe4: ;
label_0x437020: ;
    return (DYVal)DYVal();
}

// [0x437030..0x4370b8]
DYVal hook_or_fn_0x437030(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    double d0 = 0.0, d8 = 0.0;
    r1 = (g_data_0x88ff50)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(viewIfLoaded));
    r3 = hook_or_fn_0x438eac(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x4370a8;
    r4 = hook_or_fn_0x439c60(r3, arg1, arg2, arg3);
    if (!r4) goto label_0x4370a8;
    r5 = DYMsg(r3, @selector(desiredHeaderHeight));
    if (d0 < 240) goto label_0x4370a8;
    r6 = DYMsg(r3, @selector(desiredHeaderHeight));
    if (d0 <= d8) goto label_0x4370a8;
    r7 = DYMsg(r3, @selector(desiredHeaderHeight));
    return r3;

label_0x4370a8: ;
    return (DYVal)DYVal();
}

// [0x4370b8..0x437114]
DYVal hook_or_fn_0x4370b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = (g_data_0x88ff60)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(view));
    r3 = hook_or_fn_0x438eac(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x437108;
    r4 = DYMsg(r3, @selector(setHeaderVC:), arg0);

label_0x437108: ;
    return r3;
}

// [0x437114..0x437178]
DYVal hook_or_fn_0x437114(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = (g_data_0x88ff70)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x43ba44(arg0, r1, arg2, arg3);
    if (!r2) goto label_0x437168;
    r3 = DYMsg(r2, @selector(setNavMoreCtrl:), arg0);
    if (!r1) goto label_0x437168;
    r4 = DYMsg(r2, @selector(setNativeSideBarView:), r1);
    return r1;

label_0x437168: ;
    return (DYVal)DYVal();
}

// [0x437178..0x4371f0] // Keys: DYInsProfileSearchMode
DYVal hook_or_fn_0x437178(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = (g_data_0x88ff80)(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4371d4;
    r2 = hook_or_fn_0x42c810(arg0, @"profileContext", arg2, arg3);
    r3 = hook_or_fn_0x43a2a4(r2, @"profileContext", arg2, arg3);
    if (!r3) goto label_0x4371dc;
    r4 = hook_or_fn_0x42ce7c(r3, @"profileContext", arg2, arg3);
    if ((r4 & 1)) goto label_0x4371cc;
    r5 = hook_or_fn_0x02c590(@"DYInsProfileSearchMode", @"profileContext", arg2, arg3);
    if (!r5) goto label_0x4371dc;

label_0x4371cc: ;
    goto label_0x4371e0;

label_0x4371d4: ;
    goto label_0x4371e4;

label_0x4371dc: ;

label_0x4371e4: ;
    return 1;

label_0x4371e0: ;
    return (DYVal)DYVal();
}

// [0x4371f0..0x437254]
DYVal hook_or_fn_0x4371f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = (g_data_0x88ff88)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x43ba44(arg0, r1, arg2, arg3);
    if (!r2) goto label_0x437244;
    r3 = DYMsg(r2, @selector(setNavSearchCtrl:), arg0);
    if (!r1) goto label_0x437244;
    r4 = DYMsg(r2, @selector(setNativeSearchView:), r1);
    return r1;

label_0x437244: ;
    return (DYVal)DYVal();
}

// [0x437254..0x4372b8]
DYVal hook_or_fn_0x437254(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = (g_data_0x88ff98)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x43ba44(arg0, r1, arg2, arg3);
    if (!r2) goto label_0x4372a8;
    r3 = DYMsg(r2, @selector(setNavAddFriendCtrl:), arg0);
    if (!r1) goto label_0x4372a8;
    r4 = DYMsg(r2, @selector(setNativeAddFriendView:), r1);
    return r1;

label_0x4372a8: ;
    return (DYVal)DYVal();
}

// [0x4372b8..0x43731c]
DYVal hook_or_fn_0x4372b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = (g_data_0x88ffa8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x43ba44(arg0, r1, arg2, arg3);
    if (!r2) goto label_0x43730c;
    r3 = DYMsg(r2, @selector(setNavBackCtrl:), arg0);
    if (!r1) goto label_0x43730c;
    r4 = DYMsg(r2, @selector(setNativeBackView:), r1);
    return r1;

label_0x43730c: ;
    return (DYVal)DYVal();
}

// [0x43731c..0x437374]
DYVal hook_or_fn_0x43731c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = (g_data_0x88ffb8)(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x437364;
    r2 = hook_or_fn_0x42c810(arg0, @"profileContext", arg2, arg3);
    r3 = hook_or_fn_0x43a2a4(r2, @"profileContext", arg2, arg3);
    r4 = hook_or_fn_0x43b820(r3, @"profileContext", arg2, arg3);
    goto label_0x437368;

label_0x437364: ;

label_0x437368: ;
    return 0;
}

// [0x437374..0x4373d4] // Refs: NSHashTable
DYVal hook_or_fn_0x437374(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x88ffc8)(arg0, arg1, arg2, arg3);
    if (g_data_0x88fed8) goto label_0x4373c0;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88fed8 = r2;
    r3 = DYMsg(g_data_0x88fed8, @selector(addObject:), arg0);
    return hook_or_fn_0x43ad24(arg0, arg1, arg0, arg3);

label_0x4373c0: ;
    return (DYVal)DYVal();
}

// [0x4373d4..0x437434] // Refs: NSHashTable
DYVal hook_or_fn_0x4373d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x88ffd8)(arg0, arg1, arg2, arg3);
    if (g_data_0x88fec8) goto label_0x437420;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88fec8 = r2;
    r3 = DYMsg(g_data_0x88fec8, @selector(addObject:), arg0);
    return hook_or_fn_0x43b104(arg0, arg1, arg0, arg3);

label_0x437420: ;
    return (DYVal)DYVal();
}

// [0x437434..0x437494] // Refs: NSHashTable
DYVal hook_or_fn_0x437434(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x88ffe8)(arg0, arg1, arg2, arg3);
    if (g_data_0x88fed0) goto label_0x437480;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88fed0 = r2;
    r3 = DYMsg(g_data_0x88fed0, @selector(addObject:), arg0);
    return hook_or_fn_0x43b5dc(arg0, arg1, arg0, arg3);

label_0x437480: ;
    return (DYVal)DYVal();
}

// [0x437494..0x4377bc] // Refs: NSArray, NSCharacterSet, NSMutableArray, UILabel
DYVal hook_or_fn_0x437494(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v0, v1, v29, v30, v8;
    r1 = (g_data_0x88fff8)(arg0, arg1, v30, arg3);
    r2 = hook_or_fn_0x438eac(arg0, arg1, v30, arg3);
    if (!r2) goto label_0x4377a0;
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), arg0);
    r4 = DYMsg(r3, @selector(count));
    if (!r4) goto label_0x43779c;
    r5 = DYMsg(r3, @selector(firstObject));
    r6 = DYMsg(r3, @selector(removeObjectAtIndex:), 0);
    r7 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r5, r7, 0, arg3);
    if (!(r8 & 1)) goto label_0x4375d0;
    r9 = DYMsg(r5, @selector(text));
    r10 = DYMsg(r5, @selector(attributedText));
    r11 = DYMsg(r10, @selector(string));
    r12 = DYMsg(r5, @selector(accessibilityLabel));
    r13 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x78), 3);
    goto label_0x43761c;

label_0x4375d0: ;
    r14 = DYMsg(r5, @selector(accessibilityLabel));
    r15 = DYMsg(r14, @selector(length));
    if (!r15) goto label_0x437704;
    r16 = DYMsg(r5, @selector(accessibilityLabel));
    r17 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x80), 1);
    r18 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0x100), 16);
    if (!r18) goto label_0x437694;

label_0x43763c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x43764c;
    r19 = DYCallSDK(objc_enumerationMutation, r17);

label_0x43764c: ;
    r20 = DYMsg(v8[0], @selector(length));
    if (!r20) goto label_0x43767c;
    r21 = DYMsg(v8[0], @selector(rangeOfString:), @"抖音号：");
    if (r21 != 9223372036854775807) goto label_0x43770c;
    r22 = DYMsg(v8[0], @selector(rangeOfString:), @"抖音号:");
    if (r22 != 9223372036854775807) goto label_0x43770c;
    if ((0 + 1) < r18) goto label_0x437640;
    r23 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0x100), 16);
    if (r23) goto label_0x43763c;
    r24 = DYMsg(r5, @selector(subviews));
    r25 = DYMsg(r24, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r25) goto label_0x4376ec;

label_0x4376bc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4376cc;
    r26 = DYCallSDK(objc_enumerationMutation, r24);
    r27 = DYMsg(r3, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r25) goto label_0x4376c0;
    r28 = DYMsg(r24, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r28) goto label_0x4376bc;
    goto label_0x437508;

label_0x437704: ;
    goto label_0x437620;

label_0x43770c: ;
    r29 = DYMsg(r2, @selector(substringFromIndex:), (v0 + v1));
    r30 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r31 = DYMsg(r29, @selector(stringByTrimmingCharactersInSet:), r30);
    r32 = DYMsg(r31, @selector(length));
    if (!r32) goto label_0x43778c;
    r33 = DYMsg(r2, @selector(capturedDouyinID));
    r34 = DYMsg(r33, @selector(isEqualToString:), r31);
    if ((r34 & 1)) goto label_0x43778c;
    r35 = DYMsg(r2, @selector(setCapturedDouyinID:), r31);
    r36 = DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x43ba40, r31);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x4377b8;
    return r2;

label_0x4377b8: ;

label_0x437508: ;
label_0x43761c: ;
label_0x437620: ;
label_0x437640: ;
label_0x43767c: ;
label_0x437694: ;
label_0x4376c0: ;
label_0x4376cc: ;
label_0x4376ec: ;
label_0x43778c: ;
label_0x43779c: ;
label_0x4377a0: ;
    return (DYVal)DYVal();
}

// [0x4377bc..0x43795c] // Refs: NSMutableArray, UIImageView
DYVal hook_or_fn_0x4377bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0;
    r1 = (g_data_0x890008)(arg0, arg1, v30, arg3);
    r2 = hook_or_fn_0x438eac(arg0, arg1, v30, arg3);
    if (!r2) goto label_0x437944;
    r3 = DYMsg(r2, @selector(setNativeAvatarCell:), arg0);
    r4 = hook_or_fn_0x42c810(arg0, @"delegate", arg0, arg3);
    if (!r4) goto label_0x437830;
    r5 = DYMsg(r2, @selector(setAvatarSectionCtrl:), r4);
    r6 = hook_or_fn_0x43b8c4(r2, r4, r4, arg3);
    r7 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), arg0);
    r8 = DYMsg(r7, @selector(count));
    if (!r8) goto label_0x43793c;
    r9 = DYMsg(r7, @selector(firstObject));
    r10 = DYMsg(r7, @selector(removeObjectAtIndex:), 0);
    r11 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r9, r11, 0, arg3);
    if (!(r12 & 1)) goto label_0x4378c4;
    r13 = DYMsg(r9, @selector(image));
    if (!r13) goto label_0x4378c0;
    r14 = DYMsg(r9, @selector(bounds));
    r15 = DYCallSDK(CGRectGetWidth, r14, r11, 0, arg3);
    if (d0 < 60) goto label_0x4378c0;
    r16 = DYMsg(r9, @selector(bounds));
    r17 = DYCallSDK(CGRectGetHeight, r16, r11, 0, arg3);
    if (d0 >= 60) goto label_0x43791c;
    r18 = DYMsg(r9, @selector(subviews));
    r19 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r19) goto label_0x437910;

label_0x4378e4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4378f4;
    r20 = DYCallSDK(objc_enumerationMutation, r18);
    r21 = DYMsg(r7, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r19) goto label_0x4378e8;
    r22 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r22) goto label_0x4378e4;
    goto label_0x437850;
    r23 = DYMsg(r2, @selector(setCapturedAvatarImage:), r18);
    r24 = DYMsg(r2, @selector(isMine));
    if (!r24) goto label_0x437934;
    r25 = hook_or_fn_0x4467f0(r18, r18, &local_0x40);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x437958;
    return r2;

label_0x437958: ;

label_0x437830: ;
label_0x437850: ;
label_0x4378c0: ;
label_0x4378c4: ;
label_0x4378e8: ;
label_0x4378f4: ;
label_0x437910: ;
label_0x43791c: ;
label_0x437934: ;
label_0x43793c: ;
label_0x437944: ;
    return (DYVal)DYVal();
}

// [0x43795c..0x437a34] // Refs: UIView
DYVal hook_or_fn_0x43795c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    return (g_data_0x890018)(arg0, arg1, arg2, arg3);
    r1 = DYMsg(objc_getClass("UIView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg2, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x4379b8;
    r3 = hook_or_fn_0x438eac(arg2, r1, arg2, arg3);
    if (r3) goto label_0x4379fc;

label_0x4379b8: ;
    r4 = hook_or_fn_0x42c810(arg0, @"profileContext");
    r5 = hook_or_fn_0x43a2a4(r4, @"profileContext");
    if (!r5) goto label_0x4379e8;
    goto label_0x4379f4;
    if (!(*DYVal(0x88ff00))) goto label_0x437a28;
    r6 = DYMsg((*DYVal(0x88ff00)), @selector(setAvatarSectionCtrl:), arg0);
    r7 = DYMsg(objc_getClass("UIView"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, arg2, r7, arg0);
    if (!(r8 & 1)) goto label_0x437a1c;
    r9 = DYMsg((*DYVal(0x88ff00)), @selector(setNativeAvatarCell:), arg2);
    r10 = hook_or_fn_0x43b8c4((*DYVal(0x88ff00)), arg0, arg2);

label_0x437a28: ;
    return arg2;

label_0x4379e8: ;
label_0x4379f4: ;
label_0x4379fc: ;
label_0x437a1c: ;
    return (DYVal)DYVal();
}

// [0x437a34..0x437ac0]
DYVal hook_or_fn_0x437a34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = (g_data_0x890028)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x42c810(arg0, @"profileContext", arg2, arg3);
    r3 = hook_or_fn_0x43a2a4(r2, @"profileContext", arg2, arg3);
    if (!r3) goto label_0x437a8c;
    if (g_data_0x88fef8) goto label_0x437a98;
    goto label_0x437ab0;
    if (!(*DYVal(0x88ff00))) goto label_0x437ab0;
    r4 = DYMsg((*DYVal(0x88ff00)), @selector(setStoryRingCtrl:), arg0);
    r5 = DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x43a90c, arg0, arg3);
    return r2;

label_0x437a8c: ;
label_0x437a98: ;
label_0x437ab0: ;
    return (DYVal)DYVal();
}

// [0x437ac0..0x437aec]
DYVal hook_or_fn_0x437ac0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x890038)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x43a874(arg0, arg1, arg2, arg3);
}

// [0x437aec..0x437b18]
DYVal hook_or_fn_0x437aec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x890040)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x43a874(arg0, arg1, arg2, arg3);
}

// [0x437b18..0x437b40]
DYVal hook_or_fn_0x437b18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x890050)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x43a630(arg0, arg1, arg2, arg3);
}

// [0x437b40..0x437b68]
DYVal hook_or_fn_0x437b40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x890058)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x43a630(arg0, arg1, arg2, arg3);
}

// [0x437b68..0x437b90]
DYVal hook_or_fn_0x437b68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x890060)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x43a630(arg0, arg1, arg2, arg3);
}

// [0x437b90..0x437c54]
DYVal hook_or_fn_0x437b90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    r1 = (g_data_0x890070)(arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(profileContext), arg2, arg3);
    if (!(r2 & 1)) goto label_0x437bdc;
    r3 = DYMsg(arg0, @selector(profileContext));
    goto label_0x437be0;

label_0x437bdc: ;

label_0x437be0: ;
    r4 = hook_or_fn_0x43a2a4(0);
    if (!(r2 & 1)) goto label_0x437bf4;

label_0x437bf4: ;
    if (!r4) goto label_0x437c24;
    r5 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(story25PublishButton));
    if (!(r5 & 1)) goto label_0x437c2c;
    r6 = DYMsg(arg0, @selector(story25PublishButton));
    if (r6) goto label_0x437c34;
    goto label_0x437c48;

label_0x437c24: ;
    return v0;

label_0x437c2c: ;
    if (!0) goto label_0x437c48;

label_0x437c34: ;
    if (!g_data_0x88fef8) goto label_0x437c48;
    r7 = DYMsg(g_data_0x88fef8, @selector(setNativeAvatarPlusBtn:), 0);

label_0x437c48: ;
    return 0;
}

// [0x437c54..0x437cd4] // Refs: UIView
DYVal hook_or_fn_0x437c54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = (g_data_0x890080)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x438eac(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x437cc8;
    r3 = DYMsg(r2, @selector(isMine));
    if (!r3) goto label_0x437cc8;
    r4 = hook_or_fn_0x42c810(arg0, @"switchAccountButton", arg2, arg3);
    r5 = DYMsg(objc_getClass("UIView"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, arg2, arg3);
    if (!(r6 & 1)) goto label_0x437cc4;
    r7 = DYMsg(r2, @selector(setNativeSwitchAccountBtn:), r4);

label_0x437cc8: ;
    return r2;

label_0x437cc4: ;
    return (DYVal)DYVal();
}

// [0x437cd4..0x437d1c]
DYVal hook_or_fn_0x437cd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x890090)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x438eac(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x437d10;
    r3 = DYMsg(r2, @selector(setNativeEditCell:), arg0);

label_0x437d10: ;
    return r2;
}

// [0x437d1c..0x437d64]
DYVal hook_or_fn_0x437d1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x8900a0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x438eac(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x437d58;
    r3 = DYMsg(r2, @selector(setNativeStatsCell:), arg0);

label_0x437d58: ;
    return r2;
}

// [0x437d64..0x437ff0] // Refs: NSMutableArray, UIButton
DYVal hook_or_fn_0x437d64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal local_0x30, local_0x70, local_0x8;
    DYVal stack_chk_guard, v0, v30, v8;
    double d0 = 0.0;
    r1 = (g_data_0x8900b0)(arg0, arg1, v30, arg3);
    r2 = hook_or_fn_0x438eac(arg0, arg1, v30, arg3);
    if (!r2) goto label_0x437fd8;
    r3 = DYMsg(r2, @selector(isMine));
    if ((r3 & 1)) goto label_0x437fd8;
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), arg0);
    r6 = DYMsg(r5, @selector(count));
    if (!r6) goto label_0x437ec0;
    r7 = DYMsg(r5, @selector(firstObject));
    r8 = DYMsg(r5, @selector(removeObjectAtIndex:), 0);
    r9 = hook_or_fn_0x42cb80(r7, @"AWEUserRelationButton", 0, arg3);
    if ((r9 & 1)) goto label_0x437e30;
    r10 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r7, r10, 0, arg3);
    if (!(r11 & 1)) goto label_0x437e54;
    r12 = DYMsg(r7, @selector(bounds));
    r13 = DYCallSDK(CGRectGetWidth, r12, r10, 0, arg3);
    if (d0 < 28) goto label_0x437e54;
    r14 = DYMsg(r7, @selector(bounds));
    r15 = DYCallSDK(CGRectGetHeight, r14, r10, 0, arg3);
    if (d0 < 24) goto label_0x437e54;
    r16 = DYMsg(r4, @selector(addObject:), r7);
    r17 = DYMsg(r7, @selector(subviews));
    r18 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r18) goto label_0x437eb4;

label_0x437e80: ;

label_0x437e84: ;
    if ((*DYVal(v8)) == (*DYVal(g_data_0x8900b0))) goto label_0x437e94;
    r19 = DYCallSDK(objc_enumerationMutation, r17);

label_0x437e94: ;
    r20 = DYMsg(r5, @selector(addObject:), v8[0]);
    if ((0 + 1) < r18) goto label_0x437e84;
    r21 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r21) goto label_0x437e80;
    goto label_0x437df4;
    r22 = DYMsg(r4, @selector(sortUsingComparator:), &local_0x8);
    r23 = DYMsg(r4, @selector(count));
    if (r23 != 1) goto label_0x437f20;
    r24 = DYMsg(r4, @selector(objectAtIndexedSubscript:), 0);
    r25 = DYMsg(r2, @selector(setNativeFollowBtn:), r24);
    goto label_0x437fd0;

label_0x437f20: ;
    r26 = DYMsg(v0, @selector(count));
    if (r26 != 2) goto label_0x437f70;
    r27 = DYMsg(r4, @selector(objectAtIndexedSubscript:), 0);
    r28 = DYMsg(r2, @selector(setNativeFollowBtn:), r27);
    r29 = DYMsg(r4, @selector(objectAtIndexedSubscript:), 1);
    r30 = DYMsg(r2, @selector(setNativeMessageBtn:), r29);
    r31 = DYMsg(r2, @selector(setNativeSimilarBtn:), 0);
    goto label_0x437fd0;
    r32 = DYMsg(r4, @selector(count));
    if (r32 < 3) goto label_0x437fd0;
    r33 = DYMsg(r4, @selector(objectAtIndexedSubscript:), 0);
    r34 = DYMsg(r2, @selector(setNativeFollowBtn:), r33);
    r35 = DYMsg(r4, @selector(objectAtIndexedSubscript:), 1);
    r36 = DYMsg(r2, @selector(setNativeMessageBtn:), r35);
    r37 = DYMsg(r4, @selector(objectAtIndexedSubscript:), 2);
    r38 = DYMsg(r2, @selector(setNativeSimilarBtn:), r37);
    goto label_0x437f18;
    if (stack_chk_guard != v8) goto label_0x437fec;
    return r2;

label_0x437fec: ;

label_0x437df4: ;
label_0x437e30: ;
label_0x437e54: ;
label_0x437eb4: ;
label_0x437ec0: ;
label_0x437f18: ;
label_0x437f70: ;
label_0x437fd0: ;
label_0x437fd8: ;
    return (DYVal)DYVal();
}

// [0x437ff0..0x438048]
DYVal hook_or_fn_0x437ff0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = (g_data_0x8900c0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x438eac(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x43803c;
    r3 = DYMsg(r2, @selector(isMine));
    if ((r3 & 1)) goto label_0x43803c;
    r4 = hook_or_fn_0x45ee9c(r3, arg1, arg2, arg3);
    if (!r4) goto label_0x43803c;
    r5 = DYMsg(arg0, @selector(setHidden:), 1);
    r6 = DYMsg(arg0, @selector(setAlpha:), 0.0);

label_0x43803c: ;
    return r2;
}

// [0x438048..0x438248] // Refs: AWEProfileHeaderProvidedServiceSectionViewModel, AWEProfileHeaderTagAreaSectionViewModel, AWEProfileHeaderVirtualPersonalSectionViewModel, AWEUserProfileUGCHeaderContributionGuideBannerSectionViewModel
DYVal hook_or_fn_0x438048(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r15, r16, r17;
    DYVal r18, r19, r20, r21, r22, tmp14;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v0, v30, v8, v9;
    r1 = (g_data_0x8900d0)(arg0, arg1, v30, arg3);
    r2 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, v30, arg3);
    if (!(r3 & 1)) goto label_0x4380e8;
    r4 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(context), v30, arg3);
    if (!(r4 & 1)) goto label_0x4380e8;
    r5 = DYMsg(arg0, @selector(context));
    r6 = hook_or_fn_0x43a2a4(r5, @selector(context), v30, arg3);
    r7 = hook_or_fn_0x43a5ac(r6, @selector(context), v30, arg3);
    r8 = hook_or_fn_0x43a580(r6, @selector(context), v30, arg3);
    if (!r6) goto label_0x4380d4;
    r9 = hook_or_fn_0x45ee74(r8, @selector(context), v30, arg3);
    goto label_0x4380d8;

label_0x4380d4: ;
    r10 = hook_or_fn_0x45ee9c();

label_0x4380d8: ;
    if ((v8 & 1)) goto label_0x438108;
    if ((v0 & 1)) goto label_0x438108;
    if (stack_chk_guard != v8) goto label_0x438244;
    return r1;

label_0x438108: ;
    r11 = DYMsg(r1, @selector(count));
    r12 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r11);
    r13 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r13) goto label_0x438224;
    tmp14 = ((DYCallSDK(NSClassFromString, @"AWEProfileHeaderVirtualPersonalSectionViewModel") == 0) ? 0 : r7);

label_0x4381a4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4381b8;
    r15 = DYCallSDK(objc_enumerationMutation, r1);
    if (!tmp14) goto label_0x4381cc;
    r16 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], DYCallSDK(NSClassFromString, @"AWEProfileHeaderVirtualPersonalSectionViewModel"));
    if ((r16 & 1)) goto label_0x438208;

label_0x4381cc: ;
    if (!((DYCallSDK(NSClassFromString, @"AWEProfileHeaderTagAreaSectionViewModel") == 0) ? 0 : r8)) goto label_0x4381dc;
    r17 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], DYCallSDK(NSClassFromString, @"AWEProfileHeaderTagAreaSectionViewModel"));
    if ((r17 & 1)) goto label_0x438208;

label_0x4381dc: ;
    if (!((v9 == 0) ? DYVal(0 ) : DYVal(v0))) goto label_0x4381ec;
    r18 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], DYCallSDK(NSClassFromString, @"AWEProfileHeaderProvidedServiceSectionViewModel"));
    if ((r18 & 1)) goto label_0x438208;

label_0x4381ec: ;
    if (!((DYCallSDK(NSClassFromString, @"AWEProfileHeaderTagAreaSectionViewModel") == 0) ? 0 : v0)) goto label_0x438200;
    r19 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], DYCallSDK(NSClassFromString, @"AWEUserProfileUGCHeaderContributionGuideBannerSectionViewModel"));
    if ((r19 & 1)) goto label_0x438208;

label_0x438200: ;
    r20 = DYMsg(r12, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r13) goto label_0x4381ac;
    r21 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r21) goto label_0x4381a4;
    r22 = DYMsg(r12, @selector(count));
    goto label_0x4380f0;

label_0x438244: ;

label_0x4380e8: ;
label_0x4380f0: ;
label_0x4381ac: ;
label_0x4381b8: ;
label_0x438208: ;
label_0x438224: ;
    return (DYVal)DYVal();
}

// [0x438248..0x4382b0]
DYVal hook_or_fn_0x438248(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = (g_data_0x8900e0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x438eac(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x4382a4;
    r3 = DYMsg(r2, @selector(isMine));
    r4 = hook_or_fn_0x43a5ac(r3, arg1, arg2, arg3);
    r5 = DYMsg(arg0, @selector(setHidden:), r4);
    r6 = DYMsg(arg0, @selector(setAlpha:), 1);

label_0x4382a4: ;
    return r2;
}

// [0x4382b0..0x438318]
DYVal hook_or_fn_0x4382b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = (g_data_0x8900f0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x438eac(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x43830c;
    r3 = DYMsg(r2, @selector(isMine));
    r4 = hook_or_fn_0x43a580(r3, arg1, arg2, arg3);
    r5 = DYMsg(arg0, @selector(setHidden:), r4);
    r6 = DYMsg(arg0, @selector(setAlpha:), 1);

label_0x43830c: ;
    return r2;
}

// [0x438318..0x43836c]
DYVal hook_or_fn_0x438318(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x890108)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x43a574(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x43835c;
    r3 = hook_or_fn_0x43a480(arg2, arg1, arg2, arg3);
    return arg2;

label_0x43835c: ;
    return (DYVal)DYVal();
}

// [0x43836c..0x4383c0]
DYVal hook_or_fn_0x43836c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x890110)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x43a574(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4383b0;
    r3 = hook_or_fn_0x43a480(arg2, arg1, arg2, arg3);
    return arg2;

label_0x4383b0: ;
    return (DYVal)DYVal();
}

// [0x4383c0..0x438444] // Refs: NSHashTable
DYVal hook_or_fn_0x4383c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = (g_data_0x890118)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x43a480(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x43843c;
    if (g_data_0x88fef0) goto label_0x438410;
    r3 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88fef0 = r3;
    r4 = DYMsg(g_data_0x88fef0, @selector(addObject:), arg0);
    r5 = hook_or_fn_0x43a574(r4, arg1, arg0, arg3);
    r6 = DYMsg(arg0, @selector(setHidden:), r5);
    return DYMsg(arg0, @selector(setAlpha:), 1);

label_0x43843c: ;
    return v0;

label_0x438410: ;
    return (DYVal)DYVal();
}

// [0x438444..0x4384c0] // Refs: NSHashTable
DYVal hook_or_fn_0x438444(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = (g_data_0x890128)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x438eac(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x4384b4;
    if (g_data_0x88fee8) goto label_0x4384a8;
    r3 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88fee8 = r3;
    r4 = DYMsg(g_data_0x88fee8, @selector(addObject:), arg0);
    r5 = hook_or_fn_0x43a2e4(arg0, arg1, arg0, arg3);

label_0x4384b4: ;
    return r2;

label_0x4384a8: ;
    return (DYVal)DYVal();
}

// [0x4384c0..0x438538] // Refs: NSHashTable
DYVal hook_or_fn_0x4384c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = (g_data_0x890138)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x438eac(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x43852c;
    if (g_data_0x88fee0) goto label_0x438524;
    r3 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88fee0 = r3;
    r4 = DYMsg(g_data_0x88fee0, @selector(addObject:), arg0);
    r5 = hook_or_fn_0x438f90(arg0, arg1, arg0, arg3);

label_0x43852c: ;
    return r2;

label_0x438524: ;
    return (DYVal)DYVal();
}

// [0x438538..0x4385cc]
DYVal hook_or_fn_0x438538(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = (g_data_0x890148)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(superview));
    if (!r2) goto label_0x4385c0;
    r3 = hook_or_fn_0x42cb80(r2, @"AWERLSegmentView", arg2, arg3);
    if (r3) goto label_0x4385a4;
    r4 = DYMsg(r2, @selector(superview));
    if (!r4) goto label_0x4385c0;
    goto label_0x438578;

label_0x4385a4: ;
    r5 = hook_or_fn_0x438eac(r4);
    if (!r5) goto label_0x4385c0;
    r6 = hook_or_fn_0x438f90(r4);

label_0x4385c0: ;
    return r4;

label_0x438578: ;
    return (DYVal)DYVal();
}

// [0x4385cc..0x438660]
DYVal hook_or_fn_0x4385cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = (g_data_0x890150)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(superview));
    if (!r2) goto label_0x438654;
    r3 = hook_or_fn_0x42cb80(r2, @"AWERLSegmentView", arg2, arg3);
    if (r3) goto label_0x438638;
    r4 = DYMsg(r2, @selector(superview));
    if (!r4) goto label_0x438654;
    goto label_0x43860c;

label_0x438638: ;
    r5 = hook_or_fn_0x438eac(r4);
    if (!r5) goto label_0x438654;
    r6 = hook_or_fn_0x438f90(r4);

label_0x438654: ;
    return r4;

label_0x43860c: ;
    return (DYVal)DYVal();
}

// [0x438660..0x438920] // Keys: DYInsConfirmFollow | Refs: NSMutableArray, UILabel, UIView
DYVal hook_or_fn_0x438660(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x38, local_0x40, local_0x8, local_0x80;
    DYVal stack_chk_guard, v30, v8;
    r1 = DKPrefBool(@"DYInsConfirmFollow", arg1, arg2, v30);
    if (!r1) goto label_0x4388cc;
    r2 = hook_or_fn_0x45e85c(@"DYInsConfirmFollow", arg1, arg2, v30);
    if ((r2 & 1)) goto label_0x4388cc;
    r3 = DYMsg(objc_getClass("UIView"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg2, r3, arg2, v30);
    if (!(r4 & 1)) goto label_0x4388cc;
    r5 = hook_or_fn_0x42c810(arg2, @"myTitleLabel", arg2, v30);
    r6 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, arg2, v30);
    if (!(r7 & 1)) goto label_0x438718;
    r8 = DYMsg(r5, @selector(text));
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x438718;
    r10 = DYMsg(r5, @selector(text));
    goto label_0x438800;
    r11 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), arg2);
    r12 = DYMsg(r11, @selector(count));
    if (!r12) goto label_0x4387f8;
    r13 = DYMsg(r11, @selector(firstObject));
    r14 = DYMsg(r11, @selector(removeObjectAtIndex:), 0);
    r15 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r13, r15, 0, v30);
    if (!(r16 & 1)) goto label_0x438790;
    r17 = DYMsg(r13, @selector(isHidden));
    if ((r17 & 1)) goto label_0x438790;
    r18 = DYMsg(r13, @selector(text));
    r19 = DYMsg(r18, @selector(length));
    if (!((r19 == 0) & 1)) goto label_0x4388ec;
    r20 = DYMsg(r13, @selector(subviews));
    r21 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (!r21) goto label_0x4387ec;

label_0x4387b8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4387c8;
    r22 = DYCallSDK(objc_enumerationMutation, r20);

label_0x4387c8: ;
    r23 = DYMsg(r11, @selector(addObject:), v8[0]);
    if ((0 + 1) < r21) goto label_0x4387bc;
    r24 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (r24) goto label_0x4387b8;
    goto label_0x438730;

label_0x4387f8: ;
    r25 = DYMsg(0, @selector(length));
    if (!r25) goto label_0x4388c0;
    r26 = DYMsg(0, @selector(containsString:), @"关注");
    if ((r26 & 1)) goto label_0x438828;
    r27 = DYMsg(0, @selector(containsString:), @"回关");
    if (!r27) goto label_0x4388c0;

label_0x438828: ;
    r28 = DYMsg(0, @selector(containsString:), @"已关注");
    if ((r28 & 1)) goto label_0x43885c;
    r29 = DYMsg(0, @selector(containsString:), @"互相关注");
    *&local_0x38 = /* weak */ arg0;
    r30 = hook_or_fn_0x45e8d4(@"DYInsConfirmFollow", ((r29 != 0) ? DYVal(@"确认取消关注？" ) : DYVal(@"确认关注该作者？")), &local_0x8);
    goto label_0x4388d8;

label_0x4388cc: ;
    return (g_data_0x890160)(&local_0x8, ((r29 != 0) ? DYVal(@"确认取消关注？" ) : DYVal(@"确认关注该作者？")), arg2);
    if (stack_chk_guard != g_data_0x890160) goto label_0x438904;
    return arg2;

label_0x4388ec: ;
    r31 = DYMsg(r13, @selector(text));
    goto label_0x4387fc;

label_0x438904: ;
    goto label_0x43891c;
    r32 = __Unwind_Resume(&local_0x38);

label_0x438718: ;
label_0x438730: ;
label_0x438790: ;
label_0x4387bc: ;
label_0x4387ec: ;
label_0x4387fc: ;
label_0x438800: ;
label_0x43885c: ;
label_0x4388c0: ;
label_0x4388d8: ;
label_0x43891c: ;
    return (DYVal)DYVal();
}

// [0x438920..0x438af0] // Keys: DYInsProfileRemoveRecommendTab | Refs: NSArray, NSMutableArray, NSString
DYVal hook_or_fn_0x438920(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v30, v8;
    r1 = (g_data_0x890170)(arg0, arg1, v30, arg3);
    r2 = DKPrefBool(@"DYInsProfileRemoveRecommendTab", arg1, v30, arg3);
    if (!r2) goto label_0x438acc;
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r1, r3, v30, arg3);
    if (!(r4 & 1)) goto label_0x438acc;
    r5 = DYMsg(r1, @selector(count));
    if (r5 <= 1) goto label_0x438acc;
    r6 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(p_isCurrentUser), v30, arg3);
    if (!(r6 & 1)) goto label_0x438acc;
    r7 = DYMsg(arg0, @selector(p_isCurrentUser));
    if (!(r7 & 1)) goto label_0x438acc;
    r8 = DYMsg(r1, @selector(count));
    r9 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r8);
    r10 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r10) goto label_0x438ab0;

label_0x4389dc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4389f0;
    r11 = DYCallSDK(objc_enumerationMutation, r1);
    r12 = hook_or_fn_0x42c810((*DYVal(v8))[0], @"title");
    if (!r12) goto label_0x438a18;
    goto label_0x438a74;

label_0x438a18: ;
    r13 = hook_or_fn_0x42c810((*DYVal(v8))[0], @"name");
    r14 = DYMsg(objc_getClass("NSString"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, ((r13 == 0) ? DYVal(@"" ) : DYVal(r13)), r14);
    if (!(r15 & 1)) goto label_0x438a90;
    r16 = DYMsg(((r13 == 0) ? DYVal(@"" ) : DYVal(r13)), @selector(containsString:), @"推荐");
    if ((r16 & 1)) goto label_0x438a94;
    r17 = DYMsg(r9, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r10) goto label_0x4389e4;
    r18 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r18) goto label_0x4389dc;
    r19 = DYMsg(r9, @selector(count));
    goto label_0x438ad4;
    if (stack_chk_guard != @"") goto label_0x438aec;
    return r1;

label_0x438aec: ;

label_0x4389e4: ;
label_0x4389f0: ;
label_0x438a74: ;
label_0x438a90: ;
label_0x438a94: ;
label_0x438ab0: ;
label_0x438acc: ;
label_0x438ad4: ;
    return (DYVal)DYVal();
}

// [0x438af0..0x438b2c]
DYVal hook_or_fn_0x438af0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x890180)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45ee9c(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x438b24;
    return hook_or_fn_0x438b8c(arg0, arg1, arg2, arg3);

label_0x438b24: ;
    return v0;
}

// [0x438b2c..0x438b8c]
DYVal hook_or_fn_0x438b2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    DYVal v0;
    r1 = (g_data_0x890188)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45ee9c(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x438b84;
    r3 = hook_or_fn_0x438b8c(arg0, arg1, arg2, arg3);
    r4 = DYCallSDK(dispatch_time, 0, 0x2faf080, arg2, arg3);
    r5 = DYCallSDK(dispatch_after, r4, dispatch_main_q, &local_0x8, arg3);

label_0x438b84: ;
    return v0;
}

// [0x438b8c..0x438e60] // Refs: DIInsProfileMoreMenuOverlay, NSArray, NSNull, UIView
DYVal hook_or_fn_0x438b8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x10, local_0x50, local_0x70;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!arg0) goto label_0x438e48;
    r1 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r1) goto label_0x438e48;
    r2 = hook_or_fn_0x45ee9c(r1, v30, arg2, arg3);
    if (!r2) goto label_0x438e48;
    r3 = DYMsg(arg0, @selector(view));
    r4 = hook_or_fn_0x42c810(arg0, @"maskView", arg2, arg3);
    r5 = hook_or_fn_0x42c810(arg0, @"contentView", arg2, arg3);
    r6 = hook_or_fn_0x42c810(arg0, @"bgView", arg2, arg3);
    r7 = hook_or_fn_0x42c810(arg0, @"headerView", arg2, arg3);
    if (r4) goto label_0x438c5c;
    r8 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x438c5c: ;
    if (r5) goto label_0x438c7c;
    r9 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x438c7c: ;
    if (r6) goto label_0x438ca0;
    r10 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x438ca0: ;
    if (r7) goto label_0x438cc0;
    r11 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x438cc0: ;
    r12 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x50, 4);
    if (r7) goto label_0x438ce8;

label_0x438ce8: ;
    if (r6) goto label_0x438cf0;

label_0x438cf0: ;
    if (r5) goto label_0x438cfc;

label_0x438cfc: ;
    if (r4) goto label_0x438d08;
    r13 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x70, 16);
    if (!r13) goto label_0x438d64;

label_0x438d20: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x438d30;
    r14 = DYCallSDK(objc_enumerationMutation, r12);

label_0x438d30: ;
    r15 = DYMsg(objc_getClass("UIView"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r15);
    if (!(r16 & 1)) goto label_0x438d4c;
    r17 = DYMsg(v8[0], @selector(setAlpha:), 0.0);
    if ((0 + 1) < r13) goto label_0x438d24;
    r18 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x70, 16);
    if (r18) goto label_0x438d20;
    r19 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bca2, &local_0x10, &local_0x70);
    if (r19) goto label_0x438db0;
    r20 = DYMsg(r3, @selector(bounds));
    r21 = DYMsg(DYMsg(objc_getClass("DIInsProfileMoreMenuOverlay"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, d1, d2, d3));
    r22 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bca2, r21, 1);

label_0x438db0: ;
    r23 = DYMsg(r21, @selector(superview));
    if (r23 == r3) goto label_0x438dd0;
    r24 = DYMsg(r3, @selector(addSubview:), r21);

label_0x438dd0: ;
    r25 = DYMsg(r3, @selector(subviews));
    r26 = DYMsg(r25, @selector(lastObject));
    if (r26 == r21) goto label_0x438e0c;
    r27 = DYMsg(r3, @selector(bringSubviewToFront:), r21);
    r28 = DYMsg(r21, @selector(frame));
    r29 = DYMsg(r3, @selector(bounds));
    r30 = DYCallSDK(CGRectEqualToRect, r29, r21);
    if ((r30 & 1)) goto label_0x438e28;
    r31 = DYMsg(r3, @selector(bounds));
    r32 = DYMsg(r21, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r33 = DYMsg(r21, @selector(syncWithMenuVC:), arg0);
    if (stack_chk_guard != v8) goto label_0x438e5c;
    return arg0;

label_0x438e5c: ;

label_0x438d08: ;
label_0x438d24: ;
label_0x438d4c: ;
label_0x438d64: ;
label_0x438e0c: ;
label_0x438e28: ;
label_0x438e48: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsProfileMoreMenuOverlay

@implementation DIInsProfileMoreMenuOverlay

// [0x434344..0x434754]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60;
    DYVal v0, v2, v3, v4, v5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsProfileMoreMenuOverlay")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x434748;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(bounds));
    r5 = DYMsg(DYMsg(objc_getClass("UIControl"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    ((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_dismissBg = r5;
    r6 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r7 = DYMsg(((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_dismissBg, @selector(setBackgroundColor:), r6);
    r8 = DYMsg(((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_dismissBg, @selector(addTarget:action:forControlEvents:), r1, @selector(handleDismissTap), 64);
    r9 = DYMsg(r1, @selector(addSubview:), ((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_dismissBg);
    r10 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_shadowContainer = r10;
    r11 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r12 = DYMsg(((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_shadowContainer, @selector(setBackgroundColor:), r11);
    r13 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r11, @selector(handleDismissTap), 64, v5);
    r14 = DYMsg(r13, @selector(CGColor));
    r15 = DYMsg(((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_shadowContainer, @selector(layer));
    r16 = DYMsg(r15, @selector(setShadowColor:), r14);
    r17 = DYMsg(((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_shadowContainer, @selector(layer));
    r18 = DYMsg(r17, @selector(setShadowOpacity:), r14);
    r19 = DYMsg(((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_shadowContainer, @selector(layer));
    r20 = DYMsg(r19, @selector(setShadowRadius:), r14);
    r21 = DYMsg(((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_shadowContainer, @selector(layer));
    r22 = DYMsg(r21, @selector(setShadowOffset:), r14);
    r23 = DYMsg(r1, @selector(addSubview:), ((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_shadowContainer);
    r24 = DYMsg(r1, @selector(traitCollection));
    r25 = DYMsg(r24, @selector(userInterfaceStyle));
    r26 = hook_or_fn_0x45eec4(r24, @selector(initWithFrame:), ((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_shadowContainer, @selector(handleDismissTap));
    r27 = hook_or_fn_0x45a5f0(r26, @selector(initWithFrame:), ((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_shadowContainer, @selector(handleDismissTap));
    if (!r26) goto label_0x4344fc;
    r28 = hook_or_fn_0x45f0b4((r25 == 2), 1, ((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_shadowContainer, @selector(handleDismissTap));
    goto label_0x434518;

label_0x4344fc: ;
    r29 = hook_or_fn_0x4360f8((r25 == 2));
    r30 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), r29);
    ((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_glassView = r30;
    r31 = DYMsg(((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_glassView, @selector(setClipsToBounds:), 1);
    r32 = DYMsg(((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_glassView, @selector(layer));
    r33 = DYMsg(r32, @selector(setCornerRadius:), 20);
    r34 = DYMsg(((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_glassView, @selector(layer));
    r35 = DYMsg(r34, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r36 = DYMsg(((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_glassView, @selector(layer));
    r37 = DYMsg(r36, @selector(setBorderWidth:), 0.5);
    if (r25 != 2) goto label_0x4345bc;
    goto label_0x4345c8;

label_0x4345bc: ;

label_0x4345c8: ;
    r38 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r39 = DYMsg(r38, @selector(CGColor));
    r40 = DYMsg(((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_glassView, @selector(layer));
    r41 = DYMsg(r40, @selector(setBorderColor:), r39);
    r42 = DYMsg(((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_shadowContainer, @selector(addSubview:), ((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_glassView);
    r43 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_glassTintView = r43;
    r44 = DYMsg(((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_glassTintView, @selector(setUserInteractionEnabled:), 0);
    r45 = DYMsg(((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_glassTintView, @selector(setHidden:), 0);
    if (r25 != 2) goto label_0x434670;
    r46 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, v3, v4, v5);
    goto label_0x434694;

label_0x434670: ;
    r47 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r48 = DYMsg(((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_glassTintView, @selector(setBackgroundColor:), r47);
    r49 = DYMsg(((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_glassView, @selector(contentView));
    r50 = DYMsg(r49, @selector(addSubview:), ((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_glassTintView);
    r51 = DYMsg(objc_getClass("UIScrollView"), @selector(new));
    ((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_scrollView = r51;
    r52 = DYMsg(((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_scrollView, @selector(setShowsVerticalScrollIndicator:), 0);
    r53 = DYMsg(((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_scrollView, @selector(setAlwaysBounceVertical:), 0);
    r54 = DYMsg(((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_scrollView, @selector(setClipsToBounds:), 1);
    r55 = DYMsg(((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_scrollView, @selector(layer));
    r56 = DYMsg(r55, @selector(setCornerRadius:), 20);
    r57 = DYMsg(((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_scrollView, @selector(layer));
    r58 = DYMsg(r57, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r59 = DYMsg(((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_glassView, @selector(contentView));
    r60 = DYMsg(r59, @selector(addSubview:), ((DIInsProfileMoreMenuOverlay *)(id)DYVal(r1))->_scrollView);

label_0x434748: ;
    return r1;

label_0x434518: ;
label_0x434694: ;
    return (id)DYVal();
}

// [0x434754..0x4347b8]
- (void)traitCollectionDidChange:(id)traitCollectionDidChange {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsProfileMoreMenuOverlay")), @selector(traitCollectionDidChange:), traitCollectionDidChange);
    r2 = DYMsg(self, @selector(setEntriesSignature:), 0);
    r3 = DYMsg(self, @selector(hostMenuVC));
    if (!r3) goto label_0x4347b0;
    r4 = DYMsg(self, @selector(hostMenuVC));
    r5 = DYMsg(self, @selector(syncWithMenuVC:), r4);

label_0x4347b0: ;
    return;
}

// [0x4347b8..0x43484c]
- (void)dismissNativeMenuVC {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v2;
    r1 = DYMsg(self, @selector(hostMenuVC));
    if (!r1) goto label_0x43483c;
    r2 = DYCallSDK(NSSelectorFromString, @"__tappedDismiss");
    r3 = DYCallSDK(objc_opt_respondsToSelector, r1, r2);
    if (!(r3 & 1)) goto label_0x434804;
    r4 = DYMsg(r1, r2, v2);
    goto label_0x43483c;
    if (r2 != 1) goto label_0x434848;
    r5 = DYCallSDK(objc_begin_catch, r4, r2);
    r6 = DYCallSDK(objc_end_catch, r5, r2);

label_0x434804: ;
    r7 = DYCallSDK(NSSelectorFromString, @"dismiss:");
    r8 = DYCallSDK(objc_opt_respondsToSelector, r1, r7);
    if (!(r8 & 1)) goto label_0x434834;
    r9 = DYMsg(r1, r7, 0);
    goto label_0x43483c;
    if (r7 != 1) goto label_0x434848;
    r10 = DYCallSDK(objc_begin_catch, r9, r7, 0);
    r11 = DYCallSDK(objc_end_catch, r10, r7, 0);

label_0x434834: ;
    r12 = DYMsg(r1, @selector(dismissViewControllerAnimated:completion:), 0, 0);

label_0x43483c: ;
    return;

label_0x434848: ;
    r13 = __Unwind_Resume();
    return;
}

// [0x43484c..0x4348a8]
- (void)handleDismissTap {
    DYVal r1;
    DYVal local_0x0, local_0x28;
    DYVal v5, v6;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0x10000, &local_0x28, &local_0x0, v5, v6);
    return;
}

// [0x4348a8..0x435270]
- (id)collectEntriesFromMenuVC:(id)collectEntriesFromMenuVC {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110;
    DYVal local_0x138, local_0x1b8, local_0x38, local_0x68, local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v2, v29, v8;
    r1 = hook_or_fn_0x42c810(collectEntriesFromMenuVC, @"contentView", collectEntriesFromMenuVC);
    if (r1) goto label_0x434904;
    r2 = DYMsg(collectEntriesFromMenuVC, @selector(viewIfLoaded));
    if (!r2) goto label_0x435234;

label_0x434904: ;
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r2);
    r5 = DYMsg(r4, @selector(count));
    if (!r5) goto label_0x435004;
    r6 = DYMsg(r4, @selector(firstObject));
    r7 = DYMsg(r4, @selector(removeObjectAtIndex:), 0);
    if (r6 == self) goto label_0x434ffc;
    r8 = hook_or_fn_0x42cb80(r6, @"AWEProfileMenuHorizontalContainerCell", 0);
    r9 = hook_or_fn_0x42cb80(r6, @"AWEProfileMenuVerticalContainerCell", 0);
    if (!(self & 1)) goto label_0x434a70;
    r10 = hook_or_fn_0x42c810(r6, @"models", 0);
    r11 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r6);
    r12 = DYMsg(r11, @selector(count));
    if (!r12) goto label_0x434ae0;
    r13 = DYMsg(r11, @selector(firstObject));
    r14 = DYMsg(r11, @selector(removeObjectAtIndex:), 0);
    r15 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r13, r15, 0);
    if ((r16 & 1)) goto label_0x434ae4;
    r17 = DYMsg(r13, @selector(subviews));
    r18 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xe8), 16);
    if (!r18) goto label_0x434a64;

label_0x434a2c: ;

label_0x434a30: ;
    if ((*DYVal(v8)) == (*&local_0xb0)) goto label_0x434a40;
    r19 = DYCallSDK(objc_enumerationMutation, r17);

label_0x434a40: ;
    r20 = DYMsg(r11, @selector(addObject:), v8[0]);
    if ((0 + 1) < r18) goto label_0x434a30;
    r21 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xe8), 16);
    if (r21) goto label_0x434a2c;
    goto label_0x4349c4;

label_0x434a70: ;
    r22 = DYMsg(r6, @selector(subviews));
    r23 = DYMsg(r22, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x1b8, 16);
    if (!r23) goto label_0x434ff4;

label_0x434aa8: ;
    if ((*DYVal(v8)) == (*&local_0xb0)) goto label_0x434ab8;
    r24 = DYCallSDK(objc_enumerationMutation, r22);

label_0x434ab8: ;
    r25 = DYMsg(r4, @selector(addObject:), v8[0]);
    if ((0 + 1) < r23) goto label_0x434aac;
    r26 = DYMsg(r22, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x1b8, 16);
    if (r26) goto label_0x434aa8;
    goto label_0x434ff4;

label_0x434ae0: ;
    r27 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r28 = DYCallSDK(objc_opt_isKindOfClass, r22, r27);
    if (!(r28 & 1)) goto label_0x434fec;
    r29 = DYMsg(r22, @selector(count));
    if (0 >= r29) goto label_0x434fec;
    r30 = DYMsg(r22, @selector(objectAtIndexedSubscript:), 0);
    r31 = hook_or_fn_0x42c810(r30, @"isSelectState", 0);
    r32 = DYMsg(r31, @selector(boolValue));
    if (!r32) goto label_0x434b70;
    r33 = hook_or_fn_0x42c810(r30, @"selectTitle", 0);
    if (!r33) goto label_0x434b6c;
    goto label_0x434ba4;

label_0x434b6c: ;

label_0x434b70: ;
    r34 = hook_or_fn_0x42c810(r30, @"title");
    if (!r32) goto label_0x434ba8;
    r35 = DYMsg(objc_getClass("NSString"), @selector(class));
    r36 = DYCallSDK(objc_opt_isKindOfClass, ((r34 == 0) ? DYVal(@"" ) : DYVal(r34)), r35);
    if (!(r36 & 1)) goto label_0x434d60;
    r37 = DYMsg(((r34 == 0) ? DYVal(@"" ) : DYVal(r34)), @selector(length));
    if (!r37) goto label_0x434d60;
    r38 = DYMsg(objc_getClass("DIInsMoreMenuEntry"), @selector(new));
    r39 = DYMsg(r38, @selector(setTitle:), ((r34 == 0) ? DYVal(@"" ) : DYVal(r34)));
    r40 = hook_or_fn_0x42c810(r30, @"isBarWithSwitch", ((r34 == 0) ? DYVal(@"" ) : DYVal(r34)));
    r41 = DYMsg(r40, @selector(boolValue));
    r42 = DYMsg(r38, @selector(setIsSwitch:), r41);
    r43 = hook_or_fn_0x42c810(r30, @"isOn", r41);
    r44 = DYMsg(r43, @selector(boolValue));
    r45 = DYMsg(r38, @selector(setSwitchOn:), r41);
    r46 = DYMsg(r38, @selector(setContainerCell:), r6);
    r47 = DYMsg(r38, @selector(setInnerCV:), 0);
    r48 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForItem:inSection:), 0, 0);
    r49 = DYMsg(r38, @selector(setIndexPath:), r48);
    r50 = DYMsg(r38, @selector(setRawModel:), r30);
    if (((0 == 0) & 1)) goto label_0x434cb0;
    r51 = DYMsg(r38, @selector(indexPath));
    r52 = DYMsg(0, @selector(cellForItemAtIndexPath:), r51);
    r53 = DYMsg(r38, @selector(setNativeCell:), r52);
    r54 = DYMsg(r38, @selector(title));
    r55 = DYMsg(((r54 == 0) ? DYVal(@"" ) : DYVal(r54)), @selector(containsString:), @"限制");
    if (!(r55 & 1)) goto label_0x434cf8;
    goto label_0x434d30;

label_0x434cf8: ;
    r56 = DYMsg(((r54 == 0) ? DYVal(@"" ) : DYVal(r54)), @selector(containsString:), @"拉黑");
    if ((r56 & 1)) goto label_0x434d20;
    r57 = DYMsg(((r54 == 0) ? DYVal(@"" ) : DYVal(r54)), @selector(containsString:), @"黑名单");
    if (!(r57 & 1)) goto label_0x434d70;

label_0x434d20: ;

label_0x434d30: ;
    r58 = DYMsg(r38, @selector(setIconKind:), v2);
    r59 = DYMsg(r38, @selector(setDestructive:), 0);
    r60 = DYMsg(r38, @selector(setSortBucket:), 0);
    r61 = DYMsg(r3, @selector(addObject:), r38);
    goto label_0x434afc;

label_0x434d70: ;
    r62 = DYMsg(((r54 == 0) ? DYVal(@"" ) : DYVal(r54)), @selector(containsString:), @"举报");
    if (!(r62 & 1)) goto label_0x434d98;
    goto label_0x434d30;

label_0x434d98: ;
    r63 = DYMsg(((r54 == 0) ? DYVal(@"" ) : DYVal(r54)), @selector(containsString:), @"移除粉丝");
    if (!(r63 & 1)) goto label_0x434dc0;

label_0x434db8: ;
    goto label_0x434d30;

label_0x434dc0: ;
    r64 = DYMsg(((r54 == 0) ? DYVal(@"" ) : DYVal(r54)), @selector(containsString:), @"取消关注");
    if ((r64 & 1)) goto label_0x434dfc;
    r65 = DYMsg(((r54 == 0) ? DYVal(@"" ) : DYVal(r54)), @selector(containsString:), @"取关");
    if ((r65 & 1)) goto label_0x434dfc;
    r66 = DYMsg(((r54 == 0) ? DYVal(@"" ) : DYVal(r54)), @selector(containsString:), @"解除");
    if (!(r66 & 1)) goto label_0x434e10;

label_0x434dfc: ;
    goto label_0x434d30;

label_0x434e10: ;
    r67 = DYMsg(((r54 == 0) ? DYVal(@"" ) : DYVal(r54)), @selector(containsString:), @"不看");
    if ((r67 & 1)) goto label_0x434e54;
    r68 = DYMsg(((r54 == 0) ? DYVal(@"" ) : DYVal(r54)), @selector(containsString:), @"不让");
    if ((r68 & 1)) goto label_0x434e54;
    r69 = DYMsg(((r54 == 0) ? DYVal(@"" ) : DYVal(r54)), @selector(containsString:), @"隐藏");
    if ((r69 & 1)) goto label_0x434e54;
    r70 = DYMsg(((r54 == 0) ? DYVal(@"" ) : DYVal(r54)), @selector(containsString:), @"限制");
    if (!(r70 & 1)) goto label_0x434e64;

label_0x434e54: ;
    goto label_0x434db8;

label_0x434e64: ;
    r71 = DYMsg(((r54 == 0) ? DYVal(@"" ) : DYVal(r54)), @selector(containsString:), @"特别关注");
    if ((r71 & 1)) goto label_0x434ea0;
    r72 = DYMsg(((r54 == 0) ? DYVal(@"" ) : DYVal(r54)), @selector(containsString:), @"置顶");
    if ((r72 & 1)) goto label_0x434ea0;
    r73 = DYMsg(((r54 == 0) ? DYVal(@"" ) : DYVal(r54)), @selector(containsString:), @"密友");
    if (!(r73 & 1)) goto label_0x434eb0;

label_0x434ea0: ;
    goto label_0x434db8;

label_0x434eb0: ;
    r74 = DYMsg(((r54 == 0) ? DYVal(@"" ) : DYVal(r54)), @selector(containsString:), @"提醒");
    if ((r74 & 1)) goto label_0x434eec;
    r75 = DYMsg(((r54 == 0) ? DYVal(@"" ) : DYVal(r54)), @selector(containsString:), @"通知");
    if ((r75 & 1)) goto label_0x434eec;
    r76 = DYMsg(((r54 == 0) ? DYVal(@"" ) : DYVal(r54)), @selector(containsString:), @"开播");
    if (!(r76 & 1)) goto label_0x434efc;

label_0x434eec: ;
    goto label_0x434db8;

label_0x434efc: ;
    r77 = DYMsg(((r54 == 0) ? DYVal(@"" ) : DYVal(r54)), @selector(containsString:), @"分享");
    if ((r77 & 1)) goto label_0x434f24;
    r78 = DYMsg(((r54 == 0) ? DYVal(@"" ) : DYVal(r54)), @selector(containsString:), @"转发");
    if (!(r78 & 1)) goto label_0x434f34;

label_0x434f24: ;
    goto label_0x434f7c;

label_0x434f34: ;
    r79 = DYMsg(((r54 == 0) ? DYVal(@"" ) : DYVal(r54)), @selector(containsString:), @"私信");
    if ((r79 & 1)) goto label_0x434f70;
    r80 = DYMsg(((r54 == 0) ? DYVal(@"" ) : DYVal(r54)), @selector(containsString:), @"聊天");
    if ((r80 & 1)) goto label_0x434f70;
    r81 = DYMsg(((r54 == 0) ? DYVal(@"" ) : DYVal(r54)), @selector(containsString:), @"消息");
    if (!(r81 & 1)) goto label_0x434f84;

label_0x434f70: ;

label_0x434f7c: ;
    goto label_0x434d30;

label_0x434f84: ;
    r82 = DYMsg(((r54 == 0) ? DYVal(@"" ) : DYVal(r54)), @selector(containsString:), @"复制");
    if ((r82 & 1)) goto label_0x434fac;
    r83 = DYMsg(((r54 == 0) ? DYVal(@"" ) : DYVal(r54)), @selector(containsString:), @"链接");
    if (!(r83 & 1)) goto label_0x434fbc;

label_0x434fac: ;
    goto label_0x434f7c;

label_0x434fbc: ;
    r84 = DYMsg(((r54 == 0) ? DYVal(@"" ) : DYVal(r54)), @selector(containsString:), @"抖音号");
    goto label_0x434f7c;

label_0x434ffc: ;
    goto label_0x434938;

label_0x435004: ;
    r85 = hook_or_fn_0x42c810(collectEntriesFromMenuVC, @"viewModel");
    r86 = hook_or_fn_0x42c810(r85, @"user");
    r87 = hook_or_fn_0x42c810(r86, @"uniqueID");
    r88 = DYMsg(objc_getClass("NSString"), @selector(class));
    r89 = DYCallSDK(objc_opt_isKindOfClass, r87, r88);
    if (!(r89 & 1)) goto label_0x435068;
    r90 = DYMsg(r87, @selector(length));
    if (r90) goto label_0x435088;

label_0x435068: ;
    r91 = hook_or_fn_0x42c810(r86, @"shortID");
    r92 = DYMsg(objc_getClass("NSString"), @selector(class));
    r93 = DYCallSDK(objc_opt_isKindOfClass, r91, r92);
    if (!(r93 & 1)) goto label_0x4350a4;
    r94 = DYMsg(r91, @selector(length));
    if (r94) goto label_0x4350c4;
    r95 = DYMsg((*DYVal(0x88ff00)), @selector(capturedDouyinID));
    r96 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x138, 16);
    if (!r96) goto label_0x435138;

label_0x4350ec: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4350fc;
    r97 = DYCallSDK(objc_enumerationMutation, r3);

label_0x4350fc: ;
    r98 = DYMsg(v8[0], @selector(title));
    r99 = DYMsg(r98, @selector(containsString:), @"复制");
    if ((r99 & 1)) goto label_0x4351e8;
    if ((0 + 1) < r96) goto label_0x4350f0;
    r100 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x138, 16);
    if (r100) goto label_0x4350ec;
    r101 = DYMsg(r95, @selector(length));
    if (!r101) goto label_0x4351f0;
    r102 = DYMsg(r95, @selector(copy));
    *&local_0x68 = /* weak */ self;
    r103 = DYMsg(objc_getClass("DIInsMoreMenuEntry"), @selector(new));
    r104 = DYMsg(r103, @selector(setTitle:), @"复制抖音号");
    r105 = DYMsg(r103, @selector(setIconKind:), @"link");
    r106 = DYMsg(r103, @selector(setSortBucket:), 2);
    r107 = DYMsg(r103, @selector(setCustomAction:), &local_0x38);
    r108 = DYMsg(r3, @selector(addObject:), r103);
    goto label_0x4351ec;

label_0x4351e8: ;

label_0x4351f0: ;
    r109 = DYMsg(r3, @selector(sortUsingComparator:), __global_block_0x4362ac);
    if (stack_chk_guard != v8) goto label_0x435240;
    return r3;
    goto label_0x435218;

label_0x435240: ;
    goto label_0x435260;
    goto label_0x435260;
    goto label_0x43526c;
    r110 = __Unwind_Resume(&local_0x68);

label_0x434938: ;
label_0x4349c4: ;
label_0x434a64: ;
label_0x434aac: ;
label_0x434ae4: ;
label_0x434afc: ;
label_0x434ba4: ;
label_0x434ba8: ;
label_0x434cb0: ;
label_0x434d60: ;
label_0x434fec: ;
label_0x434ff4: ;
label_0x435088: ;
label_0x4350a4: ;
label_0x4350c4: ;
label_0x4350f0: ;
label_0x435138: ;
label_0x4351ec: ;
label_0x435218: ;
label_0x435234: ;
label_0x435260: ;
label_0x43526c: ;
    return (id)DYVal();
}

// [0x435270..0x43547c]
- (void)executeEntry:(id)executeEntry {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal v0, v2, w1;
    if (!executeEntry) goto label_0x43546c;
    r1 = hook_or_fn_0x45c5d0(executeEntry, executeEntry);
    if (!r1) goto label_0x4352a4;
    r2 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r3 = DYMsg(r2, @selector(impactOccurred));

label_0x4352a4: ;
    r4 = DYMsg(executeEntry, @selector(customAction));
    if (!r4) goto label_0x4352dc;
    r5 = DYMsg(executeEntry, @selector(customAction));
    (r5[0x10])(r5);
    return;

label_0x4352d4: ;
    goto label_0x43546c;

label_0x4352dc: ;
    r6 = DYMsg(v0, @selector(isSwitch));
    if (!r6) goto label_0x4353ac;
    r7 = DYMsg(executeEntry, @selector(nativeCell));
    if (!r7) goto label_0x435320;

label_0x4352fc: ;
    r8 = DYCallSDK(NSSelectorFromString, @"toggleSwitched");
    if (!r7) goto label_0x4353a8;
    r9 = DYCallSDK(objc_opt_respondsToSelector, r7, r8);
    if (!(r9 & 1)) goto label_0x4353a8;
    r10 = DYMsg(r7, r8, v2);
    goto label_0x4352d4;

label_0x435320: ;
    r11 = DYMsg(executeEntry, @selector(innerCV));
    if (!r11) goto label_0x4352fc;
    r12 = DYMsg(executeEntry, @selector(indexPath));
    if (!r12) goto label_0x435390;
    r13 = DYMsg(executeEntry, @selector(innerCV));
    r14 = DYMsg(executeEntry, @selector(indexPath));
    r15 = DYMsg(r13, @selector(cellForItemAtIndexPath:), r14);
    goto label_0x4352fc;

label_0x435390: ;
    goto label_0x4352fc;
    if (w1 != 1) goto label_0x435478;
    r16 = DYCallSDK(objc_begin_catch);
    r17 = DYCallSDK(objc_end_catch, r16);

label_0x4353ac: ;
    r18 = DYMsg(executeEntry, @selector(containerCell));
    if (!r18) goto label_0x435464;
    r19 = DYMsg(executeEntry, @selector(indexPath));
    if (!r19) goto label_0x435464;
    r20 = DYMsg(executeEntry, @selector(containerCell));
    r21 = DYCallSDK(objc_opt_respondsToSelector, r20, @selector(collectionView:didSelectItemAtIndexPath:));
    if (!(r21 & 1)) goto label_0x435464;
    r22 = DYMsg(executeEntry, @selector(containerCell));
    r23 = DYMsg(executeEntry, @selector(innerCV));
    r24 = DYMsg(executeEntry, @selector(indexPath));
    r25 = DYMsg(r22, @selector(collectionView:didSelectItemAtIndexPath:), r23, r24);
    goto label_0x4352d4;
    if (@selector(collectionView:didSelectItemAtIndexPath:) != 1) goto label_0x435478;
    r26 = DYCallSDK(objc_begin_catch, r22, @selector(collectionView:didSelectItemAtIndexPath:), r23, r24);
    r27 = DYCallSDK(objc_end_catch, r26, @selector(collectionView:didSelectItemAtIndexPath:), r23, r24);

label_0x435464: ;
    r28 = DYMsg(r5, @selector(dismissNativeMenuVC));

label_0x43546c: ;
    return;

label_0x435478: ;
    r29 = __Unwind_Resume();

label_0x4353a8: ;
    return;
}

// [0x43547c..0x4359fc]
- (void)syncWithMenuVC:(id)menuVC {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57;
    DYVal local_0x138, local_0x1b8, local_0x38, local_0x60, local_0xa8, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v0, v2, v29, v3, v30, v4, v5, v8;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(setHostMenuVC:), menuVC);
    r2 = DYMsg(self, @selector(collectEntriesFromMenuVC:), menuVC);
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x4359a0;
    r4 = DYMsg(self, @selector(traitCollection));
    r5 = DYMsg(r4, @selector(userInterfaceStyle));
    r6 = hook_or_fn_0x45eec4(r4, v30, menuVC);
    r7 = DYMsg(objc_getClass("NSMutableString"), @selector(stringWithFormat:), @"%d|%d|");
    r8 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xf8), 16);
    if (!r8) goto label_0x4355a0;

label_0x435544: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x435554;
    r9 = DYCallSDK(objc_enumerationMutation, r2);

label_0x435554: ;
    r10 = DYMsg(v8[0], @selector(title));
    r11 = DYMsg(v8[0], @selector(switchOn));
    r12 = DYMsg(r7, @selector(appendFormat:), @"%@:%d,");
    if ((0 + 1) < r8) goto label_0x435548;
    r13 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xf8), 16);
    if (r13) goto label_0x435544;
    r14 = DYMsg(self, @selector(entriesSignature));
    r15 = DYMsg(r7, @selector(isEqualToString:), r14);
    if ((r15 & 1)) goto label_0x435984;
    r16 = DYMsg(self, @selector(setEntriesSignature:), r7);
    r17 = hook_or_fn_0x45a5f0(r16, r7, (v29 - 0xf8));
    if ((r6 == 0)) goto label_0x435604;
    r18 = hook_or_fn_0x45f0b4((r5 == 2), 1, r7, (v29 - 0xf8));
    goto label_0x435618;
    r19 = hook_or_fn_0x4360f8((r5 == 2), 1, r7, (v29 - 0xf8));

label_0x435618: ;
    r20 = DYMsg(self, @selector(glassView));
    r21 = DYMsg(r20, @selector(setEffect:), v0);
    if (((r6 == 0) & 1)) goto label_0x435654;
    goto label_0x435668;

label_0x435668: ;
    r22 = DYMsg(v0, @selector(glassView));
    r23 = DYMsg(r22, @selector(layer));
    r24 = DYMsg(r23, @selector(setBorderWidth:), d0);
    if (!(v8 == 2)) goto label_0x4356c4;
    r25 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    goto label_0x4356dc;

label_0x4356c4: ;
    r26 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x4356dc: ;
    r27 = DYMsg(v0, @selector(CGColor));
    r28 = DYMsg(self, @selector(glassView));
    r29 = DYMsg(r28, @selector(layer));
    r30 = DYMsg(r29, @selector(setBorderColor:), r27);
    if (!((r5 == 2) & 1)) goto label_0x435798;
    r31 = DYMsg(self, @selector(glassTintView));
    r32 = DYMsg(r31, @selector(setHidden:), r27);
    r33 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r27, v3, v4, v5);
    goto label_0x4357e4;

label_0x435798: ;
    r34 = DYMsg(self, @selector(glassTintView));
    r35 = DYMsg(r34, @selector(setHidden:), v2);
    r36 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);

label_0x4357e4: ;
    r37 = DYMsg(self, @selector(glassTintView));
    r38 = DYMsg(r37, @selector(setBackgroundColor:), v0);
    r39 = DYMsg(self, @selector(rowButtons));
    r40 = DYMsg(r39, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x1b8, 16);
    if (!r40) goto label_0x43586c;

label_0x435838: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x435848;
    r41 = DYCallSDK(objc_enumerationMutation, r39);

label_0x435848: ;
    r42 = DYMsg(v8[0], @selector(removeFromSuperview));
    if ((0 + 1) < r40) goto label_0x43583c;
    r43 = DYMsg(r39, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x1b8, 16);
    if (r43) goto label_0x435838;
    r44 = DYMsg(r2, @selector(count));
    r45 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r44);
    *&local_0xa8 = /* weak */ self;
    r46 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x138, 16);
    if (!r46) goto label_0x43596c;

label_0x4358d4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4358e4;
    r47 = DYCallSDK(objc_enumerationMutation, r2);

label_0x4358e4: ;
    r48 = DYMsg(DYMsg(objc_getClass("DIInsMoreMenuRowButton"), @selector(alloc)), @selector(initWithEntry:dark:), v8[0], (r5 == 2));
    r49 = DYMsg(r48, @selector(setOnPick:), &local_0x38);
    r50 = DYMsg(self, @selector(scrollView));
    r51 = DYMsg(r50, @selector(addSubview:), r48);
    r52 = DYMsg(r45, @selector(addObject:), r48);
    if ((0 + 1) < r46) goto label_0x4358d8;
    r53 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x138, 16);
    if (r53) goto label_0x4358d4;
    r54 = DYMsg(self, @selector(setRowButtons:), r45);

label_0x435984: ;
    r55 = DYMsg(self, @selector(didAnimateIn));
    r56 = DYMsg(self, @selector(layoutMenuAnimated:), v2);
    if (stack_chk_guard != v8) goto label_0x4359bc;
    return;

label_0x4359bc: ;
    goto label_0x4359dc;
    goto label_0x4359dc;
    goto label_0x4359dc;
    goto label_0x4359dc;
    goto label_0x4359ec;

label_0x4359dc: ;
    goto label_0x4359ec;
    goto label_0x4359f8;
    r57 = __Unwind_Resume(&local_0xa8);

label_0x435548: ;
label_0x4355a0: ;
label_0x435604: ;
label_0x435654: ;
label_0x43583c: ;
label_0x43586c: ;
label_0x4358d8: ;
label_0x43596c: ;
label_0x4359a0: ;
label_0x4359ec: ;
label_0x4359f8: ;
    return;
}

// [0x4359fc..0x435e6c]
- (void)layoutMenuAnimated:(BOOL)layoutMenuAnimated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50;
    DYVal local_0x108, local_0x60, local_0x8, local_0x90, local_0xc0;
    DYVal stack_chk_guard, v2, v30, v5, v6, v7, v8;
    double d1 = 0.0, d11 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(bounds));
    r2 = DYCallSDK(CGRectGetWidth, r1, v30, layoutMenuAnimated);
    r3 = DYMsg(self, @selector(bounds));
    r4 = DYCallSDK(CGRectGetHeight, r3, v30, layoutMenuAnimated);
    if (d8 > 100) goto label_0x435e54;
    r5 = DYMsg(self, @selector(bounds));
    r6 = DYMsg(self, @selector(dismissBg));
    r7 = DYMsg(r6, @selector(setFrame:), CGRectMake(200, d1, d2, d3));
    r8 = DYMsg(self, @selector(rowButtons));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x108, 16);
    if (!r9) goto label_0x435b6c;

label_0x435ac4: ;

label_0x435ac8: ;
    if ((*DYVal(v8)) == ((*DYVal(0x4069000000000000)))) goto label_0x435ad8;
    r10 = DYCallSDK(objc_enumerationMutation, r8);

label_0x435ad8: ;
    r11 = DYMsg(v8[0], @selector(titleLabel));
    r12 = DYMsg(r11, @selector(sizeThatFits:), v2);
    r13 = DYMsg(v8[0], @selector(toggleSwitch));
    if ((0 + 1) < r9) goto label_0x435ac8;
    r14 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x108, 16);
    if (r14) goto label_0x435ac4;
    goto label_0x435b74;

label_0x435b74: ;
    r15 = DYMsg(self, @selector(rowButtons));
    r16 = DYMsg(r15, @selector(count));
    r17 = DYMsg(self, @selector(window));
    r18 = DYMsg(r17, @selector(safeAreaInsets));
    r19 = DYMsg(self, @selector(shadowContainer));
    r20 = DYMsg(r19, @selector(setFrame:), CGRectMake(((d8 + -60) - d9), 16, d2, d3));
    r21 = DYMsg(self, @selector(shadowContainer));
    r22 = DYMsg(r21, @selector(bounds));
    r23 = DYMsg(self, @selector(glassView));
    r24 = DYMsg(r23, @selector(setFrame:), CGRectMake(((d8 + -60) - d9), 16, d2, d3));
    r25 = DYMsg(self, @selector(glassView));
    r26 = DYMsg(r25, @selector(bounds));
    r27 = DYMsg(self, @selector(glassTintView));
    r28 = DYMsg(r27, @selector(setFrame:), CGRectMake(((d8 + -60) - d9), 16, d2, d3));
    r29 = DYMsg(self, @selector(glassView));
    r30 = DYMsg(r29, @selector(bounds));
    r31 = DYMsg(self, @selector(scrollView));
    r32 = DYMsg(r31, @selector(setFrame:), CGRectMake(((d8 + -60) - d9), 16, d2, d3));
    r33 = DYMsg(self, @selector(scrollView));
    r34 = DYMsg(r33, @selector(setContentSize:), v2);
    r35 = DYMsg(self, @selector(scrollView));
    r36 = DYMsg(r35, @selector(setScrollEnabled:), (d12 > (d11 + 1)));

label_0x435d3c: ;
    r37 = DYMsg(self, @selector(rowButtons));
    r38 = DYMsg(r37, @selector(count));
    if (0 >= r38) goto label_0x435d9c;
    r39 = DYMsg(self, @selector(rowButtons));
    r40 = DYMsg(r39, @selector(objectAtIndexedSubscript:), 0);
    r41 = DYMsg(r40, @selector(setFrame:), CGRectMake(0.0, d1, d2, d3));
    goto label_0x435d3c;

label_0x435d9c: ;
    if (!(layoutMenuAnimated & 1)) goto label_0x435e54;
    r42 = DYMsg(self, @selector(setDidAnimateIn:), 1);
    r43 = DYMsg(self, @selector(shadowContainer));
    r44 = DYMsg(r43, @selector(setAlpha:), 0.0);
    r45 = DYCallSDK(CGAffineTransformMakeScale, r43, 1);
    r46 = DYCallSDK(CGAffineTransformMakeTranslation, r45, 1);
    r47 = DYCallSDK(CGAffineTransformConcat, &local_0x90, &local_0x60, 1);
    r48 = DYMsg(self, @selector(shadowContainer));
    r49 = DYMsg(r48, @selector(setTransform:), &local_0x90);
    r50 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 2, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    if (stack_chk_guard != 0x5c0000) goto label_0x435e68;
    return;

label_0x435e68: ;

label_0x435b6c: ;
label_0x435e54: ;
    return;
}

// [0x435e6c..0x435ebc]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsProfileMoreMenuOverlay")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(rowButtons));
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x435eb4;
    r4 = DYMsg(self, @selector(layoutMenuAnimated:), 0);

label_0x435eb4: ;
    return;
}

// [0x435ebc..0x435ed8]
- (id)hostMenuVC {
    return self->_hostMenuVC;
}

// [0x435ed8..0x435ee8]
- (void)setHostMenuVC:(id)hostMenuVC {
    self->_hostMenuVC = hostMenuVC;
    return;
}

// [0x435ee8..0x435ef4]
- (id)dismissBg {
    return self->_dismissBg;
}

// [0x435ef4..0x435f20]
- (void)setDismissBg:(id)dismissBg {
    self->_dismissBg = dismissBg;
    return;
}

// [0x435f20..0x435f2c]
- (id)shadowContainer {
    return self->_shadowContainer;
}

// [0x435f2c..0x435f58]
- (void)setShadowContainer:(id)shadowContainer {
    self->_shadowContainer = shadowContainer;
    return;
}

// [0x435f58..0x435f64]
- (id)glassView {
    return self->_glassView;
}

// [0x435f64..0x435f90]
- (void)setGlassView:(id)glassView {
    self->_glassView = glassView;
    return;
}

// [0x435f90..0x435f9c]
- (id)glassTintView {
    return self->_glassTintView;
}

// [0x435f9c..0x435fc8]
- (void)setGlassTintView:(id)glassTintView {
    self->_glassTintView = glassTintView;
    return;
}

// [0x435fc8..0x435fd4]
- (id)scrollView {
    return self->_scrollView;
}

// [0x435fd4..0x436000]
- (void)setScrollView:(id)scrollView {
    self->_scrollView = scrollView;
    return;
}

// [0x436000..0x43600c]
- (id)rowButtons {
    return self->_rowButtons;
}

// [0x43600c..0x436038]
- (void)setRowButtons:(id)rowButtons {
    self->_rowButtons = rowButtons;
    return;
}

// [0x436038..0x436044]
- (id)entriesSignature {
    return self->_entriesSignature;
}

// [0x436044..0x436050]
- (void)setEntriesSignature:(id)entriesSignature {
    self->_entriesSignature = entriesSignature;
    return;
}

// [0x436050..0x43605c]
- (BOOL)didAnimateIn {
    return self->_didAnimateIn;
}

// [0x43605c..0x436068]
- (void)setDidAnimateIn:(BOOL)didAnimateIn {
    self->_didAnimateIn = didAnimateIn;
    return;
}


@end
