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
    r1 = [arg0[0x20] shadowContainer];
    r2 = [(id)r1 setAlpha:1];
    r3 = [arg0[0x20] shadowContainer];
    r4 = [(id)r3 setTransform:&local_0x0];
    return r3;
}

// [0x4360f8..0x4361b4] // Refs: UIBlurEffect, UIGlassEffect
DYVal hook_or_fn_0x4360f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal w1;
    r1 = DY_SDK_CALL(NSSelectorFromString, @"effectWithStyle:", arg1, arg2, arg3);
    if (!DY_SDK_CALL(NSClassFromString, @"UIGlassEffect")) goto label_0x436180;
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"UIGlassEffect"), r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x436180;
    r3 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"UIGlassEffect"), r1, 0);
    if (!r3) goto label_0x436180;
    r4 = DY_SDK_CALL(NSSelectorFromString, @"setInteractive:", r1, 0, arg3);
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, r4, 0, arg3);
    if (!(r5 & 1)) goto label_0x4361a4;
    r6 = objc_msgSend(r3, r4, 1);
    goto label_0x4361a4;
    goto label_0x436170;

label_0x436170: ;
    if (w1 != 1) goto label_0x4361b0;
    r7 = DY_SDK_CALL(objc_begin_catch);
    r8 = DY_SDK_CALL(objc_end_catch, r7);

label_0x436180: ;
    r9 = [UIBlurEffect effectWithStyle:((arg0 != 0) ? 16 : 11)];

label_0x4361a4: ;
    return r9;

label_0x4361b0: ;
    r10 = __Unwind_Resume();
    return (DYVal)DYVal();
}

// [0x4361b4..0x4361e0]
DYVal hook_or_fn_0x4361b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) executeEntry:arg1];
    return *(arg0 + 0x20);
}

// [0x4361e0..0x4362ac] // Refs: UIApplication, UIPasteboard
DYVal hook_or_fn_0x4361e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    r1 = [UIPasteboard generalPasteboard];
    r2 = [(id)r1 setString:arg0[0x20]];
    r3 = [(id)*(arg0 + 0x28) window];
    if (!r3) goto label_0x436240;
    goto label_0x436264;
    r4 = UIApplication.sharedApplication;
    r5 = [(id)r4 keyWindow];
    r6 = [(id)*(arg0 + 0x28) dismissNativeMenuVC];
    r7 = DY_SDK_CALL(dispatch_time, 0, 0x7270e00, arg0[0x20], arg3);
    r8 = DY_SDK_CALL(dispatch_after, r7, dispatch_main_q, &local_0x8, arg3);
    return r5;

label_0x436240: ;
label_0x436264: ;
    return (DYVal)DYVal();
}

// [0x4362ac..0x436314] // GlobalBlock struct @ 0x74c368
DYVal __global_block_invoke_0x4362ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)arg1 sortBucket];
    r2 = [(id)arg2 sortBucket];
    if (r1 != r2) goto label_0x4362e4;
    goto label_0x436300;

label_0x4362e4: ;
    r3 = [(id)arg1 sortBucket];
    r4 = [(id)arg2 sortBucket];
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
    r1 = [arg0[0x20] shadowContainer];
    r2 = [(id)r1 setAlpha:0.0];
    r3 = DY_SDK_CALL(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r4 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r3, arg1, arg2, arg3);
    r5 = DY_SDK_CALL(CGAffineTransformConcat, (v29 - 0x40), &local_0x30, arg2, arg3);
    r6 = [arg0[0x20] shadowContainer];
    r7 = [(id)r6 setTransform:(v29 - 0x40)];
    return r6;
}

// [0x4363a4..0x4363ac]
DYVal hook_or_fn_0x4363a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] dismissNativeMenuVC];
}

// [0x436ca4..0x436d4c] // Refs: UIColor
DYVal hook_or_fn_0x436ca4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = (g_data_0x88ff10)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x3813b0(r1, arg1, arg2, arg3);
    r3 = hook_or_fn_0x43a1f4(arg0, 1, arg2, arg3);
    r4 = hook_or_fn_0x45ee74(r3, 1, arg2, arg3);
    if (!r4) goto label_0x436d38;
    r5 = [UIColor colorWithDynamicProvider:__global_block_0x42b190];
    r6 = [(id)arg0 traitCollection];
    r7 = [(id)r5 resolvedColorWithTraitCollection:r6];
    r8 = [(id)arg0 view];
    r9 = [(id)r8 setBackgroundColor:r7];
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x43bac8, r7, arg3);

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
    r4 = [(id)r3 desiredHeaderHeight];
    if (d0 < 240) goto label_0x436db4;
    r5 = [(id)r3 desiredHeaderHeight];
    if (d0 <= d8) goto label_0x436db4;
    r6 = [(id)r3 desiredHeaderHeight];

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
    r6 = [UIColor colorWithDynamicProvider:__global_block_0x42b190];
    r7 = [(id)arg0 traitCollection];
    r8 = [(id)r6 resolvedColorWithTraitCollection:r7];
    r9 = [(id)arg0 view];
    r10 = [(id)r9 setBackgroundColor:r8];
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x43bac4, r8);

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
    r6 = [NSString class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r6);
    if (!(r7 & 1)) goto label_0x436f34;
    r8 = [(id)r4 length];
    if (r8) goto label_0x436f54;
    r9 = [NSString class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r9);
    if (!(r10 & 1)) goto label_0x436f50;
    r11 = [(id)r5 length];
    goto label_0x436f54;

label_0x436f50: ;
    r12 = [0 length];
    if (!r12) goto label_0x436f68;
    r13 = [(id)r3 setCapturedDouyinID:0];
    r14 = DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x43bac0, 0);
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
    r6 = [(id)r5 desiredHeaderHeight];
    if (d0 < 240) goto label_0x437020;
    r7 = [(id)r5 desiredHeaderHeight];
    if (d0 <= d8) goto label_0x437020;
    r8 = [(id)r5 desiredHeaderHeight];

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
    r2 = [(id)arg0 viewIfLoaded];
    r3 = hook_or_fn_0x438eac(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x4370a8;
    r4 = hook_or_fn_0x439c60(r3, arg1, arg2, arg3);
    if (!r4) goto label_0x4370a8;
    r5 = [(id)r3 desiredHeaderHeight];
    if (d0 < 240) goto label_0x4370a8;
    r6 = [(id)r3 desiredHeaderHeight];
    if (d0 <= d8) goto label_0x4370a8;
    r7 = [(id)r3 desiredHeaderHeight];
    return r3;

label_0x4370a8: ;
    return (DYVal)DYVal();
}

// [0x4370b8..0x437114]
DYVal hook_or_fn_0x4370b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = (g_data_0x88ff60)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 view];
    r3 = hook_or_fn_0x438eac(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x437108;
    r4 = [(id)r3 setHeaderVC:arg0];

label_0x437108: ;
    return r3;
}

// [0x437114..0x437178]
DYVal hook_or_fn_0x437114(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = (g_data_0x88ff70)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x43ba44(arg0, r1, arg2, arg3);
    if (!r2) goto label_0x437168;
    r3 = [(id)r2 setNavMoreCtrl:arg0];
    if (!r1) goto label_0x437168;
    r4 = [(id)r2 setNativeSideBarView:r1];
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
    r3 = [(id)r2 setNavSearchCtrl:arg0];
    if (!r1) goto label_0x437244;
    r4 = [(id)r2 setNativeSearchView:r1];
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
    r3 = [(id)r2 setNavAddFriendCtrl:arg0];
    if (!r1) goto label_0x4372a8;
    r4 = [(id)r2 setNativeAddFriendView:r1];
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
    r3 = [(id)r2 setNavBackCtrl:arg0];
    if (!r1) goto label_0x43730c;
    r4 = [(id)r2 setNativeBackView:r1];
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
    r2 = [NSHashTable weakObjectsHashTable];
    g_data_0x88fed8 = r2;
    r3 = [(id)g_data_0x88fed8 addObject:arg0];
    return hook_or_fn_0x43ad24(arg0, arg1, arg0, arg3);

label_0x4373c0: ;
    return (DYVal)DYVal();
}

// [0x4373d4..0x437434] // Refs: NSHashTable
DYVal hook_or_fn_0x4373d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x88ffd8)(arg0, arg1, arg2, arg3);
    if (g_data_0x88fec8) goto label_0x437420;
    r2 = [NSHashTable weakObjectsHashTable];
    g_data_0x88fec8 = r2;
    r3 = [(id)g_data_0x88fec8 addObject:arg0];
    return hook_or_fn_0x43b104(arg0, arg1, arg0, arg3);

label_0x437420: ;
    return (DYVal)DYVal();
}

// [0x437434..0x437494] // Refs: NSHashTable
DYVal hook_or_fn_0x437434(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x88ffe8)(arg0, arg1, arg2, arg3);
    if (g_data_0x88fed0) goto label_0x437480;
    r2 = [NSHashTable weakObjectsHashTable];
    g_data_0x88fed0 = r2;
    r3 = [(id)g_data_0x88fed0 addObject:arg0];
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
    r3 = [NSMutableArray arrayWithObject:arg0];
    r4 = [(id)r3 count];
    if (!r4) goto label_0x43779c;
    r5 = [(id)r3 firstObject];
    r6 = [(id)r3 removeObjectAtIndex:0];
    r7 = [UILabel class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r7, 0, arg3);
    if (!(r8 & 1)) goto label_0x4375d0;
    r9 = [(id)r5 text];
    r10 = [(id)r5 attributedText];
    r11 = [(id)r10 string];
    r12 = [(id)r5 accessibilityLabel];
    r13 = [NSArray arrayWithObjects:(v29 - 0x78) count:3];
    goto label_0x43761c;

label_0x4375d0: ;
    r14 = [(id)r5 accessibilityLabel];
    r15 = [(id)r14 length];
    if (!r15) goto label_0x437704;
    r16 = [(id)r5 accessibilityLabel];
    r17 = [NSArray arrayWithObjects:(v29 - 0x80) count:1];
    r18 = [(id)r17 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0x100) count:16];
    if (!r18) goto label_0x437694;

label_0x43763c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x43764c;
    r19 = DY_SDK_CALL(objc_enumerationMutation, r17);

label_0x43764c: ;
    r20 = [v8[0] length];
    if (!r20) goto label_0x43767c;
    r21 = [v8[0] rangeOfString:@"抖音号："];
    if (r21 != 9223372036854775807) goto label_0x43770c;
    r22 = [v8[0] rangeOfString:@"抖音号:"];
    if (r22 != 9223372036854775807) goto label_0x43770c;
    if ((0 + 1) < r18) goto label_0x437640;
    r23 = [(id)r17 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0x100) count:16];
    if (r23) goto label_0x43763c;
    r24 = [(id)r5 subviews];
    r25 = [(id)r24 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r25) goto label_0x4376ec;

label_0x4376bc: ;
    if ((*v8) == (*v8)) goto label_0x4376cc;
    r26 = DY_SDK_CALL(objc_enumerationMutation, r24);
    r27 = [(id)r3 addObject:(*v8)[0]];
    if ((0 + 1) < r25) goto label_0x4376c0;
    r28 = [(id)r24 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r28) goto label_0x4376bc;
    goto label_0x437508;

label_0x437704: ;
    goto label_0x437620;

label_0x43770c: ;
    r29 = [(id)r2 substringFromIndex:(v0 + v1)];
    r30 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r31 = [(id)r29 stringByTrimmingCharactersInSet:r30];
    r32 = [(id)r31 length];
    if (!r32) goto label_0x43778c;
    r33 = [(id)r2 capturedDouyinID];
    r34 = [(id)r33 isEqualToString:r31];
    if ((r34 & 1)) goto label_0x43778c;
    r35 = [(id)r2 setCapturedDouyinID:r31];
    r36 = DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x43ba40, r31);
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x4377b8;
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
    r3 = [(id)r2 setNativeAvatarCell:arg0];
    r4 = hook_or_fn_0x42c810(arg0, @"delegate", arg0, arg3);
    if (!r4) goto label_0x437830;
    r5 = [(id)r2 setAvatarSectionCtrl:r4];
    r6 = hook_or_fn_0x43b8c4(r2, r4, r4, arg3);
    r7 = [NSMutableArray arrayWithObject:arg0];
    r8 = [(id)r7 count];
    if (!r8) goto label_0x43793c;
    r9 = [(id)r7 firstObject];
    r10 = [(id)r7 removeObjectAtIndex:0];
    r11 = [UIImageView class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r11, 0, arg3);
    if (!(r12 & 1)) goto label_0x4378c4;
    r13 = [(id)r9 image];
    if (!r13) goto label_0x4378c0;
    r14 = [(id)r9 bounds];
    r15 = DY_SDK_CALL(CGRectGetWidth, r14, r11, 0, arg3);
    if (d0 < 60) goto label_0x4378c0;
    r16 = [(id)r9 bounds];
    r17 = DY_SDK_CALL(CGRectGetHeight, r16, r11, 0, arg3);
    if (d0 >= 60) goto label_0x43791c;
    r18 = [(id)r9 subviews];
    r19 = [(id)r18 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r19) goto label_0x437910;

label_0x4378e4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4378f4;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r18);
    r21 = [(id)r7 addObject:(*v8)[0]];
    if ((0 + 1) < r19) goto label_0x4378e8;
    r22 = [(id)r18 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r22) goto label_0x4378e4;
    goto label_0x437850;
    r23 = [(id)r2 setCapturedAvatarImage:r18];
    r24 = [(id)r2 isMine];
    if (!r24) goto label_0x437934;
    r25 = hook_or_fn_0x4467f0(r18, r18, &local_0x40);
    if ((*stack_chk_guard) != (*v8)) goto label_0x437958;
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
    r1 = [UIView class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x4379b8;
    r3 = hook_or_fn_0x438eac(arg2, r1, arg2, arg3);
    if (r3) goto label_0x4379fc;

label_0x4379b8: ;
    r4 = hook_or_fn_0x42c810(arg0, @"profileContext");
    r5 = hook_or_fn_0x43a2a4(r4, @"profileContext");
    if (!r5) goto label_0x4379e8;
    goto label_0x4379f4;
    if (!*0x88ff00) goto label_0x437a28;
    r6 = [*0x88ff00 setAvatarSectionCtrl:arg0];
    r7 = [UIView class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r7, arg0);
    if (!(r8 & 1)) goto label_0x437a1c;
    r9 = [*0x88ff00 setNativeAvatarCell:arg2];
    r10 = hook_or_fn_0x43b8c4(*0x88ff00, arg0, arg2);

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
    if (!*0x88ff00) goto label_0x437ab0;
    r4 = [*0x88ff00 setStoryRingCtrl:arg0];
    r5 = DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x43a90c, arg0, arg3);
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
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(profileContext), arg2, arg3);
    if (!(r2 & 1)) goto label_0x437bdc;
    r3 = [(id)arg0 profileContext];
    goto label_0x437be0;

label_0x437bdc: ;

label_0x437be0: ;
    r4 = hook_or_fn_0x43a2a4(0);
    if (!(r2 & 1)) goto label_0x437bf4;

label_0x437bf4: ;
    if (!r4) goto label_0x437c24;
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(story25PublishButton));
    if (!(r5 & 1)) goto label_0x437c2c;
    r6 = [(id)arg0 story25PublishButton];
    if (r6) goto label_0x437c34;
    goto label_0x437c48;

label_0x437c24: ;
    return v0;

label_0x437c2c: ;
    if (!0) goto label_0x437c48;

label_0x437c34: ;
    if (!g_data_0x88fef8) goto label_0x437c48;
    r7 = [(id)g_data_0x88fef8 setNativeAvatarPlusBtn:0];

label_0x437c48: ;
    return 0;
}

// [0x437c54..0x437cd4] // Refs: UIView
DYVal hook_or_fn_0x437c54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = (g_data_0x890080)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x438eac(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x437cc8;
    r3 = [(id)r2 isMine];
    if (!r3) goto label_0x437cc8;
    r4 = hook_or_fn_0x42c810(arg0, @"switchAccountButton", arg2, arg3);
    r5 = [UIView class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, arg2, arg3);
    if (!(r6 & 1)) goto label_0x437cc4;
    r7 = [(id)r2 setNativeSwitchAccountBtn:r4];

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
    r3 = [(id)r2 setNativeEditCell:arg0];

label_0x437d10: ;
    return r2;
}

// [0x437d1c..0x437d64]
DYVal hook_or_fn_0x437d1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x8900a0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x438eac(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x437d58;
    r3 = [(id)r2 setNativeStatsCell:arg0];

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
    r3 = [(id)r2 isMine];
    if ((r3 & 1)) goto label_0x437fd8;
    r4 = [NSMutableArray array];
    r5 = [NSMutableArray arrayWithObject:arg0];
    r6 = [(id)r5 count];
    if (!r6) goto label_0x437ec0;
    r7 = [(id)r5 firstObject];
    r8 = [(id)r5 removeObjectAtIndex:0];
    r9 = hook_or_fn_0x42cb80(r7, @"AWEUserRelationButton", 0, arg3);
    if ((r9 & 1)) goto label_0x437e30;
    r10 = [UIButton class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r10, 0, arg3);
    if (!(r11 & 1)) goto label_0x437e54;
    r12 = [(id)r7 bounds];
    r13 = DY_SDK_CALL(CGRectGetWidth, r12, r10, 0, arg3);
    if (d0 < 28) goto label_0x437e54;
    r14 = [(id)r7 bounds];
    r15 = DY_SDK_CALL(CGRectGetHeight, r14, r10, 0, arg3);
    if (d0 < 24) goto label_0x437e54;
    r16 = [(id)r4 addObject:r7];
    r17 = [(id)r7 subviews];
    r18 = [(id)r17 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (!r18) goto label_0x437eb4;

label_0x437e80: ;

label_0x437e84: ;
    if ((*v8) == (*g_data_0x8900b0)) goto label_0x437e94;
    r19 = DY_SDK_CALL(objc_enumerationMutation, r17);

label_0x437e94: ;
    r20 = [(id)r5 addObject:v8[0]];
    if ((0 + 1) < r18) goto label_0x437e84;
    r21 = [(id)r17 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (r21) goto label_0x437e80;
    goto label_0x437df4;
    r22 = [(id)r4 sortUsingComparator:&local_0x8];
    r23 = [(id)r4 count];
    if (r23 != 1) goto label_0x437f20;
    r24 = [(id)r4 objectAtIndexedSubscript:0];
    r25 = [(id)r2 setNativeFollowBtn:r24];
    goto label_0x437fd0;

label_0x437f20: ;
    r26 = [(id)v0 count];
    if (r26 != 2) goto label_0x437f70;
    r27 = [(id)r4 objectAtIndexedSubscript:0];
    r28 = [(id)r2 setNativeFollowBtn:r27];
    r29 = [(id)r4 objectAtIndexedSubscript:1];
    r30 = [(id)r2 setNativeMessageBtn:r29];
    r31 = [(id)r2 setNativeSimilarBtn:0];
    goto label_0x437fd0;
    r32 = [(id)r4 count];
    if (r32 < 3) goto label_0x437fd0;
    r33 = [(id)r4 objectAtIndexedSubscript:0];
    r34 = [(id)r2 setNativeFollowBtn:r33];
    r35 = [(id)r4 objectAtIndexedSubscript:1];
    r36 = [(id)r2 setNativeMessageBtn:r35];
    r37 = [(id)r4 objectAtIndexedSubscript:2];
    r38 = [(id)r2 setNativeSimilarBtn:r37];
    goto label_0x437f18;
    if ((*stack_chk_guard) != v8) goto label_0x437fec;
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
    r3 = [(id)r2 isMine];
    if ((r3 & 1)) goto label_0x43803c;
    r4 = hook_or_fn_0x45ee9c(r3, arg1, arg2, arg3);
    if (!r4) goto label_0x43803c;
    r5 = [(id)arg0 setHidden:1];
    r6 = [(id)arg0 setAlpha:0.0];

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
    r2 = [NSArray class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, v30, arg3);
    if (!(r3 & 1)) goto label_0x4380e8;
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(context), v30, arg3);
    if (!(r4 & 1)) goto label_0x4380e8;
    r5 = [(id)arg0 context];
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
    if ((*stack_chk_guard) != v8) goto label_0x438244;
    return r1;

label_0x438108: ;
    r11 = [(id)r1 count];
    r12 = [NSMutableArray arrayWithCapacity:r11];
    r13 = [(id)r1 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r13) goto label_0x438224;
    tmp14 = ((DY_SDK_CALL(NSClassFromString, @"AWEProfileHeaderVirtualPersonalSectionViewModel") == 0) ? 0 : r7);

label_0x4381a4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4381b8;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r1);
    if (!tmp14) goto label_0x4381cc;
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], DY_SDK_CALL(NSClassFromString, @"AWEProfileHeaderVirtualPersonalSectionViewModel"));
    if ((r16 & 1)) goto label_0x438208;

label_0x4381cc: ;
    if (!((DY_SDK_CALL(NSClassFromString, @"AWEProfileHeaderTagAreaSectionViewModel") == 0) ? 0 : r8)) goto label_0x4381dc;
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], DY_SDK_CALL(NSClassFromString, @"AWEProfileHeaderTagAreaSectionViewModel"));
    if ((r17 & 1)) goto label_0x438208;

label_0x4381dc: ;
    if (!((v9 == 0) ? 0 : v0)) goto label_0x4381ec;
    r18 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], DY_SDK_CALL(NSClassFromString, @"AWEProfileHeaderProvidedServiceSectionViewModel"));
    if ((r18 & 1)) goto label_0x438208;

label_0x4381ec: ;
    if (!((DY_SDK_CALL(NSClassFromString, @"AWEProfileHeaderTagAreaSectionViewModel") == 0) ? 0 : v0)) goto label_0x438200;
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], DY_SDK_CALL(NSClassFromString, @"AWEUserProfileUGCHeaderContributionGuideBannerSectionViewModel"));
    if ((r19 & 1)) goto label_0x438208;

label_0x438200: ;
    r20 = [(id)r12 addObject:(*v8)[0]];
    if ((0 + 1) < r13) goto label_0x4381ac;
    r21 = [(id)r1 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r21) goto label_0x4381a4;
    r22 = [(id)r12 count];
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
    r3 = [(id)r2 isMine];
    r4 = hook_or_fn_0x43a5ac(r3, arg1, arg2, arg3);
    r5 = [(id)arg0 setHidden:r4];
    r6 = [(id)arg0 setAlpha:1];

label_0x4382a4: ;
    return r2;
}

// [0x4382b0..0x438318]
DYVal hook_or_fn_0x4382b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = (g_data_0x8900f0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x438eac(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x43830c;
    r3 = [(id)r2 isMine];
    r4 = hook_or_fn_0x43a580(r3, arg1, arg2, arg3);
    r5 = [(id)arg0 setHidden:r4];
    r6 = [(id)arg0 setAlpha:1];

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
    r3 = [NSHashTable weakObjectsHashTable];
    g_data_0x88fef0 = r3;
    r4 = [(id)g_data_0x88fef0 addObject:arg0];
    r5 = hook_or_fn_0x43a574(r4, arg1, arg0, arg3);
    r6 = [(id)arg0 setHidden:r5];
    return [(id)arg0 setAlpha:1];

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
    r3 = [NSHashTable weakObjectsHashTable];
    g_data_0x88fee8 = r3;
    r4 = [(id)g_data_0x88fee8 addObject:arg0];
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
    r3 = [NSHashTable weakObjectsHashTable];
    g_data_0x88fee0 = r3;
    r4 = [(id)g_data_0x88fee0 addObject:arg0];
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
    r2 = [(id)arg0 superview];
    if (!r2) goto label_0x4385c0;
    r3 = hook_or_fn_0x42cb80(r2, @"AWERLSegmentView", arg2, arg3);
    if (r3) goto label_0x4385a4;
    r4 = [(id)r2 superview];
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
    r2 = [(id)arg0 superview];
    if (!r2) goto label_0x438654;
    r3 = hook_or_fn_0x42cb80(r2, @"AWERLSegmentView", arg2, arg3);
    if (r3) goto label_0x438638;
    r4 = [(id)r2 superview];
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
    r3 = [UIView class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r3, arg2, v30);
    if (!(r4 & 1)) goto label_0x4388cc;
    r5 = hook_or_fn_0x42c810(arg2, @"myTitleLabel", arg2, v30);
    r6 = [UILabel class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, arg2, v30);
    if (!(r7 & 1)) goto label_0x438718;
    r8 = [(id)r5 text];
    r9 = [(id)r8 length];
    if (!r9) goto label_0x438718;
    r10 = [(id)r5 text];
    goto label_0x438800;
    r11 = [NSMutableArray arrayWithObject:arg2];
    r12 = [(id)r11 count];
    if (!r12) goto label_0x4387f8;
    r13 = [(id)r11 firstObject];
    r14 = [(id)r11 removeObjectAtIndex:0];
    r15 = [UILabel class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, r13, r15, 0, v30);
    if (!(r16 & 1)) goto label_0x438790;
    r17 = [(id)r13 isHidden];
    if ((r17 & 1)) goto label_0x438790;
    r18 = [(id)r13 text];
    r19 = [(id)r18 length];
    if (!((r19 == 0) & 1)) goto label_0x4388ec;
    r20 = [(id)r13 subviews];
    r21 = [(id)r20 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (!r21) goto label_0x4387ec;

label_0x4387b8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4387c8;
    r22 = DY_SDK_CALL(objc_enumerationMutation, r20);

label_0x4387c8: ;
    r23 = [(id)r11 addObject:v8[0]];
    if ((0 + 1) < r21) goto label_0x4387bc;
    r24 = [(id)r20 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (r24) goto label_0x4387b8;
    goto label_0x438730;

label_0x4387f8: ;
    r25 = [0 length];
    if (!r25) goto label_0x4388c0;
    r26 = [0 containsString:@"关注"];
    if ((r26 & 1)) goto label_0x438828;
    r27 = [0 containsString:@"回关"];
    if (!r27) goto label_0x4388c0;

label_0x438828: ;
    r28 = [0 containsString:@"已关注"];
    if ((r28 & 1)) goto label_0x43885c;
    r29 = [0 containsString:@"互相关注"];
    *&local_0x38 = /* weak */ arg0;
    r30 = hook_or_fn_0x45e8d4(@"DYInsConfirmFollow", ((r29 != 0) ? @"确认取消关注？" : @"确认关注该作者？"), &local_0x8);
    goto label_0x4388d8;

label_0x4388cc: ;
    return (g_data_0x890160)(&local_0x8, ((r29 != 0) ? @"确认取消关注？" : @"确认关注该作者？"), arg2);
    if ((*stack_chk_guard) != g_data_0x890160) goto label_0x438904;
    return arg2;

label_0x4388ec: ;
    r31 = [(id)r13 text];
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
    r3 = [NSArray class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r3, v30, arg3);
    if (!(r4 & 1)) goto label_0x438acc;
    r5 = [(id)r1 count];
    if (r5 ls 1) goto label_0x438acc;
    r6 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(p_isCurrentUser), v30, arg3);
    if (!(r6 & 1)) goto label_0x438acc;
    r7 = [(id)arg0 p_isCurrentUser];
    if (!(r7 & 1)) goto label_0x438acc;
    r8 = [(id)r1 count];
    r9 = [NSMutableArray arrayWithCapacity:r8];
    r10 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r10) goto label_0x438ab0;

label_0x4389dc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4389f0;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r12 = hook_or_fn_0x42c810((*v8)[0], @"title");
    if (!r12) goto label_0x438a18;
    goto label_0x438a74;

label_0x438a18: ;
    r13 = hook_or_fn_0x42c810((*v8)[0], @"name");
    r14 = [NSString class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, ((r13 == 0) ? @"" : r13), r14);
    if (!(r15 & 1)) goto label_0x438a90;
    r16 = [((r13 == 0) ? @"" : r13) containsString:@"推荐"];
    if ((r16 & 1)) goto label_0x438a94;
    r17 = [(id)r9 addObject:(*v8)[0]];
    if ((0 + 1) < r10) goto label_0x4389e4;
    r18 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r18) goto label_0x4389dc;
    r19 = [(id)r9 count];
    goto label_0x438ad4;
    if ((*stack_chk_guard) != @"") goto label_0x438aec;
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
    r4 = DY_SDK_CALL(dispatch_time, 0, 0x2faf080, arg2, arg3);
    r5 = DY_SDK_CALL(dispatch_after, r4, dispatch_main_q, &local_0x8, arg3);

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
    r1 = [(id)arg0 isViewLoaded];
    if (!r1) goto label_0x438e48;
    r2 = hook_or_fn_0x45ee9c(r1, v30, arg2, arg3);
    if (!r2) goto label_0x438e48;
    r3 = [(id)arg0 view];
    r4 = hook_or_fn_0x42c810(arg0, @"maskView", arg2, arg3);
    r5 = hook_or_fn_0x42c810(arg0, @"contentView", arg2, arg3);
    r6 = hook_or_fn_0x42c810(arg0, @"bgView", arg2, arg3);
    r7 = hook_or_fn_0x42c810(arg0, @"headerView", arg2, arg3);
    if (r4) goto label_0x438c5c;
    r8 = [NSNull null];

label_0x438c5c: ;
    if (r5) goto label_0x438c7c;
    r9 = [NSNull null];

label_0x438c7c: ;
    if (r6) goto label_0x438ca0;
    r10 = [NSNull null];

label_0x438ca0: ;
    if (r7) goto label_0x438cc0;
    r11 = [NSNull null];

label_0x438cc0: ;
    r12 = [NSArray arrayWithObjects:&local_0x50 count:4];
    if (r7) goto label_0x438ce8;

label_0x438ce8: ;
    if (r6) goto label_0x438cf0;

label_0x438cf0: ;
    if (r5) goto label_0x438cfc;

label_0x438cfc: ;
    if (r4) goto label_0x438d08;
    r13 = [(id)r12 countByEnumeratingWithState:&local_0x10 objects:&local_0x70 count:16];
    if (!r13) goto label_0x438d64;

label_0x438d20: ;
    if ((*v8) == (*v8)) goto label_0x438d30;
    r14 = DY_SDK_CALL(objc_enumerationMutation, r12);

label_0x438d30: ;
    r15 = [UIView class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r15);
    if (!(r16 & 1)) goto label_0x438d4c;
    r17 = [v8[0] setAlpha:0.0];
    if ((0 + 1) < r13) goto label_0x438d24;
    r18 = [(id)r12 countByEnumeratingWithState:&local_0x10 objects:&local_0x70 count:16];
    if (r18) goto label_0x438d20;
    r19 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bca2, &local_0x10, &local_0x70);
    if (r19) goto label_0x438db0;
    r20 = [(id)r3 bounds];
    r21 = [[DIInsProfileMoreMenuOverlay alloc] initWithFrame:CGRectMake(0.0, d1, d2, d3)];
    r22 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bca2, r21, 1);

label_0x438db0: ;
    r23 = [(id)r21 superview];
    if (r23 == r3) goto label_0x438dd0;
    r24 = [(id)r3 addSubview:r21];

label_0x438dd0: ;
    r25 = [(id)r3 subviews];
    r26 = [(id)r25 lastObject];
    if (r26 == r21) goto label_0x438e0c;
    r27 = [(id)r3 bringSubviewToFront:r21];
    r28 = [(id)r21 frame];
    r29 = [(id)r3 bounds];
    r30 = DY_SDK_CALL(CGRectEqualToRect, r29, r21);
    if ((r30 & 1)) goto label_0x438e28;
    r31 = [(id)r3 bounds];
    r32 = [(id)r21 setFrame:CGRectMake(d0, d1, d2, d3)];
    r33 = [(id)r21 syncWithMenuVC:arg0];
    if ((*stack_chk_guard) != v8) goto label_0x438e5c;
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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x434748;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 bounds];
    r5 = [[UIControl alloc] initWithFrame:CGRectMake(frame, d1, d2, d3)];
    r1->_dismissBg = r5;
    r6 = [UIColor clearColor];
    r7 = [r1->_dismissBg setBackgroundColor:r6];
    r8 = [r1->_dismissBg addTarget:r1 action:@selector(handleDismissTap) forControlEvents:64];
    r9 = [(id)r1 addSubview:r1->_dismissBg];
    r10 = [UIView new];
    r1->_shadowContainer = r10;
    r11 = [UIColor clearColor];
    r12 = [r1->_shadowContainer setBackgroundColor:r11];
    r13 = [UIColor colorWithRed:r11 green:@selector(handleDismissTap) blue:64 alpha:v5];
    r14 = [(id)r13 CGColor];
    r15 = [r1->_shadowContainer layer];
    r16 = [(id)r15 setShadowColor:r14];
    r17 = [r1->_shadowContainer layer];
    r18 = [(id)r17 setShadowOpacity:r14];
    r19 = [r1->_shadowContainer layer];
    r20 = [(id)r19 setShadowRadius:r14];
    r21 = [r1->_shadowContainer layer];
    r22 = [(id)r21 setShadowOffset:r14];
    r23 = [(id)r1 addSubview:r1->_shadowContainer];
    r24 = [(id)r1 traitCollection];
    r25 = [(id)r24 userInterfaceStyle];
    r26 = hook_or_fn_0x45eec4(r24, @selector(initWithFrame:), r1->_shadowContainer, @selector(handleDismissTap));
    r27 = hook_or_fn_0x45a5f0(r26, @selector(initWithFrame:), r1->_shadowContainer, @selector(handleDismissTap));
    if (!r26) goto label_0x4344fc;
    r28 = hook_or_fn_0x45f0b4((r25 == 2), 1, r1->_shadowContainer, @selector(handleDismissTap));
    goto label_0x434518;

label_0x4344fc: ;
    r29 = hook_or_fn_0x4360f8((r25 == 2));
    r30 = [[UIVisualEffectView alloc] initWithEffect:r29];
    r1->_glassView = r30;
    r31 = [r1->_glassView setClipsToBounds:1];
    r32 = [r1->_glassView layer];
    r33 = [(id)r32 setCornerRadius:20];
    r34 = [r1->_glassView layer];
    r35 = [(id)r34 setCornerCurve:(*kCACornerCurveContinuous)];
    r36 = [r1->_glassView layer];
    r37 = [(id)r36 setBorderWidth:0.5];
    if (r25 != 2) goto label_0x4345bc;
    goto label_0x4345c8;

label_0x4345bc: ;

label_0x4345c8: ;
    r38 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r39 = [(id)r38 CGColor];
    r40 = [r1->_glassView layer];
    r41 = [(id)r40 setBorderColor:r39];
    r42 = [r1->_shadowContainer addSubview:r1->_glassView];
    r43 = [UIView new];
    r1->_glassTintView = r43;
    r44 = [r1->_glassTintView setUserInteractionEnabled:0];
    r45 = [r1->_glassTintView setHidden:0];
    if (r25 != 2) goto label_0x434670;
    r46 = [UIColor colorWithRed:0 green:v3 blue:v4 alpha:v5];
    goto label_0x434694;

label_0x434670: ;
    r47 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r48 = [r1->_glassTintView setBackgroundColor:r47];
    r49 = [r1->_glassView contentView];
    r50 = [(id)r49 addSubview:r1->_glassTintView];
    r51 = [UIScrollView new];
    r1->_scrollView = r51;
    r52 = [r1->_scrollView setShowsVerticalScrollIndicator:0];
    r53 = [r1->_scrollView setAlwaysBounceVertical:0];
    r54 = [r1->_scrollView setClipsToBounds:1];
    r55 = [r1->_scrollView layer];
    r56 = [(id)r55 setCornerRadius:20];
    r57 = [r1->_scrollView layer];
    r58 = [(id)r57 setCornerCurve:(*kCACornerCurveContinuous)];
    r59 = [r1->_glassView contentView];
    r60 = [(id)r59 addSubview:r1->_scrollView];

label_0x434748: ;
    return r1;

label_0x434518: ;
label_0x434694: ;
    return (id)DYVal();
}

// [0x434754..0x4347b8]
- (void)traitCollectionDidChange:(id)traitCollectionDidChange {
    DYVal r1, r2, r3, r4, r5;
    r1 = [super traitCollectionDidChange:traitCollectionDidChange];
    r2 = [self setEntriesSignature:0];
    r3 = [self hostMenuVC];
    if (!r3) goto label_0x4347b0;
    r4 = [self hostMenuVC];
    r5 = [self syncWithMenuVC:r4];

label_0x4347b0: ;
    return;
}

// [0x4347b8..0x43484c]
- (void)dismissNativeMenuVC {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v2;
    r1 = [self hostMenuVC];
    if (!r1) goto label_0x43483c;
    r2 = DY_SDK_CALL(NSSelectorFromString, @"__tappedDismiss");
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, r2);
    if (!(r3 & 1)) goto label_0x434804;
    r4 = objc_msgSend(r1, r2, v2);
    goto label_0x43483c;
    if (r2 != 1) goto label_0x434848;
    r5 = DY_SDK_CALL(objc_begin_catch, r4, r2);
    r6 = DY_SDK_CALL(objc_end_catch, r5, r2);

label_0x434804: ;
    r7 = DY_SDK_CALL(NSSelectorFromString, @"dismiss:");
    r8 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, r7);
    if (!(r8 & 1)) goto label_0x434834;
    r9 = objc_msgSend(r1, r7, 0);
    goto label_0x43483c;
    if (r7 != 1) goto label_0x434848;
    r10 = DY_SDK_CALL(objc_begin_catch, r9, r7, 0);
    r11 = DY_SDK_CALL(objc_end_catch, r10, r7, 0);

label_0x434834: ;
    r12 = [(id)r1 dismissViewControllerAnimated:0 completion:0];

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
    r1 = [UIView animateWithDuration:0x10000 delay:&local_0x28 options:&local_0x0 animations:v5 completion:v6];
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
    r2 = collectEntriesFromMenuVC.viewIfLoaded;
    if (!r2) goto label_0x435234;

label_0x434904: ;
    r3 = [NSMutableArray array];
    r4 = [NSMutableArray arrayWithObject:r2];
    r5 = [(id)r4 count];
    if (!r5) goto label_0x435004;
    r6 = [(id)r4 firstObject];
    r7 = [(id)r4 removeObjectAtIndex:0];
    if (r6 == self) goto label_0x434ffc;
    r8 = hook_or_fn_0x42cb80(r6, @"AWEProfileMenuHorizontalContainerCell", 0);
    r9 = hook_or_fn_0x42cb80(r6, @"AWEProfileMenuVerticalContainerCell", 0);
    if (!(self & 1)) goto label_0x434a70;
    r10 = hook_or_fn_0x42c810(r6, @"models", 0);
    r11 = [NSMutableArray arrayWithObject:r6];
    r12 = [(id)r11 count];
    if (!r12) goto label_0x434ae0;
    r13 = [(id)r11 firstObject];
    r14 = [(id)r11 removeObjectAtIndex:0];
    r15 = [UICollectionView class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, r13, r15, 0);
    if ((r16 & 1)) goto label_0x434ae4;
    r17 = [(id)r13 subviews];
    r18 = [(id)r17 countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xe8) count:16];
    if (!r18) goto label_0x434a64;

label_0x434a2c: ;

label_0x434a30: ;
    if ((*v8) == (*&local_0xb0)) goto label_0x434a40;
    r19 = DY_SDK_CALL(objc_enumerationMutation, r17);

label_0x434a40: ;
    r20 = [(id)r11 addObject:v8[0]];
    if ((0 + 1) < r18) goto label_0x434a30;
    r21 = [(id)r17 countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xe8) count:16];
    if (r21) goto label_0x434a2c;
    goto label_0x4349c4;

label_0x434a70: ;
    r22 = [(id)r6 subviews];
    r23 = [(id)r22 countByEnumeratingWithState:&local_0xb0 objects:&local_0x1b8 count:16];
    if (!r23) goto label_0x434ff4;

label_0x434aa8: ;
    if ((*v8) == (*&local_0xb0)) goto label_0x434ab8;
    r24 = DY_SDK_CALL(objc_enumerationMutation, r22);

label_0x434ab8: ;
    r25 = [(id)r4 addObject:v8[0]];
    if ((0 + 1) < r23) goto label_0x434aac;
    r26 = [(id)r22 countByEnumeratingWithState:&local_0xb0 objects:&local_0x1b8 count:16];
    if (r26) goto label_0x434aa8;
    goto label_0x434ff4;

label_0x434ae0: ;
    r27 = [NSArray class];
    r28 = DY_SDK_CALL(objc_opt_isKindOfClass, r22, r27);
    if (!(r28 & 1)) goto label_0x434fec;
    r29 = [(id)r22 count];
    if (0 >= r29) goto label_0x434fec;
    r30 = [(id)r22 objectAtIndexedSubscript:0];
    r31 = hook_or_fn_0x42c810(r30, @"isSelectState", 0);
    r32 = [(id)r31 boolValue];
    if (!r32) goto label_0x434b70;
    r33 = hook_or_fn_0x42c810(r30, @"selectTitle", 0);
    if (!r33) goto label_0x434b6c;
    goto label_0x434ba4;

label_0x434b6c: ;

label_0x434b70: ;
    r34 = hook_or_fn_0x42c810(r30, @"title");
    if (!r32) goto label_0x434ba8;
    r35 = [NSString class];
    r36 = DY_SDK_CALL(objc_opt_isKindOfClass, ((r34 == 0) ? @"" : r34), r35);
    if (!(r36 & 1)) goto label_0x434d60;
    r37 = [((r34 == 0) ? @"" : r34) length];
    if (!r37) goto label_0x434d60;
    r38 = [DIInsMoreMenuEntry new];
    r39 = [(id)r38 setTitle:((r34 == 0) ? @"" : r34)];
    r40 = hook_or_fn_0x42c810(r30, @"isBarWithSwitch", ((r34 == 0) ? @"" : r34));
    r41 = [(id)r40 boolValue];
    r42 = [(id)r38 setIsSwitch:r41];
    r43 = hook_or_fn_0x42c810(r30, @"isOn", r41);
    r44 = [(id)r43 boolValue];
    r45 = [(id)r38 setSwitchOn:r41];
    r46 = [(id)r38 setContainerCell:r6];
    r47 = [(id)r38 setInnerCV:0];
    r48 = [NSIndexPath indexPathForItem:0 inSection:0];
    r49 = [(id)r38 setIndexPath:r48];
    r50 = [(id)r38 setRawModel:r30];
    if (((0 == 0) & 1)) goto label_0x434cb0;
    r51 = [(id)r38 indexPath];
    r52 = [0 cellForItemAtIndexPath:r51];
    r53 = [(id)r38 setNativeCell:r52];
    r54 = [(id)r38 title];
    r55 = [((r54 == 0) ? @"" : r54) containsString:@"限制"];
    if (!(r55 & 1)) goto label_0x434cf8;
    goto label_0x434d30;

label_0x434cf8: ;
    r56 = [((r54 == 0) ? @"" : r54) containsString:@"拉黑"];
    if ((r56 & 1)) goto label_0x434d20;
    r57 = [((r54 == 0) ? @"" : r54) containsString:@"黑名单"];
    if (!(r57 & 1)) goto label_0x434d70;

label_0x434d20: ;

label_0x434d30: ;
    r58 = [(id)r38 setIconKind:v2];
    r59 = [(id)r38 setDestructive:0];
    r60 = [(id)r38 setSortBucket:0];
    r61 = [(id)r3 addObject:r38];
    goto label_0x434afc;

label_0x434d70: ;
    r62 = [((r54 == 0) ? @"" : r54) containsString:@"举报"];
    if (!(r62 & 1)) goto label_0x434d98;
    goto label_0x434d30;

label_0x434d98: ;
    r63 = [((r54 == 0) ? @"" : r54) containsString:@"移除粉丝"];
    if (!(r63 & 1)) goto label_0x434dc0;

label_0x434db8: ;
    goto label_0x434d30;

label_0x434dc0: ;
    r64 = [((r54 == 0) ? @"" : r54) containsString:@"取消关注"];
    if ((r64 & 1)) goto label_0x434dfc;
    r65 = [((r54 == 0) ? @"" : r54) containsString:@"取关"];
    if ((r65 & 1)) goto label_0x434dfc;
    r66 = [((r54 == 0) ? @"" : r54) containsString:@"解除"];
    if (!(r66 & 1)) goto label_0x434e10;

label_0x434dfc: ;
    goto label_0x434d30;

label_0x434e10: ;
    r67 = [((r54 == 0) ? @"" : r54) containsString:@"不看"];
    if ((r67 & 1)) goto label_0x434e54;
    r68 = [((r54 == 0) ? @"" : r54) containsString:@"不让"];
    if ((r68 & 1)) goto label_0x434e54;
    r69 = [((r54 == 0) ? @"" : r54) containsString:@"隐藏"];
    if ((r69 & 1)) goto label_0x434e54;
    r70 = [((r54 == 0) ? @"" : r54) containsString:@"限制"];
    if (!(r70 & 1)) goto label_0x434e64;

label_0x434e54: ;
    goto label_0x434db8;

label_0x434e64: ;
    r71 = [((r54 == 0) ? @"" : r54) containsString:@"特别关注"];
    if ((r71 & 1)) goto label_0x434ea0;
    r72 = [((r54 == 0) ? @"" : r54) containsString:@"置顶"];
    if ((r72 & 1)) goto label_0x434ea0;
    r73 = [((r54 == 0) ? @"" : r54) containsString:@"密友"];
    if (!(r73 & 1)) goto label_0x434eb0;

label_0x434ea0: ;
    goto label_0x434db8;

label_0x434eb0: ;
    r74 = [((r54 == 0) ? @"" : r54) containsString:@"提醒"];
    if ((r74 & 1)) goto label_0x434eec;
    r75 = [((r54 == 0) ? @"" : r54) containsString:@"通知"];
    if ((r75 & 1)) goto label_0x434eec;
    r76 = [((r54 == 0) ? @"" : r54) containsString:@"开播"];
    if (!(r76 & 1)) goto label_0x434efc;

label_0x434eec: ;
    goto label_0x434db8;

label_0x434efc: ;
    r77 = [((r54 == 0) ? @"" : r54) containsString:@"分享"];
    if ((r77 & 1)) goto label_0x434f24;
    r78 = [((r54 == 0) ? @"" : r54) containsString:@"转发"];
    if (!(r78 & 1)) goto label_0x434f34;

label_0x434f24: ;
    goto label_0x434f7c;

label_0x434f34: ;
    r79 = [((r54 == 0) ? @"" : r54) containsString:@"私信"];
    if ((r79 & 1)) goto label_0x434f70;
    r80 = [((r54 == 0) ? @"" : r54) containsString:@"聊天"];
    if ((r80 & 1)) goto label_0x434f70;
    r81 = [((r54 == 0) ? @"" : r54) containsString:@"消息"];
    if (!(r81 & 1)) goto label_0x434f84;

label_0x434f70: ;

label_0x434f7c: ;
    goto label_0x434d30;

label_0x434f84: ;
    r82 = [((r54 == 0) ? @"" : r54) containsString:@"复制"];
    if ((r82 & 1)) goto label_0x434fac;
    r83 = [((r54 == 0) ? @"" : r54) containsString:@"链接"];
    if (!(r83 & 1)) goto label_0x434fbc;

label_0x434fac: ;
    goto label_0x434f7c;

label_0x434fbc: ;
    r84 = [((r54 == 0) ? @"" : r54) containsString:@"抖音号"];
    goto label_0x434f7c;

label_0x434ffc: ;
    goto label_0x434938;

label_0x435004: ;
    r85 = hook_or_fn_0x42c810(collectEntriesFromMenuVC, @"viewModel");
    r86 = hook_or_fn_0x42c810(r85, @"user");
    r87 = hook_or_fn_0x42c810(r86, @"uniqueID");
    r88 = [NSString class];
    r89 = DY_SDK_CALL(objc_opt_isKindOfClass, r87, r88);
    if (!(r89 & 1)) goto label_0x435068;
    r90 = [(id)r87 length];
    if (r90) goto label_0x435088;

label_0x435068: ;
    r91 = hook_or_fn_0x42c810(r86, @"shortID");
    r92 = [NSString class];
    r93 = DY_SDK_CALL(objc_opt_isKindOfClass, r91, r92);
    if (!(r93 & 1)) goto label_0x4350a4;
    r94 = [(id)r91 length];
    if (r94) goto label_0x4350c4;
    r95 = [*0x88ff00 capturedDouyinID];
    r96 = [(id)r3 countByEnumeratingWithState:&local_0x70 objects:&local_0x138 count:16];
    if (!r96) goto label_0x435138;

label_0x4350ec: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4350fc;
    r97 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x4350fc: ;
    r98 = [v8[0] title];
    r99 = [(id)r98 containsString:@"复制"];
    if ((r99 & 1)) goto label_0x4351e8;
    if ((0 + 1) < r96) goto label_0x4350f0;
    r100 = [(id)r3 countByEnumeratingWithState:&local_0x70 objects:&local_0x138 count:16];
    if (r100) goto label_0x4350ec;
    r101 = [(id)r95 length];
    if (!r101) goto label_0x4351f0;
    r102 = [(id)r95 copy];
    *&local_0x68 = /* weak */ self;
    r103 = [DIInsMoreMenuEntry new];
    r104 = [(id)r103 setTitle:@"复制抖音号"];
    r105 = [(id)r103 setIconKind:@"link"];
    r106 = [(id)r103 setSortBucket:2];
    r107 = [(id)r103 setCustomAction:&local_0x38];
    r108 = [(id)r3 addObject:r103];
    goto label_0x4351ec;

label_0x4351e8: ;

label_0x4351f0: ;
    r109 = [(id)r3 sortUsingComparator:__global_block_0x4362ac];
    if ((*stack_chk_guard) != v8) goto label_0x435240;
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
    r2 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r3 = [(id)r2 impactOccurred];

label_0x4352a4: ;
    r4 = [executeEntry customAction];
    if (!r4) goto label_0x4352dc;
    r5 = [executeEntry customAction];
    (r5[0x10])(r5);
    return;

label_0x4352d4: ;
    goto label_0x43546c;

label_0x4352dc: ;
    r6 = [(id)v0 isSwitch];
    if (!r6) goto label_0x4353ac;
    r7 = [executeEntry nativeCell];
    if (!r7) goto label_0x435320;

label_0x4352fc: ;
    r8 = DY_SDK_CALL(NSSelectorFromString, @"toggleSwitched");
    if (!r7) goto label_0x4353a8;
    r9 = DY_SDK_CALL(objc_opt_respondsToSelector, r7, r8);
    if (!(r9 & 1)) goto label_0x4353a8;
    r10 = objc_msgSend(r7, r8, v2);
    goto label_0x4352d4;

label_0x435320: ;
    r11 = [executeEntry innerCV];
    if (!r11) goto label_0x4352fc;
    r12 = [executeEntry indexPath];
    if (!r12) goto label_0x435390;
    r13 = [executeEntry innerCV];
    r14 = [executeEntry indexPath];
    r15 = [(id)r13 cellForItemAtIndexPath:r14];
    goto label_0x4352fc;

label_0x435390: ;
    goto label_0x4352fc;
    if (w1 != 1) goto label_0x435478;
    r16 = DY_SDK_CALL(objc_begin_catch);
    r17 = DY_SDK_CALL(objc_end_catch, r16);

label_0x4353ac: ;
    r18 = [executeEntry containerCell];
    if (!r18) goto label_0x435464;
    r19 = [executeEntry indexPath];
    if (!r19) goto label_0x435464;
    r20 = [executeEntry containerCell];
    r21 = DY_SDK_CALL(objc_opt_respondsToSelector, r20, @selector(collectionView:didSelectItemAtIndexPath:));
    if (!(r21 & 1)) goto label_0x435464;
    r22 = [executeEntry containerCell];
    r23 = [executeEntry innerCV];
    r24 = [executeEntry indexPath];
    r25 = [(id)r22 collectionView:r23 didSelectItemAtIndexPath:r24];
    goto label_0x4352d4;
    if (@selector(collectionView:didSelectItemAtIndexPath:) != 1) goto label_0x435478;
    r26 = DY_SDK_CALL(objc_begin_catch, r22, @selector(collectionView:didSelectItemAtIndexPath:), r23, r24);
    r27 = DY_SDK_CALL(objc_end_catch, r26, @selector(collectionView:didSelectItemAtIndexPath:), r23, r24);

label_0x435464: ;
    r28 = [(id)r5 dismissNativeMenuVC];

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
    r1 = [self setHostMenuVC:menuVC];
    r2 = [self collectEntriesFromMenuVC:menuVC];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x4359a0;
    r4 = [self traitCollection];
    r5 = [(id)r4 userInterfaceStyle];
    r6 = hook_or_fn_0x45eec4(r4, v30, menuVC);
    r7 = [NSMutableString stringWithFormat:@"%d|%d|"];
    r8 = [(id)r2 countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xf8) count:16];
    if (!r8) goto label_0x4355a0;

label_0x435544: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x435554;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x435554: ;
    r10 = [v8[0] title];
    r11 = [v8[0] switchOn];
    r12 = [(id)r7 appendFormat:@"%@:%d,"];
    if ((0 + 1) < r8) goto label_0x435548;
    r13 = [(id)r2 countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xf8) count:16];
    if (r13) goto label_0x435544;
    r14 = [self entriesSignature];
    r15 = [(id)r7 isEqualToString:r14];
    if ((r15 & 1)) goto label_0x435984;
    r16 = [self setEntriesSignature:r7];
    r17 = hook_or_fn_0x45a5f0(r16, r7, (v29 - 0xf8));
    if ((r6 == 0)) goto label_0x435604;
    r18 = hook_or_fn_0x45f0b4((r5 == 2), 1, r7, (v29 - 0xf8));
    goto label_0x435618;
    r19 = hook_or_fn_0x4360f8((r5 == 2), 1, r7, (v29 - 0xf8));

label_0x435618: ;
    r20 = [self glassView];
    r21 = [(id)r20 setEffect:v0];
    if (((r6 == 0) & 1)) goto label_0x435654;
    goto label_0x435668;

label_0x435668: ;
    r22 = [(id)v0 glassView];
    r23 = [(id)r22 layer];
    r24 = [(id)r23 setBorderWidth:d0];
    if (!(v8 == 2)) goto label_0x4356c4;
    r25 = [UIColor colorWithWhite:v2 alpha:v3];
    goto label_0x4356dc;

label_0x4356c4: ;
    r26 = [(id)v0 colorWithWhite:v2 alpha:v3];

label_0x4356dc: ;
    r27 = [(id)v0 CGColor];
    r28 = [self glassView];
    r29 = [(id)r28 layer];
    r30 = [(id)r29 setBorderColor:r27];
    if (!((r5 == 2) & 1)) goto label_0x435798;
    r31 = [self glassTintView];
    r32 = [(id)r31 setHidden:r27];
    r33 = [UIColor colorWithRed:r27 green:v3 blue:v4 alpha:v5];
    goto label_0x4357e4;

label_0x435798: ;
    r34 = [self glassTintView];
    r35 = [(id)r34 setHidden:v2];
    r36 = [UIColor colorWithWhite:v2 alpha:v3];

label_0x4357e4: ;
    r37 = [self glassTintView];
    r38 = [(id)r37 setBackgroundColor:v0];
    r39 = [self rowButtons];
    r40 = [(id)r39 countByEnumeratingWithState:&local_0xb0 objects:&local_0x1b8 count:16];
    if (!r40) goto label_0x43586c;

label_0x435838: ;
    if ((*v8) == (*v8)) goto label_0x435848;
    r41 = DY_SDK_CALL(objc_enumerationMutation, r39);

label_0x435848: ;
    r42 = [v8[0] removeFromSuperview];
    if ((0 + 1) < r40) goto label_0x43583c;
    r43 = [(id)r39 countByEnumeratingWithState:&local_0xb0 objects:&local_0x1b8 count:16];
    if (r43) goto label_0x435838;
    r44 = [(id)r2 count];
    r45 = [NSMutableArray arrayWithCapacity:r44];
    *&local_0xa8 = /* weak */ self;
    r46 = [(id)r2 countByEnumeratingWithState:&local_0x60 objects:&local_0x138 count:16];
    if (!r46) goto label_0x43596c;

label_0x4358d4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4358e4;
    r47 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x4358e4: ;
    r48 = [[DIInsMoreMenuRowButton alloc] initWithEntry:v8[0] dark:(r5 == 2)];
    r49 = [(id)r48 setOnPick:&local_0x38];
    r50 = [self scrollView];
    r51 = [(id)r50 addSubview:r48];
    r52 = [(id)r45 addObject:r48];
    if ((0 + 1) < r46) goto label_0x4358d8;
    r53 = [(id)r2 countByEnumeratingWithState:&local_0x60 objects:&local_0x138 count:16];
    if (r53) goto label_0x4358d4;
    r54 = [self setRowButtons:r45];

label_0x435984: ;
    r55 = [self didAnimateIn];
    r56 = [self layoutMenuAnimated:v2];
    if ((*stack_chk_guard) != v8) goto label_0x4359bc;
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
    r1 = [self bounds];
    r2 = DY_SDK_CALL(CGRectGetWidth, r1, v30, layoutMenuAnimated);
    r3 = [self bounds];
    r4 = DY_SDK_CALL(CGRectGetHeight, r3, v30, layoutMenuAnimated);
    if (d8 > 100) goto label_0x435e54;
    r5 = [self bounds];
    r6 = [self dismissBg];
    r7 = [(id)r6 setFrame:CGRectMake(200, d1, d2, d3)];
    r8 = [self rowButtons];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0xc0 objects:&local_0x108 count:16];
    if (!r9) goto label_0x435b6c;

label_0x435ac4: ;

label_0x435ac8: ;
    if ((*v8) == (*0x4069000000000000)) goto label_0x435ad8;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);

label_0x435ad8: ;
    r11 = [v8[0] titleLabel];
    r12 = [(id)r11 sizeThatFits:v2];
    r13 = [v8[0] toggleSwitch];
    if ((0 + 1) < r9) goto label_0x435ac8;
    r14 = [(id)r8 countByEnumeratingWithState:&local_0xc0 objects:&local_0x108 count:16];
    if (r14) goto label_0x435ac4;
    goto label_0x435b74;

label_0x435b74: ;
    r15 = [self rowButtons];
    r16 = [(id)r15 count];
    r17 = [self window];
    r18 = [(id)r17 safeAreaInsets];
    r19 = [self shadowContainer];
    r20 = [(id)r19 setFrame:CGRectMake(((d8 + -60) - d9), 16, d2, d3)];
    r21 = [self shadowContainer];
    r22 = [(id)r21 bounds];
    r23 = [self glassView];
    r24 = [(id)r23 setFrame:CGRectMake(((d8 + -60) - d9), 16, d2, d3)];
    r25 = [self glassView];
    r26 = [(id)r25 bounds];
    r27 = [self glassTintView];
    r28 = [(id)r27 setFrame:CGRectMake(((d8 + -60) - d9), 16, d2, d3)];
    r29 = [self glassView];
    r30 = [(id)r29 bounds];
    r31 = [self scrollView];
    r32 = [(id)r31 setFrame:CGRectMake(((d8 + -60) - d9), 16, d2, d3)];
    r33 = [self scrollView];
    r34 = [(id)r33 setContentSize:v2];
    r35 = [self scrollView];
    r36 = [(id)r35 setScrollEnabled:(d12 > (d11 + 1))];

label_0x435d3c: ;
    r37 = [self rowButtons];
    r38 = [(id)r37 count];
    if (0 >= r38) goto label_0x435d9c;
    r39 = [self rowButtons];
    r40 = [(id)r39 objectAtIndexedSubscript:0];
    r41 = [(id)r40 setFrame:CGRectMake(0.0, d1, d2, d3)];
    goto label_0x435d3c;

label_0x435d9c: ;
    if (!(layoutMenuAnimated & 1)) goto label_0x435e54;
    r42 = [self setDidAnimateIn:1];
    r43 = [self shadowContainer];
    r44 = [(id)r43 setAlpha:0.0];
    r45 = DY_SDK_CALL(CGAffineTransformMakeScale, r43, 1);
    r46 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r45, 1);
    r47 = DY_SDK_CALL(CGAffineTransformConcat, &local_0x90, &local_0x60, 1);
    r48 = [self shadowContainer];
    r49 = [(id)r48 setTransform:&local_0x90];
    r50 = [UIView animateWithDuration:2 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    if ((*stack_chk_guard) != 0x5c0000) goto label_0x435e68;
    return;

label_0x435e68: ;

label_0x435b6c: ;
label_0x435e54: ;
    return;
}

// [0x435e6c..0x435ebc]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4;
    r1 = [super layoutSubviews];
    r2 = [self rowButtons];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x435eb4;
    r4 = [self layoutMenuAnimated:0];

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

// [0x436068..0x4360ac]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
