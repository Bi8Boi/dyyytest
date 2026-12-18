// ============================================================================
//  DKFeedCardBackdropView.mm
//  Subsystem : DK / Features
//  Hierarchy : DKFeedCardBackdropView : UIImageView
//  Layout    : Binary Class @ 0x880070 | Instance Size: 56 bytes
//  Members   : 4 ivars, 4 properties, 8 methods, 138 helper/hook funcs
//  Pref Keys : DYInsBlockSideBarSwipe, DYInsBottomBar, DYInsHideBottomBar., DYInsHideBottomBar.homepage_publish, DYInsHideTopChannel., DYInsSharePanelGlass, DYInsSharePanelGlassClear, DYInsSideBarRemoveBadge (+8 more)
//  Class Refs: AWEFeedTopBarContainer, AWEHPDiscoverFeedEntranceView, AWEHPTopBarCTAItemView, AWEHPTopTabItemBadgeContentView, AWEIMBottomShareTipsView, AWEIMBottomTipsContainerView, AWELeftSideBarBaseCollectionViewCell, AWELeftSideBarEntranceView (+28 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x013e60..0x013e9c]
DYVal hook_or_fn_0x013e60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88c4c0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x013e94;
    return hook_or_fn_0x013fb8(arg0, 26, 0, 0);

label_0x013e94: ;
    return v0;
}

// [0x013e9c..0x013eec]
DYVal hook_or_fn_0x013e9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = (g_data_0x88c4d0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x013ee4;
    r3 = hook_or_fn_0x013f3c(arg0, 26, 0, 0);
    r4 = hook_or_fn_0x013fb8(r3, 26, 0, 0);
    return r3;

label_0x013ee4: ;
    return v0;
}

// [0x013eec..0x013f3c]
DYVal hook_or_fn_0x013eec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = (g_data_0x88c4d8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x013f34;
    r3 = hook_or_fn_0x013f3c(arg0, 26, 0, 0);
    r4 = hook_or_fn_0x013fb8(r3, 26, 0, 0);
    return r3;

label_0x013f34: ;
    return v0;
}

// [0x013f3c..0x013fb8] // Refs: AWEIMBottomTipsContainerView
DYVal hook_or_fn_0x013f3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0) goto label_0x013fa8;

label_0x013f60: ;
    if (g_data_0x88b8d8) goto label_0x013f74;
    g_data_0x88b8d8 = DYCallSDK(objc_getClass, "AWEIMBottomTipsContainerView");
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(objc_getClass, "AWEIMBottomTipsContainerView"));
    if ((r1 & 1)) goto label_0x013fa4;
    r2 = DYMsg(arg0, @selector(superview));
    if (!r2) goto label_0x013fa8;
    goto label_0x013f60;
    return r2;

label_0x013f74: ;
label_0x013fa4: ;
label_0x013fa8: ;
    return (DYVal)DYVal();
}

// [0x013fb8..0x0144c0] // Refs: CATransaction, DKGlassFlexView, NSArray, UICornerConfiguration
DYVal hook_or_fn_0x013fb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72;
    DYVal local_0x0;
    DYVal stack_chk_guard, v0, v2, v30;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x0144a8;
    r1 = hook_or_fn_0x0144c0(arg0, v30, arg2, arg3);
    if ((r1 & 1)) goto label_0x013ff0;
    if (!g_data_0x88bda6) goto label_0x0144a8;

label_0x013ff0: ;
    if (!(v0 & 1)) goto label_0x014120;
    r2 = hook_or_fn_0x0144e8(arg0);
    if (!r2) goto label_0x0144a0;
    r3 = DYMsg(g_data_0x88c4a0, @selector(addObject:), arg0);
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bda7, r2, 1);
    r5 = DYMsg(arg0, @selector(window));
    r6 = DYMsg(r5, @selector(windowScene));
    if (!r6) goto label_0x0140b8;
    if (r6 == (*DYVal(0x88c4a8))) goto label_0x0140b8;
    (*DYVal(0x88c4a8)) = /* weak */ r6;
    r7 = DYMsg(objc_getClass("UITraitUserInterfaceStyle"), @selector(class));
    r8 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 1);
    r9 = DYMsg(r6, @selector(registerForTraitChanges:withHandler:), r8, __global_block_0x014d98);
    r10 = hook_or_fn_0x01466c(arg0, r6, r8, __global_block_0x014d98);
    r11 = hook_or_fn_0x014704(r10, r6, r8, __global_block_0x014d98);
    r12 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r13 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r14 = hook_or_fn_0x01472c(arg0, r6, 1, __global_block_0x014d98);
    r15 = hook_or_fn_0x01472c(r2, r6, 1, __global_block_0x014d98);
    r16 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bda9, 1, __global_block_0x014d98);
    if (!r16) goto label_0x0141d8;
    goto label_0x0141f8;
    r17 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bda7, 1, __global_block_0x014d98);
    if (!r17) goto label_0x014150;
    goto label_0x014164;

label_0x014150: ;
    r18 = hook_or_fn_0x0144e8(arg0);
    r19 = hook_or_fn_0x02cba4(r18);
    r20 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bda8);
    r21 = DYMsg(g_data_0x88c498, @selector(removeObject:), r20);
    r22 = DYMsg(r20, @selector(removeFromSuperview));
    r23 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bda8, 0, 1);
    r24 = hook_or_fn_0x0145e8(arg0, 0x88bda8, 0, 1);
    r25 = hook_or_fn_0x0145e8(r18, 0x88bda8, 0, 1);
    r26 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bda7, 0, 1);
    r27 = DYMsg(g_data_0x88c4a0, @selector(removeObject:), arg0);
    goto label_0x0144a4;

label_0x0141d8: ;
    r28 = DYCallSDK(objc_getAssociatedObject, 0x88bda7, 0x88bda9);
    if (!r28) goto label_0x0143e4;

label_0x0141f8: ;
    r29 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bda8);
    if (r29) goto label_0x0142ac;
    r30 = DYMsg(arg0, @selector(subviews));
    r31 = DYMsg(r30, @selector(firstObject));
    r32 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r33 = DYCallSDK(objc_opt_isKindOfClass, r31, r32);
    if (!(r33 & 1)) goto label_0x014260;
    goto label_0x0143e4;

label_0x014260: ;
    r34 = DYMsg(DYMsg(objc_getClass("DKGlassFlexView"), @selector(alloc)), @selector(initWithEffect:), 0);
    r35 = DYMsg(r34, @selector(setUserInteractionEnabled:), 0);
    r36 = DYMsg(r34, @selector(setAlpha:), 1);
    r37 = DYMsg(r34, @selector(setAutoresizingMask:), 18);
    r38 = DYMsg(r34, @selector(setFlexSourceView:), arg0);
    r39 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bda8, r34, 1);
    r40 = DYMsg(g_data_0x88c498, @selector(addObject:), r34);
    g_data_0x88bda6 = 1;
    r41 = DYMsg(arg0, @selector(layer));
    r42 = DYMsg(r41, @selector(cornerRadius));
    if (d8 > 0.0) goto label_0x0142e8;
    r43 = DYMsg(0x88bda7, @selector(layer));
    r44 = DYMsg(r43, @selector(cornerRadius));

label_0x0142e8: ;
    r45 = DYMsg(objc_getClass("UICornerRadius"), @selector(fixedRadius:), v2);
    r46 = DYMsg(objc_getClass("UICornerConfiguration"), @selector(configurationWithUniformRadius:), r45);
    r47 = DYMsg(r34, @selector(setCornerConfiguration:), r46);
    if (!r34) goto label_0x0143dc;
    r48 = DYMsg(r34, @selector(bounds));
    r49 = hook_or_fn_0x014814(r48, r46);
    r50 = DYMsg(r34, @selector(frame));
    r51 = DYMsg(arg0, @selector(bounds));
    r52 = DYCallSDK(CGRectEqualToRect, r51, r46);
    if ((r52 & 1)) goto label_0x014368;
    r53 = DYMsg(arg0, @selector(bounds));
    r54 = DYMsg(r34, @selector(setFrame:), CGRectMake(12, d1, d2, d3));

label_0x014368: ;
    r55 = DYMsg(arg0, @selector(subviews));
    r56 = DYMsg(r55, @selector(firstObject));
    if (r56 == r34) goto label_0x0143a0;
    r57 = DYMsg(arg0, @selector(insertSubview:atIndex:), r34, 0);

label_0x0143a0: ;
    if ((r49 & 1)) goto label_0x0143dc;
    r58 = DYMsg(r34, @selector(bounds));
    r59 = hook_or_fn_0x014814(r58);
    if (!r59) goto label_0x0143dc;
    r60 = DYMsg(r34, @selector(effect));
    if (!r60) goto label_0x0143dc;
    r61 = DYMsg(r34, @selector(setEffect:), 0);
    r62 = DYCallSDK(objc_setAssociatedObject, r34, 0x88bdab, 0, 1);
    r63 = hook_or_fn_0x02c8b0(0x88bda7, r20, r18, 1);
    r64 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    if (!r34) goto label_0x01449c;
    r65 = hook_or_fn_0x014858(r18, r20, r18, 1);
    r66 = DYMsg(r34, @selector(bounds));
    r67 = hook_or_fn_0x014814(r66, r20, r18, 1);
    if (!r67) goto label_0x014498;
    r68 = DYMsg(r34, @selector(effect));
    if (r68) goto label_0x014494;
    r69 = DYCallSDK(objc_getAssociatedObject, r34, 0x88bdab, r18, 1);
    r70 = DYMsg(r69, @selector(boolValue));
    if ((r70 & 1)) goto label_0x014498;
    r71 = DYCallSDK(objc_setAssociatedObject, r34, 0x88bdab, kCFBooleanTrue, 1);
    r72 = hook_or_fn_0x014a34(&local_0x0, 0x88bdab, kCFBooleanTrue, 1);

label_0x014494: ;

label_0x0144a0: ;

label_0x0144a4: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x0144bc;
    return arg0;

label_0x0144bc: ;

label_0x0140b8: ;
label_0x014120: ;
label_0x014164: ;
label_0x0142ac: ;
label_0x0143dc: ;
label_0x0143e4: ;
label_0x014498: ;
label_0x01449c: ;
label_0x0144a8: ;
    return (DYVal)DYVal();
}

// [0x0144c0..0x0144e8] // Keys: DYInsSharePanelGlass
DYVal hook_or_fn_0x0144c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x02b0e4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x0144e0;
    return DKPrefBool(@"DYInsSharePanelGlass", arg1, arg2, arg3);

label_0x0144e0: ;
    return v0;
}

// [0x0144e8..0x0145e8] // Refs: AWEIMBottomShareTipsView
DYVal hook_or_fn_0x0144e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (g_data_0x88b8d0) goto label_0x014518;
    g_data_0x88b8d0 = DYCallSDK(objc_getClass, "AWEIMBottomShareTipsView");
    if (!DYCallSDK(objc_getClass, "AWEIMBottomShareTipsView")) goto label_0x0145bc;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(contentView), arg2, arg3);
    if (!(r1 & 1)) goto label_0x01456c;
    r2 = DYMsg(arg0, @selector(contentView));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r2, DYCallSDK(objc_getClass, "AWEIMBottomShareTipsView"), arg2, arg3);
    if (!(r3 & 1)) goto label_0x01456c;
    r4 = DYMsg(arg0, @selector(contentView));
    goto label_0x0145cc;
    r5 = DYMsg(arg0, @selector(subviews));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r6) goto label_0x0145b8;

label_0x014588: ;
    if ((*DYVal(v8)) == @selector(cardActionDisabled)) goto label_0x014598;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], DYCallSDK(objc_getClass, "AWEIMBottomShareTipsView"));
    if ((r8 & 1)) goto label_0x0145c4;
    if ((0 + 1) < r6) goto label_0x01458c;
    r9 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x014588;

label_0x0145bc: ;
    goto label_0x0145cc;
    if (stack_chk_guard != v8) goto label_0x0145e4;
    return 0;

label_0x0145e4: ;

label_0x014518: ;
label_0x01456c: ;
label_0x01458c: ;
label_0x014598: ;
label_0x0145b8: ;
label_0x0145c4: ;
label_0x0145cc: ;
    return (DYVal)DYVal();
}

// [0x0145e8..0x01466c]
DYVal hook_or_fn_0x0145e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bda9, arg2, arg3);
    if (!r1) goto label_0x01465c;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bdaa, arg2, arg3);
    r3 = DYMsg(arg0, @selector(setBackgroundColor:), r1);
    if (!r2) goto label_0x01464c;
    r4 = DYMsg(r2, @selector(boolValue));
    r5 = DYMsg(arg0, @selector(setOpaque:), r4);
    r6 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bda9, 0, 1);
    r7 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdaa, 0, 1);
    return arg0;

label_0x01464c: ;
label_0x01465c: ;
    return (DYVal)DYVal();
}

// [0x01466c..0x014704]
DYVal hook_or_fn_0x01466c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg0, @selector(window));
    r2 = DYMsg(r1, @selector(windowScene));
    r3 = DYMsg(r2, @selector(traitCollection));
    r4 = DYMsg(r3, @selector(userInterfaceStyle));
    if (((r4 == 0) ? DYVal(g_data_0x88c4e0 ) : DYVal(r4))) goto label_0x0146ec;
    r5 = DYMsg(arg0, @selector(traitCollection));
    r6 = DYMsg(r5, @selector(userInterfaceStyle));

label_0x0146ec: ;
    return ((r6 > 1) ? r6 : (0 + 1));
}

// [0x014704..0x01472c] // Keys: DYInsSharePanelGlassClear
DYVal hook_or_fn_0x014704(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x02b0e4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x014724;
    return DKPrefBool(@"DYInsSharePanelGlassClear", arg1, arg2, arg3);

label_0x014724: ;
    return v0;
}

// [0x01472c..0x014814] // Refs: NSNumber, UIColor
DYVal hook_or_fn_0x01472c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    double d8 = 0.0;
    r1 = DYMsg(arg0, @selector(backgroundColor));
    if (!r1) goto label_0x014808;
    r2 = DYMsg(r1, @selector(CGColor));
    r3 = DYCallSDK(CGColorGetAlpha, r2, arg1, arg2, arg3);
    if (d8 < 0.99) goto label_0x014808;
    r4 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bda9, arg2, arg3);
    if (r4) goto label_0x0147dc;
    r5 = DYMsg(arg0, @selector(backgroundColor));
    r6 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bda9, r5, 1);
    r7 = DYMsg(arg0, @selector(isOpaque));
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r7);
    r9 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdaa, r8, 1);

label_0x0147dc: ;
    r10 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r11 = DYMsg(arg0, @selector(setBackgroundColor:), r10);
    r12 = DYMsg(arg0, @selector(setOpaque:), 0);
    g_data_0x88bda6 = 1;

label_0x014808: ;
    return arg0;
}

// [0x014814..0x014858]
DYVal hook_or_fn_0x014814(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    double d0 = 0.0;
    r1 = DYCallSDK(CGRectGetWidth, arg0, arg1, arg2, arg3);
    if (d0 >= 8) goto label_0x014840;
    goto label_0x014850;
    r2 = DYCallSDK(CGRectGetHeight, 0, arg1, arg2, arg3);

label_0x014850: ;
    return v0;

label_0x014840: ;
    return (DYVal)DYVal();
}

// [0x014858..0x0149c4]
DYVal hook_or_fn_0x014858(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x30, local_0x70, local_0xb8;
    DYVal stack_chk_guard, v29, v30, v8;
    if (!arg0) goto label_0x0149ac;
    g_data_0x88c4e0 = arg0;
    r1 = hook_or_fn_0x0144c0(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x0149ac;
    r2 = hook_or_fn_0x014704(r1, v30, arg2, arg3);
    r3 = DYMsg(g_data_0x88c4a0, @selector(allObjects));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xd8), 16);
    if (!r4) goto label_0x014914;

label_0x0148c8: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x0148d8;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x0148d8: ;
    r6 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bda7);
    r7 = hook_or_fn_0x02c8b0(r6, r2, arg0);
    if ((0 + 1) < r4) goto label_0x0148cc;
    r8 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xd8), 16);
    if (r8) goto label_0x0148c8;
    r9 = DYMsg(g_data_0x88c498, @selector(allObjects));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb8, 16);
    if (!r10) goto label_0x01497c;

label_0x014944: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x014954;
    r11 = DYCallSDK(objc_enumerationMutation, r9);

label_0x014954: ;
    r12 = hook_or_fn_0x014b78(v8[0], r2, arg0);
    if ((r12 & 1)) goto label_0x014984;
    if ((0 + 1) < r10) goto label_0x014948;
    r13 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb8, 16);
    if (r13) goto label_0x014944;
    goto label_0x0149ac;
    r14 = hook_or_fn_0x014a34(&local_0x0, r2, &local_0x30, &local_0xb8);
    if (stack_chk_guard != &hook_or_fn_0x014cec) goto label_0x0149c0;
    return r14;

label_0x0149c0: ;

label_0x0148cc: ;
label_0x014914: ;
label_0x014948: ;
label_0x01497c: ;
label_0x014984: ;
label_0x0149ac: ;
    return (DYVal)DYVal();
}

// [0x0149c4..0x014a34]
DYVal hook_or_fn_0x0149c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg0[0x20], @selector(superview));
    if (!r1) goto label_0x014a20;
    r2 = hook_or_fn_0x0144c0(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x014a20;
    if (g_data_0x88c4e0) goto label_0x014a10;
    r3 = hook_or_fn_0x01466c(arg0[0x20], arg1, arg2, arg3);

label_0x014a10: ;
    r4 = hook_or_fn_0x014704();
    r5 = DYMsg(arg0[0x20], @selector(setOverrideUserInterfaceStyle:), ((r4 != 0) ? DYVal(0 ) : DYVal(r3)));
    r6 = hook_or_fn_0x014a80(arg0[0x20], r4, r3);

label_0x014a20: ;
    return DYCallSDK(objc_setAssociatedObject, arg0[0x20], 0x88bdab, 0, 1);
}

// [0x014a34..0x014a80] // Refs: UIView
DYVal hook_or_fn_0x014a34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0, v5, v6;
    r1 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x014a64;
    r2 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), arg0);
    goto label_0x014a74;

label_0x014a64: ;
    r3 = DYMsg(v0, @selector(animateWithDuration:delay:options:animations:completion:), 6, arg0, 0, v5, v6);

label_0x014a74: ;
    return arg0;
}

// [0x014a80..0x014b50] // Refs: NSNumber, UIGlassEffect
DYVal hook_or_fn_0x014a80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(objc_getClass("UIGlassEffect"), @selector(effectWithStyle:), arg1);
    r2 = hook_or_fn_0x014b50(arg1, arg2, arg1, arg3);
    r3 = DYMsg(r1, @selector(setTintColor:), r2);
    r4 = DYMsg(r1, @selector(setInteractive:), 1);
    r5 = DYMsg(arg0, @selector(setEffect:), r1);
    r6 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), arg1);
    r7 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdac, r6, 1);
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), arg2);
    r9 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdad, r8, 1);
    return r8;
}

// [0x014b50..0x014b78]
DYVal hook_or_fn_0x014b50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0) goto label_0x014b74;
    r1 = hook_or_fn_0x02c874(arg1, arg1, arg2, arg3);
    return r1;
    return 0;

label_0x014b74: ;
    return (DYVal)DYVal();
}

// [0x014b78..0x014cec] // Refs: UIGlassEffect
DYVal hook_or_fn_0x014b78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v30;
    r1 = DYMsg(arg0, @selector(overrideUserInterfaceStyle));
    if (r1 != ((arg1 != 0) ? DYVal(0 ) : DYVal(arg2))) goto label_0x014c94;
    r2 = DYMsg(arg0, @selector(effect));
    r3 = DYMsg(objc_getClass("UIGlassEffect"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, arg2, v30);
    if (!(r4 & 1)) goto label_0x014c9c;
    r5 = DYMsg(arg0, @selector(effect));
    if (!r5) goto label_0x014ca0;
    r6 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bdac, arg2, v30);
    r7 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bdad, arg2, v30);
    if (!r6) goto label_0x014cbc;
    r8 = DYMsg(r6, @selector(boolValue));
    if (arg1 != r8) goto label_0x014cc0;
    if (!r7) goto label_0x014cc0;
    r9 = DYMsg(r7, @selector(integerValue));
    if (r9 != arg2) goto label_0x014cc0;
    r10 = DYMsg(r5, @selector(isInteractive));
    if (!r10) goto label_0x014cc0;
    r11 = hook_or_fn_0x014b50(arg1, arg2, arg2, v30);
    r12 = DYMsg(r5, @selector(tintColor));
    if (r12 == r11) goto label_0x014cdc;
    r13 = DYMsg(r5, @selector(tintColor));
    r14 = DYMsg(r13, @selector(isEqual:), r11);
    goto label_0x014ce0;

label_0x014c94: ;
    goto label_0x014ccc;

label_0x014ca0: ;
    r15 = DYMsg(arg0, @selector(effect));
    goto label_0x014cc8;

label_0x014cbc: ;
    return 1;

label_0x014cdc: ;
    goto label_0x014cc0;

label_0x014c9c: ;
label_0x014cc0: ;
label_0x014cc8: ;
label_0x014ccc: ;
label_0x014ce0: ;
    return (DYVal)DYVal();
}

// [0x014cec..0x014d98]
DYVal hook_or_fn_0x014cec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(g_data_0x88c498, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x014d80;

label_0x014d28: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x014d38;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(setOverrideUserInterfaceStyle:), ((arg0[0x28] != 0) ? DYVal(0 ) : DYVal(arg0[0x20])));
    r5 = DYMsg((*DYVal(v8))[0], @selector(effect));
    if (!r5) goto label_0x014d6c;
    r6 = hook_or_fn_0x014b78((*DYVal(v8))[0], arg0[0x28], arg0[0x20]);
    if (!r6) goto label_0x014d6c;
    r7 = hook_or_fn_0x014a80((*DYVal(v8))[0], arg0[0x28], arg0[0x20]);
    if ((0 + 1) < r2) goto label_0x014d2c;
    r8 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x014d28;
    if (stack_chk_guard != arg0[0x28]) goto label_0x014d94;
    return r1;

label_0x014d94: ;

label_0x014d2c: ;
label_0x014d38: ;
label_0x014d6c: ;
label_0x014d80: ;
    return (DYVal)DYVal();
}

// [0x014d98..0x014dc8] // GlobalBlock struct @ 0x739668
DYVal __global_block_invoke_0x014d98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg1, @selector(traitCollection));
    r2 = DYMsg(r1, @selector(userInterfaceStyle));
    r3 = hook_or_fn_0x014858(r2, arg1, arg2, arg3);
    return r1;
}

// [0x014e1c..0x014e48]
DYVal hook_or_fn_0x014e1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88c4f8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x014e48(arg0, arg1, arg2, arg3);
}

// [0x014e48..0x014ec8]
DYVal hook_or_fn_0x014e48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x014ebc;
    (*DYVal(0x88c4e8)) = /* weak */ arg0;
    r1 = hook_or_fn_0x014ec8(arg0, arg0, arg2, arg3);

label_0x014e8c: ;
    if (0 == 32) goto label_0x014ebc;
    r2 = hook_or_fn_0x014eec(arg0, DYVal(0x7396a8)[0]);
    r3 = DYMsg(r2, @selector(bounds));
    r4 = hook_or_fn_0x02d0ac(r2, DYVal(0x7396a8)[0]);
    goto label_0x014e8c;

label_0x014ebc: ;
    return arg0;
}

// [0x014ec8..0x014eec]
DYVal hook_or_fn_0x014ec8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x45b3a4(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x014ee4;
    return 1;

label_0x014ee4: ;
    return hook_or_fn_0x020708();
}

// [0x014eec..0x014f74] // Refs: UIView
DYVal hook_or_fn_0x014eec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYCallSDK(object_getClass, arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(class_getInstanceVariable, r1, arg1, arg2, arg3);
    if (!r2) goto label_0x014f64;
    r3 = DYCallSDK(ivar_getTypeEncoding, r2, arg1, arg2, arg3);
    if (!r3) goto label_0x014f60;
    if ((*DYVal(r3)) != 64) goto label_0x014f60;
    r4 = DYCallSDK(object_getIvar, arg0, r2, arg2, arg3);
    r5 = DYMsg(objc_getClass("UIView"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, arg2, arg3);
    goto label_0x014f64;

label_0x014f60: ;
    return 0;

label_0x014f64: ;
    return (DYVal)DYVal();
}

// [0x014f74..0x014fa4]
DYVal hook_or_fn_0x014f74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    if (!(g_data_0x88bdae & 1)) goto label_0x014f84;
    return arg0;

label_0x014f84: ;
    *(v8 + 0xdae) = 1;
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x014fa4);
}

// [0x014fa4..0x014fd8] // GlobalBlock struct @ 0x739688
DYVal __global_block_invoke_0x014fa4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    g_data_0x88bdae = 0;
    r1 = hook_or_fn_0x014e48((*DYVal(0x88c4e8)), arg1, arg2, arg3);
    return (*DYVal(0x88c4e8));
}

// [0x0150e0..0x015108]
DYVal hook_or_fn_0x0150e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88c518)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x0157b0(arg0, arg1, arg2, arg3);
}

// [0x015108..0x015130]
DYVal hook_or_fn_0x015108(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88c520)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x0157b0(arg0, arg1, arg2, arg3);
}

// [0x015130..0x015158]
DYVal hook_or_fn_0x015130(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88c530)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x0157b0(arg0, arg1, arg2, arg3);
}

// [0x015158..0x015180]
DYVal hook_or_fn_0x015158(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88c538)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x0157b0(arg0, arg1, arg2, arg3);
}

// [0x015180..0x0151c0]
DYVal hook_or_fn_0x015180(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    return (g_data_0x88c548)(arg0, arg1, arg2, arg3);
    r1 = hook_or_fn_0x015650(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x0156a4(arg0, arg2, arg2, arg3);
    return arg2;
}

// [0x0151c0..0x01524c]
DYVal hook_or_fn_0x0151c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x015650(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x01578c(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x015200;
    r3 = DYMsg(arg0, @selector(isInUserHomePage));
    if (!r3) goto label_0x015200;
    r4 = DYMsg(arg0, @selector(isInLandingPage));
    if (!r4) goto label_0x015224;

label_0x015200: ;
    r5 = (g_data_0x88c550)(arg0, arg1, arg2);
    return arg2;
    r6 = DYMsg(arg0, @selector(setIsInUserHomePage:), 0);
    r7 = (g_data_0x88c550)(arg0, arg1, arg2);
    r8 = DYMsg(arg0, @selector(setIsInUserHomePage:), 1);
    goto label_0x015214;

label_0x015214: ;
label_0x015224: ;
    return (DYVal)DYVal();
}

// [0x01524c..0x015278]
DYVal hook_or_fn_0x01524c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88c558)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x015278(arg0, arg1, arg2, arg3);
}

// [0x015278..0x015650] // Refs: AWETabContainerSectionCell, NSNumber
DYVal hook_or_fn_0x015278(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49;
    DYVal local_0x160, local_0x20, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v2, v29, v30, v8, w8;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x015634;
    r1 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r1) goto label_0x015634;
    if ((g_data_0x88bdb1 & 1)) goto label_0x015634;
    r2 = hook_or_fn_0x015650(arg0, v30, arg2, arg3);
    r3 = DYMsg(arg0, @selector(isInUserHomePage));
    if (!r3) goto label_0x015634;
    r4 = DYMsg(arg0, @selector(isInLandingPage));
    if ((r4 & 1)) goto label_0x015634;
    r5 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(awe_baseCollectionView), arg2, arg3);
    if (!(r5 & 1)) goto label_0x015634;
    r6 = DYMsg(arg0, @selector(awe_baseCollectionView));
    if (!r6) goto label_0x015634;
    r7 = hook_or_fn_0x0156a4(arg0, r6, arg2, arg3);
    r8 = hook_or_fn_0x01578c(r7, r6, arg2, arg3);
    r9 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bdb2, arg2, arg3);
    r10 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(tabContainerSectionController), arg2, arg3);
    if (!(r10 & 1)) goto label_0x015344;
    r11 = DYMsg(arg0, @selector(tabContainerSectionController));
    goto label_0x015348;

label_0x015344: ;

label_0x015348: ;
    r12 = DYMsg(arg0, @selector(heightForSectionController:), v2);
    r13 = DYMsg(r6, @selector(visibleCells));
    r14 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xf0), 16);
    if (!r14) goto label_0x015418;

label_0x0153a0: ;

label_0x0153a4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0153b4;
    r15 = DYCallSDK(objc_enumerationMutation, r13);

label_0x0153b4: ;
    if (!DYCallSDK(NSClassFromString, @"AWETabContainerSectionCell")) goto label_0x0153cc;
    r16 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"AWETabContainerSectionCell"));
    if (!(r16 & 1)) goto label_0x0153e8;

label_0x0153cc: ;
    if (d8 <= 0.0) goto label_0x0153e8;
    r17 = DYMsg(v8[0], @selector(bounds));
    r18 = DYCallSDK(CGRectGetHeight, r17);
    if (d0 > d9) goto label_0x015408;
    if ((0 + 1) < r14) goto label_0x0153a4;
    r19 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xf0), 16);
    if (r19) goto label_0x0153a0;
    goto label_0x01540c;

label_0x015408: ;

label_0x01540c: ;
    goto label_0x01541c;

label_0x015418: ;
    if (!r9) goto label_0x015438;
    r20 = DYMsg(r9, @selector(boolValue));
    if (w8 != 1) goto label_0x015628;

label_0x015438: ;
    r21 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r8);
    r22 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdb2, r21, 1);
    g_data_0x88bdb1 = 1;
    r23 = DYMsg(r6, @selector(collectionViewLayout));
    r24 = DYMsg(r23, @selector(invalidateLayout));
    r25 = DYMsg(r6, @selector(layoutIfNeeded));
    r26 = DYMsg(r6, @selector(visibleCells));
    r27 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x160, 16);
    if (!r27) goto label_0x0154f0;

label_0x0154b8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0154c8;
    r28 = DYCallSDK(objc_enumerationMutation, r26);

label_0x0154c8: ;
    r29 = DYMsg(v8[0], @selector(setNeedsLayout));
    r30 = DYMsg(v8[0], @selector(layoutIfNeeded));
    if ((0 + 1) < r27) goto label_0x0154bc;
    r31 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x160, 16);
    if (r31) goto label_0x0154b8;
    r32 = DYCallSDK(objc_opt_respondsToSelector, v2, @selector(tabContentViewController), &local_0x60, &local_0x160);
    if (!(r32 & 1)) goto label_0x01561c;
    r33 = DYMsg(v2, @selector(tabContentViewController));
    if (!r33) goto label_0x015620;
    r34 = DYMsg(r33, @selector(isViewLoaded));
    if (!r34) goto label_0x015620;
    r35 = DYMsg(r33, @selector(view));
    r36 = DYMsg(r35, @selector(setNeedsLayout));
    r37 = DYMsg(r33, @selector(view));
    r38 = DYMsg(r37, @selector(layoutIfNeeded));
    r39 = DYCallSDK(objc_opt_respondsToSelector, r33, @selector(awe_baseCollectionView), &local_0x60, &local_0x160);
    if (!(r39 & 1)) goto label_0x015620;
    r40 = DYMsg(r33, @selector(awe_baseCollectionView));
    if (!r40) goto label_0x015620;
    r41 = DYMsg(r40, @selector(collectionViewLayout));
    r42 = DYMsg(r41, @selector(invalidateLayout));
    r43 = DYMsg(r40, @selector(layoutIfNeeded));
    r44 = DYMsg(r40, @selector(visibleCells));
    r45 = DYMsg(r44, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xe0, 16);
    if (!r45) goto label_0x01560c;

label_0x0155cc: ;
    if ((*DYVal(v8)) == @selector(showingFollowedFeedback)) goto label_0x0155dc;
    r46 = DYCallSDK(objc_enumerationMutation, r44);

label_0x0155dc: ;
    r47 = DYMsg(v8[0], @selector(setNeedsLayout));
    r48 = DYMsg(v8[0], @selector(layoutIfNeeded));
    if ((0 + 1) < r45) goto label_0x0155d0;
    r49 = DYMsg(r44, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xe0, 16);
    if (r49) goto label_0x0155cc;
    goto label_0x015620;

label_0x01561c: ;

label_0x015620: ;
    g_data_0x88bdb1 = 0;
    if (stack_chk_guard != v8) goto label_0x01564c;
    return arg0;

label_0x01564c: ;

label_0x0153e8: ;
label_0x01541c: ;
label_0x0154bc: ;
label_0x0154f0: ;
label_0x0155d0: ;
label_0x01560c: ;
label_0x015628: ;
label_0x015634: ;
    return (DYVal)DYVal();
}

// [0x015650..0x0156a4] // Refs: NSHashTable
DYVal hook_or_fn_0x015650(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0) goto label_0x015698;
    if (g_data_0x88c508) goto label_0x015694;
    r1 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88c508 = r1;
    r2 = DYMsg(g_data_0x88c508, @selector(addObject:), arg0);

label_0x015698: ;
    return arg0;

label_0x015694: ;
    return (DYVal)DYVal();
}

// [0x0156a4..0x01578c] // Refs: NSNumber
DYVal hook_or_fn_0x0156a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v2, v30;
    double d0 = 0.0, d11 = 0.0;
    if (!arg0) goto label_0x01577c;
    if (!arg1) goto label_0x01577c;
    r1 = DYMsg(arg0, @selector(isInUserHomePage));
    if (!r1) goto label_0x01577c;
    r2 = DYMsg(arg0, @selector(isInLandingPage));
    if ((r2 & 1)) goto label_0x01577c;
    r3 = DYMsg(arg1, @selector(contentInset));
    r4 = DYCallSDK(objc_getAssociatedObject, arg1, 0x88b8e0, v30, arg3);
    if (r4) goto label_0x01573c;
    if (d11 <= 0.5) goto label_0x01573c;
    r5 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), 0.5);
    r6 = DYCallSDK(objc_setAssociatedObject, arg1, 0x88b8e0, r5, 1);

label_0x01573c: ;
    if (!r5) goto label_0x015778;
    r7 = hook_or_fn_0x01578c();
    if ((r7 & 1)) goto label_0x015754;
    r8 = DYMsg(r5, @selector(doubleValue));

label_0x015754: ;
    if (d0 <= 0.01) goto label_0x015778;
    r9 = DYMsg(arg1, @selector(setContentInset:), v2);
    return arg0;

label_0x015778: ;
label_0x01577c: ;
    return (DYVal)DYVal();
}

// [0x01578c..0x0157b0]
DYVal hook_or_fn_0x01578c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x45b3a4(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x0157a8;
    return 1;

label_0x0157a8: ;
    return hook_or_fn_0x020708();
}

// [0x0157b0..0x01593c] // Refs: NSHashTable, NSNumber
DYVal hook_or_fn_0x0157b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v2;
    double d0 = 0.0;
    if (!arg0) goto label_0x015930;
    r1 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r1) goto label_0x015930;
    if (g_data_0x88c500) goto label_0x015808;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88c500 = r2;
    r3 = DYMsg(g_data_0x88c500, @selector(addObject:), arg0);
    r4 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(mallMainVC), arg0, arg3);
    if (!(r4 & 1)) goto label_0x0158d4;
    r5 = DYMsg(arg0, @selector(mallMainVC));
    if (!r5) goto label_0x01592c;
    r6 = DYMsg(r5, @selector(isViewLoaded));
    if (!r6) goto label_0x01592c;
    r7 = DYMsg(arg0, @selector(view));
    r8 = DYMsg(r5, @selector(view));
    r9 = hook_or_fn_0x01593c(r7, r8, arg0, arg3);
    if (!r9) goto label_0x015928;
    r10 = DYCallSDK(objc_getAssociatedObject, r9, 0x88bdb0, arg0, arg3);
    if (!r10) goto label_0x0158dc;

label_0x01589c: ;
    r11 = hook_or_fn_0x01578c();
    if ((r11 & 1)) goto label_0x0158b0;
    r12 = DYMsg(r10, @selector(doubleValue));
    r13 = DYMsg(r9, @selector(constant));
    if (d0 <= 0.01) goto label_0x015924;
    r14 = DYMsg(r9, @selector(setConstant:), v2);
    goto label_0x015924;

label_0x0158d4: ;
    goto label_0x01592c;
    r15 = DYMsg(r9, @selector(constant));
    if (d0 <= 0.5) goto label_0x015920;
    r16 = DYMsg(r9, @selector(constant));
    r17 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r18 = DYCallSDK(objc_setAssociatedObject, r9, 0x88bdb0, r17, 1);
    if (r17) goto label_0x01589c;
    goto label_0x015924;

label_0x015920: ;

label_0x015930: ;
    return arg0;

label_0x015808: ;
label_0x0158b0: ;
label_0x0158dc: ;
label_0x015924: ;
label_0x015928: ;
label_0x01592c: ;
    return (DYVal)DYVal();
}

// [0x01593c..0x015a80]
DYVal hook_or_fn_0x01593c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x015a60;
    if (!arg1) goto label_0x015a60;
    r1 = DYMsg(arg0, @selector(constraints));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r2) goto label_0x015a50;

label_0x015984: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x015994;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(firstItem));
    if (r4 == arg1) goto label_0x0159b4;
    goto label_0x0159d0;

label_0x0159b4: ;
    r5 = DYMsg((*DYVal(v8))[0], @selector(secondItem));
    r6 = DYMsg((*DYVal(v8))[0], @selector(firstItem));
    if (r6 == arg0) goto label_0x0159f4;
    goto label_0x015a10;

label_0x0159f4: ;
    r7 = DYMsg((*DYVal(v8))[0], @selector(secondItem));
    if (!(v8 & 1)) goto label_0x015a3c;
    r8 = DYMsg((*DYVal(v8))[0], @selector(firstAttribute));
    if (r8 != 4) goto label_0x015a3c;
    r9 = DYMsg((*DYVal(v8))[0], @selector(secondAttribute));
    if (r9 == 4) goto label_0x015a58;
    if ((0 + 1) < r2) goto label_0x015988;
    r10 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r10) goto label_0x015984;

label_0x015a50: ;
    goto label_0x015a5c;
    if (stack_chk_guard != v8) goto label_0x015a7c;
    return 0;

label_0x015a7c: ;

label_0x015988: ;
label_0x015994: ;
label_0x0159d0: ;
label_0x015a10: ;
label_0x015a3c: ;
label_0x015a58: ;
label_0x015a5c: ;
label_0x015a60: ;
    return (DYVal)DYVal();
}

// [0x015a80..0x015ab0]
DYVal hook_or_fn_0x015a80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    if (!(g_data_0x88bdaf & 1)) goto label_0x015a90;
    return arg0;

label_0x015a90: ;
    *(v8 + 0xdaf) = 1;
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x015ab0);
}

// [0x015ab0..0x015b94] // GlobalBlock struct @ 0x7396c8
DYVal __global_block_invoke_0x015ab0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v8;
    g_data_0x88bdaf = 0;
    r1 = DYMsg(g_data_0x88c500, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xb8), 16);
    if (!r2) goto label_0x015b24;

label_0x015af8: ;
    if ((*DYVal(v8)) == g_data_0x88c500) goto label_0x015b08;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = hook_or_fn_0x0157b0((*DYVal(v8))[0]);
    if ((0 + 1) < r2) goto label_0x015afc;
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xb8), 16);
    if (r5) goto label_0x015af8;
    r6 = DYMsg(g_data_0x88c508, @selector(allObjects));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r7) goto label_0x015b7c;

label_0x015b50: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x015b60;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = hook_or_fn_0x015278((*DYVal(v8))[0]);
    if ((0 + 1) < r7) goto label_0x015b54;
    r10 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r10) goto label_0x015b50;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x015b90;
    return r6;

label_0x015b90: ;

label_0x015afc: ;
label_0x015b08: ;
label_0x015b24: ;
label_0x015b54: ;
label_0x015b60: ;
label_0x015b7c: ;
    return (DYVal)DYVal();
}

// [0x015c1c..0x015d0c]
DYVal hook_or_fn_0x015c1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = (g_data_0x88c570)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4e49b0(arg0, "_containerView", arg2, arg3);
    if (!r2) goto label_0x015cec;
    r3 = DYMsg(r2, @selector(superview));
    if (r3 != arg0) goto label_0x015cec;
    if (g_data_0x88c578 != -1) goto label_0x015cf8;

label_0x015cb0: ;
    r4 = DYCallSDK(objc_getAssociatedObject, r2, 0x88bdb3);
    if (!r4) goto label_0x015ce0;
    r5 = DYMsg(r4, @selector(CGRectValue));
    goto label_0x015ce4;
    r6 = DYMsg(r2, @selector(frame));
    r7 = DYMsg(r2, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x015cec: ;
    return r2;

label_0x015cf8: ;
    r8 = DYCallSDK(dispatch_once, 0x88c578, &local_0x8);
    goto label_0x015cb0;

label_0x015ce0: ;
label_0x015ce4: ;
    return (DYVal)DYVal();
}

// [0x015d0c..0x015d6c]
DYVal hook_or_fn_0x015d0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0[0x20], @selector(class));
    r2 = DYCallSDK(class_getSuperclass, r1, arg1, arg2, arg3);
    DYins_GatedHookMethod("DKChatInputPendant", r1, @selector(setFrame:), &hook_or_fn_0x015d6c, 0x88c588);
    return DYins_GatedHookMethod("DKChatInputPendant", r1, @selector(setCenter:), &hook_or_fn_0x015da8);
}

// [0x015d6c..0x015da8]
DYVal hook_or_fn_0x015d6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x015e00(arg0, arg1, arg2, arg3);
    return (g_data_0x88c588)(arg0, arg1, g_data_0x88c588, arg3);
}

// [0x015da8..0x015e00]
DYVal hook_or_fn_0x015da8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0, @selector(bounds));
    r2 = hook_or_fn_0x015e00(arg0, arg1, arg2, arg3);
    r3 = DYCallSDK(CGRectGetMidX, r2, arg1, arg2, arg3);
    r4 = (g_data_0x88c590)(arg0, arg1, arg2, arg3);
    return arg0;
}

// [0x015e00..0x015f5c] // Refs: NSValue
DYVal hook_or_fn_0x015e00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v3, v30;
    r1 = DYMsg(arg0, @selector(superview));
    r2 = hook_or_fn_0x4e4978(r1, @"AWEIMStreakPendantView", arg2, arg3);
    if (!r2) goto label_0x015f28;
    r3 = DYMsg(objc_getClass("NSValue"), @selector(valueWithCGRect:), arg2);
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdb3, r3, 1);
    r5 = DYMsg(g_data_0x88c560, @selector(addObject:), arg0);
    r6 = DYMsg(r1, @selector(isInputAttached));
    if (!(r6 & 1)) goto label_0x015f24;
    r7 = hook_or_fn_0x4e4b60(r1, 0x88bdb3, arg0, 1);
    r8 = hook_or_fn_0x4e4e08(r7, 0x88bdb3, arg0, 1);
    r9 = hook_or_fn_0x4e49b0(r8, "_textViewBackgroundView", arg0, 1);
    r10 = hook_or_fn_0x4e4be0(r7, "_textViewBackgroundView", arg0, 1);
    if (!r10) goto label_0x015ef4;
    r11 = DYMsg(r9, @selector(window));
    if (!r11) goto label_0x015ef4;
    r12 = DYMsg(r9, @selector(bounds));
    r13 = DYCallSDK(CGRectIsEmpty, r12, "_textViewBackgroundView", arg0, 1);
    if (!(r13 & 1)) goto label_0x015f48;

label_0x015ef4: ;
    if (nan > nan) goto label_0x015f28;
    r14 = DYCallSDK(CGRectGetWidth, r1);
    goto label_0x015f28;
    return v30;
    r15 = DYMsg(r9, @selector(bounds));
    r16 = DYMsg(r9, @selector(convertRect:toView:), r1, v3);
    r17 = DYCallSDK(CGRectGetMidX, r16, r1);
    goto label_0x015efc;

label_0x015efc: ;
label_0x015f24: ;
label_0x015f28: ;
label_0x015f48: ;
    return (DYVal)DYVal();
}

// [0x015f5c..0x01603c] // Refs: NSThread
DYVal hook_or_fn_0x015f5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x016010;
    r2 = DYMsg(g_data_0x88c560, @selector(allObjects));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x015ffc;

label_0x015fb0: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x015fc0;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYCallSDK(objc_getAssociatedObject, (*DYVal(v8))[0], 0x88bdb3);
    if (!r5) goto label_0x015fe4;
    r6 = DYMsg(r5, @selector(CGRectValue));
    r7 = DYMsg((*DYVal(v8))[0], @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    if ((0 + 1) < r3) goto label_0x015fb4;
    r8 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x015fb0;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x016038;
    return r2;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x016038;
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x01603c, v30, &local_0x48);

label_0x016038: ;

label_0x015fb4: ;
label_0x015fc0: ;
label_0x015fe4: ;
label_0x015ffc: ;
label_0x016010: ;
    return (DYVal)DYVal();
}

// [0x01603c..0x016040] // GlobalBlock struct @ 0x7396e8
DYVal __global_block_invoke_0x01603c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x015f5c(arg0, arg1, arg2, arg3);
}

// [0x01617c..0x0164c4] // Refs: NSMutableArray, NSValue
DYVal hook_or_fn_0x01617c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40;
    DYVal local_0x10, local_0x110, local_0x50, local_0x90;
    DYVal stack_chk_guard, v2, v30, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    (*DYVal(0x88c598)) = /* weak */ arg0;
    r1 = hook_or_fn_0x016668(arg0, arg0, v30, arg3);
    r2 = hook_or_fn_0x01671c(r1, arg0, v30, arg3);
    return (g_data_0x88c5b8)(arg0, arg1, v30, arg3);
    r3 = hook_or_fn_0x016668(arg0, arg1, v30, arg3);
    r4 = hook_or_fn_0x01671c(r3, arg1, v30, arg3);
    r5 = DYMsg(r3, @selector(firstObject));
    r6 = DYMsg(r5, @selector(superview));
    r7 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r8 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x110, 16);
    if (!r8) goto label_0x0162cc;

label_0x01624c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x01625c;
    r9 = DYCallSDK(objc_enumerationMutation, r3);

label_0x01625c: ;
    r10 = DYMsg(v8[0], @selector(superview));
    if (r10 != r6) goto label_0x016498;
    r11 = hook_or_fn_0x01662c(v8[0]);
    r12 = DYMsg(v8[0], @selector(frame));
    r13 = DYCallSDK(CGRectGetMinX, r12);
    r14 = DYMsg(v8[0], @selector(frame));
    r15 = DYCallSDK(CGRectGetMaxX, r14);
    r16 = DYMsg(v8[0], @selector(isHidden));
    if ((r16 & 1)) goto label_0x0162ac;
    r17 = DYMsg(r7, @selector(addObject:), v8[0]);

label_0x0162ac: ;
    if ((0 + 1) < r8) goto label_0x016250;
    r18 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x110, 16);
    if (r18) goto label_0x01624c;
    goto label_0x0162d4;

label_0x0162cc: ;
    if (!(0 & 1)) goto label_0x016450;
    if (!r6) goto label_0x016450;
    r19 = DYMsg(r7, @selector(count));
    if (!r19) goto label_0x016450;
    if (-1.79769e+308 <= 1.79769e+308) goto label_0x016450;
    r20 = DYMsg(r7, @selector(sortUsingComparator:), __global_block_0x0168b8);
    r21 = DYMsg(r7, @selector(count));
    r22 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r22) goto label_0x016420;

label_0x016334: ;
    if ((*DYVal(v8)) == (*-4503599627370497)) goto label_0x016344;
    r23 = DYCallSDK(objc_enumerationMutation, r3);
    r24 = DYMsg(r7, @selector(indexOfObjectIdenticalTo:), (*DYVal(v8))[0]);
    if (r24 != 9223372036854775807) goto label_0x016368;
    r25 = hook_or_fn_0x016854((*DYVal(v8))[0], 0, (*DYVal(v8))[0]);
    goto label_0x01640c;
    r26 = DYMsg((*DYVal(v8))[0], @selector(frame));
    r27 = DYCallSDK(objc_getAssociatedObject, (*DYVal(v8))[0], 0x88bdb6, (*DYVal(v8))[0]);
    if (!r27) goto label_0x0163ac;
    r28 = DYMsg(r27, @selector(CGRectValue));
    r29 = DYCallSDK(CGRectEqualToRect, r28, 0x88bdb6, (*DYVal(v8))[0]);
    if ((r29 & 1)) goto label_0x0163d4;

label_0x0163ac: ;
    r30 = DYMsg(objc_getClass("NSValue"), @selector(valueWithCGRect:), v2);
    r31 = hook_or_fn_0x016854((*DYVal(v8))[0], r30);
    r32 = DYMsg((*DYVal(v8))[0], @selector(frame));
    r33 = DYCallSDK(CGRectEqualToRect, r32, r30);
    if ((r33 & 1)) goto label_0x016404;
    g_data_0x88bdb5 = 1;
    r34 = DYMsg((*DYVal(v8))[0], @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    g_data_0x88bdb5 = 0;
    if ((0 + 1) < r22) goto label_0x016338;
    r35 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r35) goto label_0x016334;
    if ((g_data_0x88bdb7 & 1)) goto label_0x01649c;
    g_data_0x88bdb7 = 1;
    r36 = DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x0168ac, &local_0x10, &local_0x90);
    goto label_0x01649c;
    r37 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r37) goto label_0x016498;

label_0x016468: ;
    if ((*DYVal(v8)) == g_data_0x88b000) goto label_0x016478;
    r38 = DYCallSDK(objc_enumerationMutation, r3);
    r39 = hook_or_fn_0x016854((*DYVal(v8))[0], 0);
    if ((0 + 1) < r37) goto label_0x01646c;
    r40 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r40) goto label_0x016468;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0164c0;
    return r3;

label_0x0164c0: ;

label_0x016250: ;
label_0x0162d4: ;
label_0x016338: ;
label_0x016344: ;
label_0x016368: ;
label_0x0163d4: ;
label_0x016404: ;
label_0x01640c: ;
label_0x016420: ;
label_0x016450: ;
label_0x01646c: ;
label_0x016478: ;
label_0x016498: ;
label_0x01649c: ;
    return (DYVal)DYVal();
}

// [0x0164c4..0x01653c] // Refs: NSNumber
DYVal hook_or_fn_0x0164c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if ((g_data_0x88bdb5 & 1)) goto label_0x016524;
    r1 = hook_or_fn_0x01662c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x016524;
    r2 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), arg2);
    r3 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdb4, r2, 1);

label_0x016524: ;
    return (g_data_0x88c5c8)(arg0, arg1, 1, g_data_0x88c5c8);
}

// [0x01653c..0x0165c4]
DYVal hook_or_fn_0x01653c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v30;
    if (g_data_0x88bdb7 != 1) goto label_0x0165ac;
    if ((g_data_0x88bdb5 & 1)) goto label_0x0165ac;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bdb6, v30, arg3);
    if (!r1) goto label_0x0165a8;
    r2 = DYMsg(r1, @selector(CGRectValue));

label_0x0165ac: ;
    return (g_data_0x88c5d0)(arg0, arg1, g_data_0x88c5d0);

label_0x0165a8: ;
    return (DYVal)DYVal();
}

// [0x0165c4..0x0165f8] // Keys: DYInsHideBottomBar.homepage_publish
DYVal hook_or_fn_0x0165c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DKPrefBool(@"DYInsHideBottomBar.homepage_publish", arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x0165ec;
    return (g_data_0x88c5e0)(arg0, arg1, arg2, arg3);

label_0x0165ec: ;
    return arg2;
}

// [0x0165f8..0x01662c] // Keys: DYInsHideBottomBar.homepage_publish
DYVal hook_or_fn_0x0165f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DKPrefBool(@"DYInsHideBottomBar.homepage_publish", arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x016620;
    return (g_data_0x88c5f0)(arg0, arg1, arg2, arg3);

label_0x016620: ;
    return arg2;
}

// [0x01662c..0x016668]
DYVal hook_or_fn_0x01662c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0) goto label_0x016658;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bdb4, arg2, arg3);
    goto label_0x01665c;

label_0x016658: ;

label_0x01665c: ;
    return 0;
}

// [0x016668..0x01671c] // Refs: NSMutableArray, UIView
DYVal hook_or_fn_0x016668(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = hook_or_fn_0x016b98(arg0, @"tabBarButtons", arg2, arg3);
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x0166fc;

label_0x0166c0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0166d0;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg(objc_getClass("UIView"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r5);
    if (!(r6 & 1)) goto label_0x0166e8;
    r7 = DYMsg(r1, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r3) goto label_0x0166c4;
    r8 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x0166c0;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x016718;
    return r1;

label_0x016718: ;

label_0x0166c4: ;
label_0x0166d0: ;
label_0x0166e8: ;
label_0x0166fc: ;
    return (DYVal)DYVal();
}

// [0x01671c..0x016854] // Refs: NSNumber
DYVal hook_or_fn_0x01671c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r1) goto label_0x01683c;

label_0x016758: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x016768;
    r2 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x016768: ;
    r3 = hook_or_fn_0x01693c(v8[0]);
    r4 = hook_or_fn_0x016ab4(r3);
    r5 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bdb4);
    if (!r4) goto label_0x0167ac;
    if (!r5) goto label_0x0167c4;
    goto label_0x0167fc;

label_0x0167ac: ;
    if (!r5) goto label_0x016824;
    r6 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88bdb4, 0, 1);
    r7 = DYMsg(r5, @selector(boolValue));
    goto label_0x0167fc;

label_0x0167c4: ;
    r8 = DYMsg(v8[0], @selector(isHidden));
    r9 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r8);
    r10 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88bdb4, r9, 1);
    r11 = DYMsg(v8[0], @selector(isHidden));
    if (1 == r11) goto label_0x016820;
    g_data_0x88bdb5 = 1;
    r12 = DYMsg(v8[0], @selector(setHidden:), 1);
    g_data_0x88bdb5 = 0;
    if ((0 + 1) < r1) goto label_0x01675c;
    r13 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r13) goto label_0x016758;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x016850;
    return arg0;

label_0x016850: ;

label_0x01675c: ;
label_0x0167fc: ;
label_0x016820: ;
label_0x016824: ;
label_0x01683c: ;
    return (DYVal)DYVal();
}

// [0x016854..0x0168ac]
DYVal hook_or_fn_0x016854(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bdb6, arg2, arg3);
    if (r1 == arg1) goto label_0x01689c;
    r2 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdb6, arg1, 1);
    return arg0;

label_0x01689c: ;
    return (DYVal)DYVal();
}

// [0x0168ac..0x0168b8] // GlobalBlock struct @ 0x739748
DYVal __global_block_invoke_0x0168ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88bdb7 = 0;
    return arg0;
}

// [0x0168b8..0x01693c] // GlobalBlock struct @ 0x739728 | Refs: NSNumber
DYVal __global_block_invoke_0x0168b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    double d0 = 0.0;
    r1 = DYMsg(arg1, @selector(frame));
    r2 = DYCallSDK(CGRectGetMinX, r1, arg1, arg2, arg3);
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r4 = DYMsg(arg2, @selector(frame));
    r5 = DYCallSDK(CGRectGetMinX, arg2, arg1, arg2, arg3);
    r6 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r7 = DYMsg(r3, @selector(compare:), r6);
    return r7;
}

// [0x01693c..0x016ab4] // Refs: AWENormalModeTabBarItemConfigsMap, NSMutableDictionary, NSNumber, NSString
DYVal hook_or_fn_0x01693c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v2;
    if (g_data_0x88b8e8) goto label_0x016980;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x88b8e8 = r1;

label_0x016980: ;
    r2 = hook_or_fn_0x016b98(arg0, @"type");
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3);
    if (!(r4 & 1)) goto label_0x0169d8;
    r5 = DYMsg(g_data_0x88b8e8, @selector(objectForKeyedSubscript:), r2);
    if (!r5) goto label_0x0169e0;
    goto label_0x016a9c;

label_0x0169d8: ;
    goto label_0x016aa0;

label_0x0169e0: ;
    r6 = DYCallSDK(NSSelectorFromString, @"sharedMap");
    r7 = DYCallSDK(NSSelectorFromString, @"getTabIdWithTabBarItemType:");
    r8 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWENormalModeTabBarItemConfigsMap"), r6);
    if (!(r8 & 1)) goto label_0x016a80;
    r9 = DYMsg(DYCallSDK(NSClassFromString, @"AWENormalModeTabBarItemConfigsMap"), r6, v2);
    r10 = DYCallSDK(objc_opt_respondsToSelector, r9, r7);
    if (!(r10 & 1)) goto label_0x016a88;
    r11 = DYMsg(r2, @selector(longLongValue));
    r12 = DYMsg(r9, r7, r11);
    r13 = DYMsg(objc_getClass("NSString"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, r13, r11);
    if (!(r14 & 1)) goto label_0x016a90;
    r15 = DYMsg(r12, @selector(length));
    if (!r15) goto label_0x016a90;
    r16 = DYMsg(g_data_0x88b8e8, @selector(setObject:forKeyedSubscript:), r12, r2);
    goto label_0x016a94;

label_0x016a80: ;
    goto label_0x016a9c;

label_0x016a88: ;
    goto label_0x016a98;

label_0x016a90: ;
    return 0;

label_0x016a94: ;
label_0x016a98: ;
label_0x016a9c: ;
label_0x016aa0: ;
    return (DYVal)DYVal();
}

// [0x016ab4..0x016b10] // Keys: DYInsHideBottomBar.
DYVal hook_or_fn_0x016ab4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x016b10(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x016b00;
    r2 = DYMsg(@"DYInsHideBottomBar.", @selector(stringByAppendingString:), arg0);
    r3 = DKPrefBool(r2, arg1, arg0, arg3);
    return r3;

label_0x016b00: ;
    return (DYVal)DYVal();
}

// [0x016b10..0x016b80]
DYVal hook_or_fn_0x016b10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (g_data_0x88c5a8 != -1) goto label_0x016b54;
    if (!arg0) goto label_0x016b6c;

label_0x016b34: ;
    r1 = DYMsg(g_data_0x88c5a0, @selector(objectForKeyedSubscript:), arg0);
    goto label_0x016b70;

label_0x016b54: ;
    r2 = DYCallSDK(dispatch_once, 0x88c5a8, __global_block_0x016b80);
    if (arg0) goto label_0x016b34;

label_0x016b6c: ;
    return 0;

label_0x016b70: ;
    return (DYVal)DYVal();
}

// [0x016b80..0x016b98] // GlobalBlock struct @ 0x739708
DYVal __global_block_invoke_0x016b80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88c5a0 = @{@"homepage_familiar": @"朋友", @"homepage_mall": @"商城", @"homepage_notification": @"消息", @"homepage_profile": @"我", @"homepage_publish": @"拍摄"};
    return g_data_0x88c5a0;
}

// [0x016b98..0x016bec]
DYVal hook_or_fn_0x016b98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0) goto label_0x016bd4;
    r1 = DYMsg(arg0, @selector(valueForKey:), arg1);
    goto label_0x016bd8;
    r2 = DYCallSDK(objc_begin_catch, r1, arg1, arg1, arg3);
    r3 = DYCallSDK(objc_end_catch, r2, arg1, arg1, arg3);

label_0x016bd4: ;
    return 0;

label_0x016bd8: ;
    return (DYVal)DYVal();
}

// [0x016bec..0x016c14]
DYVal hook_or_fn_0x016bec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg((*DYVal(0x88c598)), @selector(setNeedsLayout));
    return (*DYVal(0x88c598));
}

// [0x016c44..0x016d28] // GlobalBlock struct @ 0x739768 | Keys: DYInsBottomBar, DYInsHideBottomBar. | Refs: DKSettingsValue, NSArray
DYVal __global_block_invoke_0x016c44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    DYVal stack_chk_guard;
    r1 = hook_or_fn_0x016d28(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4c2740(@"DYInsBottomBar", @"移除底栏项目", r1, __global_block_0x016de8);
    r3 = DYMsg(objc_getClass("DKSettingsValue"), @selector(idSetWithPrefix:), @"DYInsHideBottomBar.");
    r4 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 1);
    r5 = hook_or_fn_0x4c30d4(r2, @"移除底栏项目", &local_0x0, 1);
    r6 = DKSettingsAttachOnChangeBlock(r2, __global_block_0x016de4, &local_0x0, 1);
    r7 = hook_or_fn_0x4c30b8(r6, __global_block_0x016de4, &local_0x0, 1);
    if (stack_chk_guard != stack_chk_guard) goto label_0x016d24;
    return r2;

label_0x016d24: ;
    return (DYVal)DYVal();
}

// [0x016d28..0x016de4] // Refs: NSString
DYVal hook_or_fn_0x016d28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x10, local_0x58;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(@[@"homepage_familiar", @"homepage_mall", @"homepage_notification", @"homepage_profile", @"homepage_publish"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (!r1) goto label_0x016dbc;

label_0x016d64: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x016d74;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"homepage_familiar", @"homepage_mall", @"homepage_notification", @"homepage_profile", @"homepage_publish"]);
    r3 = hook_or_fn_0x016ab4((*DYVal(v8))[0]);
    if ((0 + 1) < r1) goto label_0x016d68;
    r4 = DYMsg(@[@"homepage_familiar", @"homepage_mall", @"homepage_notification", @"homepage_profile", @"homepage_publish"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (r4) goto label_0x016d64;
    if (!0) goto label_0x016dbc;
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已移除 %ld 个");
    goto label_0x016dc4;

label_0x016dbc: ;
    if (stack_chk_guard != v8) goto label_0x016de0;
    return @"未移除";

label_0x016de0: ;

label_0x016d68: ;
label_0x016d74: ;
label_0x016dc4: ;
    return (DYVal)DYVal();
}

// [0x016de4..0x016de8] // GlobalBlock struct @ 0x7397a8
DYVal __global_block_invoke_0x016de4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x016bec(arg0, arg1, arg2, arg3);
}

// [0x016de8..0x01704c] // GlobalBlock struct @ 0x739788 | Keys: DYInsHideBottomBar. | Refs: NSMutableArray, NSString
DYVal __global_block_invoke_0x016de8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x18, local_0x40, local_0x88, local_0x90;
    DYVal stack_chk_guard, v8;
    *&local_0x88 = /* weak */ arg1;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(@[@"homepage_familiar", @"homepage_mall", @"homepage_notification", @"homepage_profile", @"homepage_publish"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x90, 16);
    if (!r2) goto label_0x016fbc;

label_0x016e68: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x016e7c;
    r3 = DYCallSDK(objc_enumerationMutation, @[@"homepage_familiar", @"homepage_mall", @"homepage_notification", @"homepage_profile", @"homepage_publish"]);

label_0x016e7c: ;
    r4 = hook_or_fn_0x016b10(v8[0]);
    r5 = DYMsg(@"DYInsHideBottomBar.", @selector(stringByAppendingString:), v8[0]);
    r6 = DYMsg(v8[0], @selector(isEqualToString:), @"homepage_publish");
    if ((r6 & 1)) goto label_0x016f34;
    r7 = DYMsg(v8[0], @selector(isEqualToString:), @"homepage_mall");
    if ((r7 & 1)) goto label_0x016f34;
    r8 = DYMsg(v8[0], @selector(isEqualToString:), @"homepage_profile");
    if ((r8 & 1)) goto label_0x016f34;
    r9 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"开启后从首页底栏移除「%@」，勾选后立即生效。");
    r10 = DKMakeSwitchSettingItem(r5, r4, r9);
    r11 = DKSettingsAttachOnChangeBlock(r10, &local_0x18, r9);
    r12 = DYMsg(r1, @selector(addObject:), r10);
    if ((0 + 1) < r2) goto label_0x016e6c;
    r13 = DYMsg(@[@"homepage_familiar", @"homepage_mall", @"homepage_notification", @"homepage_profile", @"homepage_publish"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x90, 16);
    if (r13) goto label_0x016e68;
    r14 = hook_or_fn_0x4c51d4(arg2, @"移除底栏项目", @"勾选后立即生效", r1);
    if (stack_chk_guard != &hook_or_fn_0x01704c) goto label_0x017008;
    return arg1;

label_0x017008: ;
    goto label_0x017038;
    goto label_0x017038;
    goto label_0x017038;
    goto label_0x017038;
    goto label_0x017038;
    goto label_0x01703c;
    goto label_0x01703c;

label_0x017038: ;
    goto label_0x017048;
    r15 = __Unwind_Resume(&local_0x88);

label_0x016e6c: ;
label_0x016f34: ;
label_0x016fbc: ;
label_0x01703c: ;
label_0x017048: ;
    return (DYVal)DYVal();
}

// [0x01704c..0x017088]
DYVal hook_or_fn_0x01704c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x016bec(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x016d28(r1, arg1, arg2, arg3);
    r3 = DYMsg(*(arg0 + 0x20), @selector(setDetail:), r2);
    return r2;
}

// [0x0170f4..0x017144] // Keys: DYInsBlockSideBarSwipe
DYVal hook_or_fn_0x0170f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKPrefBool(@"DYInsBlockSideBarSwipe", arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x017120;
    goto label_0x017134;

label_0x017120: ;
    r2 = (g_data_0x88c600)(arg0, 0, arg2);
    return r2;

label_0x017134: ;
    return (DYVal)DYVal();
}

// [0x017144..0x017160] // GlobalBlock struct @ 0x7397c8 | Keys: DYInsBlockSideBarSwipe
DYVal __global_block_invoke_0x017144(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsBlockSideBarSwipe", @"屏蔽右滑展开左侧栏", @"屏蔽首页最左侧频道右滑呼出左侧栏，不影响点击左上角图标与滑动关闭。", arg3);
}

// [0x0171f8..0x017220]
DYVal hook_or_fn_0x0171f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88c610)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x017370(arg0, arg1, arg2, arg3);
}

// [0x017220..0x017248]
DYVal hook_or_fn_0x017220(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88c618)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x017370(arg0, arg1, arg2, arg3);
}

// [0x017248..0x017290]
DYVal hook_or_fn_0x017248(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88c620)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x017288;
    return hook_or_fn_0x017370(arg0, arg1, arg2, arg3);

label_0x017288: ;
    return v0;
}

// [0x017290..0x0172ec] // GlobalBlock struct @ 0x7397e8 | Keys: DYInsTopBarAlpha
DYVal __global_block_invoke_0x017290(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c420c(@"DYInsTopBarAlpha", @"顶栏整体透明度", @"统一调节顶部所有元素透明度（含 Ins 顶栏「+/Reels/好友」、原版顶部频道、左上角侧边栏及右上角搜索）；调到 0% 仍可点击。", 100);
    r2 = hook_or_fn_0x4c30b8(r1, @"顶栏整体透明度", @"统一调节顶部所有元素透明度（含 Ins 顶栏「+/Reels/好友」、原版顶部频道、左上角侧边栏及右上角搜索）；调到 0% 仍可点击。", 100);
    return r1;
}

// [0x0172ec..0x0172f0] // GlobalBlock struct @ 0x739808
DYVal __global_block_invoke_0x0172ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x0172f0(arg0, arg1, arg2, arg3);
}

// [0x0172f0..0x017370]
DYVal hook_or_fn_0x0172f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(g_data_0x88b8f0, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x017354;

label_0x017328: ;
    if ((*DYVal(v8)) == g_data_0x88b000) goto label_0x017338;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = hook_or_fn_0x017370((*DYVal(v8))[0]);
    if ((0 + 1) < r2) goto label_0x01732c;
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r5) goto label_0x017328;
    r6 = hook_or_fn_0x3e3b2c(r1, &local_0x0, &local_0x48);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x01736c;
    return r6;

label_0x01736c: ;

label_0x01732c: ;
label_0x017338: ;
label_0x017354: ;
    return (DYVal)DYVal();
}

// [0x017370..0x0173ec] // Refs: NSHashTable
DYVal hook_or_fn_0x017370(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0) goto label_0x0173e0;
    if (g_data_0x88b8f0) goto label_0x0173b8;
    r1 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88b8f0 = r1;
    r2 = DYMsg(g_data_0x88b8f0, @selector(addObject:), arg0);
    r3 = DYMsg(arg0, @selector(bounds));
    r4 = DYMsg(arg0, @selector(bounds));
    r5 = hook_or_fn_0x0173ec(r4, arg1, arg0, arg3);
    r6 = hook_or_fn_0x02d0ac(arg0, arg1, arg0, arg3);

label_0x0173e0: ;
    return arg0;

label_0x0173b8: ;
    return (DYVal)DYVal();
}

// [0x0173ec..0x0173f8] // Keys: DYInsTopBarAlpha
DYVal hook_or_fn_0x0173ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x02c624(@"DYInsTopBarAlpha", arg1, arg2, arg3);
}

// [0x017598..0x0175c4]
DYVal hook_or_fn_0x017598(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88c650)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x017c4c(arg0, arg1, arg2, arg3);
}

// [0x0175c4..0x017610]
DYVal hook_or_fn_0x0175c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88c658)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x017608;
    return hook_or_fn_0x017c4c(arg0, arg1, arg2, arg3);

label_0x017608: ;
    return v0;
}

// [0x017610..0x0176c8]
DYVal hook_or_fn_0x017610(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v30;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bdb8, arg2, v30);
    r2 = DYMsg(r1, @selector(integerValue));
    if (r2) goto label_0x017658;
    r3 = hook_or_fn_0x017f88(arg0, 0x88bdb8, arg2, v30);

label_0x017658: ;
    r4 = hook_or_fn_0x017e7c(r3);
    if (r3 == 1) goto label_0x017674;
    if (r3 != 2) goto label_0x01768c;

label_0x017674: ;
    r5 = hook_or_fn_0x4590c8();
    if ((r5 & 1)) goto label_0x0176b8;
    if (r4 != 2) goto label_0x01769c;
    goto label_0x0176b8;

label_0x01768c: ;
    if (r4 != 2) goto label_0x01769c;
    goto label_0x0176b8;

label_0x01769c: ;
    r6 = (g_data_0x88c660)(arg0, arg1, arg2);
    return r6;

label_0x0176b8: ;
    return (DYVal)DYVal();
}

// [0x0176c8..0x017738] // Refs: NSHashTable
DYVal hook_or_fn_0x0176c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = (g_data_0x88c670)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x017ec0(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x017730;
    if (g_data_0x88c630) goto label_0x017718;
    r3 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88c630 = r3;
    r4 = DYMsg(g_data_0x88c630, @selector(addObject:), arg0);
    return hook_or_fn_0x017d00(arg0, 1, arg0, arg3);

label_0x017730: ;
    return v0;

label_0x017718: ;
    return (DYVal)DYVal();
}

// [0x017738..0x0177c4] // Refs: NSHashTable
DYVal hook_or_fn_0x017738(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = (g_data_0x88c678)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x0177bc;
    r3 = hook_or_fn_0x017ec0(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x0177bc;
    if (g_data_0x88c630) goto label_0x0177a8;
    r4 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88c630 = r4;
    r5 = DYMsg(g_data_0x88c630, @selector(addObject:), arg0);
    return hook_or_fn_0x017d00(arg0, 1, arg0, arg3);

label_0x0177bc: ;
    return v0;

label_0x0177a8: ;
    return (DYVal)DYVal();
}

// [0x0177c4..0x017834]
DYVal hook_or_fn_0x0177c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x017ec0(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x017808;
    r2 = hook_or_fn_0x4590c8(r1, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x017800;
    r3 = hook_or_fn_0x017e7c(1, arg1, arg2, arg3);
    if (r3 != 2) goto label_0x017808;

label_0x017800: ;
    goto label_0x017824;

label_0x017808: ;
    r4 = (g_data_0x88c680)(arg0, 0, arg2);
    return r4;

label_0x017824: ;
    return (DYVal)DYVal();
}

// [0x017834..0x0178a0] // Refs: NSHashTable
DYVal hook_or_fn_0x017834(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = (g_data_0x88c690)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x017ec0(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x017898;
    if (g_data_0x88c638) goto label_0x017884;
    r3 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88c638 = r3;
    r4 = DYMsg(g_data_0x88c638, @selector(addObject:), arg0);
    return hook_or_fn_0x017d00(arg0, 2, arg0, arg3);

label_0x017898: ;
    return v0;

label_0x017884: ;
    return (DYVal)DYVal();
}

// [0x0178a0..0x017928] // Refs: NSHashTable
DYVal hook_or_fn_0x0178a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = (g_data_0x88c698)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x017920;
    r3 = hook_or_fn_0x017ec0(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x017920;
    if (g_data_0x88c638) goto label_0x017910;
    r4 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88c638 = r4;
    r5 = DYMsg(g_data_0x88c638, @selector(addObject:), arg0);
    return hook_or_fn_0x017d00(arg0, 2, arg0, arg3);

label_0x017920: ;
    return v0;

label_0x017910: ;
    return (DYVal)DYVal();
}

// [0x017928..0x017998]
DYVal hook_or_fn_0x017928(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x017ec0(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x01796c;
    r2 = hook_or_fn_0x4590c8(r1, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x017964;
    r3 = hook_or_fn_0x017e7c(2, arg1, arg2, arg3);
    if (r3 != 2) goto label_0x01796c;

label_0x017964: ;
    goto label_0x017988;

label_0x01796c: ;
    r4 = (g_data_0x88c6a0)(arg0, 0, arg2);
    return r4;

label_0x017988: ;
    return (DYVal)DYVal();
}

// [0x017998..0x0179d0]
DYVal hook_or_fn_0x017998(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    return (g_data_0x88c6b0)(arg0, arg1, arg2, arg3);
    r1 = hook_or_fn_0x017d70(arg2, arg1, arg2, arg3);
    return arg2;
}

// [0x0179d0..0x017a34] // Keys: DYInsTopBarSideBarMode
DYVal hook_or_fn_0x0179d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4c37e0(@"DYInsTopBarSideBarMode", @"左上角侧边栏", arg0[0x20], arg3);
    r2 = hook_or_fn_0x4c30b8(r1, @"左上角侧边栏", arg0[0x20], arg3);
    r3 = DKSettingsAttachOnChangeBlock(r2, __global_block_0x018110, arg0[0x20], arg3);
    return r1;
}

// [0x017a34..0x017a98] // Keys: DYInsTopBarSearchMode
DYVal hook_or_fn_0x017a34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4c37e0(@"DYInsTopBarSearchMode", @"右上角搜索图标", arg0[0x20], arg3);
    r2 = hook_or_fn_0x4c30b8(r1, @"右上角搜索图标", arg0[0x20], arg3);
    r3 = DKSettingsAttachOnChangeBlock(r2, __global_block_0x017a98, arg0[0x20], arg3);
    return r1;
}

// [0x017a98..0x017a9c] // GlobalBlock struct @ 0x739848
DYVal __global_block_invoke_0x017a98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x017a9c(arg0, arg1, arg2, arg3);
}

// [0x017a9c..0x017c4c]
DYVal hook_or_fn_0x017a9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x108, local_0x188, local_0x208, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(g_data_0x88c628, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xb8), 16);
    if (!r2) goto label_0x017b18;

label_0x017ae8: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x017af8;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = hook_or_fn_0x017c4c((*DYVal(v8))[0]);
    if ((0 + 1) < r2) goto label_0x017aec;
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xb8), 16);
    if (r5) goto label_0x017ae8;
    r6 = DYMsg(g_data_0x88c630, @selector(allObjects));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x208, 16);
    if (!r7) goto label_0x017b74;

label_0x017b40: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x017b50;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = hook_or_fn_0x017d00((*DYVal(v8))[0], 1);
    if ((0 + 1) < r7) goto label_0x017b44;
    r10 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x208, 16);
    if (r10) goto label_0x017b40;
    r11 = DYMsg(g_data_0x88c638, @selector(allObjects));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x188, 16);
    if (!r12) goto label_0x017bd4;

label_0x017ba0: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x017bb0;
    r13 = DYCallSDK(objc_enumerationMutation, r11);
    r14 = hook_or_fn_0x017d00((*DYVal(v8))[0], 2);
    if ((0 + 1) < r12) goto label_0x017ba4;
    r15 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x188, 16);
    if (r15) goto label_0x017ba0;
    r16 = DYMsg(g_data_0x88c640, @selector(allObjects));
    r17 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x108, 16);
    if (!r17) goto label_0x017c30;

label_0x017c00: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x017c10;
    r18 = DYCallSDK(objc_enumerationMutation, r16);
    r19 = hook_or_fn_0x017d70((*DYVal(v8))[0]);
    if ((0 + 1) < r17) goto label_0x017c04;
    r20 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x108, 16);
    if (r20) goto label_0x017c00;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x017c48;
    return r16;

label_0x017c48: ;

label_0x017aec: ;
label_0x017af8: ;
label_0x017b18: ;
label_0x017b44: ;
label_0x017b50: ;
label_0x017b74: ;
label_0x017ba4: ;
label_0x017bb0: ;
label_0x017bd4: ;
label_0x017c04: ;
label_0x017c10: ;
label_0x017c30: ;
    return (DYVal)DYVal();
}

// [0x017c4c..0x017d00] // Refs: NSHashTable
DYVal hook_or_fn_0x017c4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!arg0) goto label_0x017cf4;
    if (g_data_0x88c628) goto label_0x017c94;
    r1 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88c628 = r1;
    r2 = DYMsg(g_data_0x88c628, @selector(addObject:), arg0);
    r3 = hook_or_fn_0x017f88(arg0, arg1, arg0, arg3);
    r4 = hook_or_fn_0x017e7c(r3, arg1, arg0, arg3);
    if ((r3 - 1) > 1) goto label_0x017cc8;
    r5 = hook_or_fn_0x4590c8(r4, arg1, arg0, arg3);
    r6 = DYMsg(arg0, @selector(bounds));
    r7 = DYMsg(arg0, @selector(bounds));
    r8 = hook_or_fn_0x02d0ac(arg0, arg1, arg0, arg3);

label_0x017cf4: ;
    return arg0;

label_0x017c94: ;
label_0x017cc8: ;
    return (DYVal)DYVal();
}

// [0x017d00..0x017d70]
DYVal hook_or_fn_0x017d00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0) goto label_0x017d64;
    r1 = hook_or_fn_0x017ec0(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x017d64;
    r2 = hook_or_fn_0x017e7c(arg1, arg1, arg2, arg3);
    r3 = hook_or_fn_0x4590c8(r2, arg1, arg2, arg3);
    r4 = DYMsg(arg0, @selector(bounds));
    r5 = DYMsg(arg0, @selector(bounds));
    r6 = hook_or_fn_0x02d0ac(arg0, arg1, arg2, arg3);

label_0x017d64: ;
    return arg0;
}

// [0x017d70..0x017e7c] // Refs: NSHashTable, UIView
DYVal hook_or_fn_0x017d70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(objc_getClass("UIView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x017e70;
    if (g_data_0x88c640) goto label_0x017dc8;
    r3 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88c640 = r3;
    r4 = DYMsg(g_data_0x88c640, @selector(addObject:), arg0);
    r5 = hook_or_fn_0x4590c8(r4, r1, arg0, arg3);
    if (!(r5 & 1)) goto label_0x017ddc;
    goto label_0x017de8;

label_0x017ddc: ;
    r6 = hook_or_fn_0x017e7c(2);
    r7 = DYMsg(arg0, @selector(bounds));
    r8 = DYMsg(arg0, @selector(bounds));
    if (r6) goto label_0x017e08;
    r9 = hook_or_fn_0x0173ec(r8);

label_0x017e08: ;
    r10 = hook_or_fn_0x02d0ac(arg0);
    r11 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bdb9);
    r12 = DYMsg(r11, @selector(boolValue));
    if (r6 == 2) goto label_0x017e40;
    if (!r12) goto label_0x017e70;

label_0x017e40: ;
    r13 = DYMsg(arg0, @selector(setHidden:), (r6 == 2));
    r14 = DYMsg(arg0, @selector(setUserInteractionEnabled:), (r6 != 2));
    r15 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdb9, ((r6 == 2) ? DYVal(kCFBooleanTrue ) : DYVal(0)), 1);

label_0x017e70: ;
    return arg0;

label_0x017dc8: ;
label_0x017de8: ;
    return (DYVal)DYVal();
}

// [0x017e7c..0x017ec0] // Keys: DYInsTopBarSearchMode, DYInsTopBarSideBarMode
DYVal hook_or_fn_0x017e7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r2, tmp1;
    DYVal v0;
    tmp1 = ((arg0 == 1) ? @"DYInsTopBarSideBarMode" : ((arg0 == 2) ? DYVal(@"DYInsTopBarSearchMode" ) : DYVal(0)));
    if (!tmp1) goto label_0x017ebc;
    r2 = hook_or_fn_0x02c590(tmp1, arg1, arg2, arg3);

label_0x017ebc: ;
    return v0;
}

// [0x017ec0..0x017f88] // Refs: AWEFeedTopBarContainer, AWEHPTopBarCTAItemView
DYVal hook_or_fn_0x017ec0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (g_data_0x88c6c8) goto label_0x017ef0;
    g_data_0x88c6c8 = DYCallSDK(objc_getClass, "AWEFeedTopBarContainer");
    if (g_data_0x88c6d0) goto label_0x017f10;
    g_data_0x88c6d0 = DYCallSDK(objc_getClass, "AWEHPTopBarCTAItemView");
    r1 = DYMsg(arg0, @selector(superview));
    if (!r1) goto label_0x017f70;

label_0x017f30: ;
    if (!DYCallSDK(objc_getClass, "AWEFeedTopBarContainer")) goto label_0x017f40;
    r2 = DYCallSDK(objc_opt_isKindOfClass, r1, DYCallSDK(objc_getClass, "AWEFeedTopBarContainer"));
    if ((r2 & 1)) goto label_0x017f6c;

label_0x017f40: ;
    if (!DYCallSDK(objc_getClass, "AWEHPTopBarCTAItemView")) goto label_0x017f4c;
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, DYCallSDK(objc_getClass, "AWEHPTopBarCTAItemView"));
    if ((r3 & 1)) goto label_0x017f6c;

label_0x017f4c: ;
    r4 = DYMsg(r1, @selector(superview));
    if (!r4) goto label_0x017f70;
    goto label_0x017f30;

label_0x017f70: ;
    return (r4 != 0);

label_0x017ef0: ;
label_0x017f10: ;
label_0x017f6c: ;
    return (DYVal)DYVal();
}

// [0x017f88..0x017ff4] // Refs: NSNumber
DYVal hook_or_fn_0x017f88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x017ff4(arg0, 4, arg2, arg3);
    if (!r1) goto label_0x017fcc;
    r2 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r1);
    goto label_0x017fd0;

label_0x017fcc: ;

label_0x017fd0: ;
    r3 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdb8, 0, 1);
    if (!r1) goto label_0x017fe4;
    return r1;

label_0x017fe4: ;
    return (DYVal)DYVal();
}

// [0x017ff4..0x018110] // Refs: AWEHPDiscoverFeedEntranceView, AWELeftSideBarEntranceView
DYVal hook_or_fn_0x017ff4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v0, v8;
    r1 = DYMsg(arg0, @selector(subviews));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r2) goto label_0x0180d8;

label_0x018040: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x018050;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x018050: ;
    if (g_data_0x88c6b8) goto label_0x01806c;
    g_data_0x88c6b8 = DYCallSDK(objc_getClass, "AWELeftSideBarEntranceView");
    r4 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(objc_getClass, "AWELeftSideBarEntranceView"));
    if ((r4 & 1)) goto label_0x0180e0;
    if (g_data_0x88c6c0) goto label_0x018098;
    g_data_0x88c6c0 = DYCallSDK(objc_getClass, "AWEHPDiscoverFeedEntranceView");
    r5 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(objc_getClass, "AWEHPDiscoverFeedEntranceView"));
    if ((r5 & 1)) goto label_0x0180e8;
    if (arg1 < 2) goto label_0x0180c4;
    r6 = hook_or_fn_0x017ff4(v8[0], (arg1 - 1));
    if (r6) goto label_0x0180f0;
    if ((0 + 1) < r2) goto label_0x018044;
    r7 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r7) goto label_0x018040;

label_0x0180d8: ;
    goto label_0x0180f4;

label_0x0180e0: ;
    goto label_0x0180f4;

label_0x0180e8: ;
    goto label_0x0180f4;

label_0x0180f0: ;
    if (stack_chk_guard != v8) goto label_0x01810c;
    return v0;

label_0x01810c: ;

label_0x018044: ;
label_0x01806c: ;
label_0x018098: ;
label_0x0180c4: ;
label_0x0180f4: ;
    return (DYVal)DYVal();
}

// [0x018110..0x018114] // GlobalBlock struct @ 0x739828
DYVal __global_block_invoke_0x018110(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x017a9c(arg0, arg1, arg2, arg3);
}

// [0x018170..0x018924] // Keys: DYInsHideTopChannel. | Refs: NSArray, NSDictionary, NSMutableArray, NSMutableDictionary
DYVal hook_or_fn_0x018170(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84;
    DYVal local_0x120, local_0x160, local_0x1a0, local_0x1e0, local_0x260, local_0x2e0, local_0x360, local_0x388, local_0x3b0, local_0x430, local_0x60, local_0xa0;
    DYVal local_0xe0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg2, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x01876c;
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg3, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x01876c;
    r5 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r6 = DYMsg(arg2, @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, (v29 - 0xe0), 16);
    if (!r6) goto label_0x018288;

label_0x018218: ;

label_0x01821c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x01822c;
    r7 = DYCallSDK(objc_enumerationMutation, arg2);

label_0x01822c: ;
    r8 = hook_or_fn_0x018924(v8[0]);
    if (!r8) goto label_0x018268;
    r9 = DYMsg(r5, @selector(objectForKeyedSubscript:), r8);
    if (r9) goto label_0x018268;
    r10 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), v8[0], r8);
    if ((0 + 1) < r6) goto label_0x01821c;
    r11 = DYMsg(arg2, @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, (v29 - 0xe0), 16);
    if (r11) goto label_0x018218;
    r12 = hook_or_fn_0x01899c(arg2, &local_0x1a0, (v29 - 0xe0));
    r13 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r14 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x430, 16);
    if (!r14) goto label_0x018334;

label_0x0182dc: ;

label_0x0182e0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0182f0;
    r15 = DYCallSDK(objc_enumerationMutation, r12);

label_0x0182f0: ;
    r16 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r17 = DYMsg(r13, @selector(setObject:forKeyedSubscript:), v8[0], r16);
    if ((0 + 1) < r14) goto label_0x0182e0;
    r18 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x430, 16);
    if (r18) goto label_0x0182dc;

label_0x018334: ;
    r19 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r20 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r21 = DYMsg(arg3, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x3b0, 16);
    if (!r21) goto label_0x018578;

label_0x018398: ;
    if ((*@selector(title)) == @selector(iconOnlyMode)) goto label_0x0183b4;
    r22 = DYCallSDK(objc_enumerationMutation, arg3);

label_0x0183b4: ;
    r23 = DYMsg(objc_getClass("NSString"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r23);
    if (!(r24 & 1)) goto label_0x01855c;
    r25 = DYMsg(r20, @selector(containsObject:), v8[0]);
    if ((r25 & 1)) goto label_0x01855c;
    r26 = DYMsg(r5, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r26) goto label_0x018558;
    r27 = DYMsg(r20, @selector(addObject:), v8[0]);
    r28 = DYCallSDK(objc_opt_respondsToSelector, r26, @selector(title), v8[0]);
    if (!(r28 & 1)) goto label_0x018418;
    r29 = DYMsg(r26, @selector(title));
    goto label_0x01841c;

label_0x018418: ;

label_0x01841c: ;
    r30 = DYMsg(objc_getClass("NSString"), @selector(class));
    r31 = DYCallSDK(objc_opt_isKindOfClass, 0, r30);
    if (!(r31 & 1)) goto label_0x018438;
    r32 = DYMsg(0, @selector(length));
    if (r32) goto label_0x01843c;

label_0x018438: ;
    r33 = DYMsg(r13, @selector(objectForKeyedSubscript:), v8[0]);
    r34 = DYMsg(r33, @selector(objectForKeyedSubscript:), @"title");
    r35 = DYMsg(objc_getClass("NSString"), @selector(class));
    r36 = DYCallSDK(objc_opt_isKindOfClass, r34, r35, @"title");
    if (!(r36 & 1)) goto label_0x018488;
    r37 = DYMsg(r34, @selector(length));
    if (r37) goto label_0x01848c;

label_0x018488: ;

label_0x01848c: ;
    r38 = hook_or_fn_0x018ab8(r26);
    r39 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r38);
    r40 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x388, &local_0x360, 5);
    r41 = DYMsg(r19, @selector(addObject:), r40);
    if ((0 + 1) < r21) goto label_0x0183a8;
    r42 = DYMsg(r34, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x3b0, 16);
    if (r42) goto label_0x018398;
    r43 = DYMsg(r19, @selector(count));
    if (!r43) goto label_0x018640;
    r44 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x2e0, 16);
    if (!r44) goto label_0x01862c;

label_0x0185bc: ;

label_0x0185c0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0185d0;
    r45 = DYCallSDK(objc_enumerationMutation, r12);

label_0x0185d0: ;
    r46 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r47 = DYMsg(r20, @selector(containsObject:), r46);
    if ((r47 & 1)) goto label_0x018610;
    r48 = DYMsg(r20, @selector(addObject:), r46);
    r49 = DYMsg(v8[0], @selector(mutableCopy));
    r50 = DYMsg(r49, @selector(setObject:forKeyedSubscript:), kCFBooleanFalse, @"present");
    r51 = DYMsg(r19, @selector(addObject:), r49);
    if ((0 + 1) < r44) goto label_0x0185c0;
    r52 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x2e0, 16);
    if (r52) goto label_0x0185bc;
    r53 = hook_or_fn_0x018b08(r19, r12, &local_0xe0, &local_0x2e0);
    r54 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r55 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r56 = DYMsg(arg2, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x260, 16);
    if (!r56) goto label_0x018788;

label_0x0186ac: ;

label_0x0186b0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0186c0;
    r57 = DYCallSDK(objc_enumerationMutation, arg2);

label_0x0186c0: ;
    r58 = hook_or_fn_0x018924(v8[0]);
    if (!r58) goto label_0x018744;
    r59 = hook_or_fn_0x018ab8(v8[0]);
    if ((r59 & 1)) goto label_0x018720;
    r60 = DYMsg(@"DYInsHideTopChannel.", @selector(stringByAppendingString:), r58);
    r61 = DKPrefBool(r60, r58);
    if (!r61) goto label_0x018720;
    r62 = DYMsg(r54, @selector(addObject:), r58);
    goto label_0x018748;

label_0x018720: ;
    if (0) goto label_0x018744;
    r63 = hook_or_fn_0x018b58(v8[0]);
    if (!r63) goto label_0x018740;
    goto label_0x018744;

label_0x018740: ;
    r64 = DYMsg(r55, @selector(addObject:), v8[0]);
    if ((0 + 1) < r56) goto label_0x0186b0;
    r65 = DYMsg(arg2, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x260, 16);
    if (r65) goto label_0x0186ac;
    goto label_0x01878c;

label_0x01876c: ;
    r66 = (g_data_0x88c6e0)(r65, (0 + 1), arg2, @selector(iconOnlyMode));
    goto label_0x0188fc;

label_0x018788: ;
    r67 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r68 = DYMsg(@selector(iconOnlyMode), @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x1e0, 16);
    if (!r68) goto label_0x01880c;

label_0x0187c8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0187d8;
    r69 = DYCallSDK(objc_enumerationMutation, @selector(iconOnlyMode));

label_0x0187d8: ;
    r70 = DYMsg(r54, @selector(containsObject:), v8[0]);
    if ((r70 & 1)) goto label_0x0187f0;
    r71 = DYMsg(r67, @selector(addObject:), v8[0]);
    if ((0 + 1) < r68) goto label_0x0187cc;
    r72 = DYMsg(@selector(iconOnlyMode), @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x1e0, 16);
    if (r72) goto label_0x0187c8;
    r73 = DYMsg(r54, @selector(count));
    if (!r73) goto label_0x018870;
    r74 = DYMsg(r55, @selector(count));
    if (!r74) goto label_0x018870;
    r75 = DYMsg(r67, @selector(count));
    if (!r75) goto label_0x018870;
    r76 = DYMsg(objc_getClass("NSString"), @selector(class));
    r77 = DYCallSDK(objc_opt_isKindOfClass, (0 + 1), r76, &local_0x60, &local_0x1e0);
    if (!(r77 & 1)) goto label_0x0188c4;
    r78 = DYMsg(r54, @selector(containsObject:), (0 + 1));
    if (!r78) goto label_0x0188c4;
    if (!0) goto label_0x01889c;
    r79 = DYMsg(r67, @selector(containsObject:), 0);
    if (!(r79 & 1)) goto label_0x01889c;
    goto label_0x0188b4;

label_0x018870: ;
    r80 = (g_data_0x88c6e0)(0, arg2, @selector(iconOnlyMode));
    r81 = hook_or_fn_0x018b9c(0, arg2, @selector(iconOnlyMode));
    goto label_0x0188ec;

label_0x01889c: ;
    r82 = DYMsg(r67, @selector(firstObject));
    if (!1) goto label_0x0188c4;

label_0x0188c4: ;
    r83 = (g_data_0x88c6e0)(1, r55, r67);
    r84 = hook_or_fn_0x018b9c(1, r55, r67);
    if (stack_chk_guard != g_data_0x88c6e0) goto label_0x018920;
    return arg2;

label_0x018920: ;

label_0x018268: ;
label_0x018288: ;
label_0x0183a8: ;
label_0x01843c: ;
label_0x018558: ;
label_0x01855c: ;
label_0x018578: ;
label_0x018610: ;
label_0x01862c: ;
label_0x018640: ;
label_0x018744: ;
label_0x018748: ;
label_0x01878c: ;
label_0x0187cc: ;
label_0x0187f0: ;
label_0x01880c: ;
label_0x0188b4: ;
label_0x0188ec: ;
label_0x0188fc: ;
    return (DYVal)DYVal();
}

// [0x018924..0x01899c] // Refs: NSString
DYVal hook_or_fn_0x018924(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(channelID), arg2, arg3);
    if (!(r1 & 1)) goto label_0x018978;
    r2 = DYMsg(arg0, @selector(channelID));
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x018980;
    r5 = DYMsg(r2, @selector(length));
    goto label_0x018984;

label_0x018978: ;
    goto label_0x01898c;

label_0x018980: ;
    return 0;

label_0x018984: ;
label_0x01898c: ;
    return (DYVal)DYVal();
}

// [0x01899c..0x018ab8] // Keys: DYInsTopChannelCatalog | Refs: NSArray, NSDictionary, NSMutableArray, NSString
DYVal hook_or_fn_0x01899c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsTopChannelCatalog");
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"DYInsTopChannelCatalog", arg3);
    if (!(r4 & 1)) goto label_0x018a98;
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r6) goto label_0x018a90;

label_0x018a24: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x018a34;
    r7 = DYCallSDK(objc_enumerationMutation, r2);
    r8 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r8);
    if (!(r9 & 1)) goto label_0x018a7c;
    r10 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"id");
    r11 = DYMsg(objc_getClass("NSString"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11, @"id");
    if (!(r12 & 1)) goto label_0x018a78;
    r13 = DYMsg(r10, @selector(length));
    if (!r13) goto label_0x018a78;
    r14 = DYMsg(r5, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r6) goto label_0x018a28;
    r15 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r15) goto label_0x018a24;
    goto label_0x018a9c;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x018ab4;
    return NSArray0__struct;

label_0x018ab4: ;

label_0x018a28: ;
label_0x018a34: ;
label_0x018a78: ;
label_0x018a7c: ;
label_0x018a90: ;
label_0x018a98: ;
label_0x018a9c: ;
    return (DYVal)DYVal();
}

// [0x018ab8..0x018b08]
DYVal hook_or_fn_0x018ab8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(deletable), arg2, arg3);
    if (!(r1 & 1)) goto label_0x018ae4;
    r2 = DYMsg(arg0, @selector(deletable));
    if (!r2) goto label_0x018af4;

label_0x018ae4: ;
    r3 = hook_or_fn_0x018b58(arg0);
    goto label_0x018af8;

label_0x018af4: ;
    return 1;

label_0x018af8: ;
    return (DYVal)DYVal();
}

// [0x018b08..0x018b58] // Keys: DYInsTopChannelCatalog | Refs: NSUserDefaults
DYVal hook_or_fn_0x018b08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0, @selector(isEqualToArray:), arg1);
    if ((r1 & 1)) goto label_0x018b4c;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(setObject:forKey:), arg0, @"DYInsTopChannelCatalog");

label_0x018b4c: ;
    return arg0;
}

// [0x018b58..0x018b9c]
DYVal hook_or_fn_0x018b58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(isMainTab), arg2, arg3);
    if (!(r1 & 1)) goto label_0x018b88;
    r2 = DYMsg(arg0, @selector(isMainTab));
    goto label_0x018b8c;

label_0x018b88: ;
    return 0;

label_0x018b8c: ;
    return (DYVal)DYVal();
}

// [0x018b9c..0x018e08] // Refs: NSArray, NSMutableArray, NSMutableDictionary, NSString
DYVal hook_or_fn_0x018b9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(currentChannels), arg2, arg3);
    if (!(r1 & 1)) goto label_0x018dec;
    r2 = DYMsg(arg0, @selector(currentChannels));
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x018de8;
    r5 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (!r6) goto label_0x018cbc;

label_0x018c2c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x018c40;
    r7 = DYCallSDK(objc_enumerationMutation, r2);

label_0x018c40: ;
    r8 = DYCallSDK(objc_opt_respondsToSelector, v8[0], @selector(channelTitle));
    if (!(r8 & 1)) goto label_0x018ca4;
    r9 = hook_or_fn_0x018924(v8[0], @selector(channelTitle));
    r10 = DYMsg(v8[0], @selector(channelTitle));
    if (!r9) goto label_0x018c98;
    r11 = DYMsg(objc_getClass("NSString"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11);
    if (!(r12 & 1)) goto label_0x018c98;
    r13 = DYMsg(r10, @selector(length));
    if (!r13) goto label_0x018c98;
    r14 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), r10, r9);
    if ((0 + 1) < r6) goto label_0x018c34;
    r15 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (r15) goto label_0x018c2c;
    r16 = DYMsg(r5, @selector(count));
    if (!r16) goto label_0x018de4;
    r17 = hook_or_fn_0x01899c(r16, r11, &local_0x60, (v29 - 0xe0));
    r18 = DYMsg(r17, @selector(count));
    r19 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r18);
    r20 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r20) goto label_0x018dcc;

label_0x018d20: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x018d30;
    r21 = DYCallSDK(objc_enumerationMutation, r17);
    r22 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"id");
    r23 = DYMsg(r5, @selector(objectForKeyedSubscript:), r22);
    if (!r23) goto label_0x018d88;
    r24 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"title");
    r25 = DYMsg(r23, @selector(isEqual:), r24);
    if (!r25) goto label_0x018d94;

label_0x018d88: ;
    r26 = DYMsg(r19, @selector(addObject:), (*DYVal(v8))[0]);
    goto label_0x018db0;
    r27 = DYMsg((*DYVal(v8))[0], @selector(mutableCopy));
    r28 = DYMsg(r27, @selector(setObject:forKeyedSubscript:), r23, @"title");
    r29 = DYMsg(r19, @selector(addObject:), r27);
    if ((0 + 1) < r20) goto label_0x018d24;
    r30 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r30) goto label_0x018d20;
    r31 = hook_or_fn_0x018b08(r19, r17, &local_0x20, &local_0xa0);
    if (stack_chk_guard != v8) goto label_0x018e04;
    return r23;

label_0x018e04: ;

label_0x018c34: ;
label_0x018c98: ;
label_0x018ca4: ;
label_0x018cbc: ;
label_0x018d24: ;
label_0x018d30: ;
label_0x018d94: ;
label_0x018db0: ;
label_0x018dcc: ;
label_0x018de4: ;
label_0x018de8: ;
label_0x018dec: ;
    return (DYVal)DYVal();
}

// [0x018e38..0x018f08] // GlobalBlock struct @ 0x739868 | Keys: DYInsHideTopChannel., DYInsTopChannels | Refs: DKSettingsValue, NSArray
DYVal __global_block_invoke_0x018e38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    DYVal stack_chk_guard;
    r1 = hook_or_fn_0x018f08(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4c2740(@"DYInsTopChannels", @"隐藏顶部频道", r1, __global_block_0x019084);
    r3 = DYMsg(objc_getClass("DKSettingsValue"), @selector(idSetWithPrefix:), @"DYInsHideTopChannel.");
    r4 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 1);
    r5 = hook_or_fn_0x4c30d4(r2, @"隐藏顶部频道", &local_0x0, 1);
    r6 = hook_or_fn_0x4c31b0(r2, @"隐藏顶部频道", &local_0x0, 1);
    if (stack_chk_guard != stack_chk_guard) goto label_0x018f04;
    return r2;

label_0x018f04: ;
    return (DYVal)DYVal();
}

// [0x018f08..0x019030] // Keys: DYInsHideTopChannel. | Refs: NSString
DYVal hook_or_fn_0x018f08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x01899c(v30, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r2) goto label_0x019010;

label_0x018f54: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x018f64;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x018f64: ;
    r4 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"locked");
    r5 = DYMsg(r4, @selector(boolValue));
    if ((r5 & 1)) goto label_0x018fd4;
    r6 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r7 = DYMsg(@"DYInsHideTopChannel.", @selector(stringByAppendingString:), ((r6 == 0) ? DYVal(@"" ) : DYVal(r6)));
    r8 = DKPrefBool(r7, ((r6 == 0) ? DYVal(@"" ) : DYVal(r6)));
    if ((0 + 1) < r2) goto label_0x018f58;
    r9 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r9) goto label_0x018f54;
    if (!0) goto label_0x019014;
    r10 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已隐藏 %ld 个");
    goto label_0x01901c;

label_0x019014: ;
    if (stack_chk_guard != v8) goto label_0x01902c;
    return @"未隐藏";

label_0x01902c: ;

label_0x018f58: ;
label_0x018fd4: ;
label_0x019010: ;
label_0x01901c: ;
    return (DYVal)DYVal();
}

// [0x019030..0x019084] // Refs: NSString
DYVal hook_or_fn_0x019030(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0, @selector(objectForKeyedSubscript:), arg1);
    r2 = DYMsg(objc_getClass("NSString"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg1, arg3);
    if (!(r3 & 1)) goto label_0x01906c;
    r4 = DYMsg(r1, @selector(length));
    goto label_0x019070;

label_0x01906c: ;
    return 0;

label_0x019070: ;
    return (DYVal)DYVal();
}

// [0x019084..0x019518] // GlobalBlock struct @ 0x739888 | Keys: DYInsHideTopChannel. | Refs: DAITheme, NSMutableArray, NSString
DYVal __global_block_invoke_0x019084(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x40, local_0x80, local_0xb0, local_0xd8, local_0xe0;
    DYVal stack_chk_guard, v8, v9;
    r1 = hook_or_fn_0x01899c(arg2, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x019478;
    r3 = DYMsg(r1, @selector(count));
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r3);
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xe0, 16);
    if (!r5) goto label_0x01944c;

label_0x019118: ;

label_0x01911c: ;
    if ((*DYVal(v8)) == (*DYVal(r5))) goto label_0x01912c;
    r6 = DYCallSDK(objc_enumerationMutation, r1);

label_0x01912c: ;
    r7 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r8 = hook_or_fn_0x019030(v8[0], @"title", @"id");
    if (!r8) goto label_0x019180;
    goto label_0x0191a4;

label_0x019180: ;
    r9 = hook_or_fn_0x019030(v8[0], @"name");
    r10 = DYMsg(@"DYInsHideTopChannel.", @selector(stringByAppendingString:), ((r7 == 0) ? DYVal(@"" ) : DYVal(r7)));
    r11 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"locked");
    r12 = DYMsg(r11, @selector(boolValue));
    if (!r12) goto label_0x019220;
    r13 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"「%@」是首页主频道，不可移除。");
    goto label_0x0192ec;

label_0x019220: ;
    r14 = hook_or_fn_0x019030(v8[0], @"name");
    if (!r14) goto label_0x019248;
    r15 = DYMsg(r14, @selector(isEqualToString:), ((r9 == 0) ? DYVal(r7 ) : DYVal(r9)));
    if (!r15) goto label_0x019268;
    r16 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"「%@」");
    goto label_0x019284;
    r17 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"「%@」（%@）");

label_0x019284: ;
    r18 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"present");
    r19 = DYMsg(r18, @selector(boolValue));
    r20 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"开启后从首页顶栏移除%@频道，重启抖音后生效。%@");
    r21 = DKMakeSwitchSettingItem(r10, ((r9 == 0) ? DYVal(r7 ) : DYVal(r9)), r20);
    r22 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"locked");
    r23 = DYMsg(r22, @selector(boolValue));
    if (!r23) goto label_0x01938c;
    r24 = DYMsg(r21, @selector(setIsEnable:), 0);
    r25 = DYMsg(r21, @selector(setIsSwitchOn:), 0);
    *&local_0xd8 = /* weak */ r21;
    r26 = DYMsg(r21, @selector(setSwitchChangedBlock:), &local_0xb0);
    goto label_0x01940c;

label_0x01938c: ;
    *&local_0xd8 = /* weak */ arg1;
    r27 = DYMsg(r21, @selector(switchChangedBlock));
    r28 = DYMsg(r21, @selector(setSwitchChangedBlock:), &local_0x80);
    r29 = hook_or_fn_0x4c31b0(r21, &local_0xd8, &local_0x80);
    r30 = DYMsg(r4, @selector(addObject:), r21);
    if ((0 + 1) < r5) goto label_0x01911c;
    r31 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xe0, 16);
    if (r31) goto label_0x019118;
    r32 = hook_or_fn_0x4c51d4(arg2, @"隐藏顶部频道", @"勾选后重启抖音生效", r4);
    goto label_0x0194ac;

label_0x019478: ;
    r33 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsDialogFromViewController:symbolName:title:message:primaryButtonTitle:secondaryButtonTitle:onPrimary:onSecondary:), v8[0], @"menubar.rectangle", @"尚未扫描到顶部频道", @"打开首页后再进入。", @"好", 0, @selector(iconOnlyMode), v9);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x0194d0;
    return arg1;

label_0x0194d0: ;
    goto label_0x019508;
    goto label_0x019514;
    goto label_0x019508;
    goto label_0x019514;
    r34 = __Unwind_Resume(&local_0xd8);

label_0x0191a4: ;
label_0x019248: ;
label_0x019268: ;
label_0x0192ec: ;
label_0x01940c: ;
label_0x01944c: ;
label_0x0194ac: ;
label_0x019508: ;
label_0x019514: ;
    return (DYVal)DYVal();
}

// [0x019518..0x01953c]
DYVal hook_or_fn_0x019518(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(setIsSwitchOn:), 0);
    return *(arg0 + 0x20);
}

// [0x01953c..0x01957c]
DYVal hook_or_fn_0x01953c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0[0x20]) goto label_0x019554;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);

label_0x019554: ;
    r1 = hook_or_fn_0x018f08();
    r2 = DYMsg(*(arg0 + 0x28), @selector(setDetail:), r1);
    return r1;
}

// [0x01957c..0x019598]
DYVal hook_or_fn_0x01957c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x20), arg1[0x20], 7, arg3);
    return DYCallSDK(objc_copyWeak, (arg0 + 0x28), (arg1 + 0x28), 7, arg3);
}

// [0x019598..0x0195b4]
DYVal hook_or_fn_0x019598(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x20];
}

// [0x0196b4..0x01977c] // Keys: DYInsSideBarRemoveBadge, DYInsTabBarRemoveBadge, DYInsTopBarRemoveBadge | Refs: NSNumber
DYVal hook_or_fn_0x0196b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DKPrefBool(@"DYInsTabBarRemoveBadge", arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x0196f8;
    r2 = DKPrefBool(@"DYInsTopBarRemoveBadge", arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x0196f8;
    r3 = DKPrefBool(@"DYInsSideBarRemoveBadge", arg1, arg2, arg3);
    if (!r3) goto label_0x019754;
    r4 = hook_or_fn_0x019a90(arg0, 0, arg2, arg3);
    if (!r4) goto label_0x019754;
    r5 = DKPrefBool(r4, 0, arg2, arg3);
    if (!r5) goto label_0x019758;
    r6 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), arg2);
    r7 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdba, r6, 1);
    goto label_0x019764;

label_0x019758: ;
    r8 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdba, 0, 1);

label_0x019764: ;
    return (g_data_0x88c6f8)(arg0, arg1, 1, g_data_0x88c6f8);

label_0x0196f8: ;
label_0x019754: ;
    return (DYVal)DYVal();
}

// [0x01977c..0x0197b0]
DYVal hook_or_fn_0x01977c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88c700)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x0199ac(arg0, arg1, arg2, arg3);
    return r2;
}

// [0x0197b0..0x0197fc]
DYVal hook_or_fn_0x0197b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x88c708)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x0197f4;
    r3 = hook_or_fn_0x0199ac(arg0, arg1, arg2, arg3);

label_0x0197f4: ;
    return v0;
}

// [0x0197fc..0x01985c] // Keys: DYInsTabBarRemoveBadge
DYVal hook_or_fn_0x0197fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    double d0 = 0.0, d1 = 0.0;
    r1 = (g_data_0x88c718)(arg0, arg1, arg2, arg3);
    r2 = DKPrefBool(@"DYInsTabBarRemoveBadge", arg1, arg2, arg3);
    if (!r2) goto label_0x01982c;
    r3 = DYMsg(arg0, @selector(setHidden:), 1);
    goto label_0x019848;
    r4 = DYMsg(arg0, @selector(alpha));
    if (d1 <= 0.01) goto label_0x019854;

label_0x019848: ;
    return DYMsg(arg0, @selector(setAlpha:), d0);

label_0x019854: ;
    return v0;

label_0x01982c: ;
    return (DYVal)DYVal();
}

// [0x01985c..0x01988c] // Keys: DYInsTabBarRemoveBadge
DYVal hook_or_fn_0x01985c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DKPrefBool(@"DYInsTabBarRemoveBadge", arg1, arg2, arg3);
    return (g_data_0x88c720)(arg0, arg1, arg2, g_data_0x88c720);
}

// [0x01988c..0x0198a8] // GlobalBlock struct @ 0x7398e8 | Keys: DYInsSideBarRemoveBadge
DYVal __global_block_invoke_0x01988c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x0198a8(@"DYInsSideBarRemoveBadge", @"移除左侧栏未读红点", @"侧边栏入口（≡，首页、消息页与个人主页）与展开后侧边栏里的红点、数字角标都不显示。只是不显示，未读状态不变；关闭后立即恢复。", arg3);
}

// [0x0198a8..0x0198e8]
DYVal hook_or_fn_0x0198a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(arg0, arg1, arg2, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x0198e8, arg2, arg3);
    return r1;
}

// [0x0198e8..0x0199ac] // GlobalBlock struct @ 0x739908
DYVal __global_block_invoke_0x0198e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(g_data_0x88c6e8, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x019990;

label_0x019920: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x019930;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = hook_or_fn_0x0199ac((*DYVal(v8))[0]);
    r5 = DYMsg(r4, @selector(setNeedsLayout));
    r6 = DYMsg(r4, @selector(superview));
    r7 = DYMsg(r6, @selector(setNeedsLayout));
    r8 = DYMsg(r4, @selector(superview));
    r9 = DYMsg(r8, @selector(setNeedsUpdateConstraints));
    if ((0 + 1) < r2) goto label_0x019924;
    r10 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x019920;
    r11 = hook_or_fn_0x4684d8(r1, &local_0x0, &local_0x48);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0199a8;
    return r11;

label_0x0199a8: ;

label_0x019924: ;
label_0x019930: ;
label_0x019990: ;
    return (DYVal)DYVal();
}

// [0x0199ac..0x019a90] // Refs: NSHashTable
DYVal hook_or_fn_0x0199ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal w0;
    r1 = hook_or_fn_0x019a90(arg0, &local_0x8, arg2, arg3);
    if (!r1) goto label_0x019a50;
    if (g_data_0x88c6e8) goto label_0x019a14;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88c6e8 = r2;
    r3 = DYMsg(g_data_0x88c6e8, @selector(addObject:), arg0);
    r4 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bdba, arg0, arg3);
    r5 = DKPrefBool(r1, 0x88bdba, arg0, arg3);
    if (!((r4 == 0) & 1)) goto label_0x019a58;
    goto label_0x019a74;

label_0x019a50: ;
    goto label_0x019a78;

label_0x019a58: ;
    if (!w0) goto label_0x019a64;
    r6 = DYMsg(arg0, @selector(isHidden));
    goto label_0x019a68;
    r7 = DYMsg(r4, @selector(boolValue));
    r8 = DYMsg(arg0, @selector(setHidden:), r7);
    return 0;

label_0x019a14: ;
label_0x019a64: ;
label_0x019a68: ;
label_0x019a74: ;
label_0x019a78: ;
    return (DYVal)DYVal();
}

// [0x019a90..0x019c28] // Refs: AWEHPTopTabItemBadgeContentView, AWELeftSideBarBaseCollectionViewCell, AWELeftSideBarEntranceView, AWENormalModeTabBarBadgeContainerView
DYVal hook_or_fn_0x019a90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v30;
    r1 = DYMsg(arg0, @selector(superview));
    if (!r1) goto label_0x019bfc;
    if (g_data_0x88c728) goto label_0x019b04;
    g_data_0x88c728 = DYCallSDK(objc_getClass, "AWENormalModeTabBarBadgeContainerView");
    r2 = DYCallSDK(objc_opt_isKindOfClass, r1, DYCallSDK(objc_getClass, "AWENormalModeTabBarBadgeContainerView"), v30, arg3);
    if (!(r2 & 1)) goto label_0x019b24;
    goto label_0x019bd8;

label_0x019b24: ;
    if (g_data_0x88c730) goto label_0x019b40;
    g_data_0x88c730 = DYCallSDK(objc_getClass, "AWEHPTopTabItemBadgeContentView");
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, DYCallSDK(objc_getClass, "AWEHPTopTabItemBadgeContentView"));
    if (!(r3 & 1)) goto label_0x019b60;
    goto label_0x019bd8;

label_0x019b60: ;
    if (g_data_0x88c738) goto label_0x019b74;
    g_data_0x88c738 = DYCallSDK(objc_getClass, "AWELeftSideBarEntranceView");
    r4 = DYCallSDK(objc_opt_isKindOfClass, r1, DYCallSDK(objc_getClass, "AWELeftSideBarEntranceView"));
    if ((r4 & 1)) goto label_0x019bc0;
    if (g_data_0x88c740) goto label_0x019bac;
    g_data_0x88c740 = DYCallSDK(objc_getClass, "AWELeftSideBarBaseCollectionViewCell");
    r5 = DYCallSDK(objc_opt_isKindOfClass, r1, DYCallSDK(objc_getClass, "AWELeftSideBarBaseCollectionViewCell"));
    if (!(r5 & 1)) goto label_0x019bd0;

label_0x019bc0: ;
    goto label_0x019bd8;

label_0x019bd0: ;
    if (!(1 & 1)) goto label_0x019c04;
    r6 = DYMsg(r1, @selector(superview));
    if (r6) goto label_0x019ae8;

label_0x019bfc: ;
    goto label_0x019c14;

label_0x019c04: ;
    if (!arg1) goto label_0x019c14;
    *arg1 = r6;
    return 0;

label_0x019ae8: ;
label_0x019b04: ;
label_0x019b40: ;
label_0x019b74: ;
label_0x019bac: ;
label_0x019bd8: ;
label_0x019c14: ;
    return (DYVal)DYVal();
}

// [0x019c28..0x019c44] // GlobalBlock struct @ 0x7398c8 | Keys: DYInsTopBarRemoveBadge
DYVal __global_block_invoke_0x019c28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x0198a8(@"DYInsTopBarRemoveBadge", @"移除顶栏未读红点", @"首页顶栏各频道上的红点、数字与文字角标（如「关注」右上角的「直播」）都不显示。只是不显示，未读状态不变；关闭后立即恢复。", arg3);
}

// [0x019c44..0x019c60] // GlobalBlock struct @ 0x7398a8 | Keys: DYInsTabBarRemoveBadge
DYVal __global_block_invoke_0x019c44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x0198a8(@"DYInsTabBarRemoveBadge", @"屏蔽底栏红点与数字角标", @"底栏各按钮上的红点、99+ 数字与文字角标全部不显示，Ins 悬浮液态底栏与原生底栏同步生效；关闭后立即恢复。", arg3);
}

// [0x019ce4..0x01a234] // Keys: DYInsVideoHighestQuality | Refs: NSArray, NSString, NSUserDefaults
DYVal hook_or_fn_0x019ce4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49;
    DYVal local_0x40, local_0x80;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d1 = 0.0;
    r1 = (g_data_0x88c758)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x3812a4(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x019d88;
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(boolForKey:), @"DYInsVideoHighestQuality");
    if (!(r4 & 1)) goto label_0x019d88;
    if (d0 <= 0.0) goto label_0x019dac;
    r5 = DYCallSDK(CACurrentMediaTime, r3, arg1, @"DYInsVideoHighestQuality", arg3);
    if ((d0 - d1) <= 3.5) goto label_0x019dac;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x01a230;
    return r1;

label_0x019dac: ;
    r6 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(model));
    if (!(r6 & 1)) goto label_0x019dd4;
    r7 = DYMsg(r1, @selector(model));
    goto label_0x019dd8;

label_0x019dd4: ;

label_0x019dd8: ;
    r8 = hook_or_fn_0x01a248(0, @"video");
    r9 = DYCallSDK(objc_opt_respondsToSelector, r8, @selector(bitrateModels));
    if (!(r9 & 1)) goto label_0x019e1c;
    r10 = DYMsg(r8, @selector(bitrateModels));
    goto label_0x019e20;

label_0x019e1c: ;
    r11 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, 0, r11);
    if (!(r12 & 1)) goto label_0x01a1f4;
    r13 = DYMsg(0, @selector(count));
    if (!r13) goto label_0x01a1f4;
    r14 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (!r14) goto label_0x01a1fc;

label_0x019e70: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x019e80;
    r15 = DYCallSDK(objc_enumerationMutation, 0);

label_0x019e80: ;
    if (!v8[0]) goto label_0x01a1d8;
    r16 = hook_or_fn_0x01a248(v8[0], @"playAddr");
    r17 = hook_or_fn_0x01a248(r16, @"originURLList");
    r18 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, r17, r18);
    if (!(r19 & 1)) goto label_0x019ed4;
    r20 = DYMsg(r17, @selector(count));
    if (r20) goto label_0x019f08;

label_0x019ed4: ;
    r21 = hook_or_fn_0x01a248(r16, @"urlList");
    r22 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r23 = DYCallSDK(objc_opt_isKindOfClass, r21, r22);
    if (!(r23 & 1)) goto label_0x01a03c;
    r24 = DYMsg(r21, @selector(count));
    if (!r24) goto label_0x01a03c;
    r25 = hook_or_fn_0x01a248(v8[0], @"isH265");
    r26 = DYMsg(r25, @selector(longLongValue));
    if (r26 > 1) goto label_0x01a1d8;
    r27 = hook_or_fn_0x01a248(v8[0], @"playAddr");
    r28 = hook_or_fn_0x01a248(r27, @"imageWidth");
    r29 = DYMsg(r28, @selector(longLongValue));
    r30 = hook_or_fn_0x01a248(r27, @"imageHeight");
    r31 = DYMsg(r30, @selector(longLongValue));
    if (r29 >= 1) goto label_0x01a048;
    r32 = hook_or_fn_0x01a248(v8[0], @"gearName");
    r33 = DYMsg(objc_getClass("NSString"), @selector(class));
    r34 = DYCallSDK(objc_opt_isKindOfClass, r32, r33);
    if (!(r34 & 1)) goto label_0x01a148;
    r35 = DYMsg(r32, @selector(length));
    if (!r35) goto label_0x01a148;
    r36 = DYMsg(r32, @selector(containsString:), @"2160");
    if ((r36 & 1)) goto label_0x01a14c;
    r37 = DYMsg(r32, @selector(containsString:), @"4k");
    if ((r37 & 1)) goto label_0x01a14c;
    r38 = DYMsg(r32, @selector(containsString:), @"4K");
    if (!(r38 & 1)) goto label_0x01a054;
    goto label_0x01a14c;
    goto label_0x01a1d4;

label_0x01a048: ;
    goto label_0x01a150;

label_0x01a054: ;
    r39 = DYMsg(r32, @selector(containsString:), @"1440");
    if ((r39 & 1)) goto label_0x01a14c;
    r40 = DYMsg(r32, @selector(containsString:), @"2k");
    if ((r40 & 1)) goto label_0x01a14c;
    r41 = DYMsg(r32, @selector(containsString:), @"2K");
    if ((r41 & 1)) goto label_0x01a14c;
    r42 = DYMsg(r32, @selector(containsString:), @"1080");
    if (!(r42 & 1)) goto label_0x01a0c8;
    goto label_0x01a14c;

label_0x01a0c8: ;
    r43 = DYMsg(r32, @selector(containsString:), @"720");
    if (!(r43 & 1)) goto label_0x01a0e8;
    goto label_0x01a14c;

label_0x01a0e8: ;
    r44 = DYMsg(r32, @selector(containsString:), @"540");
    if (!(r44 & 1)) goto label_0x01a108;
    goto label_0x01a14c;

label_0x01a108: ;
    r45 = DYMsg(r32, @selector(containsString:), @"480");
    if (!(r45 & 1)) goto label_0x01a128;
    goto label_0x01a14c;

label_0x01a128: ;
    r46 = DYMsg(r32, @selector(containsString:), @"360");
    if (!(r46 & 1)) goto label_0x01a148;
    goto label_0x01a14c;

label_0x01a148: ;
    r47 = hook_or_fn_0x01a248(v8[0], @"bitrate");
    r48 = DYMsg(r47, @selector(longLongValue));
    if (!0) goto label_0x01a1b8;
    if (0 != v8) goto label_0x01a1b4;
    if (r48 != v8) goto label_0x01a1b4;
    if (v8 < (r26 == 1)) goto label_0x01a1b8;

label_0x01a1a8: ;
    goto label_0x01a1d8;

label_0x01a1b4: ;
    if (v8 <= (r26 == 1)) goto label_0x01a1a8;
    if ((0 + 1) < r14) goto label_0x019e74;
    r49 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (r49) goto label_0x019e70;
    goto label_0x01a200;

label_0x01a1f4: ;
    goto label_0x01a20c;

label_0x01a1fc: ;
    goto label_0x019d90;

label_0x01a230: ;

label_0x019d88: ;
label_0x019d90: ;
label_0x019e20: ;
label_0x019e74: ;
label_0x019f08: ;
label_0x01a03c: ;
label_0x01a14c: ;
label_0x01a150: ;
label_0x01a1b8: ;
label_0x01a1d4: ;
label_0x01a1d8: ;
label_0x01a200: ;
label_0x01a20c: ;
    return (DYVal)DYVal();
}

// [0x01a234..0x01a248] // GlobalBlock struct @ 0x739928 | Keys: DYInsVideoHighestQuality
DYVal __global_block_invoke_0x01a234(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsVideoHighestQuality", @"提高视频画质", 0, arg3);
}

// [0x01a248..0x01a2f0] // Refs: NSNull
DYVal hook_or_fn_0x01a248(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal w1;
    if (!arg0) goto label_0x01a2d4;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x01a2d4;
    r2 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    if (!r2) goto label_0x01a2d4;
    r3 = DYCallSDK(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x01a2d4;
    r4 = DYMsg(arg0, @selector(valueForKey:), arg1);
    if (!r4) goto label_0x01a2b8;
    r5 = DYMsg(objc_getClass("NSNull"), @selector(null));
    goto label_0x01a2bc;

label_0x01a2b8: ;
    goto label_0x01a2d8;
    if (w1 != 1) goto label_0x01a2ec;
    r6 = DYCallSDK(objc_begin_catch, r4);
    r7 = DYCallSDK(objc_end_catch, r6);

label_0x01a2d4: ;
    return 0;

label_0x01a2ec: ;
    r8 = __Unwind_Resume();

label_0x01a2bc: ;
label_0x01a2d8: ;
    return (DYVal)DYVal();
}

// [0x01a350..0x01a488] // Refs: UITableViewCell
DYVal hook_or_fn_0x01a350(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v3, v30;
    double d9 = 0.0;
    if (!arg0) goto label_0x01a478;
    r1 = hook_or_fn_0x020708(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x01a478;
    r2 = hook_or_fn_0x0202a8(r1, v30, arg2, arg3);
    if (!r2) goto label_0x01a478;
    r3 = DYMsg(arg0, @selector(superview));
    r4 = DYMsg(objc_getClass("UITableViewCell"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg0, r4, arg2, arg3);
    if (!r3) goto label_0x01a404;

label_0x01a3b8: ;
    if (0 > 15) goto label_0x01a404;
    r6 = DYCallSDK(objc_opt_isKindOfClass, r3, r2);
    if ((r6 & 1)) goto label_0x01a408;
    r7 = DYMsg(objc_getClass("UITableViewCell"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r3, r7);
    if (!(r8 & 1)) goto label_0x01a3e4;

label_0x01a3e4: ;
    r9 = DYMsg(r3, @selector(superview));
    if (r9) goto label_0x01a3b8;

label_0x01a404: ;
    if (!r9) goto label_0x01a46c;
    r10 = DYCallSDK(objc_opt_isKindOfClass, r9, r2);
    if (!(r10 & 1)) goto label_0x01a470;
    if (!r3) goto label_0x01a470;
    r11 = hook_or_fn_0x0200e0(r9, r2);
    if (!r11) goto label_0x01a464;
    r12 = DYMsg(r11, @selector(doubleValue));
    r13 = DYMsg(r3, @selector(convertPoint:toView:), arg0, v3);
    r14 = DYMsg(arg0, @selector(bounds));
    r15 = DYCallSDK(CGRectGetMaxY, r14, r2, arg0);
    if ((0.0 - d9) <= 0.5) goto label_0x01a464;
    r16 = DYMsg(arg0, @selector(bounds));
    r17 = DYCallSDK(CGRectGetHeight, r16, r2, arg0);
    goto label_0x01a470;

label_0x01a46c: ;
    return arg0;

label_0x01a408: ;
label_0x01a464: ;
label_0x01a470: ;
label_0x01a478: ;
    return (DYVal)DYVal();
}

// [0x01a488..0x01a5e0] // Refs: NSHashTable, NSNumber
DYVal hook_or_fn_0x01a488(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0xf;
    DYVal v30;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(arg0, @selector(superview));
    if (!r1) goto label_0x01a5d4;
    r2 = hook_or_fn_0x01a5e0(arg0, &local_0xf, v30, arg3);
    if (!r2) goto label_0x01a5ac;
    if (d8 <= 0.0) goto label_0x01a5c8;
    r3 = DYCallSDK(objc_getAssociatedObject, r2, 0x88bdbb, v30, arg3);
    if (r3) goto label_0x01a560;
    r4 = DYMsg(r2, @selector(constant));
    r5 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r6 = DYCallSDK(objc_setAssociatedObject, r2, 0x88bdbb, r5, 1);
    if (g_data_0x88c768) goto label_0x01a55c;
    r7 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88c768 = r7;
    r8 = DYMsg(g_data_0x88c768, @selector(addObject:), r2);
    r9 = DYMsg(r5, @selector(doubleValue));
    r10 = DYMsg(r2, @selector(constant));
    if (d0 <= 0.5) goto label_0x01a5a4;
    r11 = DYMsg(r2, @selector(setConstant:), r2);
    *((0x891d38 + (arg1 << 4)) + 0x340) = ((0x891d38 + (arg1 << 4))[0x340] + 1);
    goto label_0x01a5d0;

label_0x01a5ac: ;
    if (d8 <= 0.0) goto label_0x01a5d0;
    g_data_0x88c760 = (g_data_0x88c760 + 1);
    goto label_0x01a5d0;

label_0x01a5c8: ;
    r12 = hook_or_fn_0x01a7b4(r2);

label_0x01a5d4: ;
    return arg0;

label_0x01a55c: ;
label_0x01a560: ;
label_0x01a5a4: ;
label_0x01a5d0: ;
    return (DYVal)DYVal();
}

// [0x01a5e0..0x01a7b4] // Refs: UICollectionViewCell, UITableViewCell
DYVal hook_or_fn_0x01a5e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8, w8;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(arg0, @selector(superview));
    if (!r1) goto label_0x01a770;
    r2 = DYMsg(r1, @selector(constraints));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r3) goto label_0x01a72c;

label_0x01a640: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x01a650;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg((*DYVal(v8))[0], @selector(isActive));
    if (!r5) goto label_0x01a718;
    r6 = DYMsg((*DYVal(v8))[0], @selector(relation));
    if (r6) goto label_0x01a718;
    r7 = DYMsg((*DYVal(v8))[0], @selector(firstAttribute));
    if (r7 != 4) goto label_0x01a718;
    r8 = DYMsg((*DYVal(v8))[0], @selector(secondAttribute));
    if (r8 != 4) goto label_0x01a718;
    r9 = DYMsg((*DYVal(v8))[0], @selector(multiplier));
    if (d0 != d8) goto label_0x01a718;
    r10 = DYMsg((*DYVal(v8))[0], @selector(firstItem));
    if (r10 == arg0) goto label_0x01a6b8;
    goto label_0x01a6d8;

label_0x01a6b8: ;
    r11 = DYMsg((*DYVal(v8))[0], @selector(secondItem));
    if (r11 == r1) goto label_0x01a778;

label_0x01a6d8: ;
    r12 = DYMsg((*DYVal(v8))[0], @selector(firstItem));
    if (r12 == r1) goto label_0x01a6f8;
    goto label_0x01a718;

label_0x01a6f8: ;
    r13 = DYMsg((*DYVal(v8))[0], @selector(secondItem));
    if (r13 == arg0) goto label_0x01a780;
    if ((0 + 1) < r3) goto label_0x01a644;
    r14 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r14) goto label_0x01a640;
    r15 = DYMsg(objc_getClass("UITableViewCell"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r1, r15, &local_0x10, &local_0x50);
    if ((r16 & 1)) goto label_0x01a770;
    r17 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, r1, r17, &local_0x10, &local_0x50);
    if ((r18 & 1)) goto label_0x01a770;
    r19 = DYMsg(r1, @selector(superview));
    if (r19) goto label_0x01a61c;

label_0x01a770: ;
    goto label_0x01a794;

label_0x01a778: ;
    goto label_0x01a784;

label_0x01a780: ;

label_0x01a784: ;
    *arg1 = w8;
    if (stack_chk_guard != v8) goto label_0x01a7b0;
    return 0;

label_0x01a7b0: ;

label_0x01a61c: ;
label_0x01a644: ;
label_0x01a650: ;
label_0x01a718: ;
label_0x01a72c: ;
label_0x01a794: ;
    return (DYVal)DYVal();
}

// [0x01a7b4..0x01a814]
DYVal hook_or_fn_0x01a7b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bdbb, arg2, arg3);
    if (!r1) goto label_0x01a804;
    r2 = DYMsg(r1, @selector(doubleValue));
    r3 = DYMsg(arg0, @selector(setConstant:), arg2);
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdbb, 0, 1);
    r5 = DYMsg(g_data_0x88c768, @selector(removeObject:), arg0);
    return arg0;

label_0x01a804: ;
    return (DYVal)DYVal();
}

// [0x01a814..0x01a870]
DYVal hook_or_fn_0x01a814(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0xf;
    r1 = hook_or_fn_0x01a5e0(arg0, &local_0xf, arg2, arg3);
    if (!r1) goto label_0x01a85c;
    r2 = DYCallSDK(objc_getAssociatedObject, r1, 0x88bdbb, arg2, arg3);
    goto label_0x01a860;

label_0x01a85c: ;
    return 0;

label_0x01a860: ;
    return (DYVal)DYVal();
}

// [0x01a870..0x01a9fc] // Refs: DKFeedCardBackdropView, NSHashTable
DYVal hook_or_fn_0x01a870(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x01a9f0;
    r1 = hook_or_fn_0x01a9fc(arg0, arg1, v30, arg3);
    if (d8 <= 0.0) goto label_0x01a8e8;
    if (!r1) goto label_0x01a8fc;
    r2 = DYMsg(arg0, @selector(subviews));
    r3 = DYMsg(r2, @selector(firstObject));
    if (r3 == r1) goto label_0x01a968;
    r4 = DYMsg(arg0, @selector(insertSubview:atIndex:), r1, 0);
    goto label_0x01a968;
    r5 = DYMsg(r1, @selector(removeFromSuperview));
    r6 = DYMsg(g_data_0x88c770, @selector(removeObject:), arg0);
    goto label_0x01a9ec;

label_0x01a8fc: ;
    r7 = DYMsg(DYMsg(objc_getClass("DKFeedCardBackdropView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r8 = DYMsg(r7, @selector(setUserInteractionEnabled:), 0);
    r9 = DYMsg(r7, @selector(setContentMode:), 0);
    r10 = DYMsg(r7, @selector(setHidden:), 1);
    r11 = DYMsg(arg0, @selector(insertSubview:atIndex:), r7, 0);
    if (g_data_0x88c770) goto label_0x01a950;
    r12 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88c770 = r12;
    r13 = DYMsg(g_data_0x88c770, @selector(addObject:), arg0);
    *((0x891d38 + (r2 << 4)) + 0x348) = ((0x891d38 + (r2 << 4))[0x348] + 1);
    r14 = DYMsg(arg0, @selector(bounds));
    r15 = DYCallSDK(CGRectGetMaxY, r14, arg0, 0);
    r16 = DYMsg(r7, @selector(contentBottom));
    if (d0 != (d0 - d8)) goto label_0x01a9a4;
    r17 = DYMsg(r7, @selector(sourceBounds));
    r18 = DYMsg(arg0, @selector(bounds));
    r19 = DYCallSDK(CGRectEqualToRect, r18, arg0, 0);
    if ((r19 & 1)) goto label_0x01a9ec;
    r20 = DYMsg(r7, @selector(setContentBottom:), arg0);
    r21 = DYMsg(arg0, @selector(bounds));
    r22 = DYMsg(r7, @selector(setSourceBounds:), arg0);
    r23 = DYMsg(r7, @selector(setImage:), 0);
    r24 = DYMsg(r7, @selector(setHidden:), 1);
    r25 = DYMsg(arg0, @selector(bounds));
    r26 = DYCallSDK(CGRectGetMinX, r25, 1, 0);
    r27 = DYMsg(arg0, @selector(bounds));
    r28 = DYCallSDK(CGRectGetWidth, r27, 1, 0);
    r29 = DYMsg(r7, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r30 = hook_or_fn_0x01aa90(arg0, 1, 0);

label_0x01a9f0: ;
    return arg0;

label_0x01a8e8: ;
label_0x01a950: ;
label_0x01a968: ;
label_0x01a9a4: ;
label_0x01a9ec: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKFeedCardBackdropView

@implementation DKFeedCardBackdropView

// [0x01a2f0..0x01a2fc]
- (BOOL)samplePending {
    return self->_samplePending;
}

// [0x01a2fc..0x01a308]
- (void)setSamplePending:(BOOL)samplePending {
    self->_samplePending = samplePending;
    return;
}

// [0x01a308..0x01a314]
- (BOOL)resamplePending {
    return self->_resamplePending;
}

// [0x01a314..0x01a320]
- (void)setResamplePending:(BOOL)resamplePending {
    self->_resamplePending = resamplePending;
    return;
}

// [0x01a320..0x01a32c]
- (double)contentBottom {
    return self->_contentBottom;
}

// [0x01a32c..0x01a338]
- (void)setContentBottom:(double)contentBottom {
    self->_contentBottom = contentBottom;
    return;
}

// [0x01a338..0x01a344]
- (CGRect)sourceBounds {
    return self->_sourceBounds;
}

// [0x01a344..0x01a350]
- (void)setSourceBounds:(CGRect)sourceBounds {
    self->_sourceBounds = sourceBounds;
    return;
}

@end
