// ============================================================================
//  DKPlaybackRowType.mm
//  Subsystem : DK / Features
//  Hierarchy : DKPlaybackRowType : NSObject
//  Layout    : Binary Class @ 0x889ff8 | Instance Size: 80 bytes
//  Members   : 9 ivars, 9 properties, 19 methods, 30 helper/hook funcs
//  Pref Keys : DYInsDetailHideBottomComment, DYInsDetailHideTopSearch, DYInsDetailReturnMode, DYInsDetailSearchMode, DYInsHideChatVideoBottomBar, DYInsTipsGlass, DYInsTipsGlassClear
//  Class Refs: AWEAwemeDetailTableViewController, AWEBaseElementView, AWECommentContainerViewController, AWECommentInputBackgroundView, AWESearchEntranceView, NSHashTable, NSThread, arg1
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4f73cc..0x4f73d0] // GlobalBlock struct @ 0x7518d0
DYVal __global_block_invoke_0x4f73cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4f7318(arg0, arg1, arg2, arg3);
}

// [0x4f73d0..0x4f7428] // GlobalBlock struct @ 0x751890 | Keys: DYInsTipsGlass, DYInsTipsGlassClear
DYVal __global_block_invoke_0x4f73d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c4244(@"DYInsTipsGlass", @"DYInsTipsGlassClear", @"提示信息液态玻璃", __global_block_0x4f7428);
    r2 = hook_or_fn_0x4c30b8(r1, @"DYInsTipsGlassClear", @"提示信息液态玻璃", __global_block_0x4f7428);
    return r1;
}

// [0x4f7428..0x4f742c] // GlobalBlock struct @ 0x7518b0
DYVal __global_block_invoke_0x4f7428(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4f7318(arg0, arg1, arg2, arg3);
}

// [0x4f7504..0x4f754c] // Keys: DYInsDetailReturnMode, DYInsDetailSearchMode
DYVal hook_or_fn_0x4f7504(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = hook_or_fn_0x02c5e4(@"DYInsDetailReturnMode", arg1, arg2, arg3);
    if (r1) goto label_0x4f7530;
    r2 = hook_or_fn_0x02c5e4(@"DYInsDetailSearchMode", arg1, arg2, arg3);
    if (r2) goto label_0x4f7530;
    r3 = hook_or_fn_0x4f801c(r2, arg1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x4f753c;

label_0x4f7530: ;

label_0x4f7534: ;
    return v0;

label_0x4f753c: ;
    r4 = hook_or_fn_0x4f7f44();
    goto label_0x4f7534;
    return (DYVal)DYVal();
}

// [0x4f754c..0x4f7574]
DYVal hook_or_fn_0x4f754c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88bd58 != -1) goto label_0x4f7560;
    return arg0;

label_0x4f7560: ;
    return DYCallSDK(dispatch_once, 0x88bd58, __global_block_0x4f7a90);
}

// [0x4f7574..0x4f75d4] // Keys: DYInsDetailReturnMode
DYVal hook_or_fn_0x4f7574(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4c37e0(@"DYInsDetailReturnMode", @"返回按钮", arg0[0x20], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x4f7a74, arg0[0x20], arg3);
    r3 = hook_or_fn_0x4c30b8(r2, __global_block_0x4f7a74, arg0[0x20], arg3);
    return r1;
}

// [0x4f75d4..0x4f7630] // Keys: DYInsDetailSearchMode
DYVal hook_or_fn_0x4f75d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4c37e0(@"DYInsDetailSearchMode", @"搜索入口", arg0[0x20], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x4f7a58, arg0[0x20], arg3);
    r3 = hook_or_fn_0x4c30b8(r2, __global_block_0x4f7a58, arg0[0x20], arg3);
    return r1;
}

// [0x4f7630..0x4f7690] // Keys: DYInsDetailHideBottomComment
DYVal hook_or_fn_0x4f7630(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4c37e0(@"DYInsDetailHideBottomComment", @"主页底部评论", arg0[0x20], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x4f7690, arg0[0x20], arg3);
    r3 = hook_or_fn_0x4c30b8(r2, __global_block_0x4f7690, arg0[0x20], arg3);
    return r1;
}

// [0x4f7690..0x4f76ac] // GlobalBlock struct @ 0x751980
DYVal __global_block_invoke_0x4f7690(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4f7504(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4f76a4;
    r2 = hook_or_fn_0x4f754c(r1, arg1, arg2, arg3);

label_0x4f76a4: ;
    return hook_or_fn_0x4f76ac();
}

// [0x4f76ac..0x4f7758] // Refs: NSThread
DYVal hook_or_fn_0x4f76ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x4f7738;
    r2 = DYMsg(g_data_0x891ad8, @selector(allObjects));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x4f7724;

label_0x4f76f8: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x4f7708;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x4f7758((*DYVal(v8))[0]);
    if ((0 + 1) < r3) goto label_0x4f76fc;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x4f76f8;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4f7754;
    return r2;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4f7754;
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x4f7a54, &local_0x0, &local_0x48);

label_0x4f7754: ;

label_0x4f76fc: ;
label_0x4f7708: ;
label_0x4f7724: ;
label_0x4f7738: ;
    return (DYVal)DYVal();
}

// [0x4f7758..0x4f7984] // Keys: DYInsDetailSearchMode | Refs: NSHashTable
DYVal hook_or_fn_0x4f7758(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v8;
    r1 = hook_or_fn_0x4f7984(arg0, @"AWEBaseElementView", arg2, arg3);
    if (!r1) goto label_0x4f77a0;
    r2 = hook_or_fn_0x4f79bc(arg0, @"AWEBaseElementView", arg2, arg3);
    goto label_0x4f7870;

label_0x4f77a0: ;
    r3 = hook_or_fn_0x4f7984(arg0, @"AWESearchEntryHalfScreenElement");
    if (!r3) goto label_0x4f7804;
    r4 = DYMsg(arg0, @selector(nextResponder));
    if (!r4) goto label_0x4f77fc;
    r5 = hook_or_fn_0x4f7984(r4, @"AWECommentContainerViewController");
    if (r5) goto label_0x4f780c;
    r6 = DYMsg(r4, @selector(nextResponder));
    if (r6) goto label_0x4f77d4;

label_0x4f77fc: ;
    goto label_0x4f786c;

label_0x4f7804: ;
    goto label_0x4f7870;
    r7 = DYMsg(r6, @selector(parentViewController));
    if (!r7) goto label_0x4f7868;
    r8 = hook_or_fn_0x4f7984(r7, @"AWEAwemeDetailTableViewController");
    if ((r8 & 1)) goto label_0x4f785c;
    r9 = DYMsg(r7, @selector(parentViewController));
    if (!r9) goto label_0x4f7868;
    goto label_0x4f7830;
    r10 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf86);
    if (!v8) goto label_0x4f7974;
    if (!@"DYInsDetailSearchMode") goto label_0x4f78e0;
    if (g_data_0x891ad8) goto label_0x4f78cc;
    r11 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x891ad8 = r11;
    r12 = DYMsg(g_data_0x891ad8, @selector(addObject:), arg0);
    r13 = hook_or_fn_0x02c5e4(@"DYInsDetailSearchMode", 0x88bf86, arg0);
    if (!r13) goto label_0x4f78e8;
    goto label_0x4f78ec;

label_0x4f78e0: ;
    if (0) goto label_0x4f78ec;

label_0x4f78e8: ;
    if (!r10) goto label_0x4f7920;
    r14 = DYMsg(arg0, @selector(bounds));
    r15 = hook_or_fn_0x02d0ac(arg0);
    r16 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf86, ((0 == 0) ? DYVal(0 ) : DYVal(kCFBooleanTrue)), 1);

label_0x4f7920: ;
    r17 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf87);
    if (0 == 2) goto label_0x4f7950;
    if (!r17) goto label_0x4f7974;
    goto label_0x4f795c;
    r18 = DYMsg(arg0, @selector(isUserInteractionEnabled));
    if (!(r18 & 1)) goto label_0x4f7974;

label_0x4f795c: ;
    r19 = DYMsg(arg0, @selector(setUserInteractionEnabled:), (0 != 2));
    r20 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf87, kCFBooleanTrue, 1);
    return arg0;

label_0x4f77d4: ;
label_0x4f780c: ;
label_0x4f7830: ;
label_0x4f785c: ;
label_0x4f7868: ;
label_0x4f786c: ;
label_0x4f7870: ;
label_0x4f78cc: ;
label_0x4f78ec: ;
label_0x4f7950: ;
label_0x4f7974: ;
    return (DYVal)DYVal();
}

// [0x4f7984..0x4f79bc] // Refs: arg1
DYVal hook_or_fn_0x4f7984(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!DYCallSDK(NSClassFromString, arg1)) goto label_0x4f79a8;
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, arg1), arg2, arg3);
    goto label_0x4f79ac;

label_0x4f79a8: ;
    return arg0;

label_0x4f79ac: ;
    return (DYVal)DYVal();
}

// [0x4f79bc..0x4f7a54] // Keys: DYInsDetailSearchMode
DYVal hook_or_fn_0x4f79bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0, @selector(class));
    r2 = DYCallSDK(class_getInstanceVariable, r1, "_element", arg2, arg3);
    if (!r2) goto label_0x4f79fc;
    r3 = DYCallSDK(object_getIvar, arg0, r2, arg2, arg3);
    goto label_0x4f7a00;

label_0x4f79fc: ;

label_0x4f7a00: ;
    r4 = hook_or_fn_0x4f7984(0, @"AWEAwemeDetailNaviBarBaseReturnElement");
    if (!(r4 & 1)) goto label_0x4f7a20;
    goto label_0x4f7a40;

label_0x4f7a20: ;
    r5 = hook_or_fn_0x4f7984(0, @"AWEAwemeDetailNaviBarBaseSearchElement");
    return ((r5 != 0) ? DYVal(@"DYInsDetailSearchMode" ) : DYVal(0));

label_0x4f7a40: ;
    return (DYVal)DYVal();
}

// [0x4f7a54..0x4f7a58] // GlobalBlock struct @ 0x7519c0
DYVal __global_block_invoke_0x4f7a54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4f76ac(arg0, arg1, arg2, arg3);
}

// [0x4f7a58..0x4f7a74] // GlobalBlock struct @ 0x751960
DYVal __global_block_invoke_0x4f7a58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4f7504(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4f7a6c;
    r2 = hook_or_fn_0x4f754c(r1, arg1, arg2, arg3);

label_0x4f7a6c: ;
    return hook_or_fn_0x4f76ac();
}

// [0x4f7a74..0x4f7a90] // GlobalBlock struct @ 0x751910
DYVal __global_block_invoke_0x4f7a74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4f7504(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4f7a88;
    r2 = hook_or_fn_0x4f754c(r1, arg1, arg2, arg3);

label_0x4f7a88: ;
    return hook_or_fn_0x4f76ac();
}

// [0x4f7a90..0x4f7bbc] // GlobalBlock struct @ 0x7519a0 | Refs: AWEBaseElementView, AWECommentContainerViewController, AWECommentInputBackgroundView, AWESearchEntranceView
DYVal __global_block_invoke_0x4f7a90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEBaseElementView"), arg1, arg2, arg3);
    g_data_0x891ae0 = r1;
    DYins_GatedHookMethod("DKDetailNavigationClean", DYCallSDK(objc_getClass, "AWEBaseElementView"), @selector(layoutSubviews), &hook_or_fn_0x4f7bbc, 0x891ae8);
    DYins_GatedHookMethod("DKDetailNavigationClean", DYCallSDK(objc_getClass, "AWEBaseElementView"), @selector(didMoveToWindow), &hook_or_fn_0x4f7be8, 0x891af0);
    DYins_GatedHookMethod("DKDetailNavigationClean", DYCallSDK(objc_getClass, "AWEBaseElementView"), @selector(hitTest:withEvent:), &hook_or_fn_0x4f7c14, 0x891af8);
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWECommentContainerViewController"), DYCallSDK(objc_getClass, "AWEBaseElementView"), @selector(hitTest:withEvent:), &hook_or_fn_0x4f7c14);
    g_data_0x891b00 = r2;
    DYins_GatedHookMethod("DKDetailNavigationClean", DYCallSDK(objc_getClass, "AWECommentContainerViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x4f7c90, 0x891b08);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWESearchEntranceView"), DYCallSDK(objc_getClass, "AWECommentContainerViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x4f7c90);
    g_data_0x891b10 = r3;
    DYins_GatedHookMethod("DKDetailNavigationClean", DYCallSDK(objc_getClass, "AWESearchEntranceView"), @selector(layoutSubviews), &hook_or_fn_0x4f7d40, 0x891b18);
    DYins_GatedHookMethod("DKDetailNavigationClean", DYCallSDK(objc_getClass, "AWESearchEntranceView"), @selector(didMoveToWindow), &hook_or_fn_0x4f7d90, 0x891b20);
    DYins_GatedHookMethod("DKDetailNavigationClean", DYCallSDK(objc_getClass, "AWESearchEntranceView"), @selector(setHidden:), &hook_or_fn_0x4f7de0, 0x891b28);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWECommentInputBackgroundView"), DYCallSDK(objc_getClass, "AWESearchEntranceView"), @selector(setHidden:), &hook_or_fn_0x4f7de0);
    g_data_0x891b30 = r4;
    DYins_GatedHookMethod("DKDetailNavigationClean", DYCallSDK(objc_getClass, "AWECommentInputBackgroundView"), @selector(layoutSubviews), &hook_or_fn_0x4f7e24, 0x891b38);
    DYins_GatedHookMethod("DKDetailNavigationClean", DYCallSDK(objc_getClass, "AWECommentInputBackgroundView"), @selector(didMoveToWindow), &hook_or_fn_0x4f7e90, 0x891b40);
    return DYins_GatedHookMethod("DKDetailNavigationClean", DYCallSDK(objc_getClass, "AWECommentInputBackgroundView"), @selector(setHidden:), &hook_or_fn_0x4f7efc);
}

// [0x4f7bbc..0x4f7be8]
DYVal hook_or_fn_0x4f7bbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891ae8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4f7758(arg0, arg1, arg2, arg3);
}

// [0x4f7be8..0x4f7c14]
DYVal hook_or_fn_0x4f7be8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891af0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4f7758(arg0, arg1, arg2, arg3);
}

// [0x4f7c14..0x4f7c90]
DYVal hook_or_fn_0x4f7c14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4f79bc(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4f7c5c;
    r2 = hook_or_fn_0x02c5e4(r1, arg1, arg2, arg3);
    if (r2 != 2) goto label_0x4f7c5c;
    goto label_0x4f7c7c;

label_0x4f7c5c: ;
    r3 = (g_data_0x891af8)(arg0, 0, arg2);
    return r3;

label_0x4f7c7c: ;
    return (DYVal)DYVal();
}

// [0x4f7c90..0x4f7d40]
DYVal hook_or_fn_0x4f7c90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = (g_data_0x891b08)(arg0, arg1, v30, arg3);
    r2 = DYMsg(arg0, @selector(view));
    r3 = DYMsg(r2, @selector(subviews));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x4f7d28;

label_0x4f7cec: ;
    if ((*DYVal(v8)) == (*DYVal(g_data_0x891b08))) goto label_0x4f7cfc;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = hook_or_fn_0x4f7984((*DYVal(v8))[0], @"AWESearchEntryHalfScreenElement");
    if (!r6) goto label_0x4f7d14;
    r7 = hook_or_fn_0x4f7758((*DYVal(v8))[0], @"AWESearchEntryHalfScreenElement");
    if ((0 + 1) < r4) goto label_0x4f7cf0;
    r8 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x4f7cec;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4f7d3c;
    return r3;

label_0x4f7d3c: ;

label_0x4f7cf0: ;
label_0x4f7cfc: ;
label_0x4f7d14: ;
label_0x4f7d28: ;
    return (DYVal)DYVal();
}

// [0x4f7d40..0x4f7d90]
DYVal hook_or_fn_0x4f7d40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = (g_data_0x891b18)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4f801c(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4f7d88;
    r3 = hook_or_fn_0x4f7f80(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x4f7d88;
    r4 = DYMsg(arg0, @selector(setHidden:), 1);
    r5 = DYMsg(arg0, @selector(setAlpha:), 0.0);
    return DYMsg(arg0, @selector(setUserInteractionEnabled:), 0);

label_0x4f7d88: ;
    return v0;
}

// [0x4f7d90..0x4f7de0]
DYVal hook_or_fn_0x4f7d90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = (g_data_0x891b20)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4f801c(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4f7dd8;
    r3 = hook_or_fn_0x4f7f80(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x4f7dd8;
    r4 = DYMsg(arg0, @selector(setHidden:), 1);
    r5 = DYMsg(arg0, @selector(setAlpha:), 0.0);
    return DYMsg(arg0, @selector(setUserInteractionEnabled:), 0);

label_0x4f7dd8: ;
    return v0;
}

// [0x4f7de0..0x4f7e24]
DYVal hook_or_fn_0x4f7de0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if ((arg2 & 1)) goto label_0x4f7e10;
    r1 = hook_or_fn_0x4f801c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4f7e10;
    r2 = hook_or_fn_0x4f7f80(arg0, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x4f7e10;

label_0x4f7e10: ;
    return (g_data_0x891b28)(arg0, arg1, 1, g_data_0x891b28);
}

// [0x4f7e24..0x4f7e90]
DYVal hook_or_fn_0x4f7e24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = (g_data_0x891b38)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4f7f44(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4f7e88;
    r3 = hook_or_fn_0x4f7f80(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x4f7e88;
    r4 = DYMsg(arg0, @selector(setHidden:), (r2 == 2));
    r5 = DYMsg(arg0, @selector(setAlpha:), 0.015);
    return DYMsg(arg0, @selector(setUserInteractionEnabled:), (r2 != 2));

label_0x4f7e88: ;
    return v0;
}

// [0x4f7e90..0x4f7efc]
DYVal hook_or_fn_0x4f7e90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = (g_data_0x891b40)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4f7f44(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4f7ef4;
    r3 = hook_or_fn_0x4f7f80(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x4f7ef4;
    r4 = DYMsg(arg0, @selector(setHidden:), (r2 == 2));
    r5 = DYMsg(arg0, @selector(setAlpha:), 0.015);
    return DYMsg(arg0, @selector(setUserInteractionEnabled:), (r2 != 2));

label_0x4f7ef4: ;
    return v0;
}

// [0x4f7efc..0x4f7f44]
DYVal hook_or_fn_0x4f7efc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if ((arg2 & 1)) goto label_0x4f7f30;
    r1 = hook_or_fn_0x4f7f44(arg0, arg1, arg2, arg3);
    if (r1 != 2) goto label_0x4f7f30;
    r2 = hook_or_fn_0x4f7f80(arg0, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x4f7f30;

label_0x4f7f30: ;
    return (g_data_0x891b48)(arg0, arg1, 1, g_data_0x891b48);
}

// [0x4f7f44..0x4f7f80] // Keys: DYInsDetailHideBottomComment, DYInsHideChatVideoBottomBar
DYVal hook_or_fn_0x4f7f44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = hook_or_fn_0x02c590(@"DYInsDetailHideBottomComment", arg1, arg2, arg3);
    if ((r1 - 1) < 2) goto label_0x4f7f78;
    r2 = DKPrefBool(@"DYInsHideChatVideoBottomBar", arg1, arg2, arg3);

label_0x4f7f78: ;
    return v0;
}

// [0x4f7f80..0x4f801c] // Refs: AWEAwemeDetailTableViewController, AWECommentContainerViewController
DYVal hook_or_fn_0x4f7f80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0) goto label_0x4f7fe8;
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"AWECommentContainerViewController"), arg2, arg3);
    if ((r1 & 1)) goto label_0x4f7ff0;
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"AWEAwemeDetailTableViewController"), arg2, arg3);
    if ((r2 & 1)) goto label_0x4f7ff8;
    r3 = DYMsg(arg0, @selector(nextResponder));
    if (r3) goto label_0x4f7fb4;

label_0x4f7fe8: ;
    goto label_0x4f8000;

label_0x4f7ff0: ;
    goto label_0x4f7ffc;

label_0x4f7ff8: ;

label_0x4f7ffc: ;

label_0x4f8000: ;
    return arg0;

label_0x4f7fb4: ;
    return (DYVal)DYVal();
}

// [0x4f801c..0x4f8054] // Keys: DYInsDetailHideTopSearch, DYInsDetailSearchMode
DYVal hook_or_fn_0x4f801c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = DKPrefBool(@"DYInsDetailHideTopSearch", arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4f803c;
    goto label_0x4f804c;
    r2 = hook_or_fn_0x02c590(@"DYInsDetailSearchMode", arg1, arg2, arg3);

label_0x4f804c: ;
    return v0;

label_0x4f803c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKPlaybackRowType

@implementation DKPlaybackRowType

// [0x4f8054..0x4f8068]
- (id)element {
    return self->_element;
}

// [0x4f8068..0x4f806c]
- (void)setElement:(id)element {
    self->_element = element;
    return;
}

// [0x4f806c..0x4f8080]
- (id)data {
    return self->_data;
}

// [0x4f8080..0x4f8084]
- (void)setData:(id)data {
    self->_data = data;
    return;
}

// [0x4f8084..0x4f8088]
- (NSUInteger)kind {
    return self->_kind;
}

// [0x4f8088..0x4f808c]
- (void)setKind:(NSUInteger)kind {
    self->_kind = kind;
    return;
}

// [0x4f808c..0x4f8090]
- (id)identifier {
    return self->_identifier;
}

// [0x4f8090..0x4f8094]
- (void)setIdentifier:(id)identifier {
    self->_identifier = identifier;
    return;
}

// [0x4f8094..0x4f8098]
- (id)legacy {
    return self->_legacy;
}

// [0x4f8098..0x4f809c]
- (void)setLegacy:(id)legacy {
    self->_legacy = legacy;
    return;
}

// [0x4f809c..0x4f80a0]
- (id)key {
    return self->_key;
}

// [0x4f80a0..0x4f80a4]
- (void)setKey:(id)key {
    self->_key = key;
    return;
}

// [0x4f80a4..0x4f80a8]
- (id)rawTitle {
    return self->_rawTitle;
}

// [0x4f80a8..0x4f80ac]
- (void)setRawTitle:(id)rawTitle {
    self->_rawTitle = rawTitle;
    return;
}

// [0x4f80ac..0x4f80b0]
- (NSUInteger)group {
    return self->_group;
}

// [0x4f80b0..0x4f80b4]
- (void)setGroup:(NSUInteger)group {
    self->_group = group;
    return;
}

// [0x4f80b4..0x4f80b8]
- (BOOL)recorded {
    return self->_recorded;
}

// [0x4f80b8..0x4f80bc]
- (void)setRecorded:(BOOL)recorded {
    self->_recorded = recorded;
    return;
}


@end
