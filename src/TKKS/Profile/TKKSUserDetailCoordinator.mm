// ============================================================================
//  TKKSUserDetailCoordinator.mm
//  Subsystem : TKKS / Profile
//  Hierarchy : TKKSUserDetailCoordinator : NSObject <TKKSUserDetailNavBarDelegate, TKKSUserDetailHeaderDelegate, TKKSProfileTabPillBarDelegate>
//  Layout    : Binary Class @ 0x881380 | Instance Size: 352 bytes
//  Members   : 46 ivars, 50 properties, 143 methods, 25 helper/hook funcs
//  Class Refs: AWENormalModeTabBarGeneralButton, AWEProfileExtensionAreaHelper, AWEProfileKMPCardEntryBridge, AWERouter, DKPromptContent, NSArray, NSCharacterSet, NSDictionary (+40 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x0e2b18..0x0e2b98] // Refs: TKKSConfig, TKKSTabBarHook
DYVal hook_or_fn_0x0e2b18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0) goto label_0x0e2b8c;
    if ((g_data_0x88bdec & 1)) goto label_0x0e2b8c;
    (*DYVal(0x88d120)) = /* weak */ arg0;
    r1 = hook_or_fn_0x0e0cdc(arg0, arg0, arg2, arg3);
    if (!r1) goto label_0x0e2b84;
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(homeDockEnabled));
    if (!r3) goto label_0x0e2b84;
    r4 = DYMsg(r1, @selector(scheduleDock));
    goto label_0x0e2b88;
    r5 = DYMsg(objc_getClass("TKKSTabBarHook"), @selector(applyFloatingGlassStyleToTabBar:), arg0);

label_0x0e2b8c: ;
    return arg0;

label_0x0e2b84: ;
label_0x0e2b88: ;
    return (DYVal)DYVal();
}

// [0x0e2b98..0x0e2c14] // Refs: TKKSConfig, TKKSTabBarHook
DYVal hook_or_fn_0x0e2b98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0) goto label_0x0e2c08;
    if ((g_data_0x88bdec & 1)) goto label_0x0e2c08;
    (*DYVal(0x88d120)) = /* weak */ arg0;
    r1 = hook_or_fn_0x0e0cdc(arg0, arg0, arg2, arg3);
    if (!r1) goto label_0x0e2c00;
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(homeDockEnabled));
    if (!r3) goto label_0x0e2c00;
    r4 = DYMsg(r1, @selector(sync));
    goto label_0x0e2c04;
    r5 = DYMsg(objc_getClass("TKKSTabBarHook"), @selector(applyFloatingGlassStyleToTabBar:), arg0);

label_0x0e2c08: ;
    return arg0;

label_0x0e2c00: ;
label_0x0e2c04: ;
    return (DYVal)DYVal();
}

// [0x0e2c14..0x0e2c6c] // GlobalBlock struct @ 0x73d2e8 | Refs: TKKSTabBarHook
DYVal __global_block_invoke_0x0e2c14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    if ((*DYVal(0x88d120))) goto label_0x0e2c40;
    r1 = hook_or_fn_0x0e0d70(g_data_0x88d150, arg1, arg2, arg3);
    if (!r1) goto label_0x0e2c64;

label_0x0e2c40: ;
    (*DYVal(0x88d120)) = /* weak */ v0;
    r2 = DYMsg(objc_getClass("TKKSTabBarHook"), @selector(applyFloatingGlassStyleToTabBar:), v0);
    r3 = DYMsg(v0, @selector(setNeedsLayout));
    r4 = DYMsg(v0, @selector(layoutIfNeeded));
    return v0;

label_0x0e2c64: ;
    return v0;
}

// [0x0e2c6c..0x0e2d38] // Refs: TKKSConfig
DYVal hook_or_fn_0x0e2c6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if ((g_data_0x88bded & 1)) goto label_0x0e2ca8;
    r1 = DYMsg(g_data_0x88d138, @selector(superview));
    if (!r1) goto label_0x0e2d2c;

label_0x0e2ca8: ;
    g_data_0x88bded = 0;
    (*DYVal(0x88d140)) = /* weak */ 0;
    (*DYVal(0x88d148)) = /* weak */ 0;
    r2 = DYMsg(g_data_0x88d138, @selector(setHidden:), 1);
    r3 = DYMsg(g_data_0x88d138, @selector(removeFromSuperview));
    g_data_0x88d138 = 0;
    if (!(*DYVal(0x88d120))) goto label_0x0e2d2c;
    r4 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r5 = DYMsg(r4, @selector(homeDockEnabled));
    if (!r5) goto label_0x0e2d2c;
    r6 = DYCallSDK(objc_getAssociatedObject, (*DYVal(0x88d120)), g_data_0x88b388, 1);
    if (!r6) goto label_0x0e2d28;
    r7 = DYMsg(r6, @selector(sync));

label_0x0e2d2c: ;
    return arg0;

label_0x0e2d28: ;
    return (DYVal)DYVal();
}

// [0x0e2d38..0x0e3d18] // Refs: NSDictionary, TKKSConfig, TKKSRuntime, UIColor
DYVal hook_or_fn_0x0e2d38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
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
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220;
    DYVal local_0xc8;
    DYVal stack_chk_guard, v0, v2, v29, v3, v30, v4, v5, v9;
    double d0 = 0.0, d1 = 0.0, d14 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(homeDockEnabled));
    if (!(r2 & 1)) goto label_0x0e3cf4;
    if (!(*DYVal(0x88d120))) goto label_0x0e3cf8;
    r3 = DYCallSDK(objc_getAssociatedObject, (*DYVal(0x88d120)), g_data_0x88b388, arg2, v30);
    if (!r3) goto label_0x0e3cf4;
    r4 = DYMsg(r3, @selector(applied));
    if (!r4) goto label_0x0e3cf4;
    if (!arg1) goto label_0x0e2dc0;
    goto label_0x0e2de8;

label_0x0e2dc0: ;
    r5 = DYMsg(arg0, @selector(viewControllers));
    r6 = DYMsg(r5, @selector(firstObject));
    if (!r6) goto label_0x0e3cf0;
    r7 = DYMsg(r6, @selector(isViewLoaded));
    if (!r7) goto label_0x0e3cf0;
    r8 = DYMsg(r6, @selector(view));
    if (!r8) goto label_0x0e3cf0;
    r9 = DYMsg(r6, @selector(view));
    r10 = DYMsg(r9, @selector(bounds));
    r11 = DYCallSDK(CGRectGetWidth, r10);
    r12 = DYMsg(r9, @selector(bounds));
    r13 = DYCallSDK(CGRectGetHeight, r12);
    if (d8 > 80) goto label_0x0e3cec;
    r14 = DYMsg((*DYVal(0x88d120)), @selector(bounds));
    r15 = DYCallSDK(CGRectGetHeight, r14);
    if (200 <= 30) goto label_0x0e2e70;
    r16 = DYMsg((*DYVal(0x88d120)), @selector(bounds));
    r17 = DYCallSDK(CGRectGetHeight, r16);
    goto label_0x0e2e80;
    r18 = DYMsg(r9, @selector(safeAreaInsets));
    r19 = DYMsg(g_data_0x88d138, @selector(removeFromSuperview));
    r20 = DYMsg(r3, @selector(bar));
    if (!r20) goto label_0x0e2f38;
    r21 = DYMsg(r3, @selector(applied));
    if (!r21) goto label_0x0e2f38;
    r22 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 30, d2, d3));
    r23 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r24 = DYMsg(r22, @selector(setBackgroundColor:), r23);
    r25 = DYMsg(r22, @selector(setUserInteractionEnabled:), 0);
    r26 = DYMsg(r22, @selector(setClipsToBounds:), 0);
    r27 = DYMsg(r3, @selector(lastDockLightMode));
    if (!(r27 & 1)) goto label_0x0e2f40;
    r28 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    goto label_0x0e2f4c;

label_0x0e2f38: ;
    goto label_0x0e3c08;

label_0x0e2f40: ;
    r29 = DYMsg(v0, @selector(whiteColor));

label_0x0e2f4c: ;
    r30 = DYMsg(v0, @selector(colorWithAlphaComponent:), v2);
    r31 = DYMsg(r3, @selector(idleCollapsed));
    if (!r31) goto label_0x0e2fac;
    r32 = DYMsg(r3, @selector(idleCollapseBtn));
    if (!r32) goto label_0x0e2fac;
    r33 = DYMsg(r3, @selector(idleCollapseBtn));
    r34 = DYMsg(r33, @selector(isHidden));
    if (!(r34 & 1)) goto label_0x0e3260;
    r35 = DYMsg(r3, @selector(systemDock));
    r36 = DYMsg(r35, @selector(activePlatter));
    if (!r36) goto label_0x0e307c;
    r37 = DYMsg(r3, @selector(systemDock));
    r38 = DYMsg(r37, @selector(activePlatter));
    r39 = DYMsg(r38, @selector(isDescendantOfView:), r20);
    if (!r39) goto label_0x0e3080;
    r40 = DYMsg(r3, @selector(systemDock));
    r41 = DYMsg(r40, @selector(activePlatter));
    r42 = DYMsg(r3, @selector(systemDock));
    r43 = DYMsg(r42, @selector(activePlatter));
    r44 = DYMsg(r43, @selector(bounds));
    r45 = DYMsg(r41, @selector(convertRect:toView:), r20, v3);
    r46 = DYCallSDK(CGRectIsEmpty, r40, r20);
    if ((r46 & 1)) goto label_0x0e3098;
    r47 = DYCallSDK(CGRectIsNull, r46, r20);
    if (!r47) goto label_0x0e30b4;

label_0x0e3098: ;
    r48 = DYMsg(r3, @selector(navigation));
    r49 = DYMsg(r48, @selector(frame));
    r50 = DYCallSDK(CGRectIsEmpty, r48);
    if ((r50 & 1)) goto label_0x0e3978;
    r51 = DYCallSDK(CGRectGetWidth, r50);
    if (d0 <= 60) goto label_0x0e3978;
    r52 = hook_or_fn_0x0dd384(r51);
    r53 = DYMsg(r52, @selector(setOverrideUserInterfaceStyle:), ((r27 != 0) ? 1 : (1 + 1)));
    r54 = DYMsg(r52, @selector(setFrame:), CGRectMake(d0, 60, d2, d3));
    r55 = DYCallSDK(CGRectGetHeight, r54, ((r27 != 0) ? 1 : (1 + 1)));
    r56 = DYMsg(r52, @selector(setCornerRadius:), (d0 * 0.5));
    r57 = DYMsg(r22, @selector(addSubview:), r52);
    r58 = DYMsg(r3, @selector(systemTabChoices));
    r59 = DYMsg(r58, @selector(count));
    if (!r59) goto label_0x0e396c;
    r60 = DYMsg(r3, @selector(systemDock));
    r61 = DYMsg(r60, @selector(selectedItem));
    if (!r61) goto label_0x0e31b8;
    r62 = DYMsg(r3, @selector(systemDock));
    r63 = DYMsg(r62, @selector(items));
    r64 = DYMsg(r3, @selector(systemDock));
    r65 = DYMsg(r64, @selector(selectedItem));
    r66 = DYMsg(r63, @selector(indexOfObjectIdenticalTo:), r65);
    if (r66 != 9223372036854775807) goto label_0x0e32e4;

label_0x0e31b8: ;

label_0x0e31bc: ;
    r67 = DYMsg(r3, @selector(tabController));
    r68 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r67, @[@"selectedIndex"], 0);
    r69 = DYCallSDK(CGRectGetWidth, r67, r67, @[@"selectedIndex"]);
    r70 = DYCallSDK(CGRectGetHeight, r69, r67, @[@"selectedIndex"]);
    if (((((r68 > r59) ? DYVal(r68 ) : DYVal(-1)) >> 63) & 1)) goto label_0x0e34d4;
    if (((r68 > r59) ? DYVal(r68 ) : DYVal(-1)) >= r59) goto label_0x0e34d4;
    r71 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake((d0 + -8), 3, d2, d3));
    if (!r27) goto label_0x0e3470;
    goto label_0x0e347c;

label_0x0e3260: ;
    r72 = DYMsg(r3, @selector(idleCollapseBtn));
    r73 = DYMsg(r72, @selector(frame));
    r74 = DYCallSDK(CGRectIsEmpty, r72);
    if ((r74 & 1)) goto label_0x0e3bf4;
    r75 = hook_or_fn_0x0dd384(r74);
    r76 = DYMsg(r75, @selector(setOverrideUserInterfaceStyle:), ((r27 != 0) ? 1 : (1 + 1)));
    r77 = DYMsg(r75, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r78 = DYCallSDK(CGRectGetHeight, r77, ((r27 != 0) ? 1 : (1 + 1)));
    r79 = DYMsg(r75, @selector(setCornerRadius:), (d0 * 0.5));
    r80 = DYMsg(r22, @selector(addSubview:), r75);
    r81 = DYMsg(r3, @selector(idleCollapseAvatarView));
    r82 = DYMsg(r81, @selector(isHidden));
    if (!r82) goto label_0x0e32ec;
    goto label_0x0e33cc;

label_0x0e32e4: ;
    if (((((r68 > r59) ? DYVal(r68 ) : DYVal(-1)) >> 63) & 1)) goto label_0x0e31bc;
    goto label_0x0e31f8;

label_0x0e32ec: ;
    r83 = DYMsg(r3, @selector(idleCollapseAvatarView));
    r84 = DYMsg(r83, @selector(image));
    if (!r84) goto label_0x0e33cc;
    r85 = DYMsg(r3, @selector(idleCollapseAvatarView));
    r86 = DYMsg(r85, @selector(frame));
    r87 = DYCallSDK(CGRectIsEmpty, r85);
    if (!r87) goto label_0x0e3358;
    r88 = DYCallSDK(CGRectInset, r87);
    r89 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r90 = DYMsg(r3, @selector(idleCollapseAvatarView));
    r91 = DYMsg(r90, @selector(image));
    r92 = DYMsg(r89, @selector(setImage:), r91);
    r93 = DYMsg(r89, @selector(setContentMode:), 2);
    r94 = DYMsg(r89, @selector(setClipsToBounds:), 1);
    r95 = DYMsg(r89, @selector(bounds));
    r96 = DYCallSDK(CGRectGetWidth, r95, 1);
    r97 = DYMsg(r89, @selector(layer));
    r98 = DYMsg(r97, @selector(setCornerRadius:), 0.0);
    goto label_0x0e344c;

label_0x0e33cc: ;
    r99 = DYMsg(r3, @selector(idleCollapseIconView));
    r100 = DYMsg(r99, @selector(image));
    if (!r100) goto label_0x0e3bf0;
    r101 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r102 = DYMsg(r101, @selector(setAutoresizingMask:), 18);
    r103 = DYMsg(r3, @selector(idleCollapseIconView));
    r104 = DYMsg(r103, @selector(image));
    r105 = DYMsg(r101, @selector(setImage:), r104);
    r106 = DYMsg(r101, @selector(setContentMode:), 4);
    r107 = DYMsg(r101, @selector(setTintColor:), v0);

label_0x0e344c: ;
    r108 = DYMsg(r75, @selector(contentView));
    r109 = DYMsg(r108, @selector(addSubview:), r101);
    goto label_0x0e3bec;

label_0x0e3470: ;

label_0x0e347c: ;
    r110 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r111 = DYMsg(r101, @selector(setBackgroundColor:), r110);
    r112 = DYMsg(r101, @selector(layer));
    r113 = DYMsg(r112, @selector(setCornerRadius:), 0.5);
    r114 = DYMsg(r52, @selector(contentView));
    r115 = DYMsg(r114, @selector(addSubview:), r101);

label_0x0e34d4: ;
    r116 = DYMsg(r3, @selector(systemTabShowsTitles));

label_0x0e353c: ;
    if (r59 == 0) goto label_0x0e396c;
    r117 = DYMsg(r58, @selector(objectAtIndexedSubscript:), 0);
    r118 = DYMsg(r3, @selector(systemDock));
    r119 = DYMsg(r118, @selector(items));
    r120 = DYMsg(r119, @selector(count));
    if (0 >= r120) goto label_0x0e35f8;
    r121 = DYMsg(r3, @selector(systemDock));
    r122 = DYMsg(r121, @selector(items));
    r123 = DYMsg(r122, @selector(objectAtIndexedSubscript:), 0);
    if (r108 != 0) goto label_0x0e3600;
    r124 = DYMsg(r123, @selector(selectedImage));
    if (!r124) goto label_0x0e3614;
    goto label_0x0e3648;

label_0x0e35f8: ;
    goto label_0x0e3658;

label_0x0e3600: ;
    r125 = DYMsg(v0, @selector(image));
    goto label_0x0e3630;

label_0x0e3614: ;
    r126 = DYMsg(r123, @selector(image));
    if (r108 != 0) goto label_0x0e3648;
    if (r126) goto label_0x0e3684;

label_0x0e3658: ;
    r127 = hook_or_fn_0x0dc01c(r117, r116, (r108 == 0), r27);
    if (!r127) goto label_0x0e3960;
    r128 = DYMsg(r127, @selector(size));
    r129 = DYMsg(r127, @selector(size));
    r130 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r127);
    r131 = DYMsg(r130, @selector(setTintColor:), ((r108 == 0) ? @selector(iconOnlyMode) : v9));
    r132 = DYMsg(r130, @selector(setContentMode:), 1);
    r133 = DYCallSDK(CGRectGetMidX, r132, r116, 1, r27);
    r134 = DYCallSDK(CGRectGetMidY, r133, r116, 1, r27);
    r135 = DYMsg(r130, @selector(setFrame:), CGRectMake((d14 / 1), 3, d2, d3));
    r136 = DYMsg(r52, @selector(contentView));
    r137 = DYMsg(r136, @selector(addSubview:), r130);
    r138 = DYMsg(r3, @selector(systemDock));
    r139 = DYMsg(r138, @selector(items));
    r140 = DYMsg(r139, @selector(count));
    if (0 >= r140) goto label_0x0e3954;
    r141 = DYMsg(r3, @selector(systemDock));
    r142 = DYMsg(r141, @selector(items));
    r143 = DYMsg(r142, @selector(objectAtIndexedSubscript:), 0);
    r144 = DYMsg(r143, @selector(badgeValue));
    r145 = DYMsg(r144, @selector(length));
    if (!r145) goto label_0x0e394c;
    r146 = DYMsg(r22[0xd70], @selector(shared));
    r147 = DYMsg(r146, @selector(dockHidesUnreadBadges));
    if ((r147 & 1)) goto label_0x0e394c;
    r148 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r149 = DYMsg(r148, @selector(setText:), r144);
    r150 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r144, r27);
    r151 = DYMsg(r148, @selector(setFont:), r150);
    r152 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r153 = DYMsg(r148, @selector(setTextColor:), r152);
    r154 = DYMsg(r148, @selector(setTextAlignment:), 1);
    r155 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, r27, v4, v5);
    r156 = DYMsg(r148, @selector(setBackgroundColor:), r155);
    r157 = DYMsg(r148, @selector(setClipsToBounds:), 1);
    r158 = DYMsg(r148, @selector(font));
    r159 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xa8), (v29 - 0xb0), 1);
    r160 = DYMsg(r144, @selector(sizeWithAttributes:), r159);
    r161 = DYMsg(r130, @selector(frame));
    r162 = DYCallSDK(CGRectGetMaxX, r161, r116, r159, (v29 - 0xb0));
    r163 = DYCallSDK(CGRectGetMinY, r162, r116, r159, (v29 - 0xb0));
    r164 = DYMsg(r148, @selector(setFrame:), CGRectMake(17, (17 + 1), d2, 17));
    r165 = DYMsg(r148, @selector(layer));
    r166 = DYMsg(r165, @selector(setCornerRadius:), 8.5);
    r167 = DYMsg(r52, @selector(contentView));
    r168 = DYMsg(r167, @selector(addSubview:), r148);
    goto label_0x0e353c;

label_0x0e3978: ;
    r169 = DYMsg(r3, @selector(publish));
    if (!r169) goto label_0x0e3bf4;
    r170 = DYMsg(r3, @selector(publish));
    r171 = DYMsg(r170, @selector(isHidden));
    if ((r171 & 1)) goto label_0x0e3be4;
    r172 = DYMsg(r3, @selector(publish));
    r173 = DYMsg(r172, @selector(frame));
    r174 = DYCallSDK(CGRectIsEmpty, r173);
    if ((r174 & 1)) goto label_0x0e3bf4;
    r175 = DYMsg(r3, @selector(publish));
    r176 = DYMsg(r175, @selector(frame));
    r177 = hook_or_fn_0x0dd384(r175);
    r178 = DYMsg(r177, @selector(setOverrideUserInterfaceStyle:), ((r27 != 0) ? 1 : (1 + 1)));
    r179 = DYMsg(r177, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r180 = DYCallSDK(CGRectGetHeight, r179, ((r27 != 0) ? 1 : (1 + 1)));
    r181 = DYMsg(r177, @selector(setCornerRadius:), (d0 * 0.5));
    r182 = DYMsg(r177, @selector(layoutIfNeeded));
    r183 = DYMsg(r22, @selector(addSubview:), r177);
    r184 = DYMsg(r3, @selector(publishAvatarView));
    if (!r184) goto label_0x0e3b14;
    r185 = DYMsg(r3, @selector(publishAvatarView));
    r186 = DYMsg(r185, @selector(isHidden));
    if (!(r186 & 1)) goto label_0x0e3a60;
    goto label_0x0e3b14;

label_0x0e3a60: ;
    r187 = DYMsg(r3, @selector(publishAvatarView));
    r188 = DYMsg(r187, @selector(image));
    if (!r188) goto label_0x0e3b14;
    r189 = DYCallSDK(CGRectInset, r184);
    r190 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r191 = DYMsg(r190, @selector(setAutoresizingMask:), 18);
    r192 = DYMsg(r3, @selector(publishAvatarView));
    r193 = DYMsg(r192, @selector(image));
    r194 = DYMsg(r190, @selector(setImage:), r193);
    r195 = DYMsg(r190, @selector(setContentMode:), 2);
    r196 = DYMsg(r190, @selector(setClipsToBounds:), 1);
    r197 = DYCallSDK(CGRectGetWidth, r196, 1);
    r198 = DYMsg(r190, @selector(layer));
    r199 = DYMsg(r198, @selector(setCornerRadius:), 0.0);
    goto label_0x0e3bc4;

label_0x0e3b14: ;
    r200 = DYMsg(r3, @selector(plusGlyph));
    if (!r200) goto label_0x0e3bec;
    r201 = DYMsg(r3, @selector(plusGlyph));
    r202 = DYMsg(r201, @selector(isHidden));
    if ((r202 & 1)) goto label_0x0e3bdc;
    r203 = DYMsg(r3, @selector(plusGlyph));
    r204 = DYMsg(r203, @selector(image));
    if (!r204) goto label_0x0e3bec;
    r205 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r206 = DYMsg(r205, @selector(setAutoresizingMask:), 18);
    r207 = DYMsg(r3, @selector(plusGlyph));
    r208 = DYMsg(r207, @selector(image));
    r209 = DYMsg(r205, @selector(setImage:), r208);
    r210 = DYMsg(r205, @selector(setContentMode:), 4);
    r211 = DYMsg(r205, @selector(setTintColor:), v0);

label_0x0e3bc4: ;
    r212 = DYMsg(r177, @selector(contentView));
    r213 = DYMsg(r212, @selector(addSubview:), r205);

label_0x0e3bdc: ;
    goto label_0x0e3bf0;

label_0x0e3bec: ;
    g_data_0x88d138 = r22;
    if (!g_data_0x88d138) goto label_0x0e3cec;
    r214 = DYMsg(g_data_0x88d138, @selector(setAutoresizingMask:), 10);
    r215 = DYMsg(g_data_0x88d138, @selector(layer));
    r216 = DYMsg(r215, @selector(setZPosition:), 10);
    r217 = DYMsg(r9, @selector(addSubview:), g_data_0x88d138);
    r218 = DYMsg(r9, @selector(bringSubviewToFront:), g_data_0x88d138);
    (*DYVal(0x88d138)) = /* weak */ r9;
    if (!arg2) goto label_0x0e3c78;
    (*DYVal(0x88d148)) = /* weak */ arg2;

label_0x0e3c78: ;
    g_data_0x88bded = 1;
    g_data_0x88d160 = (g_data_0x88d160 + 1);
    r219 = hook_or_fn_0x0e3fec(arg0);
    *(v29 - 0xa8) = /* weak */ arg0;
    r220 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0xc8);
    if (stack_chk_guard != &hook_or_fn_0x0e44b0) goto label_0x0e3d14;
    return arg0;

label_0x0e3d14: ;

label_0x0e2de8: ;
label_0x0e2e70: ;
label_0x0e2e80: ;
label_0x0e2fac: ;
label_0x0e307c: ;
label_0x0e3080: ;
label_0x0e30b4: ;
label_0x0e31f8: ;
label_0x0e3358: ;
label_0x0e3630: ;
label_0x0e3648: ;
label_0x0e3684: ;
label_0x0e394c: ;
label_0x0e3954: ;
label_0x0e3960: ;
label_0x0e396c: ;
label_0x0e3be4: ;
label_0x0e3bf0: ;
label_0x0e3bf4: ;
label_0x0e3c08: ;
label_0x0e3cec: ;
label_0x0e3cf0: ;
label_0x0e3cf4: ;
label_0x0e3cf8: ;
    return (DYVal)DYVal();
}

// [0x0e3d18..0x0e3e30]
DYVal hook_or_fn_0x0e3d18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x30, local_0x60;
    DYVal v29;
    r1 = DYMsg(arg0, @selector(transitionCoordinator));
    if (!r1) goto label_0x0e3dcc;
    *(v29 - 0x48) = /* weak */ arg0;
    r2 = DYMsg(r1, @selector(animateAlongsideTransition:completion:), &local_0x60, &local_0x30);
    goto label_0x0e3e08;
    *(v29 - 0x48) = /* weak */ arg0;
    r3 = DYCallSDK(dispatch_time, 0, 0x16a65700, &local_0x60, &local_0x30);
    r4 = DYCallSDK(dispatch_after, r3, dispatch_main_q, &local_0x0, &local_0x30);

label_0x0e3e08: ;
    return arg0;
    r5 = __Unwind_Resume(arg0);

label_0x0e3dcc: ;
    return (DYVal)DYVal();
}

// [0x0e3e30..0x0e3e54]
DYVal hook_or_fn_0x0e3e30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x0e3fec(*(arg0 + 0x20), arg1, arg2, arg3);
    return *(arg0 + 0x20);
}

// [0x0e3e54..0x0e3e90]
DYVal hook_or_fn_0x0e3e54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (g_data_0x88d160 != arg0[0x28]) goto label_0x0e3e8c;
    r1 = hook_or_fn_0x0e2c6c(*(arg0 + 0x20), arg1, arg2, arg3);
    return *(arg0 + 0x20);

label_0x0e3e8c: ;
    return v0;
}

// [0x0e3e90..0x0e3f40]
DYVal hook_or_fn_0x0e3e90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    if (g_data_0x88d160 != arg0[0x28]) goto label_0x0e3eb4;
    return arg0;

label_0x0e3eb4: ;
    if (!*(v0 + 0x20)) goto label_0x0e3eec;
    r1 = DYMsg(*(v0 + 0x20), @selector(transitionCoordinator));
    if (!r1) goto label_0x0e3eec;
    r2 = hook_or_fn_0x0e3d18(*(v0 + 0x20));
    goto label_0x0e3f34;

label_0x0e3eec: ;
    if (!(*DYVal(0x88d148))) goto label_0x0e3f18;
    r3 = DYMsg((*DYVal(0x88d148)), @selector(state));
    if (r3 == 1) goto label_0x0e3f20;
    r4 = DYMsg((*DYVal(0x88d148)), @selector(state));
    if (r4 == 2) goto label_0x0e3f20;

label_0x0e3f18: ;
    r5 = hook_or_fn_0x0e3f40();
    if (!r5) goto label_0x0e3f28;
    r6 = hook_or_fn_0x0e3d18(*(v0 + 0x20));
    goto label_0x0e3f30;

label_0x0e3f28: ;
    r7 = hook_or_fn_0x0e2c6c(*(v0 + 0x20));

label_0x0e3f34: ;
    return *(v0 + 0x20);

label_0x0e3f20: ;
label_0x0e3f30: ;
    return (DYVal)DYVal();
}

// [0x0e3f40..0x0e3fec]
DYVal hook_or_fn_0x0e3f40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYCallSDK(objc_getAssociatedObject, (*DYVal(0x88d120)), g_data_0x88b388, arg2, arg3);
    r2 = DYMsg(r1, @selector(tabController));
    if (!r2) goto label_0x0e3fd4;
    r3 = DYCallSDK(NSSelectorFromString, @"navigationTransitionFlag", g_data_0x88b388, arg2, arg3);
    r4 = DYCallSDK(NSSelectorFromString, @"navigationPopTransitionFlag", g_data_0x88b388, arg2, arg3);
    r5 = DYCallSDK(objc_opt_respondsToSelector, r2, r3, arg2, arg3);
    if (!(r5 & 1)) goto label_0x0e3fb8;
    r6 = DYMsg(r2, r3, arg2);
    if ((r6 & 1)) goto label_0x0e3fcc;
    r7 = DYCallSDK(objc_opt_respondsToSelector, r2, r4, arg2, arg3);
    if (!(r7 & 1)) goto label_0x0e3fd4;
    r8 = DYMsg(r2, r4, arg2);
    if (!(r8 & 1)) goto label_0x0e3fd4;

label_0x0e3fcc: ;
    goto label_0x0e3fd8;

label_0x0e3fd4: ;
    return 0;

label_0x0e3fb8: ;
label_0x0e3fd8: ;
    return (DYVal)DYVal();
}

// [0x0e3fec..0x0e40d4]
DYVal hook_or_fn_0x0e3fec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x30;
    if (!arg0) goto label_0x0e40c0;
    r1 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r1) goto label_0x0e40c0;
    r2 = DYMsg(arg0, @selector(view));
    if (!r2) goto label_0x0e40c0;
    r3 = DYMsg(arg0, @selector(view));
    g_data_0x73d880 = &local_0x0;
    return (DYVal(&local_0x0[0x10]))(&local_0x0, r3, 0, arg3);
    r4 = __Block_object_dispose(&local_0x30, 8, 0, arg3);
    return arg0;
    r5 = __Block_object_dispose(&local_0x30, 8, 0, arg3);
    r6 = __Unwind_Resume(arg0, 8, 0, arg3);

label_0x0e40c0: ;
    return (DYVal)DYVal();
}

// [0x0e40d4..0x0e40f0]
DYVal hook_or_fn_0x0e40d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    *(arg0 + 0x28) = arg1[0x28];
    return arg1[0x28];
}

// [0x0e40f0..0x0e40f4]
DYVal hook_or_fn_0x0e40f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x28];
}

// [0x0e40f4..0x0e42cc] // Refs: UIView
DYVal hook_or_fn_0x0e40f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d8 = 0.0;
    if (!arg1) goto label_0x0e42b8;
    if (arg2 > 5) goto label_0x0e42b8;
    r1 = DYMsg(arg1, @selector(subviews));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r2) goto label_0x0e42b4;

label_0x0e415c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0e416c;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    if ((*DYVal(v8))[0] == g_data_0x88d138) goto label_0x0e42a0;
    if (!(*DYVal(0x88d120))) goto label_0x0e41f0;
    if ((*DYVal(v8))[0] == (*DYVal(0x88d120))) goto label_0x0e4298;
    r4 = DYMsg((*DYVal(v8))[0], @selector(isDescendantOfView:), (*DYVal(0x88d120)));
    if ((r4 & 1)) goto label_0x0e42a0;

label_0x0e41f0: ;
    r5 = hook_or_fn_0x0e42cc((*DYVal(v8))[0], arg0[0x20]);
    r6 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r6 & 1)) goto label_0x0e42a0;
    r7 = DYMsg((*DYVal(v8))[0], @selector(alpha));
    if (arg2 > 4) goto label_0x0e42a0;
    if (d0 <= d8) goto label_0x0e42a0;
    r8 = DYMsg((*DYVal(v8))[0], @selector(class));
    r9 = DYCallSDK(NSStringFromClass, r8, arg0[0x20]);
    r10 = DYMsg(r9, @selector(containsString:), @"TransitionView");
    if ((r10 & 1)) goto label_0x0e4278;
    r11 = DYMsg(r9, @selector(containsString:), @"WrapperView");
    if ((r11 & 1)) goto label_0x0e4278;
    r12 = DYMsg(r9, @selector(containsString:), @"LayoutContainer");
    if ((r12 & 1)) goto label_0x0e4278;
    r13 = DYMsg(objc_getClass("UIView"), @selector(class));
    r14 = DYMsg((*DYVal(v8))[0], @selector(isMemberOfClass:), r13);
    if (!r14) goto label_0x0e429c;

label_0x0e4278: ;
    r15 = (arg0[0x28][0x8][0x28][0x10])(arg0[0x28][0x8][0x28], (*DYVal(v8))[0], (arg2 + 1));
    goto label_0x0e429c;
    if ((0 + 1) < r2) goto label_0x0e4160;
    r16 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r16) goto label_0x0e415c;
    if (stack_chk_guard != arg0[0x28][0x8][0x28][0x10]) goto label_0x0e42c8;
    return r1;

label_0x0e42c8: ;

label_0x0e4160: ;
label_0x0e416c: ;
label_0x0e4298: ;
label_0x0e429c: ;
label_0x0e42a0: ;
label_0x0e42b4: ;
label_0x0e42b8: ;
    return (DYVal)DYVal();
}

// [0x0e42cc..0x0e44b0] // Refs: UIImageView
DYVal hook_or_fn_0x0e42cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    double d12 = 0.0, d13 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x0e44a0;
    if (!arg1) goto label_0x0e44a0;
    if (arg0 == g_data_0x88d138) goto label_0x0e44a0;
    if (!(*DYVal(0x88d120))) goto label_0x0e4354;
    if (arg0 == (*DYVal(0x88d120))) goto label_0x0e432c;
    r1 = DYMsg(arg0, @selector(isDescendantOfView:), (*DYVal(0x88d120)));
    if (!(r1 & 1)) goto label_0x0e4334;
    goto label_0x0e449c;
    r2 = DYMsg((*DYVal(0x88d120)), @selector(isDescendantOfView:), arg0);
    if ((r2 & 1)) goto label_0x0e44a0;
    r3 = DYMsg(arg1, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, arg1, arg0, arg3);
    r5 = DYMsg(arg1, @selector(bounds));
    r6 = DYCallSDK(CGRectGetHeight, r5, arg1, arg0, arg3);
    if (d9 > 100) goto label_0x0e44a0;
    r7 = DYMsg(arg0, @selector(class));
    r8 = DYCallSDK(NSStringFromClass, r7, arg1, arg0, arg3);
    r9 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, arg0, r9, arg0, arg3);
    if ((r10 & 1)) goto label_0x0e43d4;
    r11 = DYMsg(r8, @selector(containsString:), @"FakeTabBar");
    if ((r11 & 1)) goto label_0x0e43d4;
    r12 = DYMsg(r8, @selector(containsString:), @"Replicant");
    if ((r12 & 1)) goto label_0x0e43d4;
    r13 = DYMsg(r8, @selector(containsString:), @"Snapshot");
    if (!r13) goto label_0x0e449c;
    r14 = DYMsg(arg0, @selector(isHidden));
    if ((r14 & 1)) goto label_0x0e449c;
    r15 = DYMsg(arg0, @selector(alpha));
    if (200 <= 0.01) goto label_0x0e449c;
    r16 = DYMsg(arg0, @selector(superview));
    if (!r16) goto label_0x0e4434;
    r17 = DYMsg(arg0, @selector(superview));
    r18 = DYMsg(arg0, @selector(frame));
    r19 = DYMsg(r17, @selector(convertRect:toView:), arg1, arg3);
    goto label_0x0e443c;
    r20 = DYMsg(arg0, @selector(frame));
    if (d12 < (d9 + -12)) goto label_0x0e449c;
    if (d13 > 125) goto label_0x0e449c;
    r21 = DYCallSDK(CGRectGetMaxY, r16, r9, arg1, arg3);
    if (125 < (d8 + -8)) goto label_0x0e449c;
    r22 = DYCallSDK(CGRectGetMinY, r21, r9, arg1, arg3);
    if (125 < (d8 + -135)) goto label_0x0e449c;
    r23 = DYMsg(arg0, @selector(setAlpha:), 0.0);
    r24 = DYMsg(arg0, @selector(setHidden:), 1);
    return arg0;

label_0x0e432c: ;
label_0x0e4334: ;
label_0x0e4354: ;
label_0x0e43d4: ;
label_0x0e4434: ;
label_0x0e443c: ;
label_0x0e449c: ;
label_0x0e44a0: ;
    return (DYVal)DYVal();
}

// [0x0e44b0..0x0e44e8]
DYVal hook_or_fn_0x0e44b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0, v30;
    if (g_data_0x88bded != 1) goto label_0x0e44e4;
    r1 = hook_or_fn_0x0e3fec(*(arg0 + 0x20), v30, arg2, arg3);
    return *(arg0 + 0x20);

label_0x0e44e4: ;
    return v0;
}

// [0x0e44e8..0x0e47e8] // Refs: NSArray, TKKSConfig, TKKSRuntime, UIColor
DYVal hook_or_fn_0x0e44e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    DYVal local_0x10, local_0x148, local_0x50, local_0x90, local_0xc8;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(homeDockEnabled));
    if (!r2) goto label_0x0e47cc;
    if (!(*DYVal(0x88d120))) goto label_0x0e4600;
    if (!(*DYVal(0x88d120))) goto label_0x0e4544;
    r3 = DYMsg((*DYVal(0x88d120)), @selector(transform));
    goto label_0x0e4550;

label_0x0e4544: ;

label_0x0e4550: ;
    r4 = DYCallSDK(CGAffineTransformIsIdentity, &local_0x90);
    if ((r4 & 1)) goto label_0x0e4578;
    r5 = DYMsg((*DYVal(0x88d120)), @selector(setTransform:), &local_0x90);
    r6 = DYMsg((*DYVal(0x88d120)), @selector(frame));
    if (d8 <= 0.5) goto label_0x0e45bc;
    r7 = DYMsg((*DYVal(0x88d120)), @selector(frame));
    r8 = DYMsg((*DYVal(0x88d120)), @selector(setFrame:), CGRectMake(0.0, d1, d2, d3));
    r9 = DYMsg((*DYVal(0x88d120)), @selector(isHidden));
    if (!r9) goto label_0x0e45d8;
    r10 = DYMsg((*DYVal(0x88d120)), @selector(setHidden:), 0);
    r11 = DYMsg((*DYVal(0x88d120)), @selector(alpha));
    if (d8 <= 0.99) goto label_0x0e4600;
    r12 = DYMsg((*DYVal(0x88d120)), @selector(setAlpha:), 1);

label_0x0e4600: ;
    if (!arg0) goto label_0x0e47cc;
    r13 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r13) goto label_0x0e47cc;
    r14 = DYMsg(arg0, @selector(view));
    r15 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r16 = DYMsg(r14, @selector(setBackgroundColor:), r15);
    r17 = DYMsg(@[@"tabBarViewControllerSnapshot", @"tabBarSnapshot"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0x100), 16);
    if (!r17) goto label_0x0e46f4;

label_0x0e4670: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0e4680;
    r18 = DYCallSDK(objc_enumerationMutation, @[@"tabBarViewControllerSnapshot", @"tabBarSnapshot"]);

label_0x0e4680: ;
    r19 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x148, 1);
    r20 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0, r19);
    r21 = DYMsg(objc_getClass("UIView"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, r20, r21, arg0, r19);
    if (!(r22 & 1)) goto label_0x0e46d8;
    r23 = DYMsg(r20, @selector(setHidden:), 1);
    r24 = DYMsg(r20, @selector(setAlpha:), 0.0);
    if ((0 + 1) < r17) goto label_0x0e4674;
    r25 = DYMsg(@[@"tabBarViewControllerSnapshot", @"tabBarSnapshot"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0x100), 16);
    if (r25) goto label_0x0e4670;

label_0x0e46f4: ;
    r26 = DYMsg(r14, @selector(bounds));
    r27 = DYCallSDK(CGRectGetWidth, r26);
    r28 = DYMsg(r14, @selector(bounds));
    r29 = DYCallSDK(CGRectGetHeight, r28);
    if (d8 <= 100) goto label_0x0e47c8;
    r30 = DYMsg(r14, @selector(subviews));
    r31 = DYMsg(r30, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xc8, 16);
    if (!r31) goto label_0x0e47c4;

label_0x0e4754: ;
    if ((*DYVal(v8)) == ((*DYVal(0x4069000000000000)))) goto label_0x0e4764;
    r32 = DYCallSDK(objc_enumerationMutation, r30);

label_0x0e4764: ;
    r33 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r34 = DYMsg(v8[0], @selector(isMemberOfClass:), r33);
    if (!r34) goto label_0x0e47a8;
    r35 = DYMsg(v8[0], @selector(frame));
    r36 = DYCallSDK(CGRectGetWidth, r35, r33);
    if (d0 < d8) goto label_0x0e47a8;
    r37 = DYMsg(v8[0], @selector(frame));
    r38 = DYCallSDK(CGRectGetHeight, r37, r33);
    if (d0 < d9) goto label_0x0e47a8;
    r39 = DYMsg(v8[0], @selector(setHidden:), 1);
    r40 = DYMsg(v8[0], @selector(setAlpha:), 0.0);
    if ((0 + 1) < r31) goto label_0x0e4758;
    r41 = DYMsg(r30, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xc8, 16);
    if (r41) goto label_0x0e4754;
    if (stack_chk_guard != v8) goto label_0x0e47e4;
    return arg0;

label_0x0e47e4: ;

label_0x0e4578: ;
label_0x0e45bc: ;
label_0x0e45d8: ;
label_0x0e4674: ;
label_0x0e46d8: ;
label_0x0e4758: ;
label_0x0e47a8: ;
label_0x0e47c4: ;
label_0x0e47c8: ;
label_0x0e47cc: ;
    return (DYVal)DYVal();
}

// [0x0e47e8..0x0e48a4] // Refs: TKKSConfig
DYVal hook_or_fn_0x0e47e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0;
    if (g_data_0x88d158 != arg0[0x20]) goto label_0x0e489c;
    g_data_0x88bdeb = 0;
    if (!(*DYVal(0x88d120))) goto label_0x0e489c;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(homeDockEnabled));
    if (!r2) goto label_0x0e489c;
    r3 = DYMsg((*DYVal(0x88d120)), @selector(setHidden:), 0);
    r4 = DYMsg((*DYVal(0x88d120)), @selector(setAlpha:), 1);
    r5 = DYCallSDK(objc_getAssociatedObject, (*DYVal(0x88d120)), g_data_0x88b388, 0, arg3);
    if (!r5) goto label_0x0e4890;
    r6 = DYMsg(r5, @selector(setSidebarCover:), 0);
    r7 = DYMsg(r5, @selector(updateDockPresentationMask));
    r8 = DYMsg(r5, @selector(sync));

label_0x0e4890: ;
    return r5;

label_0x0e489c: ;
    return v0;
}

// [0x0e48a4..0x0e4a48] // Refs: TKKSConfig
DYVal hook_or_fn_0x0e48a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(homeDockEnabled));
    if (!r2) goto label_0x0e4920;
    r3 = DYCallSDK(objc_getAssociatedObject, (*DYVal(0x88d120)), g_data_0x88b388, arg2, arg3);
    r4 = DYMsg(arg0, @selector(viewIfLoaded));
    r5 = DYMsg(r4, @selector(window));
    if (!r5) goto label_0x0e4928;
    goto label_0x0e4960;

label_0x0e4920: ;
    goto label_0x0e4a34;

label_0x0e4928: ;
    r6 = DYMsg(arg0, @selector(navigationController));
    r7 = DYMsg(r6, @selector(viewIfLoaded));
    r8 = DYMsg(r7, @selector(window));
    r9 = DYMsg((*DYVal(0x88d120)), @selector(window));
    if (!r9) goto label_0x0e498c;
    goto label_0x0e49c4;

label_0x0e498c: ;
    r10 = DYMsg(r3, @selector(tabController));
    r11 = DYMsg(r10, @selector(viewIfLoaded));
    r12 = DYMsg(r11, @selector(window));
    r13 = DYMsg(r3, @selector(applied));
    if (!r13) goto label_0x0e4a20;
    r14 = DYMsg(r3, @selector(dockPresentation));
    r15 = DYMsg(r14, @selector(superview));
    if (!r15) goto label_0x0e4a18;
    if (!r12) goto label_0x0e4a18;
    if (!r8) goto label_0x0e4a0c;
    if (r12 != r8) goto label_0x0e4a20;
    goto label_0x0e4a24;

label_0x0e4a18: ;

label_0x0e4a20: ;
    return 0;

label_0x0e4960: ;
label_0x0e49c4: ;
label_0x0e4a0c: ;
label_0x0e4a24: ;
label_0x0e4a34: ;
    return (DYVal)DYVal();
}

// [0x0e4a48..0x0e4bb4] // Refs: TKKSConfig, UIDevice
DYVal hook_or_fn_0x0e4a48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(homeDockEnabled));
    if (!r2) goto label_0x0e4a98;
    r3 = DYMsg(objc_getClass("UIDevice"), @selector(currentDevice));
    r4 = DYMsg(r3, @selector(userInterfaceIdiom));
    if (!r4) goto label_0x0e4ab0;

label_0x0e4a98: ;
    return 0;

label_0x0e4ab0: ;
    r5 = DYMsg(arg0, @selector(viewIfLoaded));
    r6 = DYMsg(r5, @selector(window));
    if (!r6) goto label_0x0e4ae4;
    goto label_0x0e4b1c;

label_0x0e4ae4: ;
    r7 = DYMsg(arg0, @selector(navigationController));
    r8 = DYMsg(r7, @selector(viewIfLoaded));
    r9 = DYMsg(r8, @selector(window));
    r10 = DYMsg(arg0, @selector(tabBarController));
    r11 = hook_or_fn_0x0e4bb4(r10);
    if (!r11) goto label_0x0e4b58;
    goto label_0x0e4b60;
    if (!r9) goto label_0x0e4b88;
    r12 = DYMsg((*DYVal(0x88d120)), @selector(window));
    if (r12 == r9) goto label_0x0e4b90;

label_0x0e4b88: ;
    goto label_0x0e4ba8;
    r13 = DYCallSDK(objc_getAssociatedObject, (*DYVal(0x88d120)), g_data_0x88b388);
    goto label_0x0e4a9c;

label_0x0e4a9c: ;
label_0x0e4b1c: ;
label_0x0e4b58: ;
label_0x0e4b60: ;
label_0x0e4b90: ;
label_0x0e4ba8: ;
    return (DYVal)DYVal();
}

// [0x0e4bb4..0x0e4cb0] // Refs: NSArray, TKKSRuntime, UIView
DYVal hook_or_fn_0x0e4bb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(@[@"awe_tabBar", @"awe_hp_tabBar", @"customTabBar", @"tabBar"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x50, 16);
    if (!r1) goto label_0x0e4c90;

label_0x0e4c00: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0e4c10;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"awe_tabBar", @"awe_hp_tabBar", @"customTabBar", @"tabBar"]);

label_0x0e4c10: ;
    r3 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x48, 1);
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0, r3);
    r5 = DYMsg(objc_getClass("UIView"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, arg0, r3);
    if (!(r6 & 1)) goto label_0x0e4c70;
    r7 = DYCallSDK(NSSelectorFromString, @"tabBarButtons", r5, arg0, r3);
    r8 = DYCallSDK(objc_opt_respondsToSelector, r4, r7, arg0, r3);
    if ((r8 & 1)) goto label_0x0e4c94;
    if ((0 + 1) < r1) goto label_0x0e4c04;
    r9 = DYMsg(@[@"awe_tabBar", @"awe_hp_tabBar", @"customTabBar", @"tabBar"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x50, 16);
    if (r9) goto label_0x0e4c00;

label_0x0e4c90: ;
    if (stack_chk_guard != v8) goto label_0x0e4cac;
    return 0;

label_0x0e4cac: ;

label_0x0e4c04: ;
label_0x0e4c70: ;
label_0x0e4c94: ;
    return (DYVal)DYVal();
}

// [0x0e4cb0..0x0e4dc8] // Refs: AWENormalModeTabBarGeneralButton
DYVal hook_or_fn_0x0e4cb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!arg0) goto label_0x0e4db4;

label_0x0e4ce4: ;
    if (0) goto label_0x0e4d04;
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"AWENormalModeTabBarGeneralButton"));
    if (!(r1 & 1)) goto label_0x0e4d00;
    goto label_0x0e4d04;

label_0x0e4d00: ;

label_0x0e4d04: ;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, g_data_0x88b388);
    r3 = DYMsg(r2, @selector(applied));
    if (r3) goto label_0x0e4d44;
    r4 = DYMsg(arg0, @selector(superview));
    if (!r4) goto label_0x0e4db4;
    goto label_0x0e4ce4;

label_0x0e4d44: ;
    if (!0) goto label_0x0e4da0;
    r5 = DYMsg(r4, @selector(tabIcons));
    r6 = DYMsg(r5, @selector(objectForKey:), 0);
    if (!r6) goto label_0x0e4da4;
    r7 = hook_or_fn_0x0cdee0(0, 0, 0);
    if (!r7) goto label_0x0e4da4;
    r8 = DYMsg(r6, @selector(superview));
    if (!r8) goto label_0x0e4da4;
    r9 = DYMsg(r6, @selector(restoreIcon));
    goto label_0x0e4da4;

label_0x0e4da0: ;

label_0x0e4da4: ;
    r10 = DYMsg(r4, @selector(scheduleDock));
    return arg0;

label_0x0e4db4: ;
    return (DYVal)DYVal();
}

// [0x0e4dc8..0x0e4e90]
DYVal hook_or_fn_0x0e4dc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x0e4e74;
    if (arg2 > 14) goto label_0x0e4e74;
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, arg1, arg2, v30);
    if (!(r1 & 1)) goto label_0x0e4e08;
    goto label_0x0e4e74;
    r2 = DYMsg(arg0, @selector(subviews));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x0e4e64;

label_0x0e4e24: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0e4e34;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x0e4dc8((*DYVal(v8))[0], arg1, (arg2 + 1));
    if (r5) goto label_0x0e4e70;
    if ((0 + 1) < r3) goto label_0x0e4e28;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x0e4e24;
    goto label_0x0e4e74;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0e4e8c;
    return r2;

label_0x0e4e8c: ;

label_0x0e4e08: ;
label_0x0e4e28: ;
label_0x0e4e34: ;
label_0x0e4e64: ;
label_0x0e4e70: ;
label_0x0e4e74: ;
    return (DYVal)DYVal();
}

// [0x0eda00..0x0eda08]
DYVal hook_or_fn_0x0eda00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x0eda08(arg0, 6, arg2, arg3);
}

// [0x0eda08..0x0ede20] // Refs: NSArray, NSCharacterSet, UIControl, UITapGestureRecognizer
DYVal hook_or_fn_0x0eda08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47;
    DYVal local_0x100, local_0x180, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v0, v1, v2, v29, v30, v8, w1;
    if (!arg0) goto label_0x0edd98;
    r1 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x0eda74;
    r3 = DYMsg(arg0, @selector(allTargets));
    r4 = DYMsg(r3, @selector(count));
    if (!r4) goto label_0x0eda70;
    r5 = DYMsg(arg0, @selector(sendActionsForControlEvents:), 64);
    goto label_0x0eddf0;

label_0x0eda70: ;
    r6 = DYMsg(arg0, @selector(gestureRecognizers));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xe0), 16);
    if (!r7) goto label_0x0edd1c;

label_0x0edaa4: ;

label_0x0edaa8: ;
    if ((*DYVal(v8)) == (*DYVal(r7))) goto label_0x0edab8;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x0edab8: ;
    r9 = DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r9);
    if (!(r10 & 1)) goto label_0x0edcdc;
    r11 = DYMsg(v8[0], @selector(valueForKey:), @"_targets");

label_0x0edafc: ;
    r12 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r11, r12);
    if (!(r13 & 1)) goto label_0x0edcd8;
    r14 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x180, 16);
    if (!r14) goto label_0x0edcd4;

label_0x0edb2c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0edb3c;
    r15 = DYCallSDK(objc_enumerationMutation, r11);

label_0x0edb3c: ;
    r16 = DYMsg(v8[0], @selector(valueForKey:), @"_target");
    r17 = DYMsg(v8[0], @selector(class));
    r18 = DYCallSDK(class_getInstanceVariable, r17, "_action", @"_target");
    if (!r18) goto label_0x0edba0;
    r19 = DYCallSDK(ivar_getOffset, r18, "_action", @"_target");
    if (!r16) goto label_0x0edba8;
    goto label_0x0edbc4;
    goto label_0x0edb90;
    goto label_0x0edb90;

label_0x0edb90: ;
    if (w1 != 1) goto label_0x0ede1c;
    r20 = DYCallSDK(objc_begin_catch);
    r21 = DYCallSDK(objc_end_catch, r20);

label_0x0edba0: ;
    if (0) goto label_0x0edbc4;

label_0x0edba8: ;
    r22 = DYMsg(v8[0], @selector(valueForKey:), @"target");

label_0x0edbc4: ;
    if (0) goto label_0x0edc88;

label_0x0edbc8: ;
    r23 = DYMsg(v8[0], @selector(description));
    r24 = DYMsg(r23, @selector(rangeOfString:), @"action=");
    if (r24 != 9223372036854775807) goto label_0x0edbf8;
    goto label_0x0edc84;

label_0x0edbf8: ;
    r25 = DYMsg(r23, @selector(substringFromIndex:), (v0 + v1));
    r26 = DYMsg(r25, @selector(rangeOfString:), @",");
    if (r26 != 9223372036854775807) goto label_0x0edc34;
    goto label_0x0edc48;

label_0x0edc34: ;
    r27 = DYMsg(r25, @selector(substringToIndex:), v2);
    r28 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @" >)\n");
    r29 = DYMsg(r27, @selector(stringByTrimmingCharactersInSet:), r28);
    r30 = DYCallSDK(NSSelectorFromString, r29, r28);

label_0x0edc88: ;
    if (!r22) goto label_0x0edc9c;
    if (!r30) goto label_0x0edc9c;
    r31 = DYCallSDK(objc_opt_respondsToSelector, r22, r30);
    if ((r31 & 1)) goto label_0x0edda0;
    if ((0 + 1) < r14) goto label_0x0edb30;
    goto label_0x0edcc8;
    if (r30 != 1) goto label_0x0ede1c;
    r32 = DYCallSDK(objc_begin_catch, r22, r30);
    r33 = DYCallSDK(objc_end_catch, r32, r30);
    if (!r30) goto label_0x0edbc8;
    goto label_0x0edc88;
    r34 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x180, 16);
    if (r34) goto label_0x0edb2c;

label_0x0edcdc: ;
    if ((0 + 1) < r7) goto label_0x0edaa8;
    goto label_0x0edd08;
    if (w1 != 1) goto label_0x0ede1c;
    r35 = DYCallSDK(objc_begin_catch);
    r36 = DYCallSDK(objc_end_catch, r35);
    goto label_0x0edafc;
    r37 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xe0), 16);
    if (r37) goto label_0x0edaa4;
    if (!arg1) goto label_0x0edd98;
    r38 = DYMsg(arg0, @selector(subviews));
    r39 = DYMsg(r38, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x100, 16);
    if (!r39) goto label_0x0edd94;

label_0x0edd5c: ;
    if ((*DYVal(v8)) == (*DYVal(arg1))) goto label_0x0edd6c;
    r40 = DYCallSDK(objc_enumerationMutation, r38);
    r41 = hook_or_fn_0x0eda08((*DYVal(v8))[0], (arg1 - 1));
    if ((r41 & 1)) goto label_0x0ede10;
    if ((0 + 1) < r39) goto label_0x0edd60;
    r42 = DYMsg(r38, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x100, 16);
    if (r42) goto label_0x0edd5c;

label_0x0edd98: ;
    goto label_0x0eddf4;

label_0x0edda0: ;
    r43 = DYCallSDK(NSStringFromSelector, r30);
    r44 = DYMsg(r43, @selector(hasSuffix:), @":");
    if (!r44) goto label_0x0eddd8;
    r45 = DYMsg((arg1 - 1), r30, v8[0]);
    goto label_0x0edde0;
    r46 = DYMsg((arg1 - 1), r30, v8[0]);

label_0x0eddf0: ;
    if (stack_chk_guard != v8) goto label_0x0ede18;
    return 1;
    goto label_0x0eddf0;

label_0x0ede18: ;

label_0x0ede1c: ;
    r47 = __Unwind_Resume();

label_0x0eda74: ;
label_0x0edb30: ;
label_0x0edc48: ;
label_0x0edc84: ;
label_0x0edc9c: ;
label_0x0edcc8: ;
label_0x0edcd4: ;
label_0x0edcd8: ;
label_0x0edd08: ;
label_0x0edd1c: ;
label_0x0edd60: ;
label_0x0edd6c: ;
label_0x0edd94: ;
label_0x0eddd8: ;
label_0x0edde0: ;
label_0x0eddf4: ;
label_0x0ede10: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSUserDetailCoordinator

@implementation TKKSUserDetailCoordinator

// [0x0e4e90..0x0e4f2c]
- (id)initWithDetailVC:(id)detailVC {
    DYVal r1, r2, r3, r4;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSUserDetailCoordinator")), @selector(init));
    if (!r1) goto label_0x0e4f1c;
    *(r1 + 16) = /* weak */ detailVC;
    *(r1 + 0x148) = -1;
    *(r1 + 0xe0) = NSArray0__struct;
    *(r1 + 0xc0) = NSArray0__struct;
    r2 = DYMsg(DYMsg(objc_getClass("TKKSUserDetailSnapshot"), @selector(alloc)), @selector(init));
    *(r1 + 0x138) = r2;
    r3 = hook_or_fn_0x0f0ec8(r1[0x138], detailVC, detailVC);
    r4 = DYMsg(r3, @selector(addObject:), r1);
    return r1;

label_0x0e4f1c: ;
    return (id)DYVal();
}

// [0x0e4f2c..0x0e4f64]
- (BOOL)isEnabled {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(userDetailStyle));
    return (r2 != 0);
}

// [0x0e4f64..0x0e4fc0]
- (void)scheduleRefreshUI {
    DYVal r1;
    DYVal local_0x0;
    DYVal v29;
    if ((self[0x8] & 1)) goto label_0x0e4fbc;
    *(self + 0x8) = 1;
    *(v29 - 0x18) = /* weak */ self;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0);

label_0x0e4fbc: ;
    return;
}

// [0x0e4fc0..0x0e50a4]
- (id)findChildVCOfClassName:(id)findChildVCOfClassName underVC:(id)underVC depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v30, v8;
    if (!underVC) goto label_0x0e5084;
    if (((depth >> 63) & 1)) goto label_0x0e5084;
    r1 = DYMsg(underVC, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, v30, findChildVCOfClassName, underVC);
    r3 = DYMsg(r2, @selector(isEqualToString:), findChildVCOfClassName);
    if (!r3) goto label_0x0e5014;
    goto label_0x0e5084;

label_0x0e5014: ;
    if (!depth) goto label_0x0e5078;
    r4 = DYMsg(underVC, @selector(childViewControllers));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x0e5074;

label_0x0e5038: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0e5048;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = DYMsg(self, @selector(findChildVCOfClassName:underVC:depth:), findChildVCOfClassName, (*DYVal(v8))[0], (depth - 1));
    if (r7) goto label_0x0e5080;
    if ((0 + 1) < r5) goto label_0x0e503c;
    r8 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x0e5038;

label_0x0e5078: ;
    goto label_0x0e5084;
    if (stack_chk_guard != v8) goto label_0x0e50a0;
    return v0;

label_0x0e50a0: ;

label_0x0e503c: ;
label_0x0e5048: ;
label_0x0e5074: ;
label_0x0e5080: ;
label_0x0e5084: ;
    return (id)DYVal();
}

// [0x0e50a4..0x0e518c]
- (id)findSubviewContainingClassName:(id)findSubviewContainingClassName inView:(id)inView depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v30, v8;
    if (!inView) goto label_0x0e516c;
    if (((depth >> 63) & 1)) goto label_0x0e516c;
    r1 = DYMsg(inView, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, v30, findSubviewContainingClassName, inView);
    r3 = DYMsg(r2, @selector(containsString:), findSubviewContainingClassName);
    if (!r3) goto label_0x0e50fc;
    goto label_0x0e516c;

label_0x0e50fc: ;
    if (!depth) goto label_0x0e5160;
    r4 = DYMsg(inView, @selector(subviews));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x0e515c;

label_0x0e5120: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0e5130;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = DYMsg(self, @selector(findSubviewContainingClassName:inView:depth:), findSubviewContainingClassName, (*DYVal(v8))[0], (depth - 1));
    if (r7) goto label_0x0e5168;
    if ((0 + 1) < r5) goto label_0x0e5124;
    r8 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x0e5120;

label_0x0e5160: ;
    goto label_0x0e516c;
    if (stack_chk_guard != v8) goto label_0x0e5188;
    return v0;

label_0x0e5188: ;

label_0x0e5124: ;
label_0x0e5130: ;
label_0x0e515c: ;
label_0x0e5168: ;
label_0x0e516c: ;
    return (id)DYVal();
}

// [0x0e518c..0x0e52f4]
- (void)clearBackgroundsInView:(id)clearBackgroundsInView depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!clearBackgroundsInView) goto label_0x0e52dc;
    if (((depth >> 63) & 1)) goto label_0x0e52dc;
    r1 = DYMsg(clearBackgroundsInView, @selector(tag));
    if (r1 <= 0xbdfd8) goto label_0x0e51d4;
    r2 = DYMsg(clearBackgroundsInView, @selector(tag));
    if (r2 < (0xbdfd8 + 7)) goto label_0x0e52dc;
    r3 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, clearBackgroundsInView, r3, clearBackgroundsInView, depth);
    if ((r4 & 1)) goto label_0x0e52dc;
    r5 = DYMsg(clearBackgroundsInView, @selector(backgroundColor));
    if (!r5) goto label_0x0e5284;
    r6 = DYMsg(clearBackgroundsInView, @selector(backgroundColor));
    r7 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    if (r6 == r7) goto label_0x0e5284;
    r8 = DYCallSDK(objc_getAssociatedObject, clearBackgroundsInView, g_data_0x88a468, clearBackgroundsInView, depth);
    if (r8) goto label_0x0e526c;
    r9 = DYMsg(clearBackgroundsInView, @selector(backgroundColor));
    r10 = DYCallSDK(objc_setAssociatedObject, clearBackgroundsInView, g_data_0x88a468, r9, 1);

label_0x0e526c: ;
    r11 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r12 = DYMsg(clearBackgroundsInView, @selector(setBackgroundColor:), r11);

label_0x0e5284: ;
    if (!depth) goto label_0x0e52dc;
    r13 = DYMsg(clearBackgroundsInView, @selector(subviews));
    r14 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r14) goto label_0x0e52d8;

label_0x0e52a8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0e52b8;
    r15 = DYCallSDK(objc_enumerationMutation, r13);
    r16 = DYMsg(self, @selector(clearBackgroundsInView:depth:), (*DYVal(v8))[0], (depth - 1));
    if ((0 + 1) < r14) goto label_0x0e52ac;
    r17 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r17) goto label_0x0e52a8;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0e52f0;
    return;

label_0x0e52f0: ;

label_0x0e51d4: ;
label_0x0e52ac: ;
label_0x0e52b8: ;
label_0x0e52d8: ;
label_0x0e52dc: ;
    return;
}

// [0x0e52f4..0x0e53b8]
- (void)restoreBackgroundsInView:(id)restoreBackgroundsInView depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!restoreBackgroundsInView) goto label_0x0e53a0;
    if (((depth >> 63) & 1)) goto label_0x0e53a0;
    r1 = DYCallSDK(objc_getAssociatedObject, restoreBackgroundsInView, g_data_0x88a468, restoreBackgroundsInView, depth);
    if (!r1) goto label_0x0e5344;
    r2 = DYMsg(restoreBackgroundsInView, @selector(setBackgroundColor:), r1);
    r3 = DYCallSDK(objc_setAssociatedObject, restoreBackgroundsInView, g_data_0x88a468, 0, 1);

label_0x0e5344: ;
    if (!depth) goto label_0x0e539c;
    r4 = DYMsg(restoreBackgroundsInView, @selector(subviews));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x0e5398;

label_0x0e5368: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0e5378;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = DYMsg(self, @selector(restoreBackgroundsInView:depth:), (*DYVal(v8))[0], (depth - 1));
    if ((0 + 1) < r5) goto label_0x0e536c;
    r8 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x0e5368;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0e53b4;
    return;

label_0x0e53b4: ;

label_0x0e536c: ;
label_0x0e5378: ;
label_0x0e5398: ;
label_0x0e539c: ;
label_0x0e53a0: ;
    return;
}

// [0x0e53b8..0x0e54c0]
- (void)scanNativeNavUrgeButtonInRoot:(id)scanNativeNavUrgeButtonInRoot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(scanNativeNavUrgeButtonInRoot, @selector(subviews));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r2) goto label_0x0e54a8;

label_0x0e5410: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0e5420;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(tag));
    if (r4 <= 0xbdfd8) goto label_0x0e5440;
    r5 = DYMsg((*DYVal(v8))[0], @selector(tag));
    if (r5 < (0xbdfd8 + 7)) goto label_0x0e5480;
    r6 = DYMsg((*DYVal(v8))[0], @selector(class));
    r7 = DYCallSDK(NSStringFromClass, r6);
    r8 = DYMsg(r7, @selector(containsString:), @"ProfileNavigation");
    if ((r8 & 1)) goto label_0x0e5464;
    r9 = DYMsg(r7, @selector(containsString:), @"UserDetailNav");
    if (!r9) goto label_0x0e547c;
    r10 = DYMsg(self, @selector(findUrgeButtonInView:depth:), (*DYVal(v8))[0], 6);
    if (r10) goto label_0x0e5498;
    if ((0 + 1) < r2) goto label_0x0e5414;
    r11 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r11) goto label_0x0e5410;
    goto label_0x0e54a8;
    r12 = DYMsg(self, @selector(setNativeUrgeButton:), r11);
    if (stack_chk_guard != (0xbdfd8 + 7)) goto label_0x0e54bc;
    return;

label_0x0e54bc: ;

label_0x0e5414: ;
label_0x0e5420: ;
label_0x0e5440: ;
label_0x0e5464: ;
label_0x0e547c: ;
label_0x0e5480: ;
label_0x0e5498: ;
label_0x0e54a8: ;
    return;
}

// [0x0e54c0..0x0e55e0]
- (id)findUrgeButtonInView:(id)findUrgeButtonInView depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v8;
    if (!findUrgeButtonInView) goto label_0x0e55c4;
    if (((depth >> 63) & 1)) goto label_0x0e55c4;
    r1 = hook_or_fn_0x0ede20(findUrgeButtonInView, 2, findUrgeButtonInView, depth);
    r2 = DYMsg(r1, @selector(containsString:), @"求更新");
    if ((r2 & 1)) goto label_0x0e551c;
    r3 = DYMsg(r1, @selector(containsString:), @"催更");
    if (!r3) goto label_0x0e5550;
    r4 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, findUrgeButtonInView, r4, @"催更", depth);
    if ((r5 & 1)) goto label_0x0e5544;
    r6 = DYMsg(findUrgeButtonInView, @selector(gestureRecognizers));
    r7 = DYMsg(r6, @selector(count));
    if (!r7) goto label_0x0e5550;
    goto label_0x0e55c0;

label_0x0e5550: ;
    if (!depth) goto label_0x0e55b4;
    r8 = DYMsg(findUrgeButtonInView, @selector(subviews));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r9) goto label_0x0e55b0;

label_0x0e5574: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0e5584;
    r10 = DYCallSDK(objc_enumerationMutation, r8);
    r11 = DYMsg(self, @selector(findUrgeButtonInView:depth:), (*DYVal(v8))[0], (depth - 1));
    if (r11) goto label_0x0e55bc;
    if ((0 + 1) < r9) goto label_0x0e5578;
    r12 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r12) goto label_0x0e5574;

label_0x0e55b4: ;
    goto label_0x0e55c0;
    if (stack_chk_guard != v8) goto label_0x0e55dc;
    return v0;

label_0x0e55dc: ;

label_0x0e551c: ;
label_0x0e5544: ;
label_0x0e5578: ;
label_0x0e5584: ;
label_0x0e55b0: ;
label_0x0e55bc: ;
label_0x0e55c0: ;
label_0x0e55c4: ;
    return (id)DYVal();
}

// [0x0e55e0..0x0e5a14]
- (void)captureFollowAreaView:(id)captureFollowAreaView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v0, v29, v8;
    double d2 = 0.0, d8 = 0.0;
    if (!captureFollowAreaView) goto label_0x0e59f8;
    r1 = DYMsg(self, @selector(setFollowAreaView:), captureFollowAreaView);
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), captureFollowAreaView, @[@"stackView"]);
    r3 = DYMsg(objc_getClass("UIStackView"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, captureFollowAreaView, @[@"stackView"]);
    if (!(r4 & 1)) goto label_0x0e565c;
    r5 = DYMsg(r2, @selector(arrangedSubviews));
    goto label_0x0e566c;

label_0x0e565c: ;
    r6 = DYMsg(captureFollowAreaView, @selector(subviews));

label_0x0e566c: ;
    r7 = DYMsg(v0, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xf0), 16);
    if (!r7) goto label_0x0e5808;

label_0x0e56a0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0e56b0;
    r8 = DYCallSDK(objc_enumerationMutation, v0);
    r9 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if (!r9) goto label_0x0e56c8;
    r10 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    if (d2 > d8) goto label_0x0e5798;

label_0x0e56c8: ;
    r11 = hook_or_fn_0x0ede20((*DYVal(v8))[0], 3);
    r12 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r13 = DYMsg(r11, @selector(stringByTrimmingCharactersInSet:), r12);
    r14 = DYMsg(r13, @selector(containsString:), @"关注");
    if ((r14 & 1)) goto label_0x0e576c;
    r15 = DYMsg(r13, @selector(containsString:), @"回关");
    if ((r15 & 1)) goto label_0x0e576c;
    r16 = DYMsg(r13, @selector(containsString:), @"请求");
    if ((r16 & 1)) goto label_0x0e576c;
    r17 = DYMsg(r13, @selector(containsString:), @"互关");
    if ((r17 & 1)) goto label_0x0e576c;
    r18 = DYMsg(r13, @selector(containsString:), @"密友");
    if (!r18) goto label_0x0e57a4;

label_0x0e5784: ;
    if ((0 + 1) < r7) goto label_0x0e56a4;
    goto label_0x0e57f4;

label_0x0e57a4: ;
    r19 = DYMsg(r13, @selector(containsString:), @"私信");
    if ((r19 & 1)) goto label_0x0e57cc;
    r20 = DYMsg(r13, @selector(containsString:), @"发消息");
    if (!(r20 & 1)) goto label_0x0e57d4;
    goto label_0x0e5784;

label_0x0e57d4: ;
    r21 = DYMsg(r13, @selector(containsString:), @"聊天");
    if (r21) goto label_0x0e5784;
    goto label_0x0e5794;
    r22 = DYMsg(v0, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xf0), 16);
    if (r22) goto label_0x0e56a0;
    goto label_0x0e5814;

label_0x0e5808: ;

label_0x0e5814: ;
    r23 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r24 = DYMsg(v0, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r24) goto label_0x0e5880;

label_0x0e5848: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0e5858;
    r25 = DYCallSDK(objc_enumerationMutation, v0);

label_0x0e5858: ;
    r26 = DYMsg(v8[0], @selector(isHidden));
    if ((r26 & 1)) goto label_0x0e586c;
    r27 = DYMsg(r23, @selector(addObject:), v8[0]);
    if ((0 + 1) < r24) goto label_0x0e584c;
    r28 = DYMsg(v0, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r28) goto label_0x0e5848;
    if (!0) goto label_0x0e5894;

label_0x0e5888: ;
    if (!0) goto label_0x0e590c;
    goto label_0x0e5954;
    r29 = DYMsg(r23, @selector(count));
    if (!r29) goto label_0x0e5944;
    r30 = DYMsg(r23, @selector(objectAtIndexedSubscript:), 0);
    r31 = hook_or_fn_0x0ede20(r30, 3, 0);
    r32 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r33 = DYMsg(r31, @selector(stringByTrimmingCharactersInSet:), r32);
    r34 = DYMsg(r33, @selector(length));
    if (!r34) goto label_0x0e5900;

label_0x0e5900: ;
    if (0) goto label_0x0e5954;
    r35 = DYMsg(r23, @selector(count));
    if (r35 < 2) goto label_0x0e593c;
    r36 = DYMsg(r23, @selector(objectAtIndexedSubscript:), 1);
    if (r36 == r30) goto label_0x0e594c;
    goto label_0x0e5950;

label_0x0e593c: ;
    goto label_0x0e5954;

label_0x0e5944: ;
    goto label_0x0e5888;

label_0x0e594c: ;
    r37 = DYMsg(r23, @selector(count));
    if (r37 < 3) goto label_0x0e5984;
    r38 = DYMsg(r23, @selector(objectAtIndexedSubscript:), 2);
    if (r38 != 0) goto label_0x0e5990;
    goto label_0x0e5998;

label_0x0e5984: ;
    if (0) goto label_0x0e59a0;
    goto label_0x0e59a8;
    if (!0) goto label_0x0e59a8;
    r39 = DYMsg(self, @selector(setNativeFollowButton:), 0);

label_0x0e59a8: ;
    if (!0) goto label_0x0e59b4;
    r40 = DYMsg(self, @selector(setNativeMessageButton:), 0);

label_0x0e59b4: ;
    if (!r38) goto label_0x0e59c0;
    r41 = DYMsg(self, @selector(setNativeRecommendButton:), r38);
    r42 = DYMsg(r33, @selector(length));
    if (!r42) goto label_0x0e59d0;
    r43 = DYMsg(self, @selector(setHarvestedFollowTitle:), r33);

label_0x0e59d0: ;
    r44 = DYMsg(self, @selector(scheduleRefreshUI));
    if (stack_chk_guard != v8) goto label_0x0e5a10;
    return;

label_0x0e5a10: ;

label_0x0e56a4: ;
label_0x0e56b0: ;
label_0x0e576c: ;
label_0x0e5794: ;
label_0x0e5798: ;
label_0x0e57cc: ;
label_0x0e57f4: ;
label_0x0e584c: ;
label_0x0e586c: ;
label_0x0e5880: ;
label_0x0e5894: ;
label_0x0e590c: ;
label_0x0e5950: ;
label_0x0e5954: ;
label_0x0e5990: ;
label_0x0e5998: ;
label_0x0e59a0: ;
label_0x0e59c0: ;
label_0x0e59f8: ;
    return;
}

// [0x0e5a14..0x0e5d20]
- (void)harvestTagsFromAgeLocationCell:(id)harvestTagsFromAgeLocationCell {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x10, local_0x178, local_0x50, local_0x90, local_0xd0, local_0xf8;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d8 = 0.0;
    if (!harvestTagsFromAgeLocationCell) goto label_0x0e5d04;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(@[@"ipLocationBtn", @"locationBtn", @"genderAndAgeButton", @"schoolBtn", @"jobNameBtn", @"realNameBtn", @"unknownButton"], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xf0), 16);
    if (!r2) goto label_0x0e5b80;

label_0x0e5ab8: ;
    if ((*DYVal(v8)) == g_data_0x0f26c0) goto label_0x0e5ad0;
    r3 = DYCallSDK(objc_enumerationMutation, @[@"ipLocationBtn", @"locationBtn", @"genderAndAgeButton", @"schoolBtn", @"jobNameBtn", @"realNameBtn", @"unknownButton"]);

label_0x0e5ad0: ;
    r4 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xf8), 1);
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), harvestTagsFromAgeLocationCell, r4);
    r6 = DYMsg(objc_getClass("UIView"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, harvestTagsFromAgeLocationCell, r4);
    if (!(r7 & 1)) goto label_0x0e5b5c;
    r8 = DYMsg(r5, @selector(isHidden));
    if ((r8 & 1)) goto label_0x0e5b58;
    r9 = DYMsg(r5, @selector(alpha));
    if (d0 > d8) goto label_0x0e5b58;
    r10 = hook_or_fn_0x0ede20(r5, 2, harvestTagsFromAgeLocationCell, r4);
    (DYVal(&local_0xd0[0x10]))(&local_0xd0, r10, harvestTagsFromAgeLocationCell, r4);
    return;
    if ((0 + 1) < r2) goto label_0x0e5abc;
    r11 = DYMsg(@[@"ipLocationBtn", @"locationBtn", @"genderAndAgeButton", @"schoolBtn", @"jobNameBtn", @"realNameBtn", @"unknownButton"], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xf0), 16);
    if (r11) goto label_0x0e5ab8;

label_0x0e5b80: ;
    r12 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), harvestTagsFromAgeLocationCell, @[@"personalTagList"]);
    r13 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, r13, harvestTagsFromAgeLocationCell, @[@"personalTagList"]);
    if (!(r14 & 1)) goto label_0x0e5c38;
    r15 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x178, 16);
    if (!r15) goto label_0x0e5c34;

label_0x0e5bd8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0e5be8;
    r16 = DYCallSDK(objc_enumerationMutation, r12);

label_0x0e5be8: ;
    r17 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), v8[0], @[@"title", @"text", @"tagText", @"content", @"displayText", @"name"]);
    r18 = DYMsg(r17, @selector(length));
    if (!r18) goto label_0x0e5c14;
    (DYVal(&local_0xd0[0x10]))(&local_0xd0, r17, v8[0], @[@"title", @"text", @"tagText", @"content", @"displayText", @"name"]);
    return;
    if ((0 + 1) < r15) goto label_0x0e5bdc;
    r19 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x178, 16);
    if (r19) goto label_0x0e5bd8;
    r20 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r21 = hook_or_fn_0x0f1b7c(harvestTagsFromAgeLocationCell, r20, 5, 1);
    r22 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xf8, 16);
    if (!r22) goto label_0x0e5ca8;

label_0x0e5c70: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0e5c80;
    r23 = DYCallSDK(objc_enumerationMutation, r20);
    r24 = (DYVal(&local_0xd0[0x10]))(&local_0xd0, (*DYVal(v8))[0]);
    if ((0 + 1) < r22) goto label_0x0e5c74;
    r25 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xf8, 16);
    if (r25) goto label_0x0e5c70;
    r26 = DYMsg(r1, @selector(count));
    if (!r26) goto label_0x0e5cf0;
    r27 = DYMsg(self, @selector(harvestedNativeTags));
    r28 = DYMsg(r1, @selector(isEqualToArray:), r27);
    if ((r28 & 1)) goto label_0x0e5cf0;
    r29 = DYMsg(r1, @selector(copy));
    r30 = DYMsg(self, @selector(setHarvestedNativeTags:), r29);
    r31 = DYMsg(self, @selector(scheduleRefreshUI));
    if (stack_chk_guard != &local_0xd0[0x10]) goto label_0x0e5d1c;
    return;

label_0x0e5d1c: ;

label_0x0e5abc: ;
label_0x0e5b58: ;
label_0x0e5b5c: ;
label_0x0e5bdc: ;
label_0x0e5c14: ;
label_0x0e5c34: ;
label_0x0e5c38: ;
label_0x0e5c74: ;
label_0x0e5c80: ;
label_0x0e5ca8: ;
label_0x0e5cf0: ;
label_0x0e5d04: ;
    return;
}

// [0x0e5d20..0x0e6608]
- (id)harvestExtensionItemsForUser:(id)harvestExtensionItemsForUser {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106;
    DYVal local_0x40, local_0x80;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(self, @selector(nativeExtensionContainer));
    if (!r2) goto label_0x0e5e04;

label_0x0e5d70: ;
    r3 = DYMsg(self, @selector(nativeExtensionContainer));
    if (!r3) goto label_0x0e5ec8;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r3, @[@"context"]);
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r4, @[@"dataSource"]);
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r5, @[@"cardList", @"allCardModels", @"visibleCardModels", @"cardModels", @"dataList", @"showCardList"]);
    if (!r6) goto label_0x0e5e7c;
    goto label_0x0e5e9c;

label_0x0e5e04: ;
    r7 = DYMsg(self, @selector(headerContainerVC));
    r8 = DYMsg(r7, @selector(isViewLoaded));
    if (!r8) goto label_0x0e5d70;
    r9 = DYMsg(self, @selector(headerContainerVC));
    r10 = DYMsg(r9, @selector(view));
    r11 = DYMsg(self, @selector(findSubviewContainingClassName:inView:depth:), @"ExtensionAreaContainer", r10, 8);
    if (!r11) goto label_0x0e5d6c;
    r12 = DYMsg(self, @selector(setNativeExtensionContainer:), r11);
    goto label_0x0e5d6c;

label_0x0e5e7c: ;
    r13 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r11, @[@"cardList", @"cardModels", @"extensionAreaCardList"]);
    r14 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r13, r14, r11, @[@"cardList", @"cardModels", @"extensionAreaCardList"]);
    if (!(r15 & 1)) goto label_0x0e5ebc;
    r16 = DYMsg(r13, @selector(count));
    if (!r16) goto label_0x0e5ebc;
    r17 = DYMsg(r1, @selector(addObjectsFromArray:), r13);

label_0x0e5ec8: ;
    if (!harvestExtensionItemsForUser) goto label_0x0e5f8c;
    r18 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), harvestExtensionItemsForUser, @[@"profileExpandCardInfoModel"]);
    r19 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r18, @[@"showMoreCard"]);
    r20 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r19, @[@"cardType"], 9223372036854775807);
    r21 = DYMsg(r1, @selector(count));
    if (!r21) goto label_0x0e65a0;
    r22 = DYMsg(r1, @selector(count));
    if (!r18) goto label_0x0e5f80;
    if (r22) goto label_0x0e5f80;
    r23 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r18, @[@"cardList", @"extensionAreaCardList", @"cardModels", @"showCardList", @"originCardList"]);
    r24 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, r23, r24, r18, @[@"cardList", @"extensionAreaCardList", @"cardModels", @"showCardList", @"originCardList"]);
    if (!(r25 & 1)) goto label_0x0e5f7c;
    r26 = DYMsg(r23, @selector(count));
    if (!r26) goto label_0x0e5f7c;
    r27 = DYMsg(r1, @selector(addObjectsFromArray:), r23);
    goto label_0x0e5f90;

label_0x0e5f8c: ;

label_0x0e5f90: ;
    r28 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r29 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r30 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r31 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (!r31) goto label_0x0e654c;

label_0x0e5ff0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0e6000;
    r32 = DYCallSDK(objc_enumerationMutation, r1);
    r33 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), (*DYVal(v8))[0], @[@"title", @"cardTitle", @"name", @"mainTitle"]);
    r34 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r35 = DYMsg(r33, @selector(stringByTrimmingCharactersInSet:), r34);
    r36 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), (*DYVal(v8))[0], @[@"cardType", @"type"], 9223372036854775807);
    r37 = DYMsg(r35, @selector(length));
    if (!r37) goto label_0x0e6254;
    if (((9223372036854775807 == 9223372036854775807) & 1)) goto label_0x0e6254;
    r38 = DYMsg(r35, @selector(isEqualToString:), @"全部功能");
    if ((r38 & 1)) goto label_0x0e6254;
    r39 = DYMsg(r35, @selector(isEqualToString:), @"更多功能");
    if ((r39 & 1)) goto label_0x0e6254;
    r40 = DYMsg(r35, @selector(isEqualToString:), @"更多服务");
    if ((r40 & 1)) goto label_0x0e6254;
    r41 = DYMsg(r30, @selector(containsObject:), r35);
    if ((r41 & 1)) goto label_0x0e6254;
    r42 = DYMsg(r30, @selector(addObject:), r35);
    r43 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), (*DYVal(v8))[0], @[@"subtitle", @"subTitle", @"desc", @"descriptionText", @"detailText", @"subTitleText", @"tips"]);
    r44 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r45 = DYMsg(r43, @selector(stringByTrimmingCharactersInSet:), r44);
    r46 = DYMsg(r45, @selector(length));
    if (!r46) goto label_0x0e6130;
    r47 = DYMsg(r45, @selector(isEqualToString:), r35);
    if (!r47) goto label_0x0e6130;

label_0x0e6130: ;
    r48 = DYMsg(DYMsg(objc_getClass("TKKSUserDetailExtensionItem"), @selector(alloc)), @selector(init));
    r49 = DYMsg(r48, @selector(setTitle:), r35);
    r50 = DYMsg(0, @selector(length));
    r51 = DYMsg(r48, @selector(setSubtitle:), ((r50 == 0) ? DYVal(0 ) : DYVal(0)));
    r52 = DYMsg(r48, @selector(setCardType:), r36);
    r53 = DYMsg(r35, @selector(length));
    if (!r53) goto label_0x0e61f0;
    r54 = DYMsg(r35, @selector(containsString:), @"橱窗");
    if ((r54 & 1)) goto label_0x0e61e4;
    r55 = DYMsg(r35, @selector(containsString:), @"商品");
    if ((r55 & 1)) goto label_0x0e61e4;
    r56 = DYMsg(r35, @selector(containsString:), @"店铺");
    if ((r56 & 1)) goto label_0x0e61e4;
    r57 = DYMsg(r35, @selector(containsString:), @"好物");
    if ((r57 & 1)) goto label_0x0e61e4;
    r58 = DYMsg(r35, @selector(containsString:), @"买手");
    if ((r58 & 1)) goto label_0x0e61e4;
    r59 = DYMsg(r35, @selector(containsString:), @"商城");
    if (!(r59 & 1)) goto label_0x0e6264;

label_0x0e61e4: ;
    goto label_0x0e61f8;

label_0x0e61f0: ;
    r60 = DYMsg(r48, @selector(setIconSymbol:), @"sparkles");
    r61 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), (*DYVal(v8))[0], @[@"lightIconURL", @"darkIconURL", @"iconURL", @"icon"]);
    r62 = hook_or_fn_0x0eff90(r61, (*DYVal(v8))[0], @[@"lightIconURL", @"darkIconURL", @"iconURL", @"icon"]);
    r63 = DYMsg(r48, @selector(setIconURL:), r62);
    r64 = DYMsg(r28, @selector(addObject:), (*DYVal(v8))[0]);
    r65 = DYMsg(r29, @selector(addObject:), r48);
    if ((0 + 1) < r31) goto label_0x0e5ff4;
    goto label_0x0e653c;

label_0x0e6264: ;
    r66 = DYMsg(r35, @selector(containsString:), @"直播");
    if ((r66 & 1)) goto label_0x0e61f8;
    r67 = DYMsg(r35, @selector(containsString:), @"群聊");
    if ((r67 & 1)) goto label_0x0e62d0;
    r68 = DYMsg(r35, @selector(containsString:), @"粉丝群");
    if ((r68 & 1)) goto label_0x0e62d0;
    r69 = DYMsg(r35, @selector(containsString:), @"社群");
    if ((r69 & 1)) goto label_0x0e62d0;
    r70 = DYMsg(r35, @selector(containsString:), @"群");
    if (!(r70 & 1)) goto label_0x0e62dc;

label_0x0e62d0: ;
    goto label_0x0e61f8;

label_0x0e62dc: ;
    r71 = DYMsg(r35, @selector(containsString:), @"团购");
    if ((r71 & 1)) goto label_0x0e632c;
    r72 = DYMsg(r35, @selector(containsString:), @"门店");
    if ((r72 & 1)) goto label_0x0e632c;
    r73 = DYMsg(r35, @selector(containsString:), @"美食");
    if ((r73 & 1)) goto label_0x0e632c;
    r74 = DYMsg(r35, @selector(containsString:), @"优惠");
    if (!(r74 & 1)) goto label_0x0e6338;

label_0x0e632c: ;
    goto label_0x0e61f8;

label_0x0e6338: ;
    r75 = DYMsg(r35, @selector(containsString:), @"音乐");
    if ((r75 & 1)) goto label_0x0e6388;
    r76 = DYMsg(r35, @selector(containsString:), @"歌单");
    if ((r76 & 1)) goto label_0x0e6388;
    r77 = DYMsg(r35, @selector(containsString:), @"汽水");
    if ((r77 & 1)) goto label_0x0e6388;
    r78 = DYMsg(r35, @selector(containsString:), @"播客");
    if (!(r78 & 1)) goto label_0x0e6394;

label_0x0e6388: ;
    goto label_0x0e61f8;

label_0x0e6394: ;
    r79 = DYMsg(r35, @selector(containsString:), @"粉丝团");
    if ((r79 & 1)) goto label_0x0e63e4;
    r80 = DYMsg(r35, @selector(containsString:), @"会员");
    if ((r80 & 1)) goto label_0x0e63e4;
    r81 = DYMsg(r35, @selector(containsString:), @"VIP");
    if ((r81 & 1)) goto label_0x0e63e4;
    r82 = DYMsg(r35, @selector(containsString:), @"守护");
    if (!(r82 & 1)) goto label_0x0e63f0;

label_0x0e63e4: ;
    goto label_0x0e61f8;

label_0x0e63f0: ;
    r83 = DYMsg(r35, @selector(containsString:), @"小程序");
    if ((r83 & 1)) goto label_0x0e6440;
    r84 = DYMsg(r35, @selector(containsString:), @"应用");
    if ((r84 & 1)) goto label_0x0e6440;
    r85 = DYMsg(r35, @selector(containsString:), @"游戏");
    if ((r85 & 1)) goto label_0x0e6440;
    r86 = DYMsg(r35, @selector(containsString:), @"服务");
    if (!(r86 & 1)) goto label_0x0e644c;

label_0x0e6440: ;
    goto label_0x0e61f8;

label_0x0e644c: ;
    r87 = DYMsg(r35, @selector(containsString:), @"预约");
    if ((r87 & 1)) goto label_0x0e649c;
    r88 = DYMsg(r35, @selector(containsString:), @"活动");
    if ((r88 & 1)) goto label_0x0e649c;
    r89 = DYMsg(r35, @selector(containsString:), @"演出");
    if ((r89 & 1)) goto label_0x0e649c;
    r90 = DYMsg(r35, @selector(containsString:), @"预告");
    if (!(r90 & 1)) goto label_0x0e64a8;

label_0x0e649c: ;
    goto label_0x0e61f8;

label_0x0e64a8: ;
    r91 = DYMsg(r35, @selector(containsString:), @"门票");
    if ((r91 & 1)) goto label_0x0e64d0;
    r92 = DYMsg(r35, @selector(containsString:), @"券");
    if (!(r92 & 1)) goto label_0x0e64dc;

label_0x0e64d0: ;
    goto label_0x0e61f8;

label_0x0e64dc: ;
    r93 = DYMsg(r35, @selector(containsString:), @"课程");
    if ((r93 & 1)) goto label_0x0e6504;
    r94 = DYMsg(r35, @selector(containsString:), @"专栏");
    if (!(r94 & 1)) goto label_0x0e6510;

label_0x0e6504: ;
    goto label_0x0e61f8;

label_0x0e6510: ;
    r95 = DYMsg(r35, @selector(containsString:), @"书单");
    goto label_0x0e61f8;
    r96 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (r96) goto label_0x0e5ff0;
    r97 = DYMsg(r28, @selector(copy));
    r98 = DYMsg(r97, @selector(setExtensionCardModels:), r97);
    r99 = DYMsg(r29, @selector(copy));
    if (stack_chk_guard != @"sparkles") goto label_0x0e6604;
    return r99;

label_0x0e65a0: ;
    r100 = DYCallSDK(NSSelectorFromString, @"showExtensionAreaCardList:");
    if (!DYCallSDK(NSClassFromString, @"AWEProfileExtensionAreaHelper")) goto label_0x0e5f34;
    r101 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWEProfileExtensionAreaHelper"), r100);
    if (!(r101 & 1)) goto label_0x0e5f34;
    r102 = DYMsg(DYCallSDK(NSClassFromString, @"AWEProfileExtensionAreaHelper"), r100, (0 + 1));
    r103 = DYMsg(r1[0xc48], @selector(class));
    r104 = DYCallSDK(objc_opt_isKindOfClass, r102, r103, (0 + 1));
    if (!(r104 & 1)) goto label_0x0e65fc;
    r105 = DYMsg(r102, @selector(count));
    if (!r105) goto label_0x0e65fc;
    r106 = DYMsg(r1, @selector(addObjectsFromArray:), r102);
    goto label_0x0e5f34;

label_0x0e6604: ;

label_0x0e5d6c: ;
label_0x0e5e9c: ;
label_0x0e5ebc: ;
label_0x0e5f34: ;
label_0x0e5f7c: ;
label_0x0e5f80: ;
label_0x0e5ff4: ;
label_0x0e6000: ;
label_0x0e61f8: ;
label_0x0e6254: ;
label_0x0e653c: ;
label_0x0e654c: ;
label_0x0e65fc: ;
    return (id)DYVal();
}

// [0x0e6608..0x0e7e3c]
- (id)buildSnapshot {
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
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240;
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272;
    DYVal r273, r274, r275, r276, r277;
    DYVal local_0x120, local_0x160, local_0x1a0, local_0x1e0, local_0x220, local_0x2a0, local_0x320, local_0x3a0, local_0x420, local_0x428, local_0x70, local_0xa0;
    DYVal local_0xe0;
    DYVal stack_chk_guard, v0, v2, v29, v8, w8;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(DYMsg(objc_getClass("TKKSUserDetailSnapshot"), @selector(alloc)), @selector(init));
    r2 = DYMsg(self, @selector(detailVC));
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"getUserModel", @"user"]);
    if (!r3) goto label_0x0e6670;
    goto label_0x0e66b8;

label_0x0e6670: ;
    r4 = DYMsg(self, @selector(headerContainerVC));
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r4, @[@"user", @"userModel"]);
    if (!r5) goto label_0x0e6d90;

label_0x0e66b8: ;
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r5, @[@"userID", @"uid"]);
    r7 = DYMsg(r1, @selector(setUserID:), ((r6 == 0) ? DYVal(@"" ) : DYVal(r6)));
    r8 = DYMsg(r1, @selector(userID));
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x0e6840;
    r10 = DYMsg(r1, @selector(userID));
    r11 = DYMsg(self, @selector(lastLoadedUserID));
    r12 = DYMsg(r10, @selector(isEqualToString:), r11);
    if ((r12 & 1)) goto label_0x0e6844;
    r13 = DYMsg(r1, @selector(userID));
    r14 = DYMsg(self, @selector(setLastLoadedUserID:), r13);
    r15 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r5, @[@"secUserID", @"secUid"]);
    r16 = DYMsg(r1, @selector(userID));
    r17 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r18 = DYMsg(r17, @selector(setLastVisitedUserID:), r16);
    r19 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r20 = DYMsg(r19, @selector(setLastVisitedSecUID:), ((r15 == 0) ? DYVal(@"" ) : DYVal(r15)));
    r21 = DYMsg(self, @selector(setFullUserLoaded:), 0);
    r22 = DYMsg(self, @selector(setDidSyncSegmentAfterLoad:), 0);
    r23 = DYMsg(self, @selector(setHarvestedNativeTags:), NSArray0__struct);
    r24 = DYMsg(self, @selector(setHarvestedCoverURL:), 0);
    r25 = DYMsg(self, @selector(setHarvestedCoverImage:), 0);
    r26 = DYMsg(self, @selector(setHarvestedAvatarImage:), 0);
    r27 = DYMsg(self, @selector(setNativeExtensionContainer:), 0);
    r28 = DYMsg(self, @selector(setNativeExtensionPageHost:), 0);
    r29 = DYMsg(self, @selector(setExtensionCardModels:), NSArray0__struct);
    r30 = DYMsg(self, @selector(dismissExtensionPopoverAnimated:), 0);

label_0x0e6844: ;
    r31 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r5, @[@"nickname", @"passport_nickname"]);
    r32 = DYMsg(r31, @selector(length));
    if (!r32) goto label_0x0e6870;
    r33 = DYMsg(r1, @selector(setNickname:), r31);

label_0x0e6870: ;
    r34 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r5, @[@"uniqueIDForShow", @"uniqueID", @"shortID"]);
    r35 = DYMsg(r34, @selector(length));
    if (!r35) goto label_0x0e68a0;
    r36 = DYMsg(r1, @selector(setDouyinID:), r34);

label_0x0e68a0: ;
    r37 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r5, @[@"signature", @"profileSignature"]);
    r38 = DYMsg(r37, @selector(length));
    if (!r38) goto label_0x0e6c18;
    r39 = DYMsg(r1, @selector(setSignature:), r37);
    r40 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r5, @[@"signatureExtra"]);
    r41 = DYMsg(r37, @selector(length));
    if (!r41) goto label_0x0e6bf8;
    r42 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r43 = DYCallSDK(objc_opt_isKindOfClass, r40, r42, r5, @[@"signatureExtra"]);
    if (!(r43 & 1)) goto label_0x0e6bf8;
    r44 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r45 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"0123456789");
    r46 = DYMsg(r45, @selector(invertedSet));
    r47 = DYMsg(r40, @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, (v29 - 0xf0), 16);
    if (!r47) goto label_0x0e6bd4;

label_0x0e6990: ;

label_0x0e6994: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0e69a4;
    r48 = DYCallSDK(objc_enumerationMutation, r40);

label_0x0e69a4: ;
    r49 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), v8[0], @[@"type"], -1);
    if (!r49) goto label_0x0e69c8;
    if ((0 + 1) < r47) goto label_0x0e6994;
    goto label_0x0e6bc4;
    r50 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), v8[0], @[@"start"], -1);
    r51 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), v8[0], @[@"end"], -1);
    if (((r50 >> 63) & 1)) goto label_0x0e69bc;
    if ((0 + 1) <= r47) goto label_0x0e69bc;
    r52 = DYMsg(r37, @selector(length));
    if (r51 > r52) goto label_0x0e69bc;
    r53 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), v8[0], @[@"userId"]);
    r54 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), v8[0], @[@"secUserID"]);
    r55 = DYMsg(r53, @selector(length));
    if (!r55) goto label_0x0e6a7c;
    r56 = DYMsg(r53, @selector(isEqualToString:), @"0");
    if ((r56 & 1)) goto label_0x0e6a7c;
    r57 = DYMsg(r53, @selector(rangeOfCharacterFromSet:), r46);
    if (r57 != 9223372036854775807) goto label_0x0e6a7c;
    goto label_0x0e6a88;
    r58 = DYMsg(r54, @selector(length));
    if (!r58) goto label_0x0e6bb4;

label_0x0e6a88: ;
    r59 = DYMsg(DYMsg(objc_getClass("NSURLComponents"), @selector(alloc)), @selector(init));
    r60 = DYMsg(r59, @selector(setScheme:), @"aweme");
    r61 = DYMsg(r59, @selector(setHost:), @"user");
    if (!0) goto label_0x0e6ae0;
    r62 = DYMsg(@"/profile/", @selector(stringByAppendingString:), r53);

label_0x0e6ae0: ;
    r63 = DYMsg(r59, @selector(setPath:), v2);
    if (!0) goto label_0x0e6af0;
    r64 = DYMsg(r54, @selector(length));
    if (!r64) goto label_0x0e6b54;
    r65 = DYMsg(objc_getClass("NSURLQueryItem"), @selector(queryItemWithName:value:), @"sec_uid", r54);
    r66 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xf8), 1);
    r67 = DYMsg(r59, @selector(setQueryItems:), r66);

label_0x0e6b54: ;
    r68 = DYMsg(r59, @selector(URL));
    if (!r68) goto label_0x0e6bac;
    r69 = DYMsg(r59, @selector(URL));
    r70 = DYMsg(objc_getClass("NSValue"), @selector(valueWithRange:), r50);
    r71 = DYMsg(r44, @selector(setObject:forKeyedSubscript:), r69, r70);
    goto label_0x0e69bc;
    r72 = DYMsg(r40, @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, (v29 - 0xf0), 16);
    if (r72) goto label_0x0e6990;
    r73 = DYMsg(r44, @selector(copy));
    goto label_0x0e6bfc;
    r74 = DYMsg(r1, @selector(setSignatureLinks:), NSDictionary0__struct);

label_0x0e6c18: ;
    r75 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r5, @[@"avatarLarger", @"avatar300", @"avatarMedium", @"avatarThumb", @"avatarURLs"]);
    r76 = hook_or_fn_0x0eff90(r75, r5, @[@"avatarLarger", @"avatar300", @"avatarMedium", @"avatarThumb", @"avatarURLs"]);
    r77 = DYMsg(r1, @selector(setAvatarURL:), r76);
    r78 = DYMsg(self, @selector(harvestedAvatarImage));
    if (r78) goto label_0x0e6da8;
    r79 = DYMsg(@[@"avatarLarger", @"avatar300", @"avatarMedium", @"avatarThumb", @"avatarURLs"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x428, 16);
    if (!r79) goto label_0x0e6da4;

label_0x0e6ca0: ;

label_0x0e6ca4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0e6cb4;
    r80 = DYCallSDK(objc_enumerationMutation, @[@"avatarLarger", @"avatar300", @"avatarMedium", @"avatarThumb", @"avatarURLs"]);

label_0x0e6cb4: ;
    r81 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x420, 1);
    r82 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r5, r81);
    r83 = hook_or_fn_0x0eff90(r82, r5, r81);
    r84 = DYMsg(r83, @selector(length));
    if (!r84) goto label_0x0e6d50;
    r85 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(cachedDouyinImageForURLString:), r83);
    if (!r85) goto label_0x0e6d4c;
    goto label_0x0e6d50;

label_0x0e6d4c: ;
    if (!1) goto label_0x0e6d84;
    if ((0 + 1) < r79) goto label_0x0e6ca4;
    r86 = DYMsg(@[@"avatarLarger", @"avatar300", @"avatarMedium", @"avatarThumb", @"avatarURLs"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x428, 16);
    if (r86) goto label_0x0e6ca0;
    goto label_0x0e6da8;

label_0x0e6d84: ;
    goto label_0x0e6da8;
    goto label_0x0e71f8;

label_0x0e6da4: ;
    r87 = DYMsg(r1, @selector(setAvatarImage:), 0);
    r88 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r5, @[@"profileCover", @"whiteProfileCover", @"coverURL", @"coverUrls", @"coverAndHeadImageInfo", @"coverUrl"]);
    r89 = hook_or_fn_0x0eff90(r88, r5, @[@"profileCover", @"whiteProfileCover", @"coverURL", @"coverUrls", @"coverAndHeadImageInfo", @"coverUrl"]);
    r90 = DYMsg(r89, @selector(length));
    if (!r88) goto label_0x0e6e24;
    if (r90) goto label_0x0e6e24;
    r91 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r88, @[@"coverList", @"bannerList", @"coverURL", @"originURLList", @"urlList"]);
    r92 = hook_or_fn_0x0eff90(r91, r88, @[@"coverList", @"bannerList", @"coverURL", @"originURLList", @"urlList"]);

label_0x0e6e24: ;
    r93 = DYMsg(self, @selector(harvestedCoverURL));
    r94 = DYMsg(r93, @selector(length));
    if (!r94) goto label_0x0e6e58;
    r95 = DYMsg(self, @selector(harvestedCoverURL));
    goto label_0x0e6e5c;

label_0x0e6e58: ;
    r96 = DYMsg(r1, @selector(setCoverURL:), r92);
    if (!r94) goto label_0x0e6e6c;
    r97 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r5, @[@"hasStory", @"showStory"], 0);
    if (!(r97 & 1)) goto label_0x0e6e90;
    goto label_0x0e6ea8;

label_0x0e6e90: ;
    r98 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r5, @[@"storyCount"], 0);

label_0x0e6ea8: ;
    r99 = DYMsg(r1, @selector(setHasStory:), v2);
    r100 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r5, @[@"totalFavorited", @"favoritedCount"], 0);
    r101 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r5, @[@"followingCount"], 0);
    r102 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r5, @[@"displayedFollowerCount", @"followerCount", @"fansCount"], 0);
    r103 = hook_or_fn_0x0f1ae8(r100, r5, @[@"displayedFollowerCount", @"followerCount", @"fansCount"]);
    r104 = DYMsg(r1, @selector(setPraiseText:), r103);
    r105 = hook_or_fn_0x0f1ae8(r101, r103, @[@"displayedFollowerCount", @"followerCount", @"fansCount"]);
    r106 = DYMsg(r1, @selector(setFollowingText:), r105);
    r107 = hook_or_fn_0x0f1ae8(r102, r105, @[@"displayedFollowerCount", @"followerCount", @"fansCount"]);
    r108 = DYMsg(r1, @selector(setFollowerText:), r107);
    r109 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r5, @[@"followStatus", @"cacheFollowStatus"], 0);
    r110 = DYMsg(r1, @selector(setFollowStatus:), r109);
    r111 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r5, @[@"followerStatus"], 0);
    r112 = DYMsg(r1, @selector(setFollowerStatus:), r111);
    r113 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r5, @[@"hideLocation"], 0);
    if (!(r113 & 1)) goto label_0x0e6fb0;
    goto label_0x0e71f8;
    r114 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r115 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r5, @[@"country", @"countryName"]);
    r116 = DYMsg(r115, @selector(stringByTrimmingCharactersInSet:), r114);
    r117 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r5, @[@"province"]);
    r118 = DYMsg(r117, @selector(stringByTrimmingCharactersInSet:), r114);
    r119 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r5, @[@"city"]);
    r120 = DYMsg(r119, @selector(stringByTrimmingCharactersInSet:), r114);
    r121 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r5, @[@"district"]);
    r122 = DYMsg(r121, @selector(stringByTrimmingCharactersInSet:), r114);
    r123 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r5, @[@"displayLocation", @"location"]);
    r124 = DYMsg(r123, @selector(stringByTrimmingCharactersInSet:), r114);
    r125 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r126 = DYMsg(r116, @selector(isEqualToString:), @"中国");
    if ((r126 & 1)) goto label_0x0e714c;
    r127 = DYMsg(r116, @selector(isEqualToString:), @"中国大陆");
    if ((r127 & 1)) goto label_0x0e714c;
    r128 = DYMsg(r116, @selector(isEqualToString:), @"中国内地");
    if ((r128 & 1)) goto label_0x0e714c;
    r129 = DYMsg(r116, @selector(isEqualToString:), @"中华人民共和国");
    if (!(r129 & 1)) goto label_0x0e7d10;

label_0x0e714c: ;
    r130 = DYMsg(r118, @selector(length));
    if (r130) goto label_0x0e716c;
    r131 = DYMsg(r120, @selector(length));
    if (r131) goto label_0x0e716c;
    r132 = DYMsg(r122, @selector(length));
    r133 = DYMsg(r116, @selector(length));
    if (!r133) goto label_0x0e7180;
    if ((1 & 1)) goto label_0x0e7180;
    return ((v29 - 0xf0)[0x10])((v29 - 0xf0), r116);

label_0x0e7180: ;
    r134 = ((v29 - 0xf0)[0x10])((v29 - 0xf0), r118);
    r135 = ((v29 - 0xf0)[0x10])((v29 - 0xf0), r120);
    r136 = ((v29 - 0xf0)[0x10])((v29 - 0xf0), r122);
    r137 = DYMsg(r125, @selector(count));
    if (r137) goto label_0x0e71c0;
    r138 = DYMsg(r124, @selector(length));
    if (!r138) goto label_0x0e71c0;
    r139 = DYMsg(r125, @selector(addObject:), r124);
    r140 = DYMsg(r125, @selector(componentsJoinedByString:), @" · ");
    r141 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r142 = DYMsg(self, @selector(harvestedNativeTags));
    r143 = DYMsg(r142, @selector(count));
    if (!r143) goto label_0x0e7268;
    r144 = DYMsg(self, @selector(harvestedNativeTags));
    r145 = DYMsg(r141, @selector(addObjectsFromArray:), r144);
    goto label_0x0e7388;

label_0x0e7268: ;
    if (!1) goto label_0x0e72b8;
    r146 = DYMsg(r140, @selector(length));
    if (!r146) goto label_0x0e727c;
    r147 = DYMsg(r141, @selector(addObject:), r140);

label_0x0e727c: ;
    r148 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r5, @[@"genderDisplayString", @"defaultGenderDisplayString"]);
    r149 = DYMsg(r148, @selector(isEqualToString:), @"他");
    if (!(r149 & 1)) goto label_0x0e72c0;
    goto label_0x0e72d8;

label_0x0e72b8: ;
    goto label_0x0e738c;

label_0x0e72c0: ;
    r150 = DYMsg(r148, @selector(isEqualToString:), @"她");
    if (!r150) goto label_0x0e72e0;

label_0x0e72e0: ;
    r151 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r5, @[@"userAge"], 0);
    r152 = DYMsg(@"女", @selector(length));
    if (!r152) goto label_0x0e7330;
    if ((r151 - 1) > 0x76) goto label_0x0e7330;

label_0x0e7314: ;
    r153 = DYMsg(v0, @selector(stringWithFormat:), v2);
    r154 = DYMsg(r141, @selector(addObject:), r153);
    goto label_0x0e735c;
    r155 = DYMsg(@"女", @selector(length));
    if (!r155) goto label_0x0e7340;
    r156 = DYMsg(r141, @selector(addObject:), @"女");
    goto label_0x0e735c;

label_0x0e7340: ;
    if ((r151 - 1) > 0x76) goto label_0x0e735c;
    goto label_0x0e7314;

label_0x0e735c: ;
    r157 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r5, @[@"schoolName"]);
    r158 = DYMsg(r157, @selector(length));
    if (!r158) goto label_0x0e7384;
    r159 = DYMsg(r141, @selector(addObject:), r157);
    r160 = DYMsg(r140, @selector(length));
    if (!r160) goto label_0x0e74d0;
    r161 = DYMsg(r141, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x3a0, 16);
    if (!r161) goto label_0x0e74ac;

label_0x0e73d0: ;

label_0x0e73d4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0e73e4;
    r162 = DYCallSDK(objc_enumerationMutation, r141);

label_0x0e73e4: ;
    r163 = DYMsg(v8[0], @selector(containsString:), @"IP");
    if ((r163 & 1)) goto label_0x0e7490;
    r164 = DYMsg(v8[0], @selector(containsString:), @"属地");
    if ((r164 & 1)) goto label_0x0e7490;
    r165 = DYMsg(v8[0], @selector(containsString:), r140);
    if ((r165 & 1)) goto label_0x0e74c4;
    r166 = DYMsg(r125, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x320, 16);
    if (!r166) goto label_0x0e7480;

label_0x0e7434: ;

label_0x0e7438: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0e7448;
    r167 = DYCallSDK(objc_enumerationMutation, r125);

label_0x0e7448: ;
    r168 = DYMsg(v8[0], @selector(length));
    if (!r168) goto label_0x0e7464;
    r169 = DYMsg(v8[0], @selector(containsString:), v8[0]);
    if ((r169 & 1)) goto label_0x0e74b8;
    if ((0 + 1) < r166) goto label_0x0e7438;
    r170 = DYMsg(r125, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x320, 16);
    if (r170) goto label_0x0e7434;
    if ((0 + 1) < r161) goto label_0x0e73d4;
    r171 = DYMsg(r141, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x3a0, 16);
    if (r171) goto label_0x0e73d0;
    r172 = DYMsg(r141, @selector(addObject:), r140);
    goto label_0x0e74cc;

label_0x0e74cc: ;
    r173 = DYMsg(r141, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x2a0, 16);
    if (!r173) goto label_0x0e7548;

label_0x0e74fc: ;

label_0x0e7500: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0e7510;
    r174 = DYCallSDK(objc_enumerationMutation, r141);

label_0x0e7510: ;
    r175 = DYMsg(v8[0], @selector(containsString:), @"IP");
    if ((r175 & 1)) goto label_0x0e7678;
    r176 = DYMsg(v8[0], @selector(containsString:), @"属地");
    if ((r176 & 1)) goto label_0x0e7678;
    if ((0 + 1) < r173) goto label_0x0e7500;
    r177 = DYMsg(r141, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x2a0, 16);
    if (r177) goto label_0x0e74fc;
    if (!0) goto label_0x0e7870;
    r178 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r5, @[@"ipLocation", @"iplocation"]);
    r179 = DYMsg(r178, @selector(length));
    if (r179) goto label_0x0e7d6c;
    r180 = DYMsg(self, @selector(headerContainerVC));
    r181 = DYMsg(r180, @selector(isViewLoaded));
    if (!r181) goto label_0x0e7d08;
    r182 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r183 = DYMsg(self, @selector(headerContainerVC));
    r184 = DYMsg(r183, @selector(view));
    r185 = hook_or_fn_0x0f1b7c(r184, r182, 7, 1);
    r186 = DYMsg(r182, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x220, 16);
    if (!r186) goto label_0x0e7d58;

label_0x0e7618: ;

label_0x0e761c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0e762c;
    r187 = DYCallSDK(objc_enumerationMutation, r182);

label_0x0e762c: ;
    r188 = DYMsg(v8[0], @selector(containsString:), @"IP");
    if ((r188 & 1)) goto label_0x0e764c;
    r189 = DYMsg(v8[0], @selector(containsString:), @"属地");
    if (!r189) goto label_0x0e7658;
    r190 = DYMsg(v8[0], @selector(length));
    if (r190 <= 24) goto label_0x0e7d3c;
    if ((0 + 1) < r186) goto label_0x0e761c;
    r191 = DYMsg(r182, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x220, 16);
    if (r191) goto label_0x0e7618;
    goto label_0x0e7d44;

label_0x0e7678: ;
    r192 = DYMsg(r5, @selector(copy));
    r193 = DYMsg(r1, @selector(setTags:), r192);
    r194 = DYMsg(self, @selector(harvestedFollowTitle));
    r195 = DYMsg(r1, @selector(setFollowButtonTitle:), r194);
    r196 = DYMsg(self, @selector(nativeUrgeButton));
    r197 = DYMsg(r1, @selector(setCanShowUrgeButton:), (r196 != 0));
    r198 = DYMsg(self, @selector(nativeMessageButton));
    if (!r198) goto label_0x0e76f8;
    goto label_0x0e7710;

label_0x0e76f8: ;
    r199 = DYMsg(@selector(iconOnlyMode)[0xf60], @selector(safeBoolFrom:selectors:defaultValue:), (0 + 1), @[@"shouldShowMessageEntry"], 1);

label_0x0e7710: ;
    r200 = DYMsg(r1, @selector(setCanShowMessageButton:), v2);
    r201 = DYMsg(self, @selector(nativeMessageButton));
    if ((((r201 == 0) ? w8 : (0 + 1)) & 1)) goto label_0x0e7748;
    r202 = DYMsg(r1, @selector(setCanShowMessageButton:), 1);

label_0x0e7748: ;
    r203 = DYMsg(self, @selector(nativeRecommendButton));
    r204 = DYMsg(r1, @selector(setCanShowRecommendButton:), (r203 != 0));
    r205 = DYMsg(self, @selector(harvestExtensionItemsForUser:), (0 + 1));
    r206 = DYMsg(r1, @selector(setExtensionItems:), r205);
    r207 = DYMsg(self, @selector(fullUserLoaded));
    if (w8 != 1) goto label_0x0e77d0;
    r208 = DYCallSDK(NSSelectorFromString, @"showFavoriteList", r205);
    r209 = DYCallSDK(objc_opt_respondsToSelector, (0 + 1), r208, r205);
    if (!(r209 & 1)) goto label_0x0e77d8;
    r210 = DYMsg(@selector(iconOnlyMode)[0xf60], @selector(safeBoolFrom:selectors:defaultValue:), (0 + 1), @[@"showFavoriteList"], 1);
    goto label_0x0e77dc;

label_0x0e77d0: ;
    goto label_0x0e77f8;

label_0x0e77d8: ;

label_0x0e77dc: ;
    r211 = DYMsg(@selector(iconOnlyMode)[0xf60], @selector(safeBoolFrom:selectors:defaultValue:), (0 + 1), @[@"secret", @"privateAccount"], 0);
    r212 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r213 = DYMsg(self, @selector(nativeSegmentView));
    if (!r213) goto label_0x0e7828;
    goto label_0x0e78ac;

label_0x0e7828: ;
    r214 = DYMsg(self, @selector(tabListVC));
    r215 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r214, @[@"segmentView"]);
    if (!r215) goto label_0x0e7878;
    goto label_0x0e789c;

label_0x0e7870: ;
    goto label_0x0e7688;

label_0x0e7878: ;
    r216 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"segmentView"]);
    if (!r216) goto label_0x0e7bac;
    r217 = DYMsg(self, @selector(setNativeSegmentView:), r216);
    r218 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r216, @[@"selectedIndex"], 0);

label_0x0e78d0: ;
    r219 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"tabHelper"]);
    r220 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r219, @[@"tabArray"]);
    r221 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r222 = DYCallSDK(objc_opt_isKindOfClass, r220, r221, r219, @[@"tabArray"]);
    if (!(r207 & 1)) goto label_0x0e7bc8;
    r223 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r219, @[@"tabTitles"]);
    r224 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r225 = DYCallSDK(objc_opt_isKindOfClass, r223, r224, r219, @[@"tabTitles"]);
    if (!(r225 & 1)) goto label_0x0e7a78;
    r226 = DYMsg(r223, @selector(count));
    if (!r226) goto label_0x0e7a78;
    r227 = DYMsg(r223, @selector(count));
    if (0 >= r227) goto label_0x0e7a74;
    r228 = DYMsg(r223, @selector(objectAtIndexedSubscript:), 0);
    r229 = DYMsg(objc_getClass("NSString"), @selector(class));
    r230 = DYCallSDK(objc_opt_isKindOfClass, r228, r229, 0, @[@"tabTitles"]);
    r231 = DYMsg(((0 != r227) ? DYVal(r228 ) : DYVal(0)), @selector(length));
    if (!r231) goto label_0x0e7a60;
    r232 = (DYVal(&local_0x70[0x10]))(&local_0x70, 0, ((0 != r227) ? DYVal(r228 ) : DYVal(0)), 0);
    if (!r232) goto label_0x0e7a14;
    r233 = DYMsg(((0 != r227) ? DYVal(r228 ) : DYVal(0)), @selector(containsString:), @"🔒");
    if (!(r233 & 1)) goto label_0x0e7a34;
    r234 = hook_or_fn_0x0f1dc8(((0 != r227) ? DYVal(r228 ) : DYVal(0)), 0, r216, r219);
    goto label_0x0e7a50;
    r235 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ 🔒");
    r236 = DYMsg(r212, @selector(addObject:), r235);
    goto label_0x0e79b4;

label_0x0e7a78: ;
    if ((0 & 1)) goto label_0x0e7bc4;
    r237 = DYMsg(r212, @selector(count));
    if (r237) goto label_0x0e7bc4;
    r238 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r216, @[@"segmentItems", @"segmentItemArray", @"itemModels", @"items", @"titles", @"titleArray"]);
    r239 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r240 = DYCallSDK(objc_opt_isKindOfClass, r238, r239, r216, @[@"segmentItems", @"segmentItemArray", @"itemModels", @"items", @"titles", @"titleArray"]);
    if (!(r240 & 1)) goto label_0x0e7bc0;
    r241 = DYMsg(r238, @selector(count));
    if (0 >= r241) goto label_0x0e7bbc;
    r242 = DYMsg(r238, @selector(objectAtIndexedSubscript:), 0);
    r243 = DYMsg(objc_getClass("NSString"), @selector(class));
    r244 = DYCallSDK(objc_opt_isKindOfClass, r242, r243, 0, @[@"segmentItems", @"segmentItemArray", @"itemModels", @"items", @"titles", @"titleArray"]);
    if (!(r244 & 1)) goto label_0x0e7af4;
    goto label_0x0e7b14;
    r245 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r242, @[@"title", @"selectedTitle", @"backupTitle", @"text", @"displayTitle"]);
    r246 = DYMsg(r245, @selector(length));
    if (!r246) goto label_0x0e7b98;
    r247 = DYMsg(objc_getClass("NSString"), @selector(class));
    r248 = DYCallSDK(objc_opt_isKindOfClass, r242, r247, r242, @[@"title", @"selectedTitle", @"backupTitle", @"text", @"displayTitle"]);
    r249 = (DYVal(&local_0x70[0x10]))(&local_0x70, 0, r245, ((0 != r241) ? DYVal(0 ) : DYVal(r242)));
    if (!r249) goto label_0x0e7b4c;
    r250 = DYMsg(r245, @selector(containsString:), @"🔒");
    if (!(r250 & 1)) goto label_0x0e7b6c;
    r251 = hook_or_fn_0x0f1dc8(r245, 0, r216, r219);
    goto label_0x0e7b88;
    r252 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ 🔒");
    r253 = DYMsg(r212, @selector(addObject:), r252);
    goto label_0x0e7abc;

label_0x0e7bac: ;
    goto label_0x0e78d0;

label_0x0e7bc8: ;
    if (0 <= 0) goto label_0x0e7be0;
    goto label_0x0e7c1c;

label_0x0e7be0: ;
    r254 = DYMsg(0, @selector(tabListVC));
    r255 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r254, @[@"selectedIndex"], -1);
    r256 = DYMsg(r212, @selector(count));
    if (r256) goto label_0x0e7c64;
    r257 = hook_or_fn_0x0f1dc8(@"作品", 0, r216, r219);
    r258 = DYMsg(r257, @selector(length));
    r259 = DYMsg(r212, @selector(addObject:), ((r258 == 0) ? DYVal(@"作品" ) : DYVal(r257)));
    r260 = DYMsg(self, @selector(pendingSelectedTabIndex));
    if (((r260 >> 63) & 1)) goto label_0x0e7c90;
    r261 = DYCallSDK(CACurrentMediaTime, r260, 0, ((r258 == 0) ? DYVal(@"作品" ) : DYVal(r257)), r219);
    r262 = DYMsg(self, @selector(pendingSelectedTabUntil));
    if (d8 <= d0) goto label_0x0e7c90;
    r263 = DYMsg(self, @selector(pendingSelectedTabIndex));

label_0x0e7c90: ;
    if (((r263 >> 63) & 1)) goto label_0x0e7ca0;
    r264 = DYMsg(r212, @selector(count));
    if (r263 < r264) goto label_0x0e7ca4;

label_0x0e7ca0: ;

label_0x0e7ca4: ;
    r265 = DYMsg(r1, @selector(setTabTitles:), r212);
    r266 = DYMsg(r1, @selector(setSelectedTabIndex:), 0);
    if (stack_chk_guard != v8) goto label_0x0e7e38;
    return r1;

label_0x0e7d08: ;
    goto label_0x0e7d6c;

label_0x0e7d10: ;
    r267 = DYMsg(((r255 < 0) ? DYVal(0 ) : DYVal(r255)), @selector(lowercaseString));
    r268 = DYMsg(r267, @selector(isEqualToString:), @"china");
    if (!(r268 & 1)) goto label_0x0e7e04;
    goto label_0x0e7e2c;

label_0x0e7d44: ;
    goto label_0x0e7d5c;

label_0x0e7d58: ;
    r269 = DYMsg(r1, @selector(length));
    if (!r269) goto label_0x0e7684;
    r270 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r271 = DYMsg(r1, @selector(stringByTrimmingCharactersInSet:), r270);
    r272 = DYMsg(r271, @selector(containsString:), @"IP");
    if ((r272 & 1)) goto label_0x0e7db8;
    r273 = DYMsg(r271, @selector(containsString:), @"属地");
    if (!r273) goto label_0x0e7dc4;
    goto label_0x0e7de8;
    r274 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"IP：%@");

label_0x0e7de8: ;
    r275 = DYMsg(r141, @selector(insertObject:atIndex:), r274, 0);
    goto label_0x0e7684;

label_0x0e7e04: ;
    r276 = DYMsg(self, @selector(lowercaseString));
    r277 = DYMsg(r276, @selector(isEqualToString:), @"cn");
    goto label_0x0e7150;

label_0x0e7e38: ;

label_0x0e6840: ;
label_0x0e69bc: ;
label_0x0e69c8: ;
label_0x0e6a7c: ;
label_0x0e6af0: ;
label_0x0e6bac: ;
label_0x0e6bb4: ;
label_0x0e6bc4: ;
label_0x0e6bd4: ;
label_0x0e6bf8: ;
label_0x0e6bfc: ;
label_0x0e6d50: ;
label_0x0e6d90: ;
label_0x0e6da8: ;
label_0x0e6e5c: ;
label_0x0e6e6c: ;
label_0x0e6fb0: ;
label_0x0e7150: ;
label_0x0e716c: ;
label_0x0e71c0: ;
label_0x0e71f8: ;
label_0x0e72d8: ;
label_0x0e7330: ;
label_0x0e7384: ;
label_0x0e7388: ;
label_0x0e738c: ;
label_0x0e7464: ;
label_0x0e7480: ;
label_0x0e7490: ;
label_0x0e74ac: ;
label_0x0e74b8: ;
label_0x0e74c4: ;
label_0x0e74d0: ;
label_0x0e7548: ;
label_0x0e764c: ;
label_0x0e7658: ;
label_0x0e7684: ;
label_0x0e7688: ;
label_0x0e77f8: ;
label_0x0e789c: ;
label_0x0e78ac: ;
label_0x0e79b4: ;
label_0x0e7a14: ;
label_0x0e7a34: ;
label_0x0e7a50: ;
label_0x0e7a60: ;
label_0x0e7a74: ;
label_0x0e7abc: ;
label_0x0e7af4: ;
label_0x0e7b14: ;
label_0x0e7b4c: ;
label_0x0e7b6c: ;
label_0x0e7b88: ;
label_0x0e7b98: ;
label_0x0e7bbc: ;
label_0x0e7bc0: ;
label_0x0e7bc4: ;
label_0x0e7c1c: ;
label_0x0e7c64: ;
label_0x0e7d3c: ;
label_0x0e7d5c: ;
label_0x0e7d6c: ;
label_0x0e7db8: ;
label_0x0e7dc4: ;
label_0x0e7e2c: ;
    return (id)DYVal();
}

// [0x0e7e3c..0x0e7ff4]
- (double)baseHeaderHeight {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v3;
    double d0 = 0.0, d2 = 0.0;
    r1 = DYMsg(self, @selector(detailVC));
    if (!r1) goto label_0x0e7eac;
    r2 = DYMsg(r1, @selector(isViewLoaded));
    if (!r2) goto label_0x0e7eac;
    r3 = DYMsg(r1, @selector(view));
    r4 = DYMsg(r3, @selector(bounds));
    if (d2 <= 50) goto label_0x0e7fec;
    r5 = DYMsg(r1, @selector(view));
    r6 = DYMsg(r5, @selector(bounds));
    goto label_0x0e7ed0;

label_0x0e7eac: ;

label_0x0e7eb0: ;
    r7 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r8 = DYMsg(r7, @selector(bounds));
    if (!0) goto label_0x0e7ed4;

label_0x0e7ed4: ;
    r9 = DYMsg(r1, @selector(view));
    r10 = hook_or_fn_0x0f1500(r9);
    r11 = DYMsg(self, @selector(headerView));
    if (r11) goto label_0x0e7f68;
    r12 = DYMsg(DYMsg(objc_getClass("TKKSUserDetailHeaderView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, 360));
    r13 = DYMsg(self, @selector(setHeaderView:), r12);
    r14 = DYMsg(self, @selector(headerView));
    r15 = DYMsg(r14, @selector(setDelegate:), self);
    r16 = DYMsg(self, @selector(headerView));
    r17 = DYMsg(r16, @selector(setTag:), 0xbdfdb);

label_0x0e7f68: ;
    r18 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r19 = DYMsg(r18, @selector(userDetailStyle));
    r20 = DYMsg(self, @selector(headerView));
    r21 = DYMsg(r20, @selector(setDetailStyle:), r19);
    r22 = DYMsg(self, @selector(headerView));
    r23 = DYMsg(r22, @selector(setSyncedProfileMode:), 0);
    r24 = DYMsg(self, @selector(headerView));
    r25 = DYMsg(r24, @selector(preferredHeightForWidth:safeAreaTop:), 0, v3);
    return d0;

label_0x0e7fec: ;
    goto label_0x0e7eb0;

label_0x0e7ed0: ;
    return (double)DYVal();
}

// [0x0e7ff4..0x0e800c]
- (double)reportedHeaderHeight {
    DYVal r1;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(baseHeaderHeight));
    return (d0 + 10);
}

// [0x0e800c..0x0e81a4]
- (void)harvestCoverFromBannerView:(id)harvestCoverFromBannerView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v30;
    if (!harvestCoverFromBannerView) goto label_0x0e8198;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), harvestCoverFromBannerView, @[@"bannerList", @"infiniteBannerList"]);
    r2 = hook_or_fn_0x0eff90(r1, v30, harvestCoverFromBannerView, @[@"bannerList", @"infiniteBannerList"]);
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x0e80c8;
    r4 = DYMsg(self, @selector(harvestedCoverURL));
    r5 = DYMsg(r4, @selector(isEqualToString:), r2);
    if ((r5 & 1)) goto label_0x0e80c8;
    r6 = DYMsg(self, @selector(setHarvestedCoverURL:), r2);
    r7 = DYMsg(self, @selector(backdropView));
    r8 = DYMsg(self, @selector(lastSnapshot));
    r9 = DYMsg(r8, @selector(avatarURL));
    r10 = DYMsg(r7, @selector(applyCoverURL:fallbackAvatarURL:), r2, r9);

label_0x0e80c8: ;
    r11 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), harvestCoverFromBannerView, @[@"imageView", @"scaleImageView"]);
    r12 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r11, r12, harvestCoverFromBannerView, @[@"imageView", @"scaleImageView"]);
    if (!(r13 & 1)) goto label_0x0e8110;
    r14 = DYMsg(r11, @selector(image));
    if (!r14) goto label_0x0e8110;
    goto label_0x0e812c;
    r15 = DYMsg(self, @selector(findFirstLargeImageInView:depth:), harvestCoverFromBannerView, 5);
    if (!r15) goto label_0x0e8188;

label_0x0e812c: ;
    r16 = DYMsg(self, @selector(harvestedCoverImage));
    if (r16 == r15) goto label_0x0e8188;
    r17 = DYMsg(self, @selector(setHarvestedCoverImage:), r15);
    r18 = DYMsg(self, @selector(harvestedCoverURL));
    r19 = DYMsg(r18, @selector(length));
    if (r19) goto label_0x0e8188;
    r20 = DYMsg(self, @selector(backdropView));
    r21 = DYMsg(r20, @selector(applyDirectCoverImage:), r15);

label_0x0e8198: ;
    return;

label_0x0e8110: ;
label_0x0e8188: ;
    return;
}

// [0x0e81a4..0x0e82a8]
- (id)findFirstAvatarImageInView:(id)findFirstAvatarImageInView depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!findFirstAvatarImageInView) goto label_0x0e828c;
    if (((depth >> 63) & 1)) goto label_0x0e828c;
    r1 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, findFirstAvatarImageInView, r1, findFirstAvatarImageInView, depth);
    if (!(r2 & 1)) goto label_0x0e8214;
    r3 = DYMsg(findFirstAvatarImageInView, @selector(image));
    if (!r3) goto label_0x0e8210;
    r4 = DYMsg(r3, @selector(size));
    if (findFirstAvatarImageInView < 30) goto label_0x0e8210;
    r5 = DYMsg(r3, @selector(size));
    if (depth >= 30) goto label_0x0e828c;

label_0x0e8214: ;
    if (!depth) goto label_0x0e8288;
    r6 = DYMsg(findFirstAvatarImageInView, @selector(subviews));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r7) goto label_0x0e8274;

label_0x0e8238: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0e8248;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = DYMsg(self, @selector(findFirstAvatarImageInView:depth:), (*DYVal(v8))[0], (depth - 1));
    if (r9) goto label_0x0e827c;
    if ((0 + 1) < r7) goto label_0x0e823c;
    r10 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x0e8238;

label_0x0e8274: ;
    goto label_0x0e8280;

label_0x0e827c: ;
    goto label_0x0e828c;

label_0x0e8288: ;
    if (stack_chk_guard != v8) goto label_0x0e82a4;
    return 0;

label_0x0e82a4: ;

label_0x0e8210: ;
label_0x0e823c: ;
label_0x0e8248: ;
label_0x0e8280: ;
label_0x0e828c: ;
    return (id)DYVal();
}

// [0x0e82a8..0x0e8310]
- (void)harvestAvatarFromNativeCell:(id)harvestAvatarFromNativeCell {
    DYVal r1, r2, r3, r4;
    if (!harvestAvatarFromNativeCell) goto label_0x0e830c;
    r1 = DYMsg(self, @selector(findFirstAvatarImageInView:depth:), harvestAvatarFromNativeCell, 5);
    if (!r1) goto label_0x0e8300;
    r2 = DYMsg(self, @selector(harvestedAvatarImage));
    if (r2 == r1) goto label_0x0e8300;
    r3 = DYMsg(self, @selector(setHarvestedAvatarImage:), r1);
    r4 = DYMsg(self, @selector(scheduleRefreshUI));

label_0x0e8300: ;
    return;

label_0x0e830c: ;
    return;
}

// [0x0e8310..0x0e8414]
- (id)findFirstLargeImageInView:(id)findFirstLargeImageInView depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!findFirstLargeImageInView) goto label_0x0e83f8;
    if (((depth >> 63) & 1)) goto label_0x0e83f8;
    r1 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, findFirstLargeImageInView, r1, findFirstLargeImageInView, depth);
    if (!(r2 & 1)) goto label_0x0e8380;
    r3 = DYMsg(findFirstLargeImageInView, @selector(image));
    if (!r3) goto label_0x0e837c;
    r4 = DYMsg(r3, @selector(size));
    if (findFirstLargeImageInView < 80) goto label_0x0e837c;
    r5 = DYMsg(r3, @selector(size));
    if (80 >= 40) goto label_0x0e83f8;

label_0x0e8380: ;
    if (!depth) goto label_0x0e83f4;
    r6 = DYMsg(findFirstLargeImageInView, @selector(subviews));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r7) goto label_0x0e83e0;

label_0x0e83a4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0e83b4;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = DYMsg(self, @selector(findFirstLargeImageInView:depth:), (*DYVal(v8))[0], (depth - 1));
    if (r9) goto label_0x0e83e8;
    if ((0 + 1) < r7) goto label_0x0e83a8;
    r10 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x0e83a4;

label_0x0e83e0: ;
    goto label_0x0e83ec;

label_0x0e83e8: ;
    goto label_0x0e83f8;

label_0x0e83f4: ;
    if (stack_chk_guard != v8) goto label_0x0e8410;
    return 0;

label_0x0e8410: ;

label_0x0e837c: ;
label_0x0e83a8: ;
label_0x0e83b4: ;
label_0x0e83ec: ;
label_0x0e83f8: ;
    return (id)DYVal();
}

// [0x0e8414..0x0e8514]
- (void)silenceBannersInView:(id)silenceBannersInView depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!silenceBannersInView) goto label_0x0e84fc;
    if (((depth >> 63) & 1)) goto label_0x0e84fc;
    r1 = DYMsg(silenceBannersInView, @selector(tag));
    if (r1 <= 0xbdfd8) goto label_0x0e845c;
    r2 = DYMsg(silenceBannersInView, @selector(tag));
    if (r2 < (0xbdfd8 + 7)) goto label_0x0e84fc;
    r3 = DYMsg(silenceBannersInView, @selector(class));
    r4 = DYCallSDK(NSStringFromClass, r3, v30, silenceBannersInView, depth);
    r5 = DYMsg(r4, @selector(containsString:), @"BannerBGCover");
    if (!r5) goto label_0x0e84a0;
    r6 = DYMsg(r4, @selector(isEqualToString:), @"AWEProfileBannerBGCoverView");
    if (!r6) goto label_0x0e8498;
    r7 = DYMsg(self, @selector(harvestCoverFromBannerView:), silenceBannersInView);
    r8 = hook_or_fn_0x0efe10(silenceBannersInView, 1, silenceBannersInView, depth);
    goto label_0x0e84f8;

label_0x0e84a0: ;
    if (!depth) goto label_0x0e84f8;
    r9 = DYMsg(silenceBannersInView, @selector(subviews));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r10) goto label_0x0e84f4;

label_0x0e84c4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0e84d4;
    r11 = DYCallSDK(objc_enumerationMutation, r9);
    r12 = DYMsg(self, @selector(silenceBannersInView:depth:), (*DYVal(v8))[0], (depth - 1));
    if ((0 + 1) < r10) goto label_0x0e84c8;
    r13 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r13) goto label_0x0e84c4;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0e8510;
    return;

label_0x0e8510: ;

label_0x0e845c: ;
label_0x0e8498: ;
label_0x0e84c8: ;
label_0x0e84d4: ;
label_0x0e84f4: ;
label_0x0e84f8: ;
label_0x0e84fc: ;
    return;
}

// [0x0e8514..0x0e86b4]
- (void)enforceNativeSilence {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(isEnabled));
    if (!r1) goto label_0x0e86a0;
    r2 = DYMsg(self, @selector(detailVC));
    if (!r2) goto label_0x0e869c;
    r3 = DYMsg(r2, @selector(isViewLoaded));
    if (!r3) goto label_0x0e869c;
    r4 = DYMsg(self, @selector(headerContainerVC));
    r5 = DYMsg(r4, @selector(isViewLoaded));
    if (!r5) goto label_0x0e85a4;
    r6 = DYMsg(self, @selector(headerContainerVC));
    r7 = DYMsg(r6, @selector(view));
    r8 = hook_or_fn_0x0f0f98(r7, 1);

label_0x0e85a4: ;
    r9 = DYMsg(self, @selector(nativeSegmentView));
    if (!r9) goto label_0x0e85d8;
    r10 = DYMsg(self, @selector(nativeSegmentView));
    r11 = hook_or_fn_0x0efe10(r10, 1);

label_0x0e85d8: ;
    r12 = DYMsg(r2, @selector(view));
    r13 = hook_or_fn_0x0f1500(r12);
    r14 = DYMsg(r2, @selector(view));
    r15 = DYMsg(r14, @selector(subviews));
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r16) goto label_0x0e8678;

label_0x0e8624: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0e8634;
    r17 = DYCallSDK(objc_enumerationMutation, r15);
    r18 = DYMsg(r2, @selector(view));
    r19 = hook_or_fn_0x0f16bc((*DYVal(v8))[0], r18);
    if (!r19) goto label_0x0e8664;
    r20 = hook_or_fn_0x0efe10((*DYVal(v8))[0], 1);
    if ((0 + 1) < r16) goto label_0x0e8628;
    r21 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r21) goto label_0x0e8624;
    r22 = DYMsg(r2, @selector(view));
    r23 = DYMsg(self, @selector(silenceBannersInView:depth:), r22, 5);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0e86b0;
    return;

label_0x0e86b0: ;

label_0x0e8628: ;
label_0x0e8634: ;
label_0x0e8664: ;
label_0x0e8678: ;
label_0x0e869c: ;
label_0x0e86a0: ;
    return;
}

// [0x0e86b4..0x0e8998]
- (void)syncScrollWithTabListVC:(id)tabListVC scrollView:(id)scrollView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x0;
    DYVal v2, v30;
    double d15 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(detailVC));
    if (!r1) goto label_0x0e8968;
    r2 = DYMsg(r1, @selector(isViewLoaded));
    if (!r2) goto label_0x0e8968;
    r3 = DYMsg(self, @selector(isEnabled));
    if (!r3) goto label_0x0e8968;
    r4 = DYMsg(self, @selector(headerView));
    if (!r4) goto label_0x0e8968;
    r5 = DYMsg(self, @selector(tabPillBar));
    if (!r5) goto label_0x0e8968;
    r6 = DYMsg(self, @selector(enforceNativeSilence));
    r7 = DYMsg(r1, @selector(view));
    r8 = DYMsg(r7, @selector(bounds));
    if (d8 > 40) goto label_0x0e8968;
    r9 = DYMsg(r1, @selector(view));
    r10 = hook_or_fn_0x0f1500(r9, v30, tabListVC, scrollView);
    r11 = DYMsg(self, @selector(baseHeaderHeight));
    r12 = DYCallSDK(NSSelectorFromString, @"headerFrame", v30, tabListVC, scrollView);
    if (!tabListVC) goto label_0x0e87b8;
    goto label_0x0e87d0;

label_0x0e87b8: ;
    r13 = DYMsg(self, @selector(tabListVC));
    if (!r13) goto label_0x0e8810;
    r14 = DYCallSDK(objc_opt_respondsToSelector, r13, r12);
    if (!(r14 & 1)) goto label_0x0e8810;
    r15 = DYMsg(r13, r12, v2);
    goto label_0x0e8830;

label_0x0e8810: ;
    if (!scrollView) goto label_0x0e882c;
    r16 = DYMsg(scrollView, @selector(contentOffset));
    r17 = DYMsg(scrollView, @selector(contentInset));
    goto label_0x0e8830;

label_0x0e882c: ;

label_0x0e8830: ;
    r18 = DYMsg(self, @selector(setLastScrollTopY:), v2);
    r19 = DYMsg(self, @selector(extensionPopover));
    if (!r19) goto label_0x0e88c0;
    r20 = DYMsg(self, @selector(extensionPopover));
    r21 = DYMsg(r20, @selector(superview));
    if (!r21) goto label_0x0e88b8;
    r22 = DYMsg(self, @selector(popoverAnchorScrollTopY));
    if (d15 <= 8) goto label_0x0e88c0;
    r23 = DYMsg(self, @selector(dismissExtensionPopoverAnimated:), 1);
    goto label_0x0e88c0;

label_0x0e88c0: ;
    r24 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x0);
    return;

label_0x0e87d0: ;
label_0x0e88b8: ;
label_0x0e8968: ;
    return;
}

// [0x0e8998..0x0e9fe8]
- (void)refreshAllDetailUI {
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
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240;
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272;
    DYVal r273, r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288;
    DYVal r289, r290, r291, r292, r293, r294, r295, r296, r297, r298, r299, r300, r301, r302, r303, r304;
    DYVal r305, r306, r307, r308, r309, r310, r311;
    DYVal local_0x120, local_0x1a0, local_0x70, local_0xb0, local_0xd8, local_0xe0;
    DYVal stack_chk_guard, v2, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(detailVC));
    if (!r1) goto label_0x0e9f78;
    r2 = DYMsg(r1, @selector(isViewLoaded));
    if (!r2) goto label_0x0e9f78;
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(userDetailStyle));
    r5 = DYMsg(self, @selector(tabListVC));
    if (!r5) goto label_0x0e8a1c;
    goto label_0x0e8a78;

label_0x0e8a1c: ;
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"tabListViewController", @"tabListVC"]);
    if (!r6) goto label_0x0e8a4c;
    goto label_0x0e8a74;

label_0x0e8a4c: ;
    r7 = DYMsg(self, @selector(findChildVCOfClassName:underVC:depth:), @"AWERLTabListViewController", r1, 5);
    r8 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8, @"AWERLTabListViewController", r1);
    if (!(r9 & 1)) goto label_0x0e8a90;
    r10 = DYMsg(self, @selector(setTabListVC:), r7);

label_0x0e8a90: ;
    r11 = DYMsg(self, @selector(headerContainerVC));
    if (r11) goto label_0x0e8ac4;
    r12 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"profileHeaderVC"]);
    if (!r12) goto label_0x0e9b1c;

label_0x0e8acc: ;
    r13 = DYMsg(self, @selector(setHeaderContainerVC:), r12);

label_0x0e8adc: ;
    if (!r4) goto label_0x0e8d84;
    r14 = DYMsg(r1, @selector(view));
    r15 = DYMsg(self, @selector(scanNativeNavUrgeButtonInRoot:), r14);
    r16 = DYMsg(r12, @selector(isViewLoaded));
    if (!r16) goto label_0x0e8b54;
    r17 = DYMsg(r12, @selector(view));
    r18 = DYMsg(self, @selector(findSubviewContainingClassName:inView:depth:), @"AgeAndLocationCollectionViewCell", r17, 7);
    if (!r18) goto label_0x0e8b50;
    r19 = DYMsg(self, @selector(harvestTagsFromAgeLocationCell:), r18);

label_0x0e8b54: ;
    r20 = DYMsg(r1, @selector(view));
    r21 = DYMsg(r20, @selector(bounds));
    if (d8 <= 40) goto label_0x0e8b90;
    r22 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r23 = DYMsg(r22, @selector(bounds));

label_0x0e8b90: ;
    r24 = DYMsg(r1, @selector(view));
    r25 = hook_or_fn_0x0f1500(r24);
    r26 = DYMsg(self, @selector(backdropView));
    if (r26) goto label_0x0e8c9c;
    r27 = DYMsg(r1, @selector(view));
    r28 = DYMsg(r27, @selector(bounds));
    r29 = DYMsg(DYMsg(objc_getClass("TKKSUserDetailBackdropView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r30 = DYMsg(self, @selector(setBackdropView:), r29);
    r31 = DYMsg(self, @selector(backdropView));
    r32 = DYMsg(r31, @selector(setTag:), 0xbdfd9);
    r33 = DYMsg(self, @selector(backdropView));
    r34 = DYMsg(r33, @selector(setAutoresizingMask:), 18);
    *&local_0xd8 = /* weak */ self;
    r35 = DYMsg(self, @selector(backdropView));
    r36 = DYMsg(r35, @selector(setOnBackdropLuminanceChanged:), &local_0xb0);

label_0x0e8c9c: ;
    r37 = DYMsg(self, @selector(backdropView));
    r38 = DYMsg(r37, @selector(setHidden:), 0);
    r39 = DYMsg(self, @selector(backdropView));
    r40 = DYMsg(r39, @selector(setDetailStyle:), r4);
    r41 = DYMsg(self, @selector(backdropView));
    r42 = DYMsg(r41, @selector(superview));
    r43 = DYMsg(r1, @selector(view));
    r44 = DYMsg(r1, @selector(view));
    if (((r42 == r43) & 1)) goto label_0x0e904c;
    r45 = DYMsg(r44, @selector(bounds));
    r46 = DYMsg(self, @selector(backdropView));
    r47 = DYMsg(r46, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r48 = DYMsg(r1, @selector(view));
    r49 = DYMsg(self, @selector(backdropView));
    r50 = DYMsg(r48, @selector(insertSubview:atIndex:), r49, 0);
    goto label_0x0e90c0;
    r51 = DYMsg(r44, @selector(dismissExtensionPopoverAnimated:), 0);
    r52 = DYMsg(r44, @selector(backdropView));
    r53 = DYMsg(r52, @selector(setHidden:), 1);
    r54 = DYMsg(r44, @selector(navBar));
    r55 = DYMsg(r54, @selector(setHidden:), 1);
    r56 = DYMsg(r44, @selector(topFeatherMist));
    r57 = DYMsg(r56, @selector(setHidden:), 1);
    r58 = DYMsg(r44, @selector(bottomFeatherMist));
    r59 = DYMsg(r58, @selector(setHidden:), 1);
    r60 = DYMsg(r44, @selector(headerView));
    r61 = DYMsg(r60, @selector(setHidden:), 1);
    r62 = DYMsg(r44, @selector(tabPillBar));
    r63 = DYMsg(r62, @selector(setHidden:), 1);
    r64 = DYMsg(r12, @selector(isViewLoaded));
    if (!r64) goto label_0x0e8e44;
    r65 = DYMsg(r12, @selector(view));
    r66 = hook_or_fn_0x0f0f98(r65, 0, 1, 0);

label_0x0e8e44: ;
    r67 = DYMsg(r44, @selector(nativeSegmentView));
    if (!r67) goto label_0x0e8e78;
    r68 = DYMsg(r44, @selector(nativeSegmentView));
    r69 = hook_or_fn_0x0efe10(r68, 0);

label_0x0e8e78: ;
    r70 = DYMsg(r1, @selector(view));
    r71 = hook_or_fn_0x0f1500(r70);
    r72 = DYMsg(r1, @selector(view));
    r73 = DYMsg(r72, @selector(subviews));
    r74 = DYMsg(r73, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x1a0, 16);
    if (!r74) goto label_0x0e8f60;

label_0x0e8edc: ;

label_0x0e8ee0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0e8ef0;
    r75 = DYCallSDK(objc_enumerationMutation, r73);

label_0x0e8ef0: ;
    r76 = DYMsg(v8[0], @selector(class));
    r77 = DYCallSDK(NSStringFromClass, r76);
    r78 = DYMsg(r1, @selector(view));
    r79 = hook_or_fn_0x0f16bc(v8[0], r78);
    if (!(r79 & 1)) goto label_0x0e8f30;
    goto label_0x0e8f3c;
    r80 = DYMsg(r77, @selector(containsString:), @"BannerBGCover");
    if (!(r80 & 1)) goto label_0x0e8f44;
    r81 = hook_or_fn_0x0efe10(v8[0], 0, @"BannerBGCover");
    if ((0 + 1) < r74) goto label_0x0e8ee0;
    r82 = DYMsg(r73, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x1a0, 16);
    if (r82) goto label_0x0e8edc;
    r83 = DYMsg(r1, @selector(view));
    r84 = DYMsg(r44, @selector(findSubviewContainingClassName:inView:depth:), @"BannerBGCoverView", r83, 5);
    if (!r84) goto label_0x0e8fb0;
    r85 = hook_or_fn_0x0efe10(r84, 0, @"BannerBGCoverView", r83);

label_0x0e8fb0: ;
    r86 = DYMsg(r1, @selector(view));
    r87 = DYMsg(r44, @selector(findSubviewContainingClassName:inView:depth:), @"BannerBGCoverMaskView", r86, 5);
    if (!r87) goto label_0x0e8ff4;
    r88 = hook_or_fn_0x0efe10(r87, 0, @"BannerBGCoverMaskView", r86);

label_0x0e8ff4: ;
    r89 = DYMsg(r1, @selector(view));
    r90 = DYMsg(r44, @selector(restoreBackgroundsInView:depth:), r89, 5);
    r91 = DYMsg(r44, @selector(lastAppliedHeaderHeight));
    if (d0 <= 0.0) goto label_0x0e9044;
    r92 = DYMsg(r44, @selector(setLastAppliedHeaderHeight:), r89);
    if (!r7) goto label_0x0e9044;
    r93 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerformVoid:selectorName:), r7, @"updateHeader");
    r94 = DYMsg(r1, @selector(setNeedsStatusBarAppearanceUpdate));
    goto label_0x0e9f68;

label_0x0e904c: ;
    r95 = DYMsg(r73, @selector(subviews));
    r96 = DYMsg(r95, @selector(firstObject));
    r97 = DYMsg(r77, @selector(backdropView));
    if (((r96 == r97) & 1)) goto label_0x0e90c8;
    r98 = DYMsg(r1, @selector(view));
    r99 = DYMsg(r77, @selector(backdropView));
    r100 = DYMsg(r98, @selector(sendSubviewToBack:), r99);

label_0x0e90c8: ;
    r101 = DYMsg(r77, @selector(navBar));
    if (((r101 == 0) & 1)) goto label_0x0e90f4;
    goto label_0x0e915c;

label_0x0e90f4: ;
    r102 = DYMsg(DYMsg(objc_getClass("TKKSUserDetailNavBar"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, d1, d2, d3));
    r103 = DYMsg(r77, @selector(setNavBar:), r102);
    r104 = DYMsg(r77, @selector(navBar));
    r105 = DYMsg(r104, @selector(setDelegate:), r77);
    r106 = DYMsg(r77, @selector(navBar));
    r107 = DYMsg(r106, @selector(setTag:), (r87 + 1));

label_0x0e915c: ;
    r108 = DYMsg(r77, @selector(navBar));
    r109 = DYMsg(r108, @selector(setHidden:), 0);
    r110 = DYMsg(r77, @selector(navBar));
    r111 = DYMsg(r110, @selector(setDetailStyle:), r44);
    r112 = DYMsg(r77, @selector(navBar));
    r113 = DYMsg(r112, @selector(frame));
    r114 = DYCallSDK(CGRectEqualToRect, r113, r44);
    if ((r114 & 1)) goto label_0x0e91d8;
    r115 = DYMsg(r77, @selector(navBar));
    r116 = DYMsg(r115, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x0e91d8: ;
    r117 = DYMsg(r77, @selector(navBar));
    r118 = DYMsg(r117, @selector(superview));
    r119 = DYMsg(r1, @selector(view));
    if (((r118 == r119) & 1)) goto label_0x0e924c;
    r120 = DYMsg(r1, @selector(view));
    r121 = DYMsg(r77, @selector(navBar));
    r122 = DYMsg(r120, @selector(addSubview:), r121);

label_0x0e924c: ;
    r123 = DYMsg(r77, @selector(headerView));
    if (!(r123 == 0)) goto label_0x0e92cc;
    r124 = DYMsg(DYMsg(objc_getClass("TKKSUserDetailHeaderView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, 360));
    r125 = DYMsg(r77, @selector(setHeaderView:), r124);
    r126 = DYMsg(r77, @selector(headerView));
    r127 = DYMsg(r126, @selector(setDelegate:), r77);
    r128 = DYMsg(r77, @selector(headerView));
    r129 = DYMsg(r128, @selector(setTag:), (r87 + 2));

label_0x0e92cc: ;
    r130 = DYMsg(r77, @selector(headerView));
    r131 = DYMsg(r130, @selector(setHidden:), 0);
    r132 = DYMsg(r77, @selector(headerView));
    r133 = DYMsg(r132, @selector(setDetailStyle:), r44);
    r134 = DYMsg(r77, @selector(headerView));
    r135 = DYMsg(r134, @selector(setSyncedProfileMode:), 0);
    r136 = DYMsg(r77, @selector(headerView));
    r137 = DYMsg(r136, @selector(superview));
    r138 = DYMsg(r1, @selector(view));
    if (((r137 == r138) & 1)) goto label_0x0e938c;
    r139 = DYMsg(r1, @selector(view));
    r140 = DYMsg(r77, @selector(headerView));
    r141 = DYMsg(r139, @selector(addSubview:), r140);

label_0x0e938c: ;
    r142 = DYMsg(r77, @selector(tabPillBar));
    if (!(r142 == 0)) goto label_0x0e942c;
    r143 = DYMsg(DYMsg(objc_getClass("TKKSProfileTabPillBar"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 360, d2, 40));
    r144 = DYMsg(r77, @selector(setTabPillBar:), r143);
    r145 = DYMsg(r77, @selector(tabPillBar));
    r146 = DYMsg(r145, @selector(setDelegate:), r77);
    r147 = DYMsg(r77, @selector(tabPillBar));
    r148 = DYMsg(r147, @selector(setUsesVisitorPalette:), 1);
    r149 = DYMsg(r77, @selector(tabPillBar));
    r150 = DYMsg(r149, @selector(setTag:), (r87 + 3));

label_0x0e942c: ;
    r151 = DYMsg(r77, @selector(tabPillBar));
    r152 = DYMsg(r151, @selector(setHidden:), 0);
    r153 = DYMsg(r77, @selector(tabPillBar));
    r154 = DYMsg(r153, @selector(superview));
    r155 = DYMsg(r1, @selector(view));
    if (((r154 == r155) & 1)) goto label_0x0e94b8;
    r156 = DYMsg(r1, @selector(view));
    r157 = DYMsg(r77, @selector(tabPillBar));
    r158 = DYMsg(r156, @selector(addSubview:), r157);

label_0x0e94b8: ;
    r159 = DYMsg(r82[0xd70], @selector(shared));
    r160 = DYMsg(r159, @selector(userDetailTopMistEnabled));
    if (!r160) goto label_0x0e9518;
    r161 = DYMsg(r77, @selector(topFeatherMist));
    if (!(r161 == 0)) goto label_0x0e9518;
    r162 = DYMsg(DYMsg(objc_getClass("TKKSFeatherMistView"), @selector(alloc)), @selector(initWithBottom:), 0);
    r163 = DYMsg(r77, @selector(setTopFeatherMist:), r162);

label_0x0e9518: ;
    r164 = DYMsg(r77, @selector(topFeatherMist));
    if (!r164) goto label_0x0e96ac;
    r165 = DYMsg(r77, @selector(topFeatherMist));
    r166 = DYMsg(r165, @selector(setHidden:), v2);
    if (!r160) goto label_0x0e96ac;
    r167 = DYMsg(r159, @selector(userDetailTopMistRange));
    r168 = DYMsg(r77, @selector(topFeatherMist));
    r169 = DYMsg(r168, @selector(frame));
    r170 = DYCallSDK(CGRectEqualToRect, r169);
    if ((r170 & 1)) goto label_0x0e9598;
    r171 = DYMsg(r77, @selector(topFeatherMist));
    r172 = DYMsg(r171, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));

label_0x0e9598: ;
    r173 = DYMsg(r77, @selector(topFeatherMist));
    r174 = DYMsg(r173, @selector(setHasWallpaper:), 1);
    r175 = DYMsg(r1, @selector(traitCollection));
    r176 = DYMsg(r175, @selector(userInterfaceStyle));
    r177 = DYMsg(r77, @selector(topFeatherMist));
    r178 = DYMsg(r177, @selector(setLightBackdrop:), (r176 != 2));
    r179 = DYMsg(r159, @selector(userDetailTopMistIntensity));
    r180 = DYMsg(r77, @selector(topFeatherMist));
    r181 = DYMsg(r180, @selector(setIntensity:), (r176 != 2));
    r182 = DYMsg(r77, @selector(topFeatherMist));
    r183 = DYMsg(r182, @selector(refreshAppearance));
    r184 = DYMsg(r77, @selector(topFeatherMist));
    r185 = DYMsg(r184, @selector(superview));
    r186 = DYMsg(r1, @selector(view));
    if (((r185 == r186) & 1)) goto label_0x0e96ac;
    r187 = DYMsg(r1, @selector(view));
    r188 = DYMsg(r77, @selector(topFeatherMist));
    r189 = DYMsg(r187, @selector(addSubview:), r188);

label_0x0e96ac: ;
    r190 = DYMsg(r77, @selector(bottomFeatherMist));
    if (!r190) goto label_0x0e96dc;
    r191 = DYMsg(r77, @selector(bottomFeatherMist));
    r192 = DYMsg(r191, @selector(setHidden:), 1);

label_0x0e96dc: ;
    r193 = DYMsg(r77, @selector(headerView));
    r194 = DYMsg(r77, @selector(tabPillBar));
    r195 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObjects:), r193);
    r196 = DYMsg(r77, @selector(topFeatherMist));
    if (!r196) goto label_0x0e97c8;
    r197 = DYMsg(r77, @selector(topFeatherMist));
    r198 = DYMsg(r197, @selector(isHidden));
    if (!(r198 & 1)) goto label_0x0e975c;
    goto label_0x0e97c4;

label_0x0e975c: ;
    r199 = DYMsg(r77, @selector(topFeatherMist));
    r200 = DYMsg(r199, @selector(superview));
    r201 = DYMsg(r1, @selector(view));
    if (!(r200 == r201)) goto label_0x0e97c8;
    r202 = DYMsg(r77, @selector(topFeatherMist));
    r203 = DYMsg(r195, @selector(addObject:), r202);

label_0x0e97c8: ;
    r204 = DYMsg(r77, @selector(navBar));
    r205 = DYMsg(r195, @selector(addObject:), r204);
    r206 = DYMsg(r77, @selector(extensionPopover));
    if (!r206) goto label_0x0e9864;
    r207 = DYMsg(r77, @selector(extensionPopover));
    r208 = DYMsg(r207, @selector(superview));
    r209 = DYMsg(r1, @selector(view));
    if (!(r208 == r209)) goto label_0x0e9864;
    r210 = DYMsg(r77, @selector(extensionPopover));
    r211 = DYMsg(r195, @selector(addObject:), r210);

label_0x0e9864: ;
    r212 = DYMsg(r1, @selector(view));
    r213 = DYMsg(r212, @selector(viewWithTag:), 0xf1206);
    if (!r213) goto label_0x0e9918;
    r214 = DYMsg(r213, @selector(superview));
    r215 = DYMsg(r1, @selector(view));
    if (!(r214 == r215)) goto label_0x0e9918;
    r216 = DYMsg(r213, @selector(layer));
    r217 = DYMsg(r216, @selector(setMask:), 0);
    r218 = DYMsg(r213, @selector(layer));
    r219 = DYMsg(r218, @selector(setZPosition:), 0);
    r220 = DYMsg(r195, @selector(addObject:), r213);

label_0x0e9918: ;
    r221 = DYMsg(r1, @selector(view));
    r222 = DYMsg(r221, @selector(subviews));
    r223 = DYMsg(r222, @selector(count));
    r224 = DYMsg(r195, @selector(count));
    if (r223 < r224) goto label_0x0e99b0;
    r225 = DYMsg(r222, @selector(count));
    r226 = DYMsg(r195, @selector(count));
    r227 = DYMsg(r195, @selector(count));
    if (0 >= r227) goto label_0x0e9a24;
    r228 = DYMsg(r222, @selector(objectAtIndexedSubscript:), (r225 - r226));
    r229 = DYMsg(r195, @selector(objectAtIndexedSubscript:), 0);
    if (((r228 == r229) & 1)) goto label_0x0e9964;
    r230 = DYMsg(r195, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x120, 16);
    if (!r230) goto label_0x0e9a20;

label_0x0e99d0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0e99e0;
    r231 = DYCallSDK(objc_enumerationMutation, r195);

label_0x0e99e0: ;
    r232 = DYMsg(r1, @selector(view));
    r233 = DYMsg(r232, @selector(bringSubviewToFront:), v8[0]);
    if ((0 + 1) < r230) goto label_0x0e99d4;
    r234 = DYMsg(r195, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x120, 16);
    if (r234) goto label_0x0e99d0;

label_0x0e9a24: ;
    r235 = DYMsg(r77, @selector(buildSnapshot));
    r236 = DYMsg(r77, @selector(setLastSnapshot:), r235);
    r237 = DYMsg(r235, @selector(canShowUrgeButton));
    r238 = DYMsg(r77, @selector(navBar));
    r239 = DYMsg(r238, @selector(setShowsUrgePill:), r237);
    r240 = DYMsg(r235, @selector(coverURL));
    r241 = DYMsg(r240, @selector(length));
    if (((r241 == 0) & 1)) goto label_0x0e9acc;
    r242 = DYMsg(r77, @selector(backdropView));
    r243 = DYMsg(r235, @selector(coverURL));
    r244 = DYMsg(r235, @selector(avatarURL));
    r245 = DYMsg(r242, @selector(applyCoverURL:fallbackAvatarURL:), r243, r244);
    goto label_0x0e9b68;

label_0x0e9acc: ;
    r246 = DYMsg(r77, @selector(harvestedCoverImage));
    r247 = DYMsg(r77, @selector(backdropView));
    if (((r246 == 0) & 1)) goto label_0x0e9b4c;
    r248 = DYMsg(r77, @selector(harvestedCoverImage));
    r249 = DYMsg(r247, @selector(applyDirectCoverImage:), r248);
    goto label_0x0e9b68;

label_0x0e9b1c: ;
    r250 = DYMsg(r195[0xf60], @selector(safeObjectFrom:selectors:), (*DYVal(v8)), @[@"headerViewController"]);
    if (!r250) goto label_0x0e9f90;
    goto label_0x0e9fb8;

label_0x0e9b4c: ;
    r251 = DYMsg(r235, @selector(avatarURL));
    r252 = DYMsg(r247, @selector(applyCoverURL:fallbackAvatarURL:), 0, r251);
    r253 = DYMsg(r77, @selector(headerView));
    r254 = DYMsg(r253, @selector(applySnapshot:), r235);
    r255 = DYMsg(r77, @selector(tabPillBar));
    r256 = DYMsg(r235, @selector(tabTitles));
    r257 = DYMsg(r235, @selector(selectedTabIndex));
    r258 = DYMsg(r255, @selector(updateWithTitles:selectedIndex:), r256, r257);
    r259 = DYMsg(r77, @selector(applyAdaptiveContrast));
    r260 = DYMsg(r77, @selector(enforceNativeSilence));
    r261 = DYMsg(r1, @selector(view));
    r262 = DYMsg(r261, @selector(backgroundColor));
    r263 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    if (((r262 == r263) & 1)) goto label_0x0e9cdc;
    r264 = DYMsg(r1, @selector(view));
    r265 = DYCallSDK(objc_getAssociatedObject, r264, g_data_0x88a468, r256, r257);
    if (!(r265 == 0)) goto label_0x0e9cb0;
    r266 = DYMsg(r1, @selector(view));
    r267 = DYMsg(r1, @selector(view));
    r268 = DYMsg(r267, @selector(backgroundColor));
    r269 = DYCallSDK(objc_setAssociatedObject, r266, g_data_0x88a468, r268, 1);
    r270 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r271 = DYMsg(r1, @selector(view));
    r272 = DYMsg(r271, @selector(setBackgroundColor:), r270);

label_0x0e9cdc: ;
    r273 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r274 = DYCallSDK(objc_opt_isKindOfClass, r7, r273);
    if (!(r274 & 1)) goto label_0x0e9e58;
    r275 = DYMsg(r7, @selector(isViewLoaded));
    if (!r275) goto label_0x0e9d20;
    r276 = DYMsg(r7, @selector(view));
    r277 = DYMsg(r77, @selector(clearBackgroundsInView:depth:), r276, 5);
    r278 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r7, @[@"topBackgroundView"]);
    r279 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r7, @[@"topContainerView"]);
    r280 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r7, @[@"segmentPlaceholderView"]);
    r281 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r282 = DYMsg(r278, @selector(setBackgroundColor:), r281);
    r283 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r284 = DYMsg(r279, @selector(setBackgroundColor:), r283);
    r285 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r286 = DYMsg(r280, @selector(setBackgroundColor:), r285);
    r287 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r7, @[@"pageViewController"]);
    r288 = DYMsg(r287, @selector(isViewLoaded));
    if (!r288) goto label_0x0e9e14;
    r289 = DYMsg(r287, @selector(view));
    r290 = DYMsg(r77, @selector(clearBackgroundsInView:depth:), r289, 5);
    r291 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r7, @[@"selectedItemViewController"]);
    if (!r291) goto label_0x0e9e40;
    r292 = DYMsg(r77, @selector(styleChildListViewController:), r291);

label_0x0e9e58: ;
    r293 = DYMsg(r77, @selector(reportedHeaderHeight));
    r294 = DYMsg(r77, @selector(lastAppliedHeaderHeight));
    if (d0 <= 2) goto label_0x0e9e90;
    r295 = DYMsg(r77, @selector(setLastAppliedHeaderHeight:), v2);
    if (!r7) goto label_0x0e9e90;
    r296 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerformVoid:selectorName:), r7, @"updateHeader");

label_0x0e9e90: ;
    r297 = DYMsg(r77, @selector(syncScrollWithTabListVC:scrollView:), r7, 0);
    r298 = DYMsg(r77, @selector(didLogReady));
    if ((r298 & 1)) goto label_0x0e9f5c;
    r299 = DYMsg(r235, @selector(nickname));
    r300 = DYMsg(r299, @selector(length));
    if (((r300 == 0) & 1)) goto label_0x0e9f5c;
    r301 = DYMsg(r77, @selector(setDidLogReady:), 1);
    r302 = DYMsg(r235, @selector(nickname));
    r303 = DYMsg(r235, @selector(tags));
    r304 = DYMsg(r303, @selector(count));
    r305 = DYMsg(r235, @selector(followStatus));
    r306 = DYMsg(r235, @selector(followerStatus));
    r307 = DYMsg(r235, @selector(tabTitles));
    r308 = DYMsg(r307, @selector(count));
    r309 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[UserDetailReady] style=%ld nick=%@ tags=%lu follow=%ld/%ld tabs=%lu h=%.0.0f");
    if (stack_chk_guard != r44) goto label_0x0e9fcc;
    return;

label_0x0e9f90: ;
    r310 = DYMsg(r303, @selector(findChildVCOfClassName:underVC:depth:), @"AWEProfileHeaderContainerViewController", r1, 5);
    if (r310) goto label_0x0e8acc;
    goto label_0x0e8adc;

label_0x0e9fcc: ;
    goto label_0x0e9fe4;
    r311 = __Unwind_Resume(&local_0xd8);

label_0x0e8a74: ;
label_0x0e8a78: ;
label_0x0e8ac4: ;
label_0x0e8b50: ;
label_0x0e8d84: ;
label_0x0e8f30: ;
label_0x0e8f3c: ;
label_0x0e8f44: ;
label_0x0e8f60: ;
label_0x0e9044: ;
label_0x0e90c0: ;
label_0x0e97c4: ;
label_0x0e9964: ;
label_0x0e99b0: ;
label_0x0e99d4: ;
label_0x0e9a20: ;
label_0x0e9b68: ;
label_0x0e9cb0: ;
label_0x0e9d20: ;
label_0x0e9e14: ;
label_0x0e9e40: ;
label_0x0e9f5c: ;
label_0x0e9f68: ;
label_0x0e9f78: ;
label_0x0e9fb8: ;
label_0x0e9fe4: ;
    return;
}

// [0x0e9fe8..0x0ea17c]
- (void)applyAdaptiveContrast {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    r1 = DYMsg(self, @selector(backdropView));
    r2 = DYMsg(r1, @selector(isLightBackdrop));
    r3 = DYMsg(self, @selector(backdropView));
    r4 = DYMsg(r3, @selector(isTopLightBackdrop));
    r5 = DYMsg(self, @selector(tabPillBar));
    r6 = DYMsg(r5, @selector(overrideUserInterfaceStyle));
    if (r6 == ((r2 != 0) ? 1 : (1 + 1))) goto label_0x0ea074;
    r7 = DYMsg(self, @selector(tabPillBar));
    r8 = DYMsg(r7, @selector(setOverrideUserInterfaceStyle:), ((r2 != 0) ? 1 : (1 + 1)));

label_0x0ea074: ;
    r9 = DYMsg(self, @selector(navBar));
    r10 = DYMsg(r9, @selector(setLightBackdrop:), r4);
    r11 = DYMsg(self, @selector(headerView));
    r12 = DYMsg(r11, @selector(setLightBackdrop:), r2);
    r13 = DYMsg(self, @selector(tabPillBar));
    r14 = DYMsg(r13, @selector(setLightBackdrop:), r2);
    r15 = DYMsg(self, @selector(tabPillBar));
    r16 = DYMsg(r15, @selector(refreshAppearance));
    r17 = DYMsg(self, @selector(tabListVC));
    r18 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, r17, r18, r2);
    if (!(r19 & 1)) goto label_0x0ea158;
    r20 = DYMsg(self, @selector(tabListVC));
    r21 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r20, @[@"selectedItemViewController"]);
    if (!r21) goto label_0x0ea154;
    r22 = DYMsg(r21, @selector(isViewLoaded));
    if (!r22) goto label_0x0ea154;
    r23 = DYMsg(self, @selector(styleChildListViewController:), r21);

label_0x0ea158: ;
    r24 = DYMsg(self, @selector(detailVC));
    r25 = DYMsg(r24, @selector(setNeedsStatusBarAppearanceUpdate));
    return;

label_0x0ea154: ;
    return;
}

// [0x0ea17c..0x0ea33c]
- (void)styleChildListViewController:(id)styleChildListViewController {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!styleChildListViewController) goto label_0x0ea324;
    r1 = DYMsg(styleChildListViewController, @selector(isViewLoaded));
    if (!r1) goto label_0x0ea324;
    r2 = DYMsg(self, @selector(isEnabled));
    if (!r2) goto label_0x0ea324;
    r3 = DYMsg(styleChildListViewController, @selector(view));
    r4 = DYMsg(self, @selector(clearBackgroundsInView:depth:), r3, 5);
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), styleChildListViewController, @[@"collectionView", @"postCollectionView"]);
    r6 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, styleChildListViewController, @[@"collectionView", @"postCollectionView"]);
    if (!(r7 & 1)) goto label_0x0ea2e4;
    r8 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r9 = DYMsg(r5, @selector(setBackgroundColor:), r8);
    r10 = DYMsg(r5, @selector(superview));
    if (!r10) goto label_0x0ea254;
    r11 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r12 = DYMsg(r5, @selector(superview));
    r13 = DYMsg(r12, @selector(setBackgroundColor:), r11);
    r14 = DYMsg(r5, @selector(visibleCells));
    r15 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r15) goto label_0x0ea2e0;

label_0x0ea280: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0ea290;
    r16 = DYCallSDK(objc_enumerationMutation, r14);
    r17 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    if (d2 <= d8) goto label_0x0ea2ac;
    r18 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    if (d3 >= d9) goto label_0x0ea2b4;

label_0x0ea2ac: ;
    goto label_0x0ea2c4;
    r19 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r20 = DYMsg(self, @selector(polishPostWorkCell:isHorizontal:), (*DYVal(v8))[0], (d3 <= 76));
    if ((0 + 1) < r15) goto label_0x0ea284;
    r21 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r21) goto label_0x0ea280;

label_0x0ea2e4: ;
    r22 = DYMsg(styleChildListViewController, @selector(view));
    r23 = DYMsg(self, @selector(backdropView));
    r24 = DYMsg(r23, @selector(isLightBackdrop));
    r25 = hook_or_fn_0x0f112c(r22, r24, 8);
    if (stack_chk_guard != v8) goto label_0x0ea338;
    return;

label_0x0ea338: ;

label_0x0ea254: ;
label_0x0ea284: ;
label_0x0ea290: ;
label_0x0ea2b4: ;
label_0x0ea2c4: ;
label_0x0ea2e0: ;
label_0x0ea324: ;
    return;
}

// [0x0ea33c..0x0ea484]
- (void)clearCollectionInnerChromeInView:(id)clearCollectionInnerChromeInView depth:(NSInteger)depth skipView:(id)skipView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d3 = 0.0, d8 = 0.0;
    if (!clearCollectionInnerChromeInView) goto label_0x0ea460;
    if (((depth >> 63) & 1)) goto label_0x0ea460;
    if (clearCollectionInnerChromeInView == skipView) goto label_0x0ea460;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r2 = DYMsg(clearCollectionInnerChromeInView, @selector(setBackgroundColor:), r1);
    r3 = DYMsg(clearCollectionInnerChromeInView, @selector(layer));
    r4 = DYMsg(r3, @selector(borderWidth));
    if (d8 <= 0.0) goto label_0x0ea3c0;
    r5 = DYMsg(clearCollectionInnerChromeInView, @selector(layer));
    r6 = DYMsg(r5, @selector(setBorderWidth:), 0.0);
    r7 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, clearCollectionInnerChromeInView, r7, r1, depth);
    if ((r8 & 1)) goto label_0x0ea404;
    r9 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, clearCollectionInnerChromeInView, r9, r1, depth);
    if ((r10 & 1)) goto label_0x0ea404;
    r11 = DYMsg(clearCollectionInnerChromeInView, @selector(bounds));
    if (skipView <= 0.0) goto label_0x0ea404;
    r12 = DYMsg(clearCollectionInnerChromeInView, @selector(bounds));
    if (skipView > 2) goto label_0x0ea404;
    r13 = DYMsg(clearCollectionInnerChromeInView, @selector(bounds));
    if (d3 >= 10) goto label_0x0ea478;

label_0x0ea404: ;
    if (!depth) goto label_0x0ea460;
    r14 = DYMsg(clearCollectionInnerChromeInView, @selector(subviews));
    r15 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r15) goto label_0x0ea45c;

label_0x0ea428: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0ea438;
    r16 = DYCallSDK(objc_enumerationMutation, r14);
    r17 = DYMsg(self, @selector(clearCollectionInnerChromeInView:depth:skipView:), (*DYVal(v8))[0], (depth - 1), skipView);
    if ((0 + 1) < r15) goto label_0x0ea42c;
    r18 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r18) goto label_0x0ea428;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0ea480;
    return;
    r19 = DYMsg(clearCollectionInnerChromeInView, @selector(setHidden:), 1);
    goto label_0x0ea460;

label_0x0ea480: ;

label_0x0ea3c0: ;
label_0x0ea42c: ;
label_0x0ea438: ;
label_0x0ea45c: ;
label_0x0ea460: ;
label_0x0ea478: ;
    return;
}

// [0x0ea484..0x0ea648]
- (void)applyCollectionPillInkToView:(id)applyCollectionPillInkToView depth:(NSInteger)depth skipView:(id)skipView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v2, v3, v5, v8;
    double d2 = 0.0, d3 = 0.0;
    if (!applyCollectionPillInkToView) goto label_0x0ea62c;
    if (((depth >> 63) & 1)) goto label_0x0ea62c;
    if (applyCollectionPillInkToView == skipView) goto label_0x0ea62c;
    r1 = DYMsg(self, @selector(backdropView));
    r2 = DYMsg(r1, @selector(isLightBackdrop));
    if (!(r2 & 1)) goto label_0x0ea50c;
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), applyCollectionPillInkToView, depth, skipView, v5);
    goto label_0x0ea524;

label_0x0ea50c: ;
    r4 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x0ea524: ;
    r5 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, applyCollectionPillInkToView, r5);
    if (!(r6 & 1)) goto label_0x0ea53c;
    r7 = DYMsg(applyCollectionPillInkToView, @selector(setTextColor:), v0);
    goto label_0x0ea628;
    r8 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, applyCollectionPillInkToView, r8, v0);
    if (!(r9 & 1)) goto label_0x0ea5c0;
    r10 = DYMsg(applyCollectionPillInkToView, @selector(bounds));
    if (d2 > 0.0) goto label_0x0ea5b8;
    if (d3 > 0.0) goto label_0x0ea5b8;
    r11 = DYMsg(applyCollectionPillInkToView, @selector(image));
    if (!r11) goto label_0x0ea5b8;
    r12 = DYMsg(applyCollectionPillInkToView, @selector(image));
    r13 = DYMsg(r12, @selector(imageWithRenderingMode:), 2);
    r14 = DYMsg(applyCollectionPillInkToView, @selector(setImage:), r13);
    r15 = DYMsg(applyCollectionPillInkToView, @selector(setTintColor:), v0);

label_0x0ea5b8: ;
    goto label_0x0ea624;

label_0x0ea5c0: ;
    if (!r13) goto label_0x0ea628;
    r16 = DYMsg(applyCollectionPillInkToView, @selector(subviews));
    r17 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r17) goto label_0x0ea620;

label_0x0ea5e8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0ea5f8;
    r18 = DYCallSDK(objc_enumerationMutation, r16);
    r19 = DYMsg(r12, @selector(applyCollectionPillInkToView:depth:skipView:), (*DYVal(v8))[0], (r13 - 1), skipView);
    if ((0 + 1) < r17) goto label_0x0ea5ec;
    r20 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r20) goto label_0x0ea5e8;

label_0x0ea620: ;

label_0x0ea624: ;
    if (stack_chk_guard != v8) goto label_0x0ea644;
    return;

label_0x0ea644: ;

label_0x0ea53c: ;
label_0x0ea5ec: ;
label_0x0ea5f8: ;
label_0x0ea628: ;
label_0x0ea62c: ;
    return;
}

// [0x0ea648..0x0ea888]
- (void)polishIndividualMixChipCell:(id)polishIndividualMixChipCell {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal v2, v3;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!polishIndividualMixChipCell) goto label_0x0ea87c;
    r1 = DYMsg(self, @selector(isEnabled));
    if (!r1) goto label_0x0ea87c;
    r2 = DYMsg(self, @selector(backdropView));
    r3 = DYMsg(r2, @selector(isLightBackdrop));
    r4 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r5 = DYMsg(polishIndividualMixChipCell, @selector(setBackgroundColor:), r4);
    r6 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, polishIndividualMixChipCell, r6, r4);
    if (!(r7 & 1)) goto label_0x0ea6c4;
    r8 = DYMsg(polishIndividualMixChipCell, @selector(contentView));
    goto label_0x0ea6cc;

label_0x0ea6cc: ;
    r9 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r10 = DYMsg(polishIndividualMixChipCell, @selector(setBackgroundColor:), r9);
    r11 = DYMsg(polishIndividualMixChipCell, @selector(bounds));
    if (d2 > 24) goto label_0x0ea878;
    r12 = DYCallSDK(CGRectInset, r11, r9);
    if (d3 <= 26) goto label_0x0ea74c;
    r13 = DYCallSDK(CGRectInset, r12, r9);
    r14 = DYCallSDK(objc_getAssociatedObject, polishIndividualMixChipCell, g_data_0x88a470, r9);
    if (!r14) goto label_0x0ea798;
    r15 = DYMsg(r14, @selector(superview));
    if (r15 == polishIndividualMixChipCell) goto label_0x0ea7e0;

label_0x0ea798: ;
    r16 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), v2, v3);
    r17 = DYMsg(r16, @selector(setUserInteractionEnabled:), 0);
    r18 = DYMsg(r16, @selector(setInteractiveGlass:), 1);
    r19 = DYMsg(r16, @selector(setFrame:), CGRectMake(d0, 0.16, d2, d3));
    r20 = DYMsg(polishIndividualMixChipCell, @selector(insertSubview:atIndex:), r16, 0);
    r21 = DYCallSDK(objc_setAssociatedObject, polishIndividualMixChipCell, g_data_0x88a470, r16, 1);
    goto label_0x0ea7f0;

label_0x0ea7e0: ;
    r22 = DYMsg(r16, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r23 = DYMsg(r16, @selector(setCornerRadius:), d0);

label_0x0ea7f0: ;
    r24 = DYMsg(r16, @selector(setOverrideUserInterfaceStyle:), ((r3 != 0) ? 1 : (1 + 1)));
    if (!r3) goto label_0x0ea83c;
    r25 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), ((r3 != 0) ? 1 : (1 + 1)), v3);
    r26 = DYMsg(r16, @selector(setGlassTintColor:), r25);
    goto label_0x0ea848;
    r27 = DYMsg(r16, @selector(setGlassTintColor:), 0);

label_0x0ea848: ;
    r28 = DYMsg(r16, @selector(setTintAlpha:), v2);
    r29 = DYMsg(r16, @selector(refreshGlassAppearance));
    r30 = DYMsg(self, @selector(clearCollectionInnerChromeInView:depth:skipView:), polishIndividualMixChipCell, 5, r16);
    r31 = DYMsg(self, @selector(applyCollectionPillInkToView:depth:skipView:), polishIndividualMixChipCell, 6, r16);

label_0x0ea87c: ;
    return;

label_0x0ea6c4: ;
label_0x0ea74c: ;
label_0x0ea83c: ;
label_0x0ea878: ;
    return;
}

// [0x0ea888..0x0eaac4]
- (void)polishNestedMixChipsInView:(id)polishNestedMixChipsInView depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x10, local_0x58, local_0x80, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v29, v8;
    if (!polishNestedMixChipsInView) goto label_0x0eaa7c;
    if (((depth >> 63) & 1)) goto label_0x0eaa7c;
    r1 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, polishNestedMixChipsInView, r1, polishNestedMixChipsInView, depth);
    if (!(r2 & 1)) goto label_0x0eaa08;
    r3 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r4 = DYMsg(polishNestedMixChipsInView, @selector(setBackgroundColor:), r3);
    if (g_data_0x88d170 != -1) goto label_0x0eaa94;
    r5 = DYMsg(polishNestedMixChipsInView, @selector(visibleCells));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xf0), 16);
    if (!r6) goto label_0x0ea9fc;

label_0x0ea928: ;
    if ((*@selector(layoutSubviews)) == (*DYVal(g_data_0x88d170))) goto label_0x0ea944;
    r7 = DYCallSDK(objc_enumerationMutation, r5);

label_0x0ea944: ;
    r8 = DYMsg(v8[0], @selector(class));
    r9 = DYCallSDK(NSStringFromClass, r8);
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x0ea9d8;
    r11 = DYMsg(g_data_0x88d168, @selector(containsObject:), r9);
    if ((r11 & 1)) goto label_0x0ea9d8;
    r12 = DYMsg(g_data_0x88d168, @selector(addObject:), r9);
    r13 = DYMsg(v8[0], @selector(class));
    r14 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r13, @selector(layoutSubviews), &local_0x58);
    *(&local_0x80 + 0x18) = r14;
    r15 = __Block_object_dispose(&local_0x80, 8, r13, @selector(layoutSubviews));
    r16 = DYMsg(self, @selector(polishIndividualMixChipCell:), v8[0]);
    if ((0 + 1) < r6) goto label_0x0ea938;
    r17 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xf0), 16);
    if (r17) goto label_0x0ea928;
    goto label_0x0eaa74;

label_0x0eaa08: ;
    if (!r17) goto label_0x0eaa7c;
    r18 = DYMsg((*DYVal(g_data_0x88d170)), @selector(subviews));
    r19 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xe0, 16);
    if (!r19) goto label_0x0eaa74;

label_0x0eaa3c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0eaa4c;
    r20 = DYCallSDK(objc_enumerationMutation, r18);
    r21 = DYMsg(self, @selector(polishNestedMixChipsInView:depth:), (*DYVal(v8))[0], (r17 - 1));
    if ((0 + 1) < r19) goto label_0x0eaa40;
    r22 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xe0, 16);
    if (r22) goto label_0x0eaa3c;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0eaaac;
    return;

label_0x0eaa94: ;
    r23 = DYCallSDK(dispatch_once, 0x88d170, __global_block_0x0f10f0);
    goto label_0x0ea8ec;

label_0x0eaaac: ;
    r24 = __Block_object_dispose(&local_0x80, 8);
    goto label_0x0eaac0;
    r25 = __Unwind_Resume(r24, 8);

label_0x0ea8ec: ;
label_0x0ea938: ;
label_0x0ea9d8: ;
label_0x0ea9fc: ;
label_0x0eaa40: ;
label_0x0eaa4c: ;
label_0x0eaa74: ;
label_0x0eaa7c: ;
label_0x0eaac0: ;
    return;
}

// [0x0eaac4..0x0eae60]
- (void)polishPostWorkCell:(id)polishPostWorkCell isHorizontal:(BOOL)isHorizontal {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49;
    double d2 = 0.0, d3 = 0.0;
    if (!polishPostWorkCell) goto label_0x0ead34;
    r1 = DYMsg(self, @selector(isEnabled));
    if (!r1) goto label_0x0ead34;
    r2 = DYMsg(polishPostWorkCell, @selector(superview));
    r3 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, polishPostWorkCell, isHorizontal);
    if (!(r4 & 1)) goto label_0x0eac50;
    r5 = DYMsg(polishPostWorkCell, @selector(superview));
    r6 = DYMsg(r5, @selector(backgroundColor));
    r7 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    if (r6 == r7) goto label_0x0eab88;
    r8 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r9 = DYMsg(polishPostWorkCell, @selector(superview));
    r10 = DYMsg(r9, @selector(setBackgroundColor:), r8);

label_0x0eab88: ;
    r11 = DYMsg(polishPostWorkCell, @selector(superview));
    r12 = DYMsg(r11, @selector(superview));
    if (!r12) goto label_0x0eac4c;
    r13 = DYMsg(polishPostWorkCell, @selector(superview));
    r14 = DYMsg(r13, @selector(superview));
    r15 = DYMsg(r14, @selector(backgroundColor));
    r16 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    if (r15 == r16) goto label_0x0eac50;
    r17 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r18 = DYMsg(polishPostWorkCell, @selector(superview));
    r19 = DYMsg(r18, @selector(superview));
    r20 = DYMsg(r19, @selector(setBackgroundColor:), r17);
    r21 = DYMsg(polishPostWorkCell, @selector(bounds));
    if ((isHorizontal & 1)) goto label_0x0eac7c;
    if (d2 < 240) goto label_0x0ead40;
    if (d3 > 74) goto label_0x0ead40;

label_0x0eac7c: ;
    r22 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r23 = DYMsg(polishPostWorkCell, @selector(setBackgroundColor:), r22);
    r24 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r25 = DYMsg(polishPostWorkCell, @selector(contentView));
    r26 = DYMsg(r25, @selector(setBackgroundColor:), r24);
    r27 = DYCallSDK(objc_getAssociatedObject, polishPostWorkCell, g_data_0x88a470, r24);
    if (!r27) goto label_0x0eacec;
    r28 = DYMsg(r27, @selector(removeFromSuperview));
    r29 = DYCallSDK(objc_setAssociatedObject, polishPostWorkCell, g_data_0x88a470, 0, 1);

label_0x0eacec: ;
    r30 = DYMsg(polishPostWorkCell, @selector(contentView));
    r31 = DYMsg(self, @selector(clearCollectionInnerChromeInView:depth:skipView:), r30, 4, 0);
    r32 = DYMsg(polishPostWorkCell, @selector(contentView));
    r33 = DYMsg(self, @selector(polishNestedMixChipsInView:depth:), r32, 4);

label_0x0ead34: ;
    return;

label_0x0ead40: ;
    if (d2 <= 80) goto label_0x0ead34;
    if (d2 <= 180) goto label_0x0ead34;
    r34 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r35 = DYMsg(r34, @selector(profileGridGlassEnabled));
    if ((r35 & 1)) goto label_0x0ead30;
    r36 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r37 = DYMsg(r36, @selector(profileGridGlowEnabled));
    if ((r37 & 1)) goto label_0x0ead34;
    r38 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r39 = DYMsg(r38, @selector(userDetailStyle));
    r40 = DYMsg(polishPostWorkCell, @selector(contentView));
    r41 = DYMsg(r40, @selector(layer));
    r42 = DYMsg(r41, @selector(setCornerRadius:), 10);
    r43 = DYMsg(polishPostWorkCell, @selector(contentView));
    r44 = DYMsg(r43, @selector(layer));
    r45 = DYMsg(r44, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r46 = DYMsg(polishPostWorkCell, @selector(contentView));
    r47 = DYMsg(r46, @selector(setClipsToBounds:), 1);
    r48 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r49 = DYMsg(polishPostWorkCell, @selector(setBackgroundColor:), r48);
    goto label_0x0ead30;

label_0x0eac4c: ;
label_0x0eac50: ;
label_0x0ead30: ;
    return;
}

// [0x0eae60..0x0eaf70]
- (void)showToast:(id)showToast {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(showToast, @selector(length));
    if (!r1) goto label_0x0eaf64;
    r2 = DYMsg(self, @selector(detailVC));
    r3 = DYMsg(r2, @selector(view));
    r4 = DYMsg(r3, @selector(viewWithTag:), 0xbdfdd);
    r5 = DYMsg(r4, @selector(removeFromSuperview));
    r6 = DYMsg(r3, @selector(window));
    r7 = DYMsg(r6, @selector(windowScene));
    if (!r7) goto label_0x0eaef8;
    goto label_0x0eaf1c;

label_0x0eaef8: ;
    r8 = DYMsg(r7, @selector(detailVC));
    r9 = hook_or_fn_0x031004(r8);
    r10 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r11 = DYMsg(r10, @selector(setTone:), 2);
    r12 = DYMsg(r10, @selector(setTitle:), showToast);
    r13 = hook_or_fn_0x02e570(r10, r9, @"dyins.userdetail.toast");

label_0x0eaf64: ;
    return;

label_0x0eaf1c: ;
    return;
}

// [0x0eaf70..0x0eb09c]
- (void)userDetailNavBarDidTapBack {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = DYMsg(self, @selector(detailVC));
    if (!r1) goto label_0x0eb090;
    r2 = DYMsg(r1, @selector(navigationController));
    if (!r2) goto label_0x0eb00c;
    r3 = DYMsg(r1, @selector(navigationController));
    r4 = DYMsg(r3, @selector(viewControllers));
    r5 = DYMsg(r4, @selector(count));
    if (r5 < 2) goto label_0x0eb00c;
    r6 = DYMsg(r1, @selector(navigationController));
    r7 = DYMsg(r6, @selector(popViewControllerAnimated:), 1);
    goto label_0x0eb080;

label_0x0eb00c: ;
    r8 = DYMsg(r6, @selector(backItemController));
    if (!r8) goto label_0x0eb088;
    r9 = DYMsg(r6, @selector(backItemController));
    r10 = DYCallSDK(NSSelectorFromString, @"backBtnClicked:");
    r11 = DYCallSDK(objc_opt_respondsToSelector, r9, r10);
    if (!(r11 & 1)) goto label_0x0eb088;
    r12 = DYMsg(r6, @selector(backItemController));
    r13 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerform:selectorName:withObject:), r12, @"backBtnClicked:", 0);
    goto label_0x0eb090;

label_0x0eb088: ;
    r14 = DYMsg(r1, @selector(dismissViewControllerAnimated:completion:), 1, 0);

label_0x0eb090: ;
    return;

label_0x0eb080: ;
    return;
}

// [0x0eb09c..0x0eb0a0]
- (void)userDetailNavBarDidTapUrge {
    DYMsg(self, @selector(userDetailHeaderDidTapUrge));
    return;
}

// [0x0eb0a0..0x0eb10c]
- (void)userDetailNavBarDidTapStar {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(detailVC));
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"getUserModel", @"user"]);
    r3 = hook_or_fn_0x23e2a8(r2, r1, @[@"getUserModel", @"user"]);
    if (!r3) goto label_0x0eb0fc;
    r4 = hook_or_fn_0x254d84(r3, r1, @[@"getUserModel", @"user"]);
    return;

label_0x0eb0fc: ;
    return;
}

// [0x0eb10c..0x0eb280]
- (void)userDetailNavBarDidTapSearch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYMsg(self, @selector(searchItemController));
    if (!r1) goto label_0x0eb1a4;
    r2 = DYMsg(self, @selector(searchItemController));
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerformVoid:selectorName:), r2, @"searchButtonClicked");
    if ((r3 & 1)) goto label_0x0eb26c;
    r4 = DYMsg(self, @selector(searchItemController));
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r4, @[@"searchBtn", @"searchItemView"]);
    r6 = hook_or_fn_0x0eda00(r5, v30, r4, @[@"searchBtn", @"searchItemView"]);
    if ((r6 & 1)) goto label_0x0eb26c;
    r7 = DYMsg(self, @selector(detailVC));
    r8 = DYMsg(r7, @selector(view));
    r9 = DYMsg(r8, @selector(subviews));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r10) goto label_0x0eb268;

label_0x0eb1f8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0eb208;
    r11 = DYCallSDK(objc_enumerationMutation, r9);
    r12 = DYMsg((*DYVal(v8))[0], @selector(class));
    r13 = DYCallSDK(NSStringFromClass, r12);
    r14 = DYMsg(r13, @selector(containsString:), @"ProfileNavigation");
    if (!r14) goto label_0x0eb254;
    r15 = DYMsg(self, @selector(findSubviewContainingClassName:inView:depth:), @"Search", (*DYVal(v8))[0], 6);
    r16 = hook_or_fn_0x0eda00(r15, @"Search", (*DYVal(v8))[0]);
    if ((r16 & 1)) goto label_0x0eb268;
    if ((0 + 1) < r10) goto label_0x0eb1fc;
    r17 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r17) goto label_0x0eb1f8;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0eb27c;
    return;

label_0x0eb27c: ;

label_0x0eb1a4: ;
label_0x0eb1fc: ;
label_0x0eb208: ;
label_0x0eb254: ;
label_0x0eb268: ;
label_0x0eb26c: ;
    return;
}

// [0x0eb280..0x0eb3f8]
- (void)userDetailNavBarDidTapMore {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYMsg(self, @selector(moreFuncItemController));
    if (!r1) goto label_0x0eb31c;
    r2 = DYMsg(self, @selector(moreFuncItemController));
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerform:selectorName:withObject:), r2, @"moreButtonClicked:", 0);
    if ((r3 & 1)) goto label_0x0eb3e4;
    r4 = DYMsg(self, @selector(moreFuncItemController));
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r4, @[@"detailMoreBtn", @"navDetailMoreBtn", @"moreFuncItemView"]);
    r6 = hook_or_fn_0x0eda00(r5, v30, r4, @[@"detailMoreBtn", @"navDetailMoreBtn", @"moreFuncItemView"]);
    if ((r6 & 1)) goto label_0x0eb3e4;
    r7 = DYMsg(self, @selector(detailVC));
    r8 = DYMsg(r7, @selector(view));
    r9 = DYMsg(r8, @selector(subviews));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r10) goto label_0x0eb3e0;

label_0x0eb370: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0eb380;
    r11 = DYCallSDK(objc_enumerationMutation, r9);
    r12 = DYMsg((*DYVal(v8))[0], @selector(class));
    r13 = DYCallSDK(NSStringFromClass, r12);
    r14 = DYMsg(r13, @selector(containsString:), @"ProfileNavigation");
    if (!r14) goto label_0x0eb3cc;
    r15 = DYMsg(self, @selector(findSubviewContainingClassName:inView:depth:), @"More", (*DYVal(v8))[0], 6);
    r16 = hook_or_fn_0x0eda00(r15, @"More", (*DYVal(v8))[0]);
    if ((r16 & 1)) goto label_0x0eb3e0;
    if ((0 + 1) < r10) goto label_0x0eb374;
    r17 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r17) goto label_0x0eb370;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0eb3f4;
    return;

label_0x0eb3f4: ;

label_0x0eb31c: ;
label_0x0eb374: ;
label_0x0eb380: ;
label_0x0eb3cc: ;
label_0x0eb3e0: ;
label_0x0eb3e4: ;
    return;
}

// [0x0eb3f8..0x0eb654]
- (void)presentFallbackAvatarPreviewWithURL:(id)uRL {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x0, local_0x28;
    DYVal v2, v3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(self, @selector(detailVC));
    if (!r1) goto label_0x0eb62c;
    r2 = DYMsg(uRL, @selector(length));
    if (!r2) goto label_0x0eb62c;
    r3 = DYMsg(DYMsg(objc_getClass("UIViewController"), @selector(alloc)), @selector(init));
    r4 = DYMsg(r3, @selector(setModalPresentationStyle:), 5);
    r5 = DYMsg(r3, @selector(setModalTransitionStyle:), 2);
    r6 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 2, v3);
    r7 = DYMsg(r3, @selector(view));
    r8 = DYMsg(r7, @selector(setBackgroundColor:), r6);
    r9 = DYMsg(r3, @selector(view));
    r10 = DYMsg(r9, @selector(bounds));
    r11 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.92, d2, d3));
    r12 = DYMsg(r11, @selector(setAutoresizingMask:), 18);
    r13 = DYMsg(r11, @selector(setContentMode:), 1);
    r14 = DYMsg(r11, @selector(setUserInteractionEnabled:), 1);
    r15 = DYMsg(r3, @selector(view));
    r16 = DYMsg(r15, @selector(addSubview:), r11);
    r17 = DYMsg(self, @selector(lastSnapshot));
    r18 = DYMsg(r17, @selector(avatarImage));
    if (!r18) goto label_0x0eb50c;
    goto label_0x0eb528;

label_0x0eb50c: ;
    r19 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(softAvatarPlaceholderOfSize:), v2);
    r20 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(shared));
    r21 = DYMsg(r20, @selector(loadURL:placeholder:title:intoImageView:), uRL, r19, @"", r11);
    *&local_0x28 = /* weak */ r3;
    r22 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r23 = DYMsg(r3, @selector(view));
    r24 = DYMsg(r23, @selector(bounds));
    r25 = DYMsg(r22, @selector(setFrame:), CGRectMake(240, d1, d2, d3));
    r26 = DYMsg(r22, @selector(setAutoresizingMask:), 18);
    r27 = DYMsg(objc_getClass("UIAction"), @selector(actionWithHandler:), &local_0x0);
    r28 = DYMsg(r22, @selector(addAction:forControlEvents:), r27, 64);
    r29 = DYMsg(r3, @selector(view));
    r30 = DYMsg(r29, @selector(addSubview:), r22);
    r31 = DYMsg(r1, @selector(presentViewController:animated:completion:), r3, 1, 0);
    return;
    goto label_0x0eb640;
    goto label_0x0eb64c;
    r32 = __Unwind_Resume((&local_0x0 + 0x20), &local_0x28, r3, 1);

label_0x0eb528: ;
label_0x0eb62c: ;
label_0x0eb640: ;
label_0x0eb64c: ;
    return;
}

// [0x0eb654..0x0eb868]
- (void)userDetailHeaderDidTapAvatar {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v0, v2;
    r1 = DYMsg(self, @selector(nativeAvatarCell));
    if (r1) goto label_0x0eb6f8;
    r2 = DYMsg(self, @selector(headerContainerVC));
    r3 = DYMsg(r2, @selector(isViewLoaded));
    if (!r3) goto label_0x0eb6f4;
    r4 = DYMsg(self, @selector(headerContainerVC));
    r5 = DYMsg(r4, @selector(view));
    r6 = DYMsg(self, @selector(findSubviewContainingClassName:inView:depth:), @"AvatarCollectionViewCell", r5, 8);
    if (!r6) goto label_0x0eb6f8;
    r7 = DYMsg(self, @selector(setNativeAvatarCell:), r6);
    goto label_0x0eb6f8;

label_0x0eb6f4: ;

label_0x0eb6f8: ;
    r8 = DYMsg(self, @selector(nativeAvatarSectionController));
    if (!r8) goto label_0x0eb718;
    goto label_0x0eb73c;

label_0x0eb718: ;
    r9 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), 0, @[@"delegate"]);
    if (!r9) goto label_0x0eb76c;

label_0x0eb73c: ;
    r10 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerformVoid:selectorName:), r9, @"showProfileAvatarPreview");
    if (!r10) goto label_0x0eb764;
    r11 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[UserDetailAvatar] Triggered via showProfileAvatarPreview");
    goto label_0x0eb858;

label_0x0eb764: ;
    goto label_0x0eb770;

label_0x0eb76c: ;

label_0x0eb770: ;
    r12 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), 0, @[@"tapGesture"]);
    if (!0) goto label_0x0eb7c8;
    if (!r12) goto label_0x0eb7c8;
    r13 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerform:selectorName:withObject:), r9, @"onTapGestureAction:", r12);
    if (!r13) goto label_0x0eb7c8;
    r14 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[UserDetailAvatar] Triggered via onTapGestureAction:");
    goto label_0x0eb854;

label_0x0eb7c8: ;
    r15 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), 0, @[@"avatarContainerView"]);
    r16 = hook_or_fn_0x0eda00(r15, 0, @[@"avatarContainerView"]);
    if (!r16) goto label_0x0eb800;
    goto label_0x0eb818;

label_0x0eb800: ;
    r17 = hook_or_fn_0x0eda00(0);
    if (!r17) goto label_0x0eb820;

label_0x0eb818: ;
    r18 = DYMsg(v0, @selector(log:), v2);
    goto label_0x0eb850;

label_0x0eb820: ;
    r19 = DYMsg(self, @selector(lastSnapshot));
    r20 = DYMsg(r19, @selector(avatarURL));
    r21 = DYMsg(self, @selector(presentFallbackAvatarPreviewWithURL:), r20);
    return;

label_0x0eb850: ;
label_0x0eb854: ;
label_0x0eb858: ;
    return;
}

// [0x0eb868..0x0eb8f4]
- (void)userDetailHeaderDidTapCopyDouyinID:(id)userDetailHeaderDidTapCopyDouyinID {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(userDetailHeaderDidTapCopyDouyinID, @selector(length));
    if (!r1) goto label_0x0eb8e8;
    r2 = DYMsg(objc_getClass("UIPasteboard"), @selector(generalPasteboard));
    r3 = DYMsg(r2, @selector(setString:), userDetailHeaderDidTapCopyDouyinID);
    r4 = DYMsg(DYMsg(objc_getClass("UINotificationFeedbackGenerator"), @selector(alloc)), @selector(init));
    r5 = DYMsg(r4, @selector(notificationOccurred:), 0);
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已复制抖音号 %@");
    r7 = DYMsg(self, @selector(showToast:), r6);

label_0x0eb8e8: ;
    return;
}

// [0x0eb8f4..0x0eba48]
- (void)userDetailHeaderDidTapMentionURL:(id)userDetailHeaderDidTapMentionURL releasedAt:(double)releasedAt {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    double d9 = 0.0;
    r1 = DYMsg(self, @selector(isEnabled));
    if (!r1) goto label_0x0eba2c;
    r2 = DYMsg(userDetailHeaderDidTapMentionURL, @selector(absoluteString));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x0eba2c;
    r4 = DYCallSDK(NSSelectorFromString, @"transferToURLString:", userDetailHeaderDidTapMentionURL, releasedAt);
    r5 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWERouter"), r4, userDetailHeaderDidTapMentionURL, releasedAt);
    if (!(r5 & 1)) goto label_0x0eba2c;
    r6 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r7 = DYMsg(r6, @selector(systemUptime));
    g_data_0x88d178 = userDetailHeaderDidTapMentionURL;
    g_data_0x88d180 = d9;
    r8 = DYMsg(userDetailHeaderDidTapMentionURL, @selector(absoluteString));
    r9 = DYMsg(DYCallSDK(NSClassFromString, @"AWERouter"), r4, r8);
    r10 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r11 = DYMsg(r10, @selector(systemUptime));
    if ((r9 & 1)) goto label_0x0eb9ec;
    if (userDetailHeaderDidTapMentionURL != d9) goto label_0x0eb9ec;
    g_data_0x88d178 = 0;

label_0x0eb9ec: ;
    r12 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ProfileBio] Mention opened=%d releaseToRoute=%.0fms router=%.0fms");

label_0x0eba2c: ;
    return;
}

// [0x0eba48..0x0ec1f4]
- (void)userDetailHeaderDidTapStatAtIndex:(NSInteger)userDetailHeaderDidTapStatAtIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81;
    DYVal local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v0, v29, v8;
    if (userDetailHeaderDidTapStatAtIndex == 1) goto label_0x0eba8c;
    if (userDetailHeaderDidTapStatAtIndex) goto label_0x0ebaa8;
    r1 = DYMsg(self, @selector(praiseComponent));
    goto label_0x0ebac0;

label_0x0eba8c: ;
    r2 = DYMsg(v0, @selector(followStatComponent));
    goto label_0x0ebac0;

label_0x0ebaa8: ;
    r3 = DYMsg(v0, @selector(fansComponent));

label_0x0ebac0: ;
    r4 = DYMsg(self, @selector(socialStatisticSectionController));
    r5 = DYCallSDK(NSSelectorFromString, @"socialStatisticCellDidClickItemId:");
    if (!r4) goto label_0x0ebb34;
    if (!r3) goto label_0x0ebb34;
    r6 = DYCallSDK(objc_opt_respondsToSelector, r4, r5);
    if (!(r6 & 1)) goto label_0x0ebb34;
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r3, @[@"itemId"], -1);
    if (((r7 >> 63) & 1)) goto label_0x0ebb34;
    r8 = DYMsg(r4, r5, r7);
    r9 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[UDStat] Triggered secCtrl socialStatisticCellDidClickItemId:%ld (%@)");
    goto label_0x0ec1d4;

label_0x0ebb34: ;
    r10 = DYMsg(self, @selector(socialStatisticView));
    if (!r10) goto label_0x0ebca4;
    r11 = DYMsg(@"粉丝", @selector(length));
    if (!r11) goto label_0x0ebd1c;
    r12 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r10, @[@"titleLabels"]);
    r13 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r10, @[@"itemOrder"]);
    r14 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r10, @[@"itemContainers"]);
    r15 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r10, @[@"itemClickHandler"]);
    r16 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r12, r16, r10, @[@"itemClickHandler"]);
    if (!(r17 & 1)) goto label_0x0ebd28;
    r18 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xe0), 16);
    if (!r18) goto label_0x0ebdd8;

label_0x0ebc1c: ;

label_0x0ebc20: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0ebc30;
    r19 = DYCallSDK(objc_enumerationMutation, r12);

label_0x0ebc30: ;
    r20 = DYMsg(r12, @selector(objectForKeyedSubscript:), v8[0]);
    r21 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, r20, r21, v8[0]);
    if (!(r22 & 1)) goto label_0x0ebc74;
    r23 = DYMsg(r20, @selector(text));
    r24 = DYMsg(r23, @selector(containsString:), @"粉丝");
    if (r24) goto label_0x0ebdb0;
    if ((0 + 1) < r18) goto label_0x0ebc20;
    r25 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xe0), 16);
    if (r25) goto label_0x0ebc1c;
    goto label_0x0ebddc;

label_0x0ebca4: ;
    r26 = DYMsg(r24, @selector(headerContainerVC));
    r27 = DYMsg(r26, @selector(isViewLoaded));
    if (!r27) goto label_0x0ebda0;
    r28 = DYMsg(r24, @selector(headerContainerVC));
    r29 = DYMsg(r28, @selector(view));
    r30 = DYMsg(r24, @selector(findSubviewContainingClassName:inView:depth:), @"SocialStatisticView", r29, 10);
    if (!r30) goto label_0x0ebda4;
    r31 = DYMsg(r24, @selector(setSocialStatisticView:), r30);
    goto label_0x0ebb50;

label_0x0ebd1c: ;
    if (r3) goto label_0x0ebfd4;
    goto label_0x0ec008;
    r32 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r33 = DYCallSDK(objc_opt_isKindOfClass, r28, r32);
    if (!(r33 & 1)) goto label_0x0ebdcc;
    r34 = DYMsg(r28, @selector(count));
    if (0 >= r34) goto label_0x0ebde4;
    r35 = DYMsg(r28, @selector(objectAtIndexedSubscript:), 0);
    r36 = DYMsg(r3[0xbf8], @selector(class));
    r37 = DYCallSDK(objc_opt_isKindOfClass, r35, r36, 0);
    if (!(r37 & 1)) goto label_0x0ebd94;
    r38 = DYMsg(r35, @selector(text));
    r39 = DYMsg(r38, @selector(containsString:), @"粉丝");
    if (r39) goto label_0x0ebe3c;
    goto label_0x0ebd48;

label_0x0ebda0: ;

label_0x0ebda4: ;
    if (r3) goto label_0x0ebfd4;
    goto label_0x0ec008;

label_0x0ebdb0: ;
    r40 = DYCallSDK(objc_opt_respondsToSelector, (0 + 1), @selector(integerValue));
    if (!(r40 & 1)) goto label_0x0ebdec;
    r41 = DYMsg((0 + 1), @selector(integerValue));
    goto label_0x0ebdf0;

label_0x0ebdcc: ;
    goto label_0x0ebfb4;

label_0x0ebddc: ;
    goto label_0x0ebe2c;
    goto label_0x0ebef0;

label_0x0ebdec: ;

label_0x0ebdf0: ;
    r42 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r43 = DYCallSDK(objc_opt_isKindOfClass, r14, r42);
    if (!(r43 & 1)) goto label_0x0ebe20;
    r44 = DYMsg(r14, @selector(objectForKeyedSubscript:), 0);
    goto label_0x0ebe24;

label_0x0ebe20: ;
    if (r4) goto label_0x0ebefc;
    goto label_0x0ebf34;

label_0x0ebe3c: ;
    r45 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r46 = DYCallSDK(objc_opt_isKindOfClass, -1, r45);
    if (!(r46 & 1)) goto label_0x0ebe94;
    r47 = DYMsg(-1, @selector(count));
    if (0 >= r47) goto label_0x0ebea0;
    r48 = DYMsg(-1, @selector(objectAtIndexedSubscript:), 0);
    r49 = DYCallSDK(objc_opt_respondsToSelector, r48, @selector(integerValue), 0);
    if (!(r49 & 1)) goto label_0x0ebea8;
    r50 = DYMsg(r48, @selector(integerValue));
    goto label_0x0ebeb0;

label_0x0ebe94: ;
    goto label_0x0ebeb4;

label_0x0ebea0: ;
    goto label_0x0ebeb4;

label_0x0ebea8: ;

label_0x0ebeb4: ;
    r51 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r52 = DYCallSDK(objc_opt_isKindOfClass, r14, r51);
    if (!(r52 & 1)) goto label_0x0ebee8;
    r53 = DYMsg(r14, @selector(count));
    if (0 >= r53) goto label_0x0ebee8;
    r54 = DYMsg(r14, @selector(objectAtIndexedSubscript:), 0);
    goto label_0x0ebeec;

label_0x0ebee8: ;
    if (!r4) goto label_0x0ebf34;

label_0x0ebefc: ;
    if (((-1 >> 63) & 1)) goto label_0x0ebf34;
    r55 = DYCallSDK(objc_opt_respondsToSelector, r4, 0);
    if (!(r55 & 1)) goto label_0x0ebf34;
    r56 = DYMsg(r4, 0, -1);
    r57 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[UDStat] Triggered secCtrl via statView(%@) itemId=%ld");
    goto label_0x0ebf94;

label_0x0ebf34: ;
    if (((r29 >> 63) & 1)) goto label_0x0ebf6c;
    if (!r15) goto label_0x0ebf6c;
    (r15[0x10])(r15, r29);
    return;
    r58 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[UDStat] Triggered statView.itemClickHandler(%ld) for %@");
    goto label_0x0ebf98;

label_0x0ebf6c: ;
    if (!0) goto label_0x0ebfb0;
    r59 = hook_or_fn_0x0eda00(0);
    if (!r59) goto label_0x0ebfb4;
    r60 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[UDStat] Triggered matchedContainer tap for %@");

label_0x0ebf94: ;
    goto label_0x0ec1cc;

label_0x0ebfb0: ;
    if (!r3) goto label_0x0ec008;

label_0x0ebfd4: ;
    r61 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerformVoid:selectorName:), r3, @"onClick");
    if (!r61) goto label_0x0ec008;
    r62 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[UDStat] Triggered comp.onClick for %@");
    goto label_0x0ec1d0;

label_0x0ec008: ;
    if (!0) goto label_0x0ec04c;
    r63 = DYMsg(self, @selector(headerContainerVC));
    r64 = DYMsg(r63, @selector(isViewLoaded));
    if (!r64) goto label_0x0ec05c;
    r65 = DYMsg(self, @selector(headerContainerVC));
    r66 = DYMsg(r65, @selector(view));
    goto label_0x0ec060;
    if (r10) goto label_0x0ec068;
    goto label_0x0ec110;

label_0x0ec05c: ;
    if (!0) goto label_0x0ec110;
    r67 = DYMsg(@"粉丝", @selector(length));
    if (!r67) goto label_0x0ec110;
    r68 = DYMsg(0, @selector(subviews));
    r69 = DYMsg(r68, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xe0, 16);
    if (!r69) goto label_0x0ec104;

label_0x0ec0a4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0ec0b4;
    r70 = DYCallSDK(objc_enumerationMutation, r68);

label_0x0ec0b4: ;
    r71 = hook_or_fn_0x0ede20(v8[0], 4);
    r72 = DYMsg(r71, @selector(containsString:), @"粉丝");
    if (!r72) goto label_0x0ec0ec;
    r73 = hook_or_fn_0x0eda00(v8[0], 4, @"粉丝");
    if ((r73 & 1)) goto label_0x0ec1b8;
    if ((0 + 1) < r69) goto label_0x0ec0a8;
    r74 = DYMsg(r68, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xe0, 16);
    if (r74) goto label_0x0ec0a4;

label_0x0ec110: ;
    if (!r4) goto label_0x0ec150;
    r75 = DYMsg(r4, @selector(class));
    r76 = DYCallSDK(NSStringFromClass, r75);
    if (!(0 & 1)) goto label_0x0ec15c;

label_0x0ec138: ;
    if (r3) goto label_0x0ec174;

label_0x0ec144: ;
    goto label_0x0ec188;

label_0x0ec150: ;
    if ((0 & 1)) goto label_0x0ec138;
    r77 = DYMsg(r10, @selector(class));
    r78 = DYCallSDK(NSStringFromClass, r77);
    if (!r3) goto label_0x0ec144;
    r79 = DYMsg(r3, @selector(class));
    r80 = DYCallSDK(NSStringFromClass, r79);

label_0x0ec188: ;
    r81 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[UDStat] Tap unresolved for %@ | secCtrl=%@ statView=%@ comp=%@");
    if (!r3) goto label_0x0ec1a4;

label_0x0ec1a4: ;
    if ((0 & 1)) goto label_0x0ec1ac;

label_0x0ec1ac: ;
    if (r4) goto label_0x0ec1c4;
    goto label_0x0ec1c8;

label_0x0ec1b8: ;

label_0x0ec1c8: ;

label_0x0ec1cc: ;
    if (stack_chk_guard != v8) goto label_0x0ec1f0;
    return;

label_0x0ec1f0: ;

label_0x0ebb50: ;
label_0x0ebc74: ;
label_0x0ebd28: ;
label_0x0ebd48: ;
label_0x0ebd94: ;
label_0x0ebdd8: ;
label_0x0ebde4: ;
label_0x0ebe24: ;
label_0x0ebe2c: ;
label_0x0ebeb0: ;
label_0x0ebeec: ;
label_0x0ebef0: ;
label_0x0ebf98: ;
label_0x0ebfb4: ;
label_0x0ec04c: ;
label_0x0ec060: ;
label_0x0ec068: ;
label_0x0ec0a8: ;
label_0x0ec0ec: ;
label_0x0ec104: ;
label_0x0ec15c: ;
label_0x0ec174: ;
label_0x0ec1c4: ;
label_0x0ec1d0: ;
label_0x0ec1d4: ;
    return;
}

// [0x0ec1f4..0x0ec374]
- (void)userDetailHeaderDidTapFollow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x30, local_0x8;
    DYVal v29, v30;
    r1 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r2 = DYMsg(r1, @selector(impactOccurred));
    r3 = DYMsg(self, @selector(nativeFollowButton));
    r4 = hook_or_fn_0x0eda00(r3, v30, 0);
    if ((r4 & 1)) goto label_0x0ec2dc;
    r5 = DYMsg(self, @selector(followAreaView));
    if (!r5) goto label_0x0ec28c;
    r6 = DYMsg(self, @selector(followAreaView));
    r7 = DYMsg(self, @selector(captureFollowAreaView:), r6);
    r8 = DYMsg(self, @selector(nativeFollowButton));
    r9 = hook_or_fn_0x0eda00(r8, v30, r6);
    if ((r9 & 1)) goto label_0x0ec2dc;

label_0x0ec28c: ;
    r10 = DYMsg(self, @selector(followSectionController));
    if (!r10) goto label_0x0ec2dc;
    r11 = DYMsg(self, @selector(followSectionController));
    r12 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerform:selectorName:withObject:), r11, @"p_handleRelationButtonClickWithTag:", 0x800940);

label_0x0ec2dc: ;
    *(v29 - 0x48) = /* weak */ self;
    r13 = DYCallSDK(dispatch_time, 0, 0xaba9500);
    r14 = DYCallSDK(dispatch_after, r13, dispatch_main_q, &local_0x30);
    r15 = DYCallSDK(dispatch_time, 0, 0x20c85580, &local_0x30);
    r16 = DYCallSDK(dispatch_after, r15, dispatch_main_q, &local_0x8);
    return;
}

// [0x0ec374..0x0ec474]
- (void)userDetailHeaderDidTapMessage {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(self, @selector(nativeMessageButton));
    r2 = hook_or_fn_0x0eda00(r1);
    if ((r2 & 1)) goto label_0x0ec46c;
    r3 = DYMsg(self, @selector(followSectionController));
    if (!r3) goto label_0x0ec418;
    r4 = DYMsg(self, @selector(followSectionController));
    r5 = DYCallSDK(NSSelectorFromString, @"p_handleTopMessageButtonClick");
    r6 = DYCallSDK(objc_opt_respondsToSelector, r4, r5);
    if (!(r6 & 1)) goto label_0x0ec418;
    r7 = DYMsg(self, @selector(followSectionController));
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerformVoid:selectorName:), r7, @"p_handleTopMessageButtonClick");
    goto label_0x0ec460;

label_0x0ec418: ;
    r9 = DYMsg(r7, @selector(followAreaView));
    if (!r9) goto label_0x0ec46c;
    r10 = DYMsg(r7, @selector(followAreaView));
    r11 = DYMsg(r7, @selector(captureFollowAreaView:), r10);
    r12 = DYMsg(r7, @selector(nativeMessageButton));
    r13 = hook_or_fn_0x0eda00(r12, r10);

label_0x0ec460: ;
    return;

label_0x0ec46c: ;
    return;
}

// [0x0ec474..0x0ec500]
- (void)userDetailHeaderDidTapRecommend {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(nativeRecommendButton));
    r2 = hook_or_fn_0x0eda00(r1);
    if ((r2 & 1)) goto label_0x0ec4f8;
    r3 = DYMsg(self, @selector(followAreaView));
    if (!r3) goto label_0x0ec4f8;
    r4 = DYMsg(self, @selector(followAreaView));
    r5 = DYMsg(self, @selector(captureFollowAreaView:), r4);
    r6 = DYMsg(self, @selector(nativeRecommendButton));
    r7 = hook_or_fn_0x0eda00(r6, r4);
    return;

label_0x0ec4f8: ;
    return;
}

// [0x0ec500..0x0ec5a4]
- (void)userDetailHeaderDidTapUrge {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(self, @selector(nativeUrgeButton));
    r2 = hook_or_fn_0x0eda00(r1);
    if ((r2 & 1)) goto label_0x0ec59c;
    r3 = DYMsg(self, @selector(detailVC));
    r4 = DYMsg(r3, @selector(isViewLoaded));
    if (!r4) goto label_0x0ec59c;
    r5 = DYMsg(self, @selector(detailVC));
    r6 = DYMsg(r5, @selector(view));
    r7 = DYMsg(self, @selector(scanNativeNavUrgeButtonInRoot:), r6);
    r8 = DYMsg(self, @selector(nativeUrgeButton));
    r9 = hook_or_fn_0x0eda00(r8, r6);
    return;

label_0x0ec59c: ;
    return;
}

// [0x0ec5a4..0x0ec5e8]
- (void)dismissExtensionPopoverAnimated:(BOOL)dismissExtensionPopoverAnimated {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(extensionPopover));
    if (!r1) goto label_0x0ec5dc;
    r2 = DYMsg(self, @selector(setExtensionPopover:), 0);
    r3 = DYMsg(r1, @selector(dismissAnimated:), dismissExtensionPopoverAnimated);

label_0x0ec5dc: ;
    return;
}

// [0x0ec5e8..0x0ec848]
- (void)userDetailHeaderDidTapExtensionFromAnchorRect:(CGRect)userDetailHeaderDidTapExtensionFromAnchorRect {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x30, local_0x60, local_0x68, local_0x8;
    DYVal v3, v5;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(self, @selector(detailVC));
    r2 = DYMsg(r1, @selector(view));
    if (!r2) goto label_0x0ec7fc;
    r3 = DYMsg(self, @selector(headerView));
    if (!r3) goto label_0x0ec7fc;
    r4 = DYMsg(self, @selector(extensionPopover));
    if (!r4) goto label_0x0ec6a0;
    r5 = DYMsg(self, @selector(extensionPopover));
    r6 = DYMsg(r5, @selector(superview));
    if (!r6) goto label_0x0ec6a0;
    r7 = DYMsg(self, @selector(dismissExtensionPopoverAnimated:), 1);
    goto label_0x0ec7fc;

label_0x0ec6a0: ;
    r8 = DYMsg(self, @selector(lastSnapshot));
    r9 = DYMsg(r8, @selector(extensionItems));
    r10 = DYMsg(r9, @selector(count));
    if (!r10) goto label_0x0ec7f8;
    r11 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r12 = DYMsg(r11, @selector(impactOccurred));
    r13 = DYMsg(self, @selector(headerView));
    r14 = DYMsg(r13, @selector(convertRect:toView:), r2, v3);
    r15 = DYMsg(r2, @selector(bounds));
    r16 = DYMsg(DYMsg(objc_getClass("TKKSUserDetailExtensionPopoverView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r17 = DYMsg(r16, @selector(setTag:), 0xbdfde);
    r18 = DYMsg(self, @selector(setExtensionPopover:), r16);
    r19 = DYMsg(self, @selector(lastScrollTopY));
    r20 = DYMsg(self, @selector(setPopoverAnchorScrollTopY:), r16);
    *&local_0x68 = /* weak */ self;
    *&local_0x60 = /* weak */ r16;
    r21 = DYMsg(r16, @selector(setOnDismiss:), &local_0x30);
    r22 = DYMsg(r16, @selector(setOnSelectIndex:), &local_0x8);
    r23 = DYMsg(self, @selector(backdropView));
    r24 = DYMsg(r23, @selector(isLightBackdrop));
    r25 = DYMsg(r16, @selector(presentInView:anchorRect:items:lightBackdrop:), r2, r9, r24, v5);
    return;
    goto label_0x0ec830;
    goto label_0x0ec834;
    r26 = __Unwind_Resume(r2, &local_0x68, r2, r9);

label_0x0ec7f8: ;
label_0x0ec7fc: ;
label_0x0ec830: ;
label_0x0ec834: ;
    return;
}

// [0x0ec848..0x0ec960]
- (id)findExtensionCellMatchingTitle:(id)findExtensionCellMatchingTitle inView:(id)inView depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!inView) goto label_0x0ec934;
    r1 = DYMsg(findExtensionCellMatchingTitle, @selector(length));
    if (((depth >> 63) & 1)) goto label_0x0ec938;
    if (!r1) goto label_0x0ec938;
    r2 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, inView, r2, findExtensionCellMatchingTitle, inView);
    if ((r3 & 1)) goto label_0x0ec894;
    r4 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, inView, r4, findExtensionCellMatchingTitle, inView);
    if (!(r5 & 1)) goto label_0x0ec8d0;

label_0x0ec894: ;
    r6 = hook_or_fn_0x0ede20(inView, 5);
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x0ec8cc;
    r8 = DYMsg(r6, @selector(containsString:), findExtensionCellMatchingTitle);
    if (!r8) goto label_0x0ec8cc;
    goto label_0x0ec938;

label_0x0ec8d0: ;
    if (!depth) goto label_0x0ec934;
    r9 = DYMsg(inView, @selector(subviews));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r10) goto label_0x0ec930;

label_0x0ec8f4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0ec904;
    r11 = DYCallSDK(objc_enumerationMutation, r9);
    r12 = DYMsg(self, @selector(findExtensionCellMatchingTitle:inView:depth:), findExtensionCellMatchingTitle, (*DYVal(v8))[0], (depth - 1));
    if (r12) goto label_0x0ec954;
    if ((0 + 1) < r10) goto label_0x0ec8f8;
    r13 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r13) goto label_0x0ec8f4;

label_0x0ec934: ;
    if (stack_chk_guard != v8) goto label_0x0ec95c;
    return 0;
    goto label_0x0ec938;

label_0x0ec95c: ;

label_0x0ec8cc: ;
label_0x0ec8f8: ;
label_0x0ec904: ;
label_0x0ec930: ;
label_0x0ec938: ;
label_0x0ec954: ;
    return (id)DYVal();
}

// [0x0ec960..0x0ed30c]
- (void)openExtensionCardAtIndex:(NSUInteger)openExtensionCardAtIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92;
    DYVal v0, v1, v2, v8;
    r1 = DYMsg(self, @selector(extensionCardModels));
    r2 = DYMsg(r1, @selector(count));
    if (openExtensionCardAtIndex >= r2) goto label_0x0eca28;
    r3 = DYMsg(self, @selector(extensionCardModels));
    r4 = DYMsg(r3, @selector(objectAtIndexedSubscript:), openExtensionCardAtIndex);
    r5 = DYMsg(self, @selector(lastSnapshot));
    r6 = DYMsg(r5, @selector(extensionItems));
    r7 = DYMsg(r6, @selector(count));
    if (openExtensionCardAtIndex >= r7) goto label_0x0eca30;
    r8 = DYMsg(self, @selector(lastSnapshot));
    r9 = DYMsg(r8, @selector(extensionItems));
    r10 = DYMsg(r9, @selector(objectAtIndexedSubscript:), openExtensionCardAtIndex);
    goto label_0x0eca34;

label_0x0eca28: ;
    return;

label_0x0eca30: ;
    r11 = DYMsg(0, @selector(title));
    if (!r11) goto label_0x0eca64;
    goto label_0x0eca94;

label_0x0eca64: ;
    r12 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r4, @[@"title", @"cardTitle", @"name"]);
    r13 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r4, @[@"cardType", @"type"], 9223372036854775807);
    r14 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r15 = DYMsg(r14, @selector(impactOccurred));
    r16 = DYMsg(self, @selector(detailVC));
    r17 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r16, @[@"profileContext"]);
    r18 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r16, @[@"getUserModel", @"user"]);
    if (!r18) goto label_0x0ecb28;
    goto label_0x0ecb60;

label_0x0ecb28: ;
    r19 = DYMsg(self, @selector(headerContainerVC));
    r20 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r19, @[@"user", @"userModel"]);
    r21 = DYMsg(self, @selector(nativeExtensionContainer));
    if (!r21) goto label_0x0eccb4;

label_0x0ecb84: ;
    r22 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r21, @[@"profileContext"]);
    if (!r17) goto label_0x0ecbb0;
    if (!r22) goto label_0x0ecbb0;
    if (r22 != r17) goto label_0x0ecea4;

label_0x0ecbb0: ;
    r23 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r21, @[@"context"]);
    r24 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r23, @[@"dataSource"]);
    r25 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r21, @[@"viewHolder"]);
    r26 = DYCallSDK(NSSelectorFromString, @"indexPathWithCardType:", r21, @[@"viewHolder"]);
    r27 = DYCallSDK(NSSelectorFromString, @"cardDidClickAtIndexPath:", r21, @[@"viewHolder"]);
    if (!r25) goto label_0x0ece90;
    r28 = DYCallSDK(objc_opt_respondsToSelector, r25, r27, r21, @[@"viewHolder"]);
    if (!(r28 & 1)) goto label_0x0ece90;
    if (r13 == 9223372036854775807) goto label_0x0ecd34;
    if (!9223372036854775807) goto label_0x0ecd58;
    r29 = DYCallSDK(objc_opt_respondsToSelector, 9223372036854775807, r26, r21, @[@"viewHolder"]);
    if (!(r29 & 1)) goto label_0x0ecd3c;
    r30 = DYMsg(9223372036854775807, r26, r13);
    r31 = DYMsg(objc_getClass("NSIndexPath"), @selector(class));
    r32 = DYCallSDK(objc_opt_isKindOfClass, r30, r31, r13, @[@"viewHolder"]);
    if (!(r32 & 1)) goto label_0x0ecd48;
    goto label_0x0ecd4c;

label_0x0eccb4: ;
    r33 = DYMsg(r25, @selector(headerContainerVC));
    r34 = DYMsg(r33, @selector(isViewLoaded));
    if (!r34) goto label_0x0ecd2c;
    r35 = DYMsg(r25, @selector(headerContainerVC));
    r36 = DYMsg(r35, @selector(view));
    r37 = DYMsg(r25, @selector(findSubviewContainingClassName:inView:depth:), @"ExtensionAreaContainer", r36, 8);
    if (!r37) goto label_0x0ecea8;
    r38 = DYMsg(r25, @selector(setNativeExtensionContainer:), r37);
    goto label_0x0ecb84;

label_0x0ecd2c: ;
    goto label_0x0ecea8;

label_0x0ecd34: ;
    goto label_0x0ecd58;

label_0x0ecd3c: ;
    goto label_0x0ecd54;

label_0x0ecd48: ;

label_0x0ecd54: ;

label_0x0ecd58: ;
    if (0) goto label_0x0ece68;
    if (!v8) goto label_0x0ece68;
    r39 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), v2, @[@"cardList", @"allCardModels", @"visibleCardModels", @"cardModels", @"dataList"]);
    r40 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r41 = DYCallSDK(objc_opt_isKindOfClass, r39, r40, @[@"cardList", @"allCardModels", @"visibleCardModels", @"cardModels", @"dataList"]);
    if (!(r41 & 1)) goto label_0x0ece2c;
    r42 = DYMsg(r39, @selector(indexOfObject:), r4);
    if (r42 != 9223372036854775807) goto label_0x0ece34;
    r43 = DYMsg(((r12 == 0) ? DYVal(@"" ) : DYVal(r12)), @selector(length));
    if (!r43) goto label_0x0ece2c;
    r44 = DYMsg(r39, @selector(count));
    if (0 >= r44) goto label_0x0ece14;
    r45 = DYMsg(r39, @selector(objectAtIndexedSubscript:), 0);
    r46 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r45, @[@"title", @"cardTitle", @"name"]);
    r47 = DYMsg(r46, @selector(isEqualToString:), ((r12 == 0) ? DYVal(@"" ) : DYVal(r12)));
    if ((r47 & 1)) goto label_0x0ece20;
    goto label_0x0ecdc4;

label_0x0ece14: ;
    goto label_0x0ece50;
    if (0 != 9223372036854775807) goto label_0x0ece34;

label_0x0ece2c: ;
    goto label_0x0ece50;

label_0x0ece34: ;
    r48 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForItem:inSection:), 0, 0);

label_0x0ece68: ;
    if (!r48) goto label_0x0ece90;
    r49 = DYMsg(r25, v1, r48);
    r50 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[UserDetailExt] Opened idx=%lu title=%@ via=viewHolder");
    goto label_0x0ed2b8;

label_0x0ecea4: ;

label_0x0ecea8: ;
    r51 = DYMsg(self, @selector(nativeExtensionPageHost));
    r52 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r51, @[@"profileContext"]);
    if (!r17) goto label_0x0ecf00;
    if (!r52) goto label_0x0ecf00;
    if (r52 == r17) goto label_0x0ecf00;
    goto label_0x0ecf04;

label_0x0ecf00: ;

label_0x0ecf04: ;
    r53 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), NSClassFromString(@"AWEProfileKMPCardEntryBridge"), @[@"sharedBridge"]);
    r54 = DYCallSDK(NSSelectorFromString, @"createSessionForCardModel:userModel:index:listSize:eventExtra:currentPage:pageHost:", DYCallSDK(NSClassFromString, @"AWEProfileKMPCardEntryBridge"), @[@"sharedBridge"]);
    r55 = DYCallSDK(NSSelectorFromString, @"prepareClickForCardModel:pageHost:", DYCallSDK(NSClassFromString, @"AWEProfileKMPCardEntryBridge"), @[@"sharedBridge"]);
    if (!r20) goto label_0x0ed02c;
    if (!r20) goto label_0x0ed02c;
    r56 = DYCallSDK(objc_opt_respondsToSelector, r55, r54, DYCallSDK(NSClassFromString, @"AWEProfileKMPCardEntryBridge"), @[@"sharedBridge"]);
    if (!(r56 & 1)) goto label_0x0ed02c;

label_0x0ecf80: ;
    if (0 == 16) goto label_0x0ed02c;
    r57 = DYMsg(self, @selector(extensionCardModels));
    r58 = DYMsg(r57, @selector(count));
    r59 = DYMsg(r58, r54, r4);
    if (!0) goto label_0x0ed004;
    if (!r59) goto label_0x0ed004;
    r60 = DYCallSDK(objc_opt_respondsToSelector, r57, r55, r4, r20);
    if (!(r60 & 1)) goto label_0x0ed004;
    r61 = DYMsg(r60, r55, r4);

label_0x0ed004: ;
    r62 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r59, @[@"handleClick"], 0);
    if (r62) goto label_0x0ed100;
    goto label_0x0ecf80;
    r63 = DYMsg(objc_getClass("UIView"), @selector(class));
    r64 = DYCallSDK(objc_opt_isKindOfClass, 0, r63, r59, @[@"handleClick"]);
    if (!(r64 & 1)) goto label_0x0ed058;
    if (0) goto label_0x0ed0b8;
    goto label_0x0ed248;

label_0x0ed058: ;
    r65 = DYMsg(0, @selector(headerContainerVC));
    r66 = DYMsg(r65, @selector(isViewLoaded));
    if (!r66) goto label_0x0ed0a8;
    r67 = DYMsg(0, @selector(headerContainerVC));
    r68 = DYMsg(r67, @selector(view));
    goto label_0x0ed0ac;

label_0x0ed0a8: ;

label_0x0ed0ac: ;
    if (!0) goto label_0x0ed248;
    r69 = DYMsg(DYVal(0x610fa0)[0], @selector(length));
    if (!r69) goto label_0x0ed248;
    r70 = DYMsg(self, @selector(findExtensionCellMatchingTitle:inView:depth:), DYVal(0x610fa0)[0], 0, 8);
    if (!r70) goto label_0x0ed244;
    r71 = hook_or_fn_0x0eda00(r70, DYVal(0x610fa0)[0], 0);
    if (!r71) goto label_0x0ed12c;
    goto label_0x0ed2ac;

label_0x0ed100: ;
    r72 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[UserDetailExt] Opened idx=%lu title=%@ via=kmpBridge(page=%lu)");
    goto label_0x0ed2b8;
    r73 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r74 = DYCallSDK(objc_opt_isKindOfClass, r70, r73, @"[UserDetailExt] Opened idx=%lu title=%@ via=kmpBridge(page=%lu)");
    if (!(r74 & 1)) goto label_0x0ed244;
    r75 = DYMsg(r70, @selector(superview));
    if (!r75) goto label_0x0ed180;

label_0x0ed154: ;
    r76 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r77 = DYCallSDK(objc_opt_isKindOfClass, r75, r76);
    if ((r77 & 1)) goto label_0x0ed180;
    r78 = DYMsg(r75, @selector(superview));
    if (r78) goto label_0x0ed154;

label_0x0ed180: ;
    r79 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r80 = DYCallSDK(objc_opt_isKindOfClass, r78, r79);
    if (!(r80 & 1)) goto label_0x0ed23c;
    r81 = DYMsg(r78, @selector(indexPathForCell:), r70);
    if (!r81) goto label_0x0ed234;
    r82 = DYMsg(r78, @selector(delegate));
    r83 = DYCallSDK(objc_opt_respondsToSelector, r82, @selector(collectionView:didSelectItemAtIndexPath:), r70);
    if (!(r83 & 1)) goto label_0x0ed234;
    r84 = DYMsg(r78, @selector(delegate));
    r85 = DYMsg(r84, @selector(collectionView:didSelectItemAtIndexPath:), r78, r81);
    r86 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[UserDetailExt] Opened idx=%lu title=%@ via=collectionViewDelegate");
    goto label_0x0ed2b0;

label_0x0ed248: ;
    r87 = DYMsg(r84[0xf60], @selector(safeStringFrom:selectors:), r4, @[@"schema", @"schemaURL", @"linkURL", @"originSchema", @"url"]);
    r88 = DYCallSDK(NSSelectorFromString, @"transferToURLString:", r4, @[@"schema", @"schemaURL", @"linkURL", @"originSchema", @"url"]);
    r89 = DYMsg(r87, @selector(length));
    if (!r89) goto label_0x0ed2b0;
    if (!DYCallSDK(NSClassFromString, @"AWERouter")) goto label_0x0ed2b0;
    r90 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWERouter"), r88, r4, @[@"schema", @"schemaURL", @"linkURL", @"originSchema", @"url"]);
    if (!(r90 & 1)) goto label_0x0ed2b0;
    r91 = DYMsg(DYCallSDK(NSClassFromString, @"AWERouter"), r88, r87);

label_0x0ed2ac: ;
    r92 = DYMsg(v0, @selector(log:), v2);

label_0x0ed2b8: ;
    return;

label_0x0eca34: ;
label_0x0eca94: ;
label_0x0ecb60: ;
label_0x0ecd4c: ;
label_0x0ecdc4: ;
label_0x0ece20: ;
label_0x0ece50: ;
label_0x0ece90: ;
label_0x0ed02c: ;
label_0x0ed0b8: ;
label_0x0ed12c: ;
label_0x0ed234: ;
label_0x0ed23c: ;
label_0x0ed244: ;
label_0x0ed2b0: ;
    return;
}

// [0x0ed30c..0x0ed534]
- (void)profileTabPillBarDidSelectIndex:(NSInteger)profileTabPillBarDidSelectIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal v2;
    r1 = DYMsg(self, @selector(setPendingSelectedTabIndex:), profileTabPillBarDidSelectIndex);
    r2 = DYCallSDK(CACurrentMediaTime, r1, profileTabPillBarDidSelectIndex);
    r3 = DYMsg(self, @selector(setPendingSelectedTabUntil:), profileTabPillBarDidSelectIndex);
    r4 = DYMsg(self, @selector(tabPillBar));
    r5 = DYMsg(r4, @selector(setSelectedIndex:animated:), profileTabPillBarDidSelectIndex, 1);
    r6 = DYMsg(self, @selector(tabListVC));
    if (!r6) goto label_0x0ed37c;
    goto label_0x0ed3b0;

label_0x0ed37c: ;
    r7 = DYMsg(self, @selector(detailVC));
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r7, @[@"tabListViewController", @"tabListVC"]);
    r9 = DYCallSDK(NSSelectorFromString, @"scrollToItemAtIndex:animated:", r7, @[@"tabListViewController", @"tabListVC"]);
    r10 = DYCallSDK(NSSelectorFromString, @"scrollToIndex:", r7, @[@"tabListViewController", @"tabListVC"]);
    if (!r8) goto label_0x0ed448;
    r11 = DYCallSDK(objc_opt_respondsToSelector, r8, r9, r7, @[@"tabListViewController", @"tabListVC"]);
    if (!(r11 & 1)) goto label_0x0ed430;
    r12 = DYMsg(r8, r9, profileTabPillBarDidSelectIndex);
    r13 = DYCallSDK(NSSelectorFromString, @"itemViewControllerAtIndex:", r9, profileTabPillBarDidSelectIndex, 1);
    r14 = DYCallSDK(objc_opt_respondsToSelector, r8, r13, profileTabPillBarDidSelectIndex, 1);
    if (!(r14 & 1)) goto label_0x0ed528;
    r15 = DYMsg(r8, r13, profileTabPillBarDidSelectIndex);
    r16 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r15, r16, profileTabPillBarDidSelectIndex, 1);
    if (!(r17 & 1)) goto label_0x0ed428;
    r18 = DYMsg(self, @selector(styleChildListViewController:), r15);

label_0x0ed428: ;
    goto label_0x0ed524;
    r19 = DYCallSDK(objc_opt_respondsToSelector, r8, r13);
    if (!(r19 & 1)) goto label_0x0ed448;
    r20 = DYMsg(r8, r13, v2);
    goto label_0x0ed528;

label_0x0ed448: ;
    r21 = DYMsg(self, @selector(nativeSegmentView));
    if (!r21) goto label_0x0ed464;
    goto label_0x0ed4cc;

label_0x0ed464: ;
    r22 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r8, @[@"segmentView"]);
    if (!r22) goto label_0x0ed490;
    goto label_0x0ed4cc;

label_0x0ed490: ;
    r23 = DYMsg(self, @selector(detailVC));
    r24 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r23, @[@"segmentView"]);
    if (!r24) goto label_0x0ed528;

label_0x0ed4cc: ;
    r25 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r24, @[@"onSelectBlock"]);
    if (!r25) goto label_0x0ed4fc;
    r26 = (r25[0x10])(r25, r15, r24, @[@"onSelectBlock"]);

label_0x0ed4fc: ;
    r27 = DYCallSDK(NSSelectorFromString, @"setSelectedIndex:animated:");
    r28 = DYCallSDK(objc_opt_respondsToSelector, r24, r27);
    if (!(r28 & 1)) goto label_0x0ed51c;
    r29 = DYMsg(r24, r27, r15);

label_0x0ed524: ;

label_0x0ed528: ;
    return;

label_0x0ed3b0: ;
label_0x0ed430: ;
label_0x0ed51c: ;
    return;
}

// [0x0ed534..0x0ed548]
- (id)detailVC {
    return self->_detailVC;
}

// [0x0ed548..0x0ed54c]
- (void)setDetailVC:(id)detailVC {
    self->_detailVC = detailVC;
    return;
}

// [0x0ed54c..0x0ed560]
- (id)headerContainerVC {
    return self->_headerContainerVC;
}

// [0x0ed560..0x0ed564]
- (void)setHeaderContainerVC:(id)headerContainerVC {
    self->_headerContainerVC = headerContainerVC;
    return;
}

// [0x0ed564..0x0ed578]
- (id)tabListVC {
    return self->_tabListVC;
}

// [0x0ed578..0x0ed57c]
- (void)setTabListVC:(id)tabListVC {
    self->_tabListVC = tabListVC;
    return;
}

// [0x0ed57c..0x0ed590]
- (id)nativeSegmentView {
    return self->_nativeSegmentView;
}

// [0x0ed590..0x0ed594]
- (void)setNativeSegmentView:(id)nativeSegmentView {
    self->_nativeSegmentView = nativeSegmentView;
    return;
}

// [0x0ed594..0x0ed5a8]
- (id)backItemController {
    return self->_backItemController;
}

// [0x0ed5a8..0x0ed5ac]
- (void)setBackItemController:(id)backItemController {
    self->_backItemController = backItemController;
    return;
}

// [0x0ed5ac..0x0ed5c0]
- (id)searchItemController {
    return self->_searchItemController;
}

// [0x0ed5c0..0x0ed5c4]
- (void)setSearchItemController:(id)searchItemController {
    self->_searchItemController = searchItemController;
    return;
}

// [0x0ed5c4..0x0ed5d8]
- (id)moreFuncItemController {
    return self->_moreFuncItemController;
}

// [0x0ed5d8..0x0ed5dc]
- (void)setMoreFuncItemController:(id)moreFuncItemController {
    self->_moreFuncItemController = moreFuncItemController;
    return;
}

// [0x0ed5dc..0x0ed5f0]
- (id)followSectionController {
    return self->_followSectionController;
}

// [0x0ed5f0..0x0ed5f4]
- (void)setFollowSectionController:(id)followSectionController {
    self->_followSectionController = followSectionController;
    return;
}

// [0x0ed5f4..0x0ed608]
- (id)followAreaView {
    return self->_followAreaView;
}

// [0x0ed608..0x0ed60c]
- (void)setFollowAreaView:(id)followAreaView {
    self->_followAreaView = followAreaView;
    return;
}

// [0x0ed60c..0x0ed620]
- (id)nativeFollowButton {
    return self->_nativeFollowButton;
}

// [0x0ed620..0x0ed624]
- (void)setNativeFollowButton:(id)nativeFollowButton {
    self->_nativeFollowButton = nativeFollowButton;
    return;
}

// [0x0ed624..0x0ed638]
- (id)nativeMessageButton {
    return self->_nativeMessageButton;
}

// [0x0ed638..0x0ed63c]
- (void)setNativeMessageButton:(id)nativeMessageButton {
    self->_nativeMessageButton = nativeMessageButton;
    return;
}

// [0x0ed63c..0x0ed650]
- (id)nativeRecommendButton {
    return self->_nativeRecommendButton;
}

// [0x0ed650..0x0ed654]
- (void)setNativeRecommendButton:(id)nativeRecommendButton {
    self->_nativeRecommendButton = nativeRecommendButton;
    return;
}

// [0x0ed654..0x0ed668]
- (id)nativeUrgeButton {
    return self->_nativeUrgeButton;
}

// [0x0ed668..0x0ed66c]
- (void)setNativeUrgeButton:(id)nativeUrgeButton {
    self->_nativeUrgeButton = nativeUrgeButton;
    return;
}

// [0x0ed66c..0x0ed680]
- (id)nativeAvatarCell {
    return self->_nativeAvatarCell;
}

// [0x0ed680..0x0ed684]
- (void)setNativeAvatarCell:(id)nativeAvatarCell {
    self->_nativeAvatarCell = nativeAvatarCell;
    return;
}

// [0x0ed684..0x0ed698]
- (id)nativeAvatarSectionController {
    return self->_nativeAvatarSectionController;
}

// [0x0ed698..0x0ed69c]
- (void)setNativeAvatarSectionController:(id)nativeAvatarSectionController {
    self->_nativeAvatarSectionController = nativeAvatarSectionController;
    return;
}

// [0x0ed69c..0x0ed6b0]
- (id)socialStatisticSectionController {
    return self->_socialStatisticSectionController;
}

// [0x0ed6b0..0x0ed6b4]
- (void)setSocialStatisticSectionController:(id)socialStatisticSectionController {
    self->_socialStatisticSectionController = socialStatisticSectionController;
    return;
}

// [0x0ed6b4..0x0ed6c8]
- (id)socialStatisticView {
    return self->_socialStatisticView;
}

// [0x0ed6c8..0x0ed6cc]
- (void)setSocialStatisticView:(id)socialStatisticView {
    self->_socialStatisticView = socialStatisticView;
    return;
}

// [0x0ed6cc..0x0ed6e0]
- (id)praiseComponent {
    return self->_praiseComponent;
}

// [0x0ed6e0..0x0ed6e4]
- (void)setPraiseComponent:(id)praiseComponent {
    self->_praiseComponent = praiseComponent;
    return;
}

// [0x0ed6e4..0x0ed6f8]
- (id)followStatComponent {
    return self->_followStatComponent;
}

// [0x0ed6f8..0x0ed6fc]
- (void)setFollowStatComponent:(id)followStatComponent {
    self->_followStatComponent = followStatComponent;
    return;
}

// [0x0ed6fc..0x0ed710]
- (id)fansComponent {
    return self->_fansComponent;
}

// [0x0ed710..0x0ed714]
- (void)setFansComponent:(id)fansComponent {
    self->_fansComponent = fansComponent;
    return;
}

// [0x0ed714..0x0ed728]
- (id)nativeExtensionContainer {
    return self->_nativeExtensionContainer;
}

// [0x0ed728..0x0ed72c]
- (void)setNativeExtensionContainer:(id)nativeExtensionContainer {
    self->_nativeExtensionContainer = nativeExtensionContainer;
    return;
}

// [0x0ed72c..0x0ed744]
- (id)nativeExtensionPageHost {
    return self->_nativeExtensionPageHost;
}

// [0x0ed744..0x0ed748]
- (void)setNativeExtensionPageHost:(id)nativeExtensionPageHost {
    self->_nativeExtensionPageHost = nativeExtensionPageHost;
    return;
}

// [0x0ed748..0x0ed74c]
- (id)extensionCardModels {
    return self->_extensionCardModels;
}

// [0x0ed74c..0x0ed750]
- (void)setExtensionCardModels:(id)extensionCardModels {
    self->_extensionCardModels = extensionCardModels;
    return;
}

// [0x0ed750..0x0ed754]
- (id)extensionPopover {
    return self->_extensionPopover;
}

// [0x0ed754..0x0ed770]
- (void)setExtensionPopover:(id)extensionPopover {
    self->_extensionPopover = extensionPopover;
    return;
}

// [0x0ed770..0x0ed774]
- (double)lastScrollTopY {
    return self->_lastScrollTopY;
}

// [0x0ed774..0x0ed778]
- (void)setLastScrollTopY:(double)lastScrollTopY {
    self->_lastScrollTopY = lastScrollTopY;
    return;
}

// [0x0ed778..0x0ed780]
- (double)popoverAnchorScrollTopY {
    return self->_popoverAnchorScrollTopY;
}

// [0x0ed780..0x0ed788]
- (void)setPopoverAnchorScrollTopY:(double)popoverAnchorScrollTopY {
    self->_popoverAnchorScrollTopY = popoverAnchorScrollTopY;
    return;
}

// [0x0ed788..0x0ed78c]
- (id)harvestedNativeTags {
    return self->_harvestedNativeTags;
}

// [0x0ed78c..0x0ed794]
- (void)setHarvestedNativeTags:(id)harvestedNativeTags {
    self->_harvestedNativeTags = harvestedNativeTags;
    return;
}

// [0x0ed794..0x0ed798]
- (id)harvestedFollowTitle {
    return self->_harvestedFollowTitle;
}

// [0x0ed798..0x0ed7a0]
- (void)setHarvestedFollowTitle:(id)harvestedFollowTitle {
    self->_harvestedFollowTitle = harvestedFollowTitle;
    return;
}

// [0x0ed7a0..0x0ed7a4]
- (id)harvestedCoverURL {
    return self->_harvestedCoverURL;
}

// [0x0ed7a4..0x0ed7ac]
- (void)setHarvestedCoverURL:(id)harvestedCoverURL {
    self->_harvestedCoverURL = harvestedCoverURL;
    return;
}

// [0x0ed7ac..0x0ed7b0]
- (id)harvestedCoverImage {
    return self->_harvestedCoverImage;
}

// [0x0ed7b0..0x0ed7cc]
- (void)setHarvestedCoverImage:(id)harvestedCoverImage {
    self->_harvestedCoverImage = harvestedCoverImage;
    return;
}

// [0x0ed7cc..0x0ed7d0]
- (id)harvestedAvatarImage {
    return self->_harvestedAvatarImage;
}

// [0x0ed7d0..0x0ed7ec]
- (void)setHarvestedAvatarImage:(id)harvestedAvatarImage {
    self->_harvestedAvatarImage = harvestedAvatarImage;
    return;
}

// [0x0ed7ec..0x0ed7f0]
- (id)backdropView {
    return self->_backdropView;
}

// [0x0ed7f0..0x0ed810]
- (void)setBackdropView:(id)backdropView {
    *(self + 0x108) = backdropView;
    return;
}

// [0x0ed810..0x0ed814]
- (id)topFeatherMist {
    return self->_topFeatherMist;
}

// [0x0ed814..0x0ed834]
- (void)setTopFeatherMist:(id)topFeatherMist {
    *(self + 0x110) = topFeatherMist;
    return;
}

// [0x0ed834..0x0ed838]
- (id)bottomFeatherMist {
    return self->_bottomFeatherMist;
}

// [0x0ed838..0x0ed854]
- (void)setBottomFeatherMist:(id)bottomFeatherMist {
    self->_bottomFeatherMist = bottomFeatherMist;
    return;
}

// [0x0ed854..0x0ed858]
- (id)navBar {
    return self->_navBar;
}

// [0x0ed858..0x0ed878]
- (void)setNavBar:(id)navBar {
    *(self + 0x120) = navBar;
    return;
}

// [0x0ed878..0x0ed87c]
- (id)headerView {
    return self->_headerView;
}

// [0x0ed87c..0x0ed89c]
- (void)setHeaderView:(id)headerView {
    *(self + 0x128) = headerView;
    return;
}

// [0x0ed89c..0x0ed8a0]
- (id)tabPillBar {
    return self->_tabPillBar;
}

// [0x0ed8a0..0x0ed8c0]
- (void)setTabPillBar:(id)tabPillBar {
    *(self + 0x130) = tabPillBar;
    return;
}

// [0x0ed8c0..0x0ed8c4]
- (id)lastSnapshot {
    return self->_lastSnapshot;
}

// [0x0ed8c4..0x0ed8e4]
- (void)setLastSnapshot:(id)lastSnapshot {
    *(self + 0x138) = lastSnapshot;
    return;
}

// [0x0ed8e4..0x0ed8e8]
- (BOOL)refreshScheduled {
    return self->_refreshScheduled;
}

// [0x0ed8e8..0x0ed8ec]
- (void)setRefreshScheduled:(BOOL)refreshScheduled {
    self->_refreshScheduled = refreshScheduled;
    return;
}

// [0x0ed8ec..0x0ed8f0]
- (double)lastAppliedHeaderHeight {
    return self->_lastAppliedHeaderHeight;
}

// [0x0ed8f0..0x0ed8f4]
- (void)setLastAppliedHeaderHeight:(double)lastAppliedHeaderHeight {
    self->_lastAppliedHeaderHeight = lastAppliedHeaderHeight;
    return;
}

// [0x0ed8f4..0x0ed8f8]
- (NSInteger)pendingSelectedTabIndex {
    return self->_pendingSelectedTabIndex;
}

// [0x0ed8f8..0x0ed900]
- (void)setPendingSelectedTabIndex:(NSInteger)pendingSelectedTabIndex {
    self->_pendingSelectedTabIndex = pendingSelectedTabIndex;
    return;
}

// [0x0ed900..0x0ed908]
- (double)pendingSelectedTabUntil {
    return self->_pendingSelectedTabUntil;
}

// [0x0ed908..0x0ed910]
- (void)setPendingSelectedTabUntil:(double)pendingSelectedTabUntil {
    self->_pendingSelectedTabUntil = pendingSelectedTabUntil;
    return;
}

// [0x0ed910..0x0ed914]
- (BOOL)didLogReady {
    return self->_didLogReady;
}

// [0x0ed914..0x0ed918]
- (void)setDidLogReady:(BOOL)didLogReady {
    self->_didLogReady = didLogReady;
    return;
}

// [0x0ed918..0x0ed91c]
- (BOOL)fullUserLoaded {
    return self->_fullUserLoaded;
}

// [0x0ed91c..0x0ed920]
- (void)setFullUserLoaded:(BOOL)fullUserLoaded {
    self->_fullUserLoaded = fullUserLoaded;
    return;
}

// [0x0ed920..0x0ed924]
- (BOOL)didSyncSegmentAfterLoad {
    return self->_didSyncSegmentAfterLoad;
}

// [0x0ed924..0x0ed928]
- (void)setDidSyncSegmentAfterLoad:(BOOL)didSyncSegmentAfterLoad {
    self->_didSyncSegmentAfterLoad = didSyncSegmentAfterLoad;
    return;
}

// [0x0ed928..0x0ed92c]
- (id)lastLoadedUserID {
    return self->_lastLoadedUserID;
}

// [0x0ed92c..0x0ed934]
- (void)setLastLoadedUserID:(id)lastLoadedUserID {
    self->_lastLoadedUserID = lastLoadedUserID;
    return;
}


@end
